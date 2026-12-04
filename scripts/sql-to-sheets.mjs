#!/usr/bin/env node
/**
 * SQL dökümü → Google E-Tablolar dönüşüm aracı
 * ---------------------------------------------------------------
 * Eski MySQL (phpMyAdmin) dökümündeki her tabloyu, Google E-Tablolar'ın
 * Dosya > İçe Aktar menüsüyle doğrudan yüklenebilecek CSV dosyalarına çevirir.
 *
 * Kullanım:
 *   node scripts/sql-to-sheets.mjs <döküm.sql> <çıktı-klasoru>
 *   node scripts/sql-to-sheets.mjs kurumsal.sql ./sheets-csv
 *
 * Çıktı: her tablo için <çıktı>/<tablo>.csv (ilk satır = sütun adları)
 *
 * GÜVENLİK NOTU:
 *   Dökümdeki gizli alanlar (admin şifre hash'i, SMTP şifresi, API anahtarları
 *   gibi) varsayılan olarak dışarı aktarılmaz. Hassas tablolar "atlanan"
 *   tablolar listesinde tanımlıdır ve çıktıda sadece satır sayısı raporlanır.
 */

import { mkdirSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';
import { readFileSync } from 'node:fs';

const SKIPPED_TABLES = new Set([
  'yonetici', // yönetici şifre hash'i
  'uyeler', 'uyeler_adres', 'uyeler_ayar', 'uyeler_destek', 'uyeler_destek_mesaj', 'uyeler_sozlesme',
  'paywant_user', // üye/ödeme kimlik bilgileri
  'sms', 'sms_numaralar', // SMTP/SMS kimlik bilgileri
  'odeme_ayar', 'siparis', 'siparis_urunler', 'kargo', // ticari veriler
]);

const SENSITIVE_COLUMNS = new Set([
  'pass_sifre', 'sifre', 'password', 'smtp_pass', 'api_key', 'secret', 'token',
]);

const [, , sqlPath = 'kurumsal.sql', outDir = './sheets-csv'] = process.argv;

const sql = readFileSync(sqlPath, 'utf8');
mkdirSync(outDir, { recursive: true });

/* 1) CREATE TABLE bloklarından sütun adlarını çıkar */
const columnsByTable = new Map();
const createRe = /CREATE TABLE `([a-z0-9_]+)` \((.*?)\) ENGINE/gis;
let m;
while ((m = createRe.exec(sql)) !== null) {
  const table = m[1];
  const body = m[2];
  const cols = [];
  for (const line of body.split('\n')) {
    const colMatch = /^\s*`([a-z0-9_]+)`\s+([a-zA-Z]+)/.exec(line);
    if (colMatch) cols.push(colMatch[1]);
  }
  columnsByTable.set(table, cols);
}

/* 2) INSERT satırlarını ayrıştır */
function parseValues(text) {
  const rows = [];
  let i = 0;
  const n = text.length;
  while (i < n) {
    // satır başındaki boşluk/parantez/regex açıklamalarını atla
    while (i < n && /[\s,]/.test(text[i])) i++;
    if (i >= n) break;
    if (text.startsWith('(', i)) {
      i++;
      const values = [];
      let current = '';
      let inString = false;
      let depth = 0;
      while (i < n) {
        const ch = text[i];
        if (inString) {
          if (ch === '\\') { current += text[i + 1]; i += 2; continue; }
          if (ch === "'") {
            if (text[i + 1] === "'") { current += "'"; i += 2; continue; }
            inString = false; i++; continue;
          }
          current += ch; i++; continue;
        }
        if (ch === "'") { inString = true; i++; continue; }
        if (ch === '(') { depth++; current += ch; i++; continue; }
        if (ch === ')') {
          if (depth === 0) { values.push(current.trim()); i++; break; }
          depth--; current += ch; i++; continue;
        }
        if (ch === ',' && depth === 0) { values.push(current.trim()); current = ''; i++; continue; }
        current += ch; i++;
      }
      rows.push(values.map(unescapeSql));
    } else {
      i++;
    }
  }
  return rows;
}

function unescapeSql(v) {
  let s = String(v);
  if (s === 'NULL') return '';
  if (/^-?\d+(\.\d+)?$/.test(s)) return s;
  if (/^'.*'$/.test(s)) s = s.slice(1, -1);
  return s
    .replace(/\\r\n/g, '\n')
    .replace(/\\n/g, '\n')
    .replace(/\\r/g, '\n')
    .replace(/\\t/g, '\t')
    .replace(/\\'/g, "'")
    .replace(/\\"/g, '"')
    .replace(/\\\\/g, '\\');
}

function csvCell(value) {
  let s = value === null || value === undefined ? '' : String(value);
  if (/^[=+\-@\t\r]/.test(s)) s = "'" + s; // CSV enjeksiyonu koruması
  if (/["\n,]/.test(s)) s = '"' + s.replace(/"/g, '""') + '"';
  return s;
}

/* 3) INSERT bloklarını işle ve CSV yaz */
const insertRe = /INSERT INTO `([a-z0-9_]+)` \(([^)]+)\) VALUES\s*([\s\S]*?);/gis;
const report = [];
let match;
while ((match = insertRe.exec(sql)) !== null) {
  const table = match[1];
  const columns = match[2].split(',').map((c) => c.trim().replace(/`/g, ''));
  const rows = parseValues(match[3]);
  const skipped = SKIPPED_TABLES.has(table);
  report.push({ table, rows: rows.length, skipped });
  if (skipped) continue;

  const header = columns.join(',');
  const body = rows
    .map((row) =>
      columns
        .map((col, idx) => {
          if (SENSITIVE_COLUMNS.has(col)) return ''; // hassas alan hiç yazılmaz
          return csvCell(row[idx]);
        })
        .join(','),
    )
    .join('\n');
  writeFileSync(join(outDir, `${table}.csv`), header + '\n' + body + '\n', 'utf8');
}

/* Boş kalan (yalnız CREATE TABLE olan) tablolar için boş CSV üret */
for (const [table, cols] of columnsByTable.entries()) {
  if (SKIPPED_TABLES.has(table)) continue;
  const file = join(outDir, `${table}.csv`);
  if (!report.some((r) => r.table === table)) {
    writeFileSync(file, cols.join(',') + '\n', 'utf8');
    report.push({ table, rows: 0, skipped: false });
  }
}

console.log('\nDönüşüm tamamlandı →', outDir);
for (const r of report.sort((a, b) => a.table.localeCompare(b.table))) {
  console.log(
    `  ${r.skipped ? '[ATLANDI – gizli veri]' : '[YAZILDI]'} ${r.table.padEnd(24)} ${r.rows} satır`,
  );
}
console.log(
  '\nGoogle E-Tablolar\'a aktarım: her CSV için E-Tabloda aynı adla sekme açın,',
  '\nDosya > İçe aktar > Yükle > "Ekle" seçeneğiyle yükleyin.',
  '\nAncak uygulamada kullanılacak sütun adları Code.gs içindeki SCHEMA sabitine',
  '\ngöre eşleştirilmelidir (bkz. docs/GOOGLE-SHEETS-KURULUM.md).',
);

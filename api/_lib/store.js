import supabase from '../db-client.js';
import { getSheetsConfig } from './sheets.js';
import { sheetsRequest } from './sheets.js';

export const SHEET_TAB = {
  settings: 'ayarlar',
  categories: 'kategoriler',
  projects: 'projeler',
  slider: 'slider',
  pages: 'sayfalar',
  messages: 'mesajlar',
  proposals: 'teklifler',
  subscribers: 'ebulten',
};

// Tables that must never be mirrored to a public spreadsheet.
export const PRIVATE_TABLES = ['admin_users', 'sessions'];

export const SYNCABLE_TABLES = Object.keys(SHEET_TAB);

function cleanRow(row) {
  const out = { ...row };
  delete out.id;
  return out;
}

export async function listRows(table, opts = {}) {
  const cfg = await getSheetsConfigSafe();
  let source = 'supabase';
  let rows = null;

  if (cfg) {
    try {
      const res = await sheetsRequest(cfg, 'list', { table: SHEET_TAB[table] || table });
      if (res && Array.isArray(res.rows)) {
        rows = res.rows.map(normalizeRow);
        source = 'sheets';
      }
    } catch (err) {
      console.warn('[store] sheets list failed, falling back to supabase:', err.message);
    }
  }

  if (!rows) {
    let q = supabase.from(table).select(opts.select || '*');
    if (opts.eq) {
      for (const [k, v] of Object.entries(opts.eq)) q = q.eq(k, v);
    }
    if (opts.order) {
      q = q.order(opts.order, { ascending: opts.asc !== false, nullsFirst: false });
    }
    if (opts.limit) q = q.limit(opts.limit);
    const { data, error } = await q;
    if (error) throw new Error(error.message);
    rows = data || [];
  }

  return { rows, source };
}

/** Sheets/CSV satırlarını uygulama şemasına uydurur. */
function normalizeRow(row) {
  const out = {};
  for (const [k, v] of Object.entries(row || {})) {
    if (v === null || v === undefined || v === '') {
      out[k] = k === 'durum' ? 1 : null;
      continue;
    }
    if (typeof v === 'string' && (v.startsWith('{') || v.startsWith('['))) {
      try {
        out[k] = JSON.parse(v);
        continue;
      } catch {
        /* string olarak bırak */
      }
    }
    if (k === 'id') {
      const n = Number(v);
      out[k] = Number.isFinite(n) ? n : v;
      continue;
    }
    out[k] = v;
  }
  return out;
}
export async function upsertRow(table, row) {
  const id = row && row.id ? Number(row.id) : null;
  let saved;

  if (id) {
    const { data, error } = await supabase
      .from(table)
      .update(cleanRow(row))
      .eq('id', id)
      .select('*');
    if (error) throw new Error(error.message);
    saved = data && data[0];
    if (!saved) {
      const ins = await supabase.from(table).insert(cleanRow(row)).select('*');
      if (ins.error) throw new Error(ins.error.message);
      saved = ins.data && ins.data[0];
    }
  } else {
    const ins = await supabase.from(table).insert(cleanRow(row)).select('*');
    if (ins.error) throw new Error(ins.error.message);
    saved = ins.data && ins.data[0];
  }

  await mirror(table, saved);
  return saved;
}

export async function deleteRow(table, id) {
  const { error } = await supabase.from(table).delete().eq('id', id);
  if (error) throw new Error(error.message);

  const cfg = await getSheetsConfigSafe();
  if (cfg) {
    try {
      await sheetsRequest(cfg, 'remove', { table: SHEET_TAB[table] || table, id });
    } catch (err) {
      console.warn('[store] sheets remove failed:', err.message);
    }
  }
  return { ok: true };
}

async function mirror(table, row) {
  if (!row || PRIVATE_TABLES.includes(table)) return;
  const cfg = await getSheetsConfigSafe();
  if (!cfg) return;
  try {
    await sheetsRequest(cfg, 'upsert', { table: SHEET_TAB[table] || table, row });
  } catch (err) {
    console.warn('[store] sheets upsert mirror failed:', err.message);
  }
}

/** Push every content table to the spreadsheet (full replace per tab). */
export async function syncAllToSheets() {
  const cfg = await getSheetsConfigSafe();
  if (!cfg) throw new Error('Google Sheets bağlantısı yapılandırılmadı.');
  const summary = {};
  for (const table of SYNCABLE_TABLES) {
    const { data, error } = await supabase.from(table).select('*');
    if (error) throw new Error(`${table}: ${error.message}`);
    const rows = data || [];
    await sheetsRequest(cfg, 'sync', { table: SHEET_TAB[table] || table, rows });
    summary[table] = rows.length;
  }
  return summary;
}

/** Pull rows from the spreadsheet back into the database (Sheets -> DB). */
export async function pullFromSheets() {
  const cfg = await getSheetsConfigSafe();
  if (!cfg) throw new Error('Google Sheets bağlantısı yapılandırılmadı.');
  const summary = {};
  for (const table of SYNCABLE_TABLES) {
    const res = await sheetsRequest(cfg, 'list', { table: SHEET_TAB[table] || table });
    const rows = (res.rows || []).map(normalizeRow);
    const clean = rows.map((r) => {
      const c = { ...r };
      if (!c.id) delete c.id;
      return c;
    });
    if (clean.length) {
      const { error } = await supabase.from(table).upsert(clean, { onConflict: 'id' });
      if (error) throw new Error(`${table}: ${error.message}`);
    }
    summary[table] = clean.length;
  }
  return summary;
}

async function getSheetsConfigSafe() {
  return getSheetsConfig();
}

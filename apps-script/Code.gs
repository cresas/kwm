/**
 * E-DİJİTALİM · Google E-Tablolar Veri Katmanı
 * Google Apps Script Web App (Code.gs)
 *
 * Bu dosya bir Google E-Tablosu'na bağlı Apps Script projesine kopyalanır
 * (Uzantılar > Apps Script), ardından "Web uygulaması olarak dağıt" ile
 * yayınlanır. Uygulama, JSON gövdeli POST istekleriyle veri okur/yazar.
 *
 * ──────────────────────────── KURULUM ────────────────────────────
 * 1) Yeni bir Google E-Tablosu açın.
 * 2) Uzantılar > Apps Script menüsünü açın, bu dosyanın tamamını Code.gs'ye yapıştırın.
 * 3) Sol menüden "Proje Ayarları > Script Özellikleri" bölümüne
 *    EDIJITALIM_SECRET anahtarıyla uzun ve rastgele bir gizli anahtar ekleyin.
 *    Örn: openssl rand -hex 32 çıktısı.
 * 4) Dağıt > Yeni dağıtım > Tür: Web uygulaması
 *      - Şu şekilde çalıştır: Ben
 *      - Şu kullanıcılara erişimi olan: Herkes
 *    Oluşan /exec URL'sini kopyalayın.
 * 5) Yönetim paneli > Google E-Tablolar bölümüne URL + gizli anahtarı girin ve kaydedin.
 *    Panel, bağlantıyı anında test eder; "E-Tablo Yapısını Oluştur" ile
 *    tüm sekmeleri ve başlık satırlarını tek tıkla hazırlarsınız.
 *
 * NOT: admin_users (yönetici) ve sessions (oturum) tabloları bilinçli olarak
 * E-Tabloya yazılmaz; kimlik bilgileri yalnızca sunucu tarafında tutulur.
 */

var SECRET_PROP = 'EDIJITALIM_SECRET';

var SCHEMA = {
  ayarlar: ['id', 'key', 'value', 'updated_at'],
  kategoriler: ['id', 'slug', 'title', 'icon', 'color', 'description', 'sira', 'durum'],
  projeler: [
    'id', 'slug', 'title', 'spot', 'icerik', 'url', 'embed_url', 'thumb', 'icon', 'tag',
    'category_id', 'ders', 'sinif_duzeyleri', 'beceriler', 'tags', 'meta_desc',
    'sira', 'durum', 'featured',
  ],
  slider: ['id', 'baslik', 'spot', 'url', 'button_text', 'gorsel', 'area', 'sira', 'durum'],
  sayfalar: ['id', 'slug', 'baslik', 'spot', 'icerik', 'meta_desc', 'tags', 'sira', 'durum'],
  mesajlar: ['id', 'isim', 'eposta', 'telno', 'kurum', 'konu', 'mesaj', 'durum'],
  teklifler: ['id', 'ad_soyad', 'eposta', 'telefon', 'kurum', 'konu', 'sinif_duzeyi', 'icerik', 'durum'],
  ebulten: ['id', 'eposta'],
};

var NUMERIC_FIELDS = ['id', 'sira', 'durum', 'featured', 'category_id', 'projectCount'];

/** GET: hızlı sağlık kontrolü (tarayıcıdan açılıp "ok" döner). */
function doGet() {
  return json({ ok: true, service: 'e-dijitalim-sheets-api', version: '1.0.0' });
}

/** POST: tüm veri aksiyonları. */
function doPost(e) {
  try {
    var body = parseBody(e);
    var secret = PropertiesService.getScriptProperties().getProperty(SECRET_PROP);
    if (!secret) {
      return json({ ok: false, error: 'Sunucu tarafında ' + SECRET_PROP + ' tanımlı değil. Script Özellikleri > Script Özellikleri bölümünden ekleyin.' });
    }
    if (!body.secret || String(body.secret) !== String(secret)) {
      return json({ ok: false, error: 'Geçersiz gizli anahtar.' });
    }

    var action = String(body.action || '');
    switch (action) {
      case 'ping':
        return json({ ok: true, spreadsheet: SpreadsheetApp.getActive().getName(), tabs: Object.keys(SCHEMA) });
      case 'schema':
        return json({ ok: true, created: createSchema() });
      case 'list':
        return json({ ok: true, rows: listRows(String(body.table || '')) });
      case 'upsert':
        return json({ ok: true, row: upsertRow(String(body.table || ''), body.row || {}) });
      case 'remove':
        removeRow(String(body.table || ''), body.id);
        return json({ ok: true });
      case 'sync':
        return json({ ok: true, written: syncTable(String(body.table || ''), body.rows || []) });
      default:
        return json({ ok: false, error: 'Bilinmeyen aksiyon: ' + action });
    }
  } catch (err) {
    return json({ ok: false, error: String((err && err.message) || err) });
  }
}

/* ───────────────────────── yardımcılar ───────────────────────── */

function parseBody(e) {
  if (e && e.postData && e.postData.contents) {
    try {
      return JSON.parse(e.postData.contents);
    } catch (err) {
      throw new Error('Gövde JSON olarak ayrıştırılamadı: ' + err);
    }
  }
  if (e && e.parameter && e.parameter.payload) return JSON.parse(e.parameter.payload);
  throw new Error('İstek gövdesi boş.');
}

function json(obj) {
  return ContentService
    .createTextOutput(JSON.stringify(obj))
    .setMimeType(ContentService.MimeType.JSON);
}

function sheetFor(table, createIfMissing) {
  var name = String(table || '');
  if (!SCHEMA[name]) throw new Error('Bilinmeyen tablo: ' + name);
  var ss = SpreadsheetApp.getActive();
  var sheet = ss.getSheetByName(name);
  if (!sheet && createIfMissing) {
    sheet = ss.insertSheet(name);
    var headers = SCHEMA[name];
    sheet.getRange(1, 1, 1, headers.length).setValues([headers]);
    sheet.getRange(1, 1, 1, headers.length).setFontWeight('bold').setBackground('#0f172a').setFontColor('#ffffff');
    sheet.setFrozenRows(1);
  }
  if (!sheet) throw new Error('Sekme bulunamadı: ' + name + ' (önce "schema" aksiyonunu çağırın)');
  return sheet;
}

function createSchema() {
  var created = [];
  Object.keys(SCHEMA).forEach(function (name) {
    sheetFor(name, true);
    created.push(name);
  });
  return created;
}

function readAll(sheet) {
  var values = sheet.getDataRange().getValues();
  if (values.length < 2) return { headers: values[0] || [], rows: [] };
  var headers = values[0];
  var rows = [];
  for (var i = 1; i < values.length; i++) {
    var obj = {};
    for (var c = 0; c < headers.length; c++) {
      obj[headers[c]] = values[i][c];
    }
    obj.__rowIndex = i + 1;
    rows.push(obj);
  }
  return { headers: headers, rows: rows };
}

function toClientRow(row) {
  var out = {};
  Object.keys(row).forEach(function (k) {
    if (k === '__rowIndex') return;
    var v = row[k];
    if (NUMERIC_FIELDS.indexOf(k) >= 0) {
      var n = Number(v);
      out[k] = (v === '' || v === null || isNaN(n)) ? null : n;
      return;
    }
    if (v instanceof Date) {
      out[k] = v.toISOString();
      return;
    }
    out[k] = v;
  });
  return out;
}

function toCell(value) {
  if (value === null || value === undefined) return '';
  if (typeof value === 'object') return JSON.stringify(value);
  if (typeof value === 'number' || typeof value === 'boolean') return value;
  var s = String(value);
  // Hücre enjeksiyonunu engelle (=, +, -, @ ile başlayan metinler formül olur)
  if (/^[=+\-@\t\r]/.test(s)) return "'" + s;
  return s;
}

function listRows(table) {
  var sheet = sheetFor(table, false);
  var data = readAll(sheet);
  return data.rows.map(toClientRow);
}

function upsertRow(table, row) {
  if (!row || (row.id === undefined || row.id === null || row.id === '')) {
    throw new Error('upsert için id zorunludur.');
  }
  var sheet = sheetFor(table, true);
  var headers = SCHEMA[table];
  var data = readAll(sheet);
  var idValue = Number(row.id);
  var target = null;
  for (var i = 0; i < data.rows.length; i++) {
    if (Number(data.rows[i].id) === idValue) { target = data.rows[i]; break; }
  }
  var line = headers.map(function (h) { return toCell(row[h]); });
  if (target) {
    sheet.getRange(target.__rowIndex, 1, 1, headers.length).setValues([line]);
  } else {
    sheet.appendRow(line);
  }
  return row;
}

function removeRow(table, id) {
  if (id === undefined || id === null || id === '') throw new Error('remove için id zorunludur.');
  var sheet = sheetFor(table, false);
  var data = readAll(sheet);
  var idValue = Number(id);
  for (var i = data.rows.length - 1; i >= 0; i--) {
    if (Number(data.rows[i].id) === idValue) {
      sheet.deleteRow(data.rows[i].__rowIndex);
    }
  }
}

function syncTable(table, rows) {
  var sheet = sheetFor(table, true);
  var headers = SCHEMA[table];
  var values = [headers];
  (rows || []).forEach(function (row) {
    values.push(headers.map(function (h) { return toCell(row[h]); }));
  });
  sheet.clear();
  sheet.getRange(1, 1, values.length, headers.length).setValues(values);
  sheet.getRange(1, 1, 1, headers.length).setFontWeight('bold').setBackground('#0f172a').setFontColor('#ffffff');
  sheet.setFrozenRows(1);
  return rows.length;
}

/*
 * İsteğe bağlı: Google Sheets arayüzünden çalıştırmak için
 * (Uzantılar > Apps Script > run menu) oluşturma fonksiyonu.
 */
function kurulumSekmeleriOlustur() {
  var created = createSchema();
  Logger.log('Oluşan sekmeler: ' + created.join(', '));
}

import supabase from '../db-client.js';

const SECRET_KEY = 'sheets_config';

export const SHEETS_STATE_KEY = 'sheets_state';

function normalize(value) {
  if (value == null) return null;
  if (typeof value === 'string') {
    try {
      return JSON.parse(value);
    } catch {
      return null;
    }
  }
  return value;
}

/** Read the Google Sheets Web App configuration (stored server-side only). */
export async function getSheetsConfig() {
  const { data, error } = await supabase
    .from('settings')
    .select('value')
    .eq('key', SECRET_KEY)
    .maybeSingle();
  if (error) return null;
  const cfg = normalize(data?.value);
  if (!cfg || !cfg.webAppUrl || !cfg.secret) return null;
  return cfg;
}

export async function saveSheetsConfig(cfg) {
  const value = {
    webAppUrl: String(cfg.webAppUrl || '').trim(),
    secret: String(cfg.secret || '').trim(),
    updatedAt: new Date().toISOString(),
  };
  const { error } = await supabase
    .from('settings')
    .upsert({ key: SECRET_KEY, value }, { onConflict: 'key' });
  if (error) throw new Error(error.message);
  return value;
}

export async function clearSheetsConfig() {
  await supabase.from('settings').delete().eq('key', SECRET_KEY);
}

export async function getSheetsState() {
  const { data } = await supabase
    .from('settings')
    .select('value')
    .eq('key', SHEETS_STATE_KEY)
    .maybeSingle();
  return normalize(data?.value) || { lastSync: null, lastPull: null, lastTest: null };
}

export async function setSheetsState(patch) {
  const current = await getSheetsState();
  const value = { ...current, ...patch };
  await supabase
    .from('settings')
    .upsert({ key: SHEETS_STATE_KEY, value }, { onConflict: 'key' });
  return value;
}

function maskUrl(url) {
  try {
    const u = new URL(url);
    const path = (u.pathname || '').split('/');
    const tail = path.length > 1 ? '/…/' + path.slice(-1)[0].slice(0, 6) + '…' : '';
    return `${u.origin}${tail}`;
  } catch {
    return '***';
  }
}

export function maskConfig(cfg) {
  if (!cfg) return { configured: false };
  return {
    configured: true,
    webAppUrlMasked: maskUrl(cfg.webAppUrl),
    secretMasked: '••••••••' + String(cfg.secret || '').slice(-3),
    updatedAt: cfg.updatedAt || null,
  };
}

/**
 * Call the Google Apps Script Web App.
 * The body is sent as text/plain so Apps Script never needs a CORS preflight.
 */
export async function sheetsRequest(cfg, action, payload = {}, { timeoutMs = 20000 } = {}) {
  const ctrl = new AbortController();
  const timer = setTimeout(() => ctrl.abort(), timeoutMs);
  try {
    const res = await fetch(cfg.webAppUrl, {
      method: 'POST',
      redirect: 'follow',
      headers: { 'Content-Type': 'text/plain;charset=utf-8' },
      body: JSON.stringify({ secret: cfg.secret, action, ...payload }),
      signal: ctrl.signal,
    });
    const text = await res.text();
    let json;
    try {
      json = JSON.parse(text);
    } catch {
      throw new Error(
        'Apps Script JSON döndürmedi (Web App "Anyone" erişimiyle yayınlanmış mı?). İlk 160 karakter: ' +
          text.slice(0, 160),
      );
    }
    if (!json.ok) throw new Error(json.error || 'Apps Script bir hata döndürdü');
    return json;
  } catch (err) {
    if (err && err.name === 'AbortError') {
      throw new Error('Apps Script isteği zaman aşımına uğradı (20 sn).');
    }
    throw err;
  } finally {
    clearTimeout(timer);
  }
}


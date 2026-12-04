import supabase from './db-client.js';
import { cors, ok, fail } from './_lib/http.js';
import { requireAdmin } from './_lib/guard.js';
import { maskConfig } from './_lib/sheets.js';

export default async function handler(req, res) {
  cors(res);
  if (req.method === 'OPTIONS') return res.status(204).end();

  try {
    if (req.method === 'GET') {
      const { data, error } = await supabase.from('settings').select('key, value');
      if (error) throw new Error(error.message);
      const settings = {};
      for (const row of data || []) {
        if (row.key === 'sheets_config' || row.key === 'sheets_state') continue;
        settings[row.key] = row.value;
      }
      const { getSheetsConfig, getSheetsState } = await import('./_lib/sheets.js');
      const cfg = await getSheetsConfig();
      const state = await getSheetsState();
      return ok(res, {
        settings,
        integrations: {
          sheets: { ...maskConfig(cfg), lastSync: state.lastSync || null, lastPull: state.lastPull || null },
        },
      });
    }

    if (req.method === 'PUT' || req.method === 'POST') {
      const admin = await requireAdmin(req);
      if (!admin) return fail(res, 'Yetkisiz işlem.', 401);
      const { key, value } = req.body || {};
      if (!key || typeof key === 'object') return fail(res, 'Geçersiz ayar anahtarı.', 400);
      if (key === 'sheets_config' || key === 'sheets_state') {
        return fail(res, 'Bu ayar Google Sheets bölümünden yönetilir.', 400);
      }
      const { error } = await supabase
        .from('settings')
        .upsert({ key, value, updated_at: new Date().toISOString() }, { onConflict: 'key' });
      if (error) throw new Error(error.message);
      return ok(res, { ok: true, key, value });
    }

    return fail(res, 'Method not allowed', 405);
  } catch (err) {
    console.error('[settings] error:', err);
    return fail(res, err.message || 'Sunucu hatası');
  }
}

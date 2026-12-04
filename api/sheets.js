import { cors, ok, fail } from './_lib/http.js';
import { requireAdmin } from './_lib/guard.js';
import {
  getSheetsConfig,
  saveSheetsConfig,
  clearSheetsConfig,
  getSheetsState,
  setSheetsState,
  maskConfig,
  sheetsRequest,
} from './_lib/sheets.js';
import { syncAllToSheets, pullFromSheets, SHEET_TAB } from './_lib/store.js';

export default async function handler(req, res) {
  cors(res);
  if (req.method === 'OPTIONS') return res.status(204).end();

  try {
    const admin = await requireAdmin(req);
    if (!admin) return fail(res, 'Yetkisiz işlem.', 401);

    if (req.method === 'GET') {
      const cfg = await getSheetsConfig();
      const state = await getSheetsState();
      return ok(res, {
        config: maskConfig(cfg),
        state,
        tabs: SHEET_TAB,
      });
    }

    if (req.method === 'PUT') {
      const { webAppUrl, secret } = req.body || {};
      if (!webAppUrl || !/^https:\/\/script\.google\.com\//.test(String(webAppUrl))) {
        return fail(
          res,
          'Web App URL https://script.google.com/ ile başlamalıdır (Apps Script "Web uygulaması olarak dağıt" bağlantısı).',
          400,
        );
      }
      if (!secret || String(secret).length < 8) {
        return fail(res, 'Gizli anahtar en az 8 karakter olmalıdır.', 400);
      }
      const cfg = await saveSheetsConfig({ webAppUrl, secret });
      // Immediately verify the credentials against the Apps Script endpoint.
      const test = await sheetsRequest(cfg, 'ping');
      await setSheetsState({
        lastTest: { at: new Date().toISOString(), ok: true, spreadsheet: test.spreadsheet || null },
      });
      return ok(res, {
        ok: true,
        config: maskConfig(cfg),
        spreadsheet: test.spreadsheet || null,
        tabs: test.tabs || null,
      });
    }

    if (req.method === 'DELETE') {
      await clearSheetsConfig();
      return ok(res, { ok: true });
    }

    if (req.method === 'POST') {
      const { action } = req.body || {};
      const cfg = await getSheetsConfig();
      if (!cfg) {
        return fail(res, 'Google Sheets bağlantısı yapılandırılmadı. Önce Web App URL ve gizli anahtar kaydedin.', 400);
      }
      if (action === 'test') {
        const test = await sheetsRequest(cfg, 'ping');
        await setSheetsState({
          lastTest: { at: new Date().toISOString(), ok: true, spreadsheet: test.spreadsheet || null },
        });
        return ok(res, { ok: true, spreadsheet: test.spreadsheet || null, tabs: test.tabs || null });
      }
      if (action === 'bootstrap') {
        const created = await sheetsRequest(cfg, 'schema');
        return ok(res, { ok: true, created: created.created || [] });
      }
      if (action === 'sync') {
        const summary = await syncAllToSheets();
        const state = await setSheetsState({ lastSync: { at: new Date().toISOString(), summary } });
        return ok(res, { ok: true, summary, state });
      }
      if (action === 'pull') {
        const summary = await pullFromSheets();
        const state = await setSheetsState({ lastPull: { at: new Date().toISOString(), summary } });
        return ok(res, { ok: true, summary, state });
      }
      return fail(res, 'Bilinmeyen aksiyon.', 400);
    }

    return fail(res, 'Method not allowed', 405);
  } catch (err) {
    console.error('[sheets] error:', err);
    return fail(res, err.message || 'Sunucu hatası');
  }
}

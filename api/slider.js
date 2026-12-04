import { cors, ok, fail } from './_lib/http.js';
import { requireAdmin } from './_lib/guard.js';
import { listRows, upsertRow, deleteRow } from './_lib/store.js';

const FIELDS = ['id', 'baslik', 'spot', 'url', 'button_text', 'gorsel', 'area', 'sira', 'durum'];

export default async function handler(req, res) {
  cors(res);
  if (req.method === 'OPTIONS') return res.status(204).end();

  try {
    if (req.method === 'GET') {
      const { rows } = await listRows('slider', { order: 'sira', asc: true });
      const showAll = req.query.all === '1';
      const filtered = showAll ? rows : rows.filter((r) => Number(r.durum) === 1);
      return ok(res, { rows: filtered });
    }

    const admin = await requireAdmin(req);
    if (!admin) return fail(res, 'Yetkisiz işlem.', 401);

    if (req.method === 'POST') return ok(res, await upsertRow('slider', pick(req.body)), 201);
    if (req.method === 'PUT') return ok(res, await upsertRow('slider', pick(req.body)));
    if (req.method === 'DELETE') {
      const { id } = req.body || {};
      if (!id) return fail(res, 'id zorunludur.', 400);
      return ok(res, await deleteRow('slider', id));
    }
    return fail(res, 'Method not allowed', 405);
  } catch (err) {
    console.error('[slider] error:', err);
    return fail(res, err.message || 'Sunucu hatası');
  }
}

function pick(body = {}) {
  const row = {};
  for (const f of FIELDS) if (body[f] !== undefined) row[f] = body[f];
  if (row.durum !== undefined) row.durum = Number(row.durum) ? 1 : 0;
  if (row.sira !== undefined && row.sira !== null) row.sira = Number(row.sira) || 0;
  return row;
}

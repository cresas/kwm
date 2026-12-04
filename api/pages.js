import { cors, ok, fail } from './_lib/http.js';
import { requireAdmin } from './_lib/guard.js';
import { listRows, upsertRow, deleteRow } from './_lib/store.js';

const FIELDS = ['id', 'slug', 'baslik', 'spot', 'icerik', 'meta_desc', 'tags', 'sira', 'durum'];

export default async function handler(req, res) {
  cors(res);
  if (req.method === 'OPTIONS') return res.status(204).end();

  try {
    if (req.method === 'GET') {
      const { rows } = await listRows('pages', { order: 'sira', asc: true });
      const showAll = req.query.all === '1' || !!req.query.slug;
      let filtered = showAll ? rows : rows.filter((r) => Number(r.durum) === 1);
      if (req.query.slug) filtered = filtered.filter((r) => r.slug === req.query.slug);
      return ok(res, { rows: filtered });
    }

    const admin = await requireAdmin(req);
    if (!admin) return fail(res, 'Yetkisiz işlem.', 401);

    if (req.method === 'POST') return ok(res, await upsertRow('pages', pick(req.body)), 201);
    if (req.method === 'PUT') return ok(res, await upsertRow('pages', pick(req.body)));
    if (req.method === 'DELETE') {
      const { id } = req.body || {};
      if (!id) return fail(res, 'id zorunludur.', 400);
      return ok(res, await deleteRow('pages', id));
    }
    return fail(res, 'Method not allowed', 405);
  } catch (err) {
    console.error('[pages] error:', err);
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

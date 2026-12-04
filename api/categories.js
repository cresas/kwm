import supabase from './db-client.js';
import { cors, ok, fail } from './_lib/http.js';
import { requireAdmin } from './_lib/guard.js';
import { listRows, upsertRow, deleteRow } from './_lib/store.js';

const FIELDS = ['id', 'slug', 'title', 'icon', 'color', 'description', 'sira', 'durum'];

export default async function handler(req, res) {
  cors(res);
  if (req.method === 'OPTIONS') return res.status(204).end();

  try {
    if (req.method === 'GET') {
      const { rows } = await listRows('categories', { order: 'sira', asc: true });
      const counts = await supabase.from('projects').select('category_id, durum');
      const countMap = {};
      for (const p of counts.data || []) {
        if (Number(p.durum) !== 1) continue;
        countMap[p.category_id] = (countMap[p.category_id] || 0) + 1;
      }
      return ok(res, {
        rows: rows.map((r) => ({ ...r, projectCount: countMap[r.id] || 0 })),
      });
    }

    const admin = await requireAdmin(req);
    if (!admin) return fail(res, 'Yetkisiz işlem.', 401);

    if (req.method === 'POST') {
      const row = pick(req.body);
      if (!row.title) return fail(res, 'Kategori başlığı zorunludur.', 400);
      if (!row.slug) row.slug = slugify(row.title);
      const saved = await upsertRow('categories', row);
      return ok(res, saved, 201);
    }

    if (req.method === 'PUT') {
      const row = pick(req.body);
      if (!row.id) return fail(res, 'id zorunludur.', 400);
      const saved = await upsertRow('categories', row);
      return ok(res, saved);
    }

    if (req.method === 'DELETE') {
      const { id } = req.body || {};
      if (!id) return fail(res, 'id zorunludur.', 400);
      const used = await supabase.from('projects').select('id').eq('category_id', id).limit(1);
      if (used.data && used.data.length) {
        return fail(res, 'Bu kategoride projeler var; önce onları taşıyın.', 400);
      }
      return ok(res, await deleteRow('categories', id));
    }

    return fail(res, 'Method not allowed', 405);
  } catch (err) {
    console.error('[categories] error:', err);
    return fail(res, err.message || 'Sunucu hatası');
  }
}

function pick(body = {}) {
  const row = {};
  for (const f of FIELDS) if (body[f] !== undefined) row[f] = body[f];
  if (row.durum !== undefined) row.durum = Number(row.durum) ? 1 : 0;
  return row;
}

function slugify(text) {
  const map = { ç: 'c', ğ: 'g', ı: 'i', ö: 'o', ş: 's', ü: 'u', İ: 'i' };
  return String(text)
    .toLowerCase()
    .replace(/[çğıöşüİ]/g, (m) => map[m] || m)
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .slice(0, 60);
}

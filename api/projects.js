import { cors, ok, fail } from './_lib/http.js';
import { requireAdmin } from './_lib/guard.js';
import { upsertRow, deleteRow } from './_lib/store.js';
import supabase from './db-client.js';

const FIELDS = [
  'id', 'slug', 'title', 'spot', 'icerik', 'url', 'embed_url', 'thumb', 'icon', 'tag',
  'category_id', 'ders', 'sinif_duzeyleri', 'beceriler', 'tags', 'meta_desc',
  'sira', 'durum', 'featured',
];

export default async function handler(req, res) {
  cors(res);
  if (req.method === 'OPTIONS') return res.status(204).end();

  try {
    if (req.method === 'GET') return await list(req, res);

    const admin = await requireAdmin(req);
    if (!admin) return fail(res, 'Yetkisiz işlem.', 401);

    if (req.method === 'POST') return await create(req, res);
    if (req.method === 'PUT') return await update(req, res);
    if (req.method === 'DELETE') {
      const { id } = req.body || {};
      if (!id) return fail(res, 'id zorunludur.', 400);
      return ok(res, await deleteRow('projects', id));
    }
    return fail(res, 'Method not allowed', 405);
  } catch (err) {
    console.error('[projects] error:', err);
    return fail(res, err.message || 'Sunucu hatası');
  }
}

async function list(req, res) {
  const {
    category, search, page = '1', limit = '9', all, featured, id, slug,
  } = req.query;

  const admin = await requireAdmin(req);
  const showAll = all === '1' && !!admin;
  const pageNum = Math.max(1, parseInt(page, 10) || 1);
  const perPage = Math.min(50, Math.max(1, parseInt(limit, 10) || 9));

  if (id) {
    const { data, error } = await supabase
      .from('projects')
      .select('*, categories(id, slug, title, icon, color)')
      .eq('id', id)
      .maybeSingle();
    if (error) throw new Error(error.message);
    return ok(res, { row: data || null });
  }

  let categoryId = null;
  if (category && category !== 'all') {
    const { data: cat } = await supabase
      .from('categories')
      .select('id')
      .eq('slug', category)
      .maybeSingle();
    categoryId = cat ? cat.id : -1;
  }

  let q = supabase
    .from('projects')
    .select('*, categories(id, slug, title, icon, color)', { count: 'exact' });

  if (!showAll) q = q.eq('durum', 1);
  if (categoryId !== null) q = q.eq('category_id', categoryId);
  if (featured === '1') q = q.eq('featured', 1);
  if (slug) q = q.eq('slug', slug);
  if (search) {
    const s = String(search).replace(/[,()]/g, ' ').trim();
    if (s) {
      q = q.or(
        `title.ilike.%${s}%,spot.ilike.%${s}%,ders.ilike.%${s}%,tags.ilike.%${s}%,sinif_duzeyleri.ilike.%${s}%`,
      );
    }
  }

  q = q.order('sira', { ascending: true, nullsFirst: false }).order('id', { ascending: false });

  if (!showAll) {
    const from = (pageNum - 1) * perPage;
    q = q.range(from, from + perPage - 1);
  }

  const { data, error, count } = await q;
  if (error) throw new Error(error.message);

  return ok(res, {
    rows: data || [],
    total: count || (data || []).length,
    page: pageNum,
    perPage,
    pages: showAll ? 1 : Math.ceil((count || 0) / perPage),
  });
}

async function create(req, res) {
  const row = pick(req.body);
  if (!row.title) return fail(res, 'Proje başlığı zorunludur.', 400);
  if (!row.url) return fail(res, 'Proje bağlantısı (URL) zorunludur.', 400);
  if (!row.slug) row.slug = slugify(row.title);
  const exists = await supabase.from('projects').select('id').eq('slug', row.slug).maybeSingle();
  if (exists.data) row.slug = `${row.slug}-${Date.now().toString(36).slice(-4)}`;
  const saved = await upsertRow('projects', row);
  return ok(res, saved, 201);
}

async function update(req, res) {
  const row = pick(req.body);
  if (!row.id) return fail(res, 'id zorunludur.', 400);
  const saved = await upsertRow('projects', row);
  return ok(res, saved);
}

function pick(body = {}) {
  const row = {};
  for (const f of FIELDS) if (body[f] !== undefined) row[f] = body[f];
  if (row.durum !== undefined) row.durum = Number(row.durum) ? 1 : 0;
  if (row.featured !== undefined) row.featured = Number(row.featured) ? 1 : 0;
  if (row.category_id !== undefined && row.category_id !== null) {
    row.category_id = Number(row.category_id) || null;
  }
  if (row.sira !== undefined && row.sira !== null) row.sira = Number(row.sira) || 0;
  return row;
}

function slugify(text) {
  const map = { ç: 'c', ğ: 'g', ı: 'i', ö: 'o', ş: 's', ü: 'u', İ: 'i' };
  return String(text)
    .toLowerCase()
    .replace(/[çğıöşüİ]/g, (m) => map[m] || m)
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .slice(0, 70);
}

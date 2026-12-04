import { cors, ok, fail } from './_lib/http.js';
import { requireAdmin } from './_lib/guard.js';
import { listRows, upsertRow, deleteRow } from './_lib/store.js';

const FIELDS = ['id', 'ad_soyad', 'eposta', 'telefon', 'kurum', 'konu', 'sinif_duzeyi', 'icerik', 'durum'];

function validEmail(v) {
  return /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(String(v || '').trim());
}

export default async function handler(req, res) {
  cors(res);
  if (req.method === 'OPTIONS') return res.status(204).end();

  try {
    if (req.method === 'POST') {
      const { ad_soyad, eposta, telefon, kurum, konu, sinif_duzeyi, icerik } = req.body || {};
      if (!ad_soyad || !String(ad_soyad).trim()) return fail(res, 'Ad soyad zorunludur.', 400);
      if (!validEmail(eposta)) return fail(res, 'Geçerli bir kurumsal e-posta girin.', 400);
      if (!kurum || !String(kurum).trim()) return fail(res, 'Yayınevi/kurum adı zorunludur.', 400);
      const row = await upsertRow('proposals', {
        ad_soyad: String(ad_soyad).trim().slice(0, 160),
        eposta: String(eposta).trim().slice(0, 160),
        telefon: telefon ? String(telefon).trim().slice(0, 40) : null,
        kurum: String(kurum).trim().slice(0, 200),
        konu: konu ? String(konu).trim().slice(0, 200) : null,
        sinif_duzeyi: sinif_duzeyi ? String(sinif_duzeyi).trim().slice(0, 120) : null,
        icerik: icerik ? String(icerik).trim().slice(0, 4000) : null,
        durum: 0,
      });
      return ok(res, { ok: true, id: row.id }, 201);
    }

    const admin = await requireAdmin(req);
    if (!admin) return fail(res, 'Yetkisiz işlem.', 401);

    if (req.method === 'GET') {
      const { rows } = await listRows('proposals', { order: 'id', asc: false });
      const status = req.query.durum;
      const filtered = status !== undefined ? rows.filter((r) => Number(r.durum) === Number(status)) : rows;
      return ok(res, { rows: filtered });
    }
    if (req.method === 'PUT') return ok(res, await upsertRow('proposals', pick(req.body)));
    if (req.method === 'DELETE') {
      const { id } = req.body || {};
      if (!id) return fail(res, 'id zorunludur.', 400);
      return ok(res, await deleteRow('proposals', id));
    }
    return fail(res, 'Method not allowed', 405);
  } catch (err) {
    console.error('[proposals] error:', err);
    return fail(res, err.message || 'Sunucu hatası');
  }
}

function pick(body = {}) {
  const row = {};
  for (const f of FIELDS) if (body[f] !== undefined) row[f] = body[f];
  if (row.durum !== undefined) row.durum = Number(row.durum);
  return row;
}

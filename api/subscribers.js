import supabase from './db-client.js';
import { cors, ok, fail } from './_lib/http.js';
import { requireAdmin } from './_lib/guard.js';
import { listRows, deleteRow } from './_lib/store.js';

function validEmail(v) {
  return /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(String(v || '').trim());
}

export default async function handler(req, res) {
  cors(res);
  if (req.method === 'OPTIONS') return res.status(204).end();

  try {
    if (req.method === 'POST') {
      const { eposta } = req.body || {};
      if (!validEmail(eposta)) return fail(res, 'Geçerli bir e-posta girin.', 400);
      const email = String(eposta).trim().toLowerCase();
      const { data: existing } = await supabase
        .from('subscribers')
        .select('id')
        .eq('eposta', email)
        .maybeSingle();
      if (existing) return ok(res, { ok: true, duplicate: true });
      const { data, error } = await supabase
        .from('subscribers')
        .insert({ eposta: email })
        .select('*')
        .single();
      if (error) throw new Error(error.message);
      const { upsertRow } = await import('./_lib/store.js');
      await upsertRow('subscribers', data);
      return ok(res, { ok: true, duplicate: false }, 201);
    }

    const admin = await requireAdmin(req);
    if (!admin) return fail(res, 'Yetkisiz işlem.', 401);

    if (req.method === 'GET') {
      const { rows } = await listRows('subscribers', { order: 'id', asc: false });
      return ok(res, { rows });
    }
    if (req.method === 'DELETE') {
      const { id } = req.body || {};
      if (!id) return fail(res, 'id zorunludur.', 400);
      return ok(res, await deleteRow('subscribers', id));
    }
    return fail(res, 'Method not allowed', 405);
  } catch (err) {
    console.error('[subscribers] error:', err);
    return fail(res, err.message || 'Sunucu hatası');
  }
}

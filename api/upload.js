import supabase from './db-client.js';
import { cors, ok, fail } from './_lib/http.js';
import { requireAdmin } from './_lib/guard.js';

const BUCKET = 'media';
const MAX_BYTES = 8 * 1024 * 1024; // 8 MB
const ALLOWED = ['image/png', 'image/jpeg', 'image/webp', 'image/svg+xml', 'image/gif'];

export default async function handler(req, res) {
  cors(res);
  if (req.method === 'OPTIONS') return res.status(204).end();

  try {
    const admin = await requireAdmin(req);
    if (!admin) return fail(res, 'Yetkisiz işlem.', 401);

    if (req.method !== 'POST') return fail(res, 'Method not allowed', 405);

    const { fileName, fileBase64, contentType, folder } = req.body || {};
    if (!fileName || !fileBase64) return fail(res, 'Dosya adı ve içerik zorunludur.', 400);
    if (!ALLOWED.includes(contentType)) {
      return fail(res, 'Yalnızca PNG, JPEG, WEBP, SVG ve GIF yüklenebilir.', 400);
    }

    const buffer = Buffer.from(String(fileBase64).replace(/^data:[^;]+;base64,/, ''), 'base64');
    if (buffer.length > MAX_BYTES) return fail(res, 'Dosya 8 MB sınırını aşıyor.', 400);

    const safeName = String(fileName)
      .toLowerCase()
      .replace(/[^a-z0-9._-]+/g, '-')
      .slice(-80);
    const path = `${folder || 'genel'}/${Date.now().toString(36)}-${safeName}`;

    const { error } = await supabase.storage
      .from(BUCKET)
      .upload(path, buffer, { contentType, upsert: true });
    if (error) throw new Error(error.message);

    const { data } = supabase.storage.from(BUCKET).getPublicUrl(path);
    return ok(res, { ok: true, url: data.publicUrl, path }, 201);
  } catch (err) {
    console.error('[upload] error:', err);
    return fail(res, err.message || 'Sunucu hatası');
  }
}

import crypto from 'node:crypto';
import supabase from './db-client.js';
import { cors, ok, fail } from './_lib/http.js';
import { requireAdmin } from './_lib/guard.js';

const SESSION_TTL = 1000 * 60 * 60 * 12; // 12 saat
const DEFAULT_USER = 'admin';
const DEFAULT_PASS = 'edijtalim2026'; // ilk kurulum için; ilk girişte değiştirilmeye zorlanır
const failedAttempts = new Map(); // ip -> { count, firstAt }

function makeSalt() {
  return crypto.randomBytes(16).toString('hex');
}

function hashPassword(password, salt) {
  return crypto.scryptSync(String(password), String(salt), 64).toString('hex');
}

function verifyPassword(password, salt, hash) {
  try {
    const candidate = crypto.scryptSync(String(password), String(salt), 64);
    const stored = Buffer.from(String(hash), 'hex');
    if (stored.length !== candidate.length) return false;
    return crypto.timingSafeEqual(candidate, stored);
  } catch {
    return false;
  }
}

function clientIp(req) {
  const fwd = req.headers['x-forwarded-for'];
  return (Array.isArray(fwd) ? fwd[0] : fwd) || req.socket?.remoteAddress || 'unknown';
}

function tooManyAttempts(req) {
  const entry = failedAttempts.get(clientIp(req));
  if (!entry) return false;
  if (Date.now() - entry.firstAt > 10 * 60 * 1000) {
    failedAttempts.delete(clientIp(req));
    return false;
  }
  return entry.count >= 8;
}

function recordFailure(req) {
  const ip = clientIp(req);
  const entry = failedAttempts.get(ip) || { count: 0, firstAt: Date.now() };
  entry.count += 1;
  failedAttempts.set(ip, entry);
}

/** Hiç yönetici yoksa belgelenmiş başlangıç kimlik bilgileriyle bir tane oluştur. */
async function ensureDefaultAdmin() {
  const { data } = await supabase.from('admin_users').select('id').limit(1);
  if (data && data.length) return;
  const salt = makeSalt();
  await supabase.from('admin_users').insert({
    username: DEFAULT_USER,
    isim: 'Site Yöneticisi',
    salt,
    password_hash: hashPassword(DEFAULT_PASS, salt),
    must_change: 1,
  });
}

async function createSession(adminId) {
  const token = crypto.randomBytes(32).toString('hex');
  const expiresAt = new Date(Date.now() + SESSION_TTL).toISOString();
  const { error } = await supabase
    .from('sessions')
    .insert({ token, admin_id: adminId, expires_at: expiresAt });
  if (error) throw new Error(error.message);
  return { token, expiresAt };
}

export default async function handler(req, res) {
  cors(res);
  if (req.method === 'OPTIONS') return res.status(204).end();

  try {
    if (req.method === 'POST') return await login(req, res);
    if (req.method === 'GET') return await me(req, res);
    if (req.method === 'PUT') return await changePassword(req, res);
    if (req.method === 'DELETE') return await logout(req, res);
    return fail(res, 'Method not allowed', 405);
  } catch (err) {
    console.error('[auth] error:', err);
    return fail(res, err.message || 'Sunucu hatası');
  }
}

async function login(req, res) {
  const { username, password } = req.body || {};
  if (!username || !password) return fail(res, 'Kullanıcı adı ve şifre zorunludur.', 400);
  if (tooManyAttempts(req)) {
    return fail(res, 'Çok fazla başarısız deneme. 10 dakika sonra tekrar deneyin.', 429);
  }

  await ensureDefaultAdmin();

  const { data: admin } = await supabase
    .from('admin_users')
    .select('*')
    .eq('username', String(username).trim().toLowerCase())
    .maybeSingle();

  if (!admin || !verifyPassword(password, admin.salt, admin.password_hash)) {
    recordFailure(req);
    return fail(res, 'Kullanıcı adı veya şifre hatalı.', 401);
  }

  failedAttempts.delete(clientIp(req));
  const session = await createSession(admin.id);
  return ok(res, {
    token: session.token,
    expiresAt: session.expiresAt,
    user: {
      id: admin.id,
      username: admin.username,
      isim: admin.isim,
      mustChangePassword: Number(admin.must_change) === 1,
    },
  });
}

async function me(req, res) {
  const admin = await requireAdmin(req);
  if (!admin) return fail(res, 'Yetkisiz oturum.', 401);
  return ok(res, {
    user: {
      id: admin.id,
      username: admin.username,
      isim: admin.isim,
      mustChangePassword: Number(admin.must_change) === 1,
    },
  });
}

async function changePassword(req, res) {
  const admin = await requireAdmin(req);
  if (!admin) return fail(res, 'Yetkisiz oturum.', 401);

  const { currentPassword, newPassword } = req.body || {};
  if (!currentPassword || !newPassword) {
    return fail(res, 'Mevcut şifre ve yeni şifre zorunludur.', 400);
  }
  if (String(newPassword).length < 8) {
    return fail(res, 'Yeni şifre en az 8 karakter olmalıdır.', 400);
  }

  const { data: full } = await supabase
    .from('admin_users')
    .select('*')
    .eq('id', admin.id)
    .maybeSingle();
  if (!full) return fail(res, 'Yönetici bulunamadı.', 404);
  if (!verifyPassword(currentPassword, full.salt, full.password_hash)) {
    return fail(res, 'Mevcut şifre hatalı.', 400);
  }
  if (verifyPassword(newPassword, full.salt, full.password_hash)) {
    return fail(res, 'Yeni şifre mevcut şifreyle aynı olamaz.', 400);
  }

  const salt = makeSalt();
  const { error } = await supabase
    .from('admin_users')
    .update({
      salt,
      password_hash: hashPassword(newPassword, salt),
      must_change: 0,
      updated_at: new Date().toISOString(),
    })
    .eq('id', admin.id);
  if (error) return fail(res, error.message, 500);

  await supabase.from('sessions').delete().eq('admin_id', admin.id);
  const session = await createSession(admin.id);
  return ok(res, { token: session.token, changed: true });
}

async function logout(req, res) {
  const token = (req.headers.authorization || '').replace(/^Bearer\s+/i, '').trim();
  if (token) await supabase.from('sessions').delete().eq('token', token);
  return ok(res, { ok: true });
}

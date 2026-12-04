import supabase from '../db-client.js';

/** Resolve the admin user from the Authorization header, or return null. */
export async function requireAdmin(req) {
  const header = req.headers.authorization || '';
  const token = header.replace(/^Bearer\s+/i, '').trim();
  if (!token) return null;

  const { data: session } = await supabase
    .from('sessions')
    .select('token, admin_id, expires_at')
    .eq('token', token)
    .maybeSingle();
  if (!session) return null;

  if (session.expires_at && new Date(session.expires_at).getTime() < Date.now()) {
    await supabase.from('sessions').delete().eq('token', token);
    return null;
  }

  const { data: admin } = await supabase
    .from('admin_users')
    .select('id, username, isim, must_change, updated_at')
    .eq('id', session.admin_id)
    .maybeSingle();
  return admin || null;
}

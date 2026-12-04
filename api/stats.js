import supabase from './db-client.js';
import { cors, ok, fail } from './_lib/http.js';
import { requireAdmin } from './_lib/guard.js';

async function count(table, eq) {
  let q = supabase.from(table).select('id', { count: 'exact', head: true });
  if (eq) for (const [k, v] of Object.entries(eq)) q = q.eq(k, v);
  const { count, error } = await q;
  if (error) throw new Error(error.message);
  return count || 0;
}

export default async function handler(req, res) {
  cors(res);
  if (req.method === 'OPTIONS') return res.status(204).end();

  try {
    const admin = await requireAdmin(req);
    if (!admin) return fail(res, 'Yetkisiz işlem.', 401);

    const [projects, published, categories, slider, pages, messages, unread, proposals, newProposals, subscribers] =
      await Promise.all([
        count('projects'),
        count('projects', { durum: 1 }),
        count('categories'),
        count('slider'),
        count('pages'),
        count('messages'),
        count('messages', { durum: 0 }),
        count('proposals'),
        count('proposals', { durum: 0 }),
        count('subscribers'),
      ]);

    const { data: recentMessages } = await supabase
      .from('messages')
      .select('*')
      .order('id', { ascending: false })
      .limit(5);
    const { data: recentProposals } = await supabase
      .from('proposals')
      .select('*')
      .order('id', { ascending: false })
      .limit(5);
    const { data: topProjects } = await supabase
      .from('projects')
      .select('id, title, slug, views, ders, durum')
      .order('id', { ascending: false })
      .limit(5);

    return ok(res, {
      counts: {
        projects,
        published,
        categories,
        slider,
        pages,
        messages,
        unread,
        proposals,
        newProposals,
        subscribers,
      },
      recentMessages: recentMessages || [],
      recentProposals: recentProposals || [],
      topProjects: topProjects || [],
      admin: { username: admin.username, isim: admin.isim },
    });
  } catch (err) {
    console.error('[stats] error:', err);
    return fail(res, err.message || 'Sunucu hatası');
  }
}

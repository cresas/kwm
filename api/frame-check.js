import { cors, ok, fail } from './_lib/http.js';

const cache = new Map(); // url -> {at, result}
const TTL = 10 * 60 * 1000;

export default async function handler(req, res) {
  cors(res);
  if (req.method === 'OPTIONS') return res.status(204).end();

  try {
    const { url } = req.query;
    if (!url) return fail(res, 'url parametresi zorunludur.', 400);
    if (!/^https?:\/\//i.test(String(url))) return fail(res, 'Geçerli bir http(s) URL girin.', 400);

    const cached = cache.get(url);
    if (cached && Date.now() - cached.at < TTL) return ok(res, cached.result);

    const ctrl = new AbortController();
    const timer = setTimeout(() => ctrl.abort(), 9000);
    let result;
    try {
      const upstream = await fetch(url, {
        method: 'GET',
        redirect: 'follow',
        signal: ctrl.signal,
        headers: {
          'User-Agent':
            'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124 Safari/537.36',
        },
      });
      const xfo = (upstream.headers.get('x-frame-options') || '').toLowerCase();
      const csp = upstream.headers.get('content-security-policy') || '';
      const ancestors = /frame-ancestors\s+([^;]+)/i.exec(csp);

      let embeddable = true;
      let reason = 'Gömme engelleme başlığı bulunmadı — iframe içinde açılabilir.';

      if (ancestors) {
        const v = ancestors[1].trim().toLowerCase();
        if (v === "'none'") {
          embeddable = false;
          reason = 'CSP frame-ancestors "none" — site iframe içinde gösterilmeyi engelliyor.';
        } else if (!v.includes('*') && !v.includes('http')) {
          embeddable = false;
          reason = `CSP frame-ancestors kısıtlı (${v}) — bu site listede yok.`;
        }
      }
      if (embeddable && xfo) {
        if (xfo.includes('deny')) {
          embeddable = false;
          reason = 'X-Frame-Options: DENY — site iframe içinde gösterilmeyi engelliyor.';
        } else if (xfo.includes('sameorigin')) {
          embeddable = false;
          reason = 'X-Frame-Options: SAMEORIGIN — yalnızca kendi alan adında gömülebilir.';
        }
      }

      result = {
        url,
        embeddable,
        reason,
        status: upstream.status,
        contentType: upstream.headers.get('content-type') || null,
        checkedAt: new Date().toISOString(),
      };
    } catch (err) {
      result = {
        url,
        embeddable: null,
        reason:
          err && err.name === 'Abort'
            ? 'Site 9 saniye içinde yanıt vermedi — gömme kontrolü yapılamadı.'
            : 'Siteye ulaşılamadı; gömme kontrolü yapılamadı. Doğrudan bağlantıyı deneyin.',
        status: null,
        checkedAt: new Date().toISOString(),
      };
    } finally {
      clearTimeout(timer);
    }

    cache.set(url, { at: Date.now(), result });
    return ok(res, result);
  } catch (err) {
    console.error('[frame-check] error:', err);
    return fail(res, err.message || 'Sunucu hatası');
  }
}

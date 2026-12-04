import { useState } from 'react';
import { Atom, ShieldCheck, Mail, Loader2 } from 'lucide-react';
import { useSite } from '../../context/SiteContext';

export function Footer() {
  const { t, settings, integrations } = useSite();
  const footer = settings.footer || {};
  const site = settings.site || {};
  const [email, setEmail] = useState('');
  const [state, setState] = useState<'idle' | 'sending' | 'ok' | 'error'>('idle');
  const [message, setMessage] = useState('');

  const links: any[] = Array.isArray(footer.links) && footer.links.length
    ? footer.links
    : [
        { label: 'Hakkımızda', href: '#hakkimizda' },
        { label: 'Üretim Alanları', href: '#uretim-alanlari' },
        { label: 'Simülasyon Kütüphanesi', href: '#kutuphane' },
        { label: 'İletişim', href: '#iletisim' },
      ];

  const socials: any[] = Array.isArray(footer.socials) ? footer.socials : [];

  const subscribe = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!/^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(email)) {
      setState('error');
      setMessage('Geçerli bir e-posta girin.');
      return;
    }
    setState('sending');
    try {
      const res = await fetch('/api/subscribers', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ eposta: email }),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || 'Kayıt başarısız');
      setState('ok');
      setMessage(t('newsletterOk'));
      setEmail('');
    } catch (err: any) {
      setState('error');
      setMessage(err.message || 'Kayıt başarısız');
    }
  };

  return (
    <footer className="bg-slate-950 text-slate-400 py-12 border-t border-slate-800">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="grid md:grid-cols-3 gap-10 mb-10">
          <div>
            <div className="flex items-center gap-3 mb-4">
              <div className="w-9 h-9 rounded-lg flex items-center justify-center text-white" style={{ background: 'linear-gradient(135deg, var(--accent), var(--accent-2))' }}>
                <Atom className="w-5 h-5" />
              </div>
              <div>
                <span className="font-display font-bold text-lg text-white">{site.siteTitle || 'E-dijitalim'}</span>
                <span className="text-xs text-slate-400 block">{footer.tagline || "2019'dan Beri Etkileşimli Eğitim Teknolojileri"}</span>
              </div>
            </div>
            <p className="text-sm leading-relaxed max-w-sm">
              {footer.about ||
                'Türkiye Yüzyılı Maarif Modeli ile uyumlu etkileşimli simülasyonlar, tarihi haritalar ve oyunlaştırılmış öğrenme içerikleri üreten EdTech stüdyosu.'}
            </p>
            {(site.adres || site.workhour) && (
              <div className="mt-3 text-xs text-slate-500">
                {site.adres && <div>{site.adres}</div>}
                {site.workhour && <div>{site.workhour}</div>}
              </div>
            )}
          </div>

          <div>
            <div className="font-display font-bold text-white text-sm mb-3">Hızlı Bağlantılar</div>
            <ul className="space-y-2 text-sm">
              {links.map((l, i) => (
                <li key={i}>
                  <a href={l.href} className="hover:text-white transition-colors">
                    {l.label}
                  </a>
                </li>
              ))}
            </ul>
            {socials.length > 0 && (
              <div className="flex flex-wrap gap-3 mt-4">
                {socials.map((s, i) => (
                  <a
                    key={i}
                    href={s.href}
                    target="_blank"
                    rel="noreferrer noopener"
                    className="px-3 py-1.5 rounded-lg bg-white/5 hover:bg-white/10 text-xs font-semibold text-slate-300"
                  >
                    {s.label}
                  </a>
                ))}
              </div>
            )}
          </div>

          <div>
            <div className="font-display font-bold text-white text-sm mb-3">{t('newsletterTitle')}</div>
            <p className="text-sm mb-3">{t('newsletterDesc')}</p>
            <form onSubmit={subscribe} className="flex gap-2">
              <div className="relative flex-1">
                <Mail className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-500" />
                <input
                  type="email"
                  value={email}
                  onChange={(e) => {
                    setEmail(e.target.value);
                    setState('idle');
                  }}
                  placeholder="eposta@kurum.com"
                  className="w-full pl-9 pr-3 py-2.5 rounded-xl bg-slate-900 border border-slate-800 text-slate-200 text-sm placeholder:text-slate-500 focus:outline-none focus:border-blue-500"
                />
              </div>
              <button
                type="submit"
                disabled={state === 'sending'}
                className="px-4 py-2.5 rounded-xl btn-primary text-sm font-semibold flex items-center gap-2 disabled:opacity-70"
              >
                {state === 'sending' ? <Loader2 className="w-4 h-4 animate-spin" /> : 'Katıl'}
              </button>
            </form>
            {message && (
              <div className={`text-xs mt-2 ${state === 'error' ? 'text-red-400' : 'text-emerald-400'}`}>{message}</div>
            )}
            <div className="mt-4 text-xs text-slate-500 flex items-center gap-2">
              <ShieldCheck className="w-3.5 h-3.5" />
              {integrations.sheets?.configured
                ? 'Veri katmanı: Google E-Tablolar (Apps Script) bağlı.'
                : 'Veri katmanı: yedek depo aktif — Google E-Tablolar bağlantısı yapılandırılmadı.'}
            </div>
          </div>
        </div>

        <div className="pt-6 border-t border-slate-800 flex flex-col sm:flex-row items-center justify-between gap-3 text-xs text-slate-500">
          <div>
            &copy; {new Date().getFullYear()} {footer.copyright || `${site.siteTitle || 'E-dijitalim'} Eğitim Teknolojileri. Tüm hakları saklıdır.`}
          </div>
          <a href="/admin" className="hover:text-slate-300 transition-colors">
            {t('adminPanel')}
          </a>
        </div>
      </div>
    </footer>
  );
}

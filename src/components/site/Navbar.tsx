import { useEffect, useState } from 'react';
import { Atom, Menu, Moon, Sun, Globe, X, ShieldCheck } from 'lucide-react';
import { useSite } from '../../context/SiteContext';

const SECTIONS = [
  { id: 'hakkimizda', key: 'navAbout' },
  { id: 'uretim-alanlari', key: 'navAreas' },
  { id: 'kutuphane', key: 'navLibrary' },
];

export function Navbar({ libraryCount }: { libraryCount: number }) {
  const { dark, setDark, lang, setLang, t, settings } = useSite();
  const [open, setOpen] = useState(false);
  const [scrolled, setScrolled] = useState(false);

  useEffect(() => {
    const onScroll = () => setScrolled(window.scrollY > 8);
    onScroll();
    window.addEventListener('scroll', onScroll, { passive: true });
    return () => window.removeEventListener('scroll', onScroll);
  }, []);

  const brand = settings.site?.siteTitle || 'E-dijitalim';
  const slogan = settings.site?.siteSlogan || 'EdTech & Simülasyon Stüdyosu';

  return (
    <header
      className={`fixed top-0 inset-x-0 z-40 glass-nav transition-all duration-300 ${
        scrolled ? 'shadow-lg shadow-slate-900/5' : ''
      }`}
    >
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex items-center justify-between h-20">
          <a href="#" className="flex items-center gap-2.5 sm:gap-3 group shrink-0">
            <div className="w-10 h-10 sm:w-11 sm:h-11 rounded-xl bg-gradient-to-br from-slate-900 via-[var(--accent)] to-[var(--accent-2)] flex items-center justify-center text-white shadow-lg shadow-blue-600/20 group-hover:scale-105 transition-transform">
              <Atom className="w-5 h-5 sm:w-6 sm:h-6" />
            </div>
            <div>
              <span className="font-display font-extrabold text-lg sm:text-xl tracking-tight block leading-none" style={{ color: 'var(--text-main)' }}>
                {brand}
                <span style={{ color: 'var(--accent)' }}>.</span>
              </span>
              <span className="text-[10px] sm:text-[11px] font-medium tracking-wider uppercase mt-0.5 block" style={{ color: 'var(--text-subtle)' }}>
                {slogan}
              </span>
            </div>
          </a>

          <nav className="hidden lg:flex items-center gap-2">
            {SECTIONS.map((s) => (
              <a
                key={s.id}
                href={`#${s.id}`}
                className="menu-box px-4 py-2 rounded-xl text-sm font-semibold flex items-center gap-2 whitespace-nowrap"
                style={{ color: 'var(--text-muted)' }}
              >
                {t(s.key)}
                {s.id === 'kutuphane' && libraryCount > 0 && (
                  <span className="px-2 py-0.5 text-[11px] font-bold text-white rounded-full" style={{ backgroundColor: 'var(--accent)' }}>
                    {libraryCount}
                  </span>
                )}
              </a>
            ))}
          </nav>

          <div className="flex items-center gap-1.5 sm:gap-2.5">
            <button
              type="button"
              aria-label="Dil değiştir"
              onClick={() => setLang(lang === 'tr' ? 'en' : 'tr')}
              className="menu-box px-2.5 sm:px-3 py-2 rounded-xl flex items-center gap-1.5 text-xs sm:text-sm font-bold cursor-pointer whitespace-nowrap"
              style={{ backgroundColor: 'var(--bg-surface)', borderColor: 'var(--border-color)', border: '1px solid var(--border-color)', color: 'var(--text-main)' }}
            >
              <Globe className="w-3.5 h-3.5 sm:w-4 sm:h-4" style={{ color: 'var(--accent)' }} />
              <span className={lang === 'tr' ? '' : 'opacity-45'} style={lang === 'tr' ? { color: 'var(--accent)' } : undefined}>TR</span>
              <span className="opacity-40">/</span>
              <span className={lang === 'en' ? '' : 'opacity-45'} style={lang === 'en' ? { color: 'var(--accent)' } : undefined}>EN</span>
            </button>

            <button
              type="button"
              aria-label="Tema değiştir"
              onClick={() => setDark(!dark)}
              className="menu-box px-2.5 sm:px-3.5 py-2 rounded-xl flex items-center gap-2 text-xs sm:text-sm font-semibold cursor-pointer whitespace-nowrap"
              style={{ backgroundColor: 'var(--bg-surface)', border: '1px solid var(--border-color)', color: 'var(--text-main)' }}
            >
              {dark ? <Sun className="w-4 h-4 text-amber-400" /> : <Moon className="w-4 h-4" style={{ color: 'var(--accent)' }} />}
              <span className="hidden md:inline">{dark ? t('themeLight') : t('themeDark')}</span>
            </button>

            <a
              href="/admin"
              className="hidden 2xl:inline-flex menu-box items-center gap-2 px-3 py-2 rounded-xl text-xs font-semibold whitespace-nowrap"
              style={{ backgroundColor: 'var(--bg-elevated)', color: 'var(--text-muted)' }}
              title={t('adminPanel')}
            >
              <ShieldCheck className="w-4 h-4" />
              {t('adminPanel')}
            </a>

            <a
              href="#iletisim"
              className="hidden xl:inline-flex items-center gap-2 px-5 py-2.5 rounded-xl btn-primary text-sm font-semibold shadow-md whitespace-nowrap"
            >
              {t('navCta')}
            </a>

            <button
              type="button"
              aria-label="Menü"
              onClick={() => setOpen((v) => !v)}
              className="lg:hidden p-2.5 rounded-xl cursor-pointer"
              style={{ backgroundColor: 'var(--bg-surface)', border: '1px solid var(--border-color)', color: 'var(--text-main)' }}
            >
              {open ? <X className="w-5 h-5" /> : <Menu className="w-5 h-5" />}
            </button>
          </div>
        </div>
      </div>

      {open && (
        <div
          className="lg:hidden px-4 pt-3 pb-6 space-y-2 shadow-2xl border-b"
          style={{ backgroundColor: 'var(--bg-surface)', borderColor: 'var(--border-color)' }}
        >
          {SECTIONS.map((s) => (
            <a
              key={s.id}
              href={`#${s.id}`}
              onClick={() => setOpen(false)}
              className="menu-box block px-4 py-3 rounded-xl text-base font-semibold"
              style={{ color: 'var(--text-main)' }}
            >
              {t(s.key)}
            </a>
          ))}
          <a href="/admin" className="menu-box block px-4 py-3 rounded-xl text-base font-semibold" style={{ color: 'var(--text-main)' }}>
            {t('adminPanel')}
          </a>
          <a
            href="#iletisim"
            onClick={() => setOpen(false)}
            className="flex items-center justify-center gap-2 w-full px-5 py-3.5 rounded-xl btn-primary font-semibold shadow-md"
          >
            {t('navCta')}
          </a>
        </div>
      )}
    </header>
  );
}

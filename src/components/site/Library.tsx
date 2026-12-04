import { useEffect, useMemo, useState } from 'react';
import { Search, PlayCircle, ChevronLeft, ChevronRight, BookOpen } from 'lucide-react';
import { useSite } from '../../context/SiteContext';
import { Reveal } from '../Reveal';
import { SiteIcon } from '../../lib/icons';
import { ProjectModal } from './ProjectModal';
import type { Category, Project } from '../../lib/types';

const PER_PAGE = 9;

export function Library({ fallbackNotice }: { fallbackNotice: string | null }) {
  const { t } = useSite();
  const [categories, setCategories] = useState<Category[]>([]);
  const [projects, setProjects] = useState<Project[]>([]);
  const [total, setTotal] = useState(0);
  const [pages, setPages] = useState(1);
  const [page, setPage] = useState(1);
  const [activeCat, setActiveCat] = useState<string>('all');
  const [searchInput, setSearchInput] = useState('');
  const [search, setSearch] = useState('');
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [selected, setSelected] = useState<Project | null>(null);

  useEffect(() => {
    fetch('/api/categories')
      .then((r) => r.json())
      .then((d) => setCategories(d.rows || []))
      .catch(() => setCategories([]));
  }, []);

  useEffect(() => {
    const id = setTimeout(() => {
      setSearch(searchInput.trim());
      setPage(1);
    }, 350);
    return () => clearTimeout(id);
  }, [searchInput]);

  const load = useMemo(
    () => async (cat: string, q: string, p: number) => {
      setLoading(true);
      setError(null);
      try {
        const params = new URLSearchParams({ page: String(p), limit: String(PER_PAGE) });
        if (cat && cat !== 'all') params.set('category', cat);
        if (q) params.set('search', q);
        const res = await fetch(`/api/projects?${params.toString()}`);
        const data = await res.json();
        if (!res.ok) throw new Error(data.error || 'Projeler yüklenemedi');
        setProjects(data.rows || []);
        setTotal(data.total || 0);
        setPages(Math.max(1, data.pages || 1));
      } catch (err: any) {
        setError(err.message || 'Projeler yüklenirken hata oluştu');
        setProjects([]);
      } finally {
        setLoading(false);
      }
    },
    [],
  );

  useEffect(() => {
    load(activeCat, search, page);
  }, [activeCat, search, page, load]);

  const from = total === 0 ? 0 : (page - 1) * PER_PAGE + 1;
  const to = Math.min(total, page * PER_PAGE);

  const pageNumbers = useMemo(() => {
    const list: (number | '...')[] = [];
    if (pages <= 7) {
      for (let i = 1; i <= pages; i++) list.push(i);
      return list;
    }
    list.push(1);
    if (page > 3) list.push('...');
    for (let i = Math.max(2, page - 1); i <= Math.min(pages - 1, page + 1); i++) list.push(i);
    if (page < pages - 2) list.push('...');
    list.push(pages);
    return list;
  }, [pages, page]);

  return (
    <section id="kutuphane" className="py-16 sm:py-20 lg:py-28" style={{ backgroundColor: 'var(--bg-surface)' }}>
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex flex-col lg:flex-row lg:items-end justify-between gap-6 mb-8">
          <div>
            <Reveal>
              <div className="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-lg badge-accent text-xs font-bold uppercase tracking-wider mb-3">
                <PlayCircle className="w-3.5 h-3.5" />
                {t('libBadge')}
              </div>
            </Reveal>
            <Reveal delay={0.05}>
              <h2 className="font-display font-extrabold text-2xl sm:text-4xl" style={{ color: 'var(--text-main)' }}>
                {t('libTitle')}
              </h2>
            </Reveal>
            <Reveal delay={0.1}>
              <p className="mt-2 max-w-2xl text-sm sm:text-base" style={{ color: 'var(--text-muted)' }}>
                Toplam <strong style={{ color: 'var(--text-main)' }}>{total} etkileşimli modül</strong> kategorilere ayrılmıştır.
                Bir projeyi <strong style={{ color: 'var(--text-main)' }}>“Simülasyonu Başlat”</strong> ile siteden ayrılmadan
                tam ekran modal içinde deneyimleyebilirsiniz.
              </p>
            </Reveal>
            {fallbackNotice && (
              <Reveal delay={0.15}>
                <div
                  className="mt-4 inline-flex items-start gap-2 rounded-xl border px-3.5 py-2.5 text-xs sm:text-sm max-w-2xl"
                  style={{ backgroundColor: 'rgba(245,158,11,0.08)', borderColor: 'rgba(245,158,11,0.35)', color: 'var(--text-muted)' }}
                >
                  <BookOpen className="w-4 h-4 mt-0.5 shrink-0" style={{ color: '#f59e0b' }} />
                  <span>{fallbackNotice}</span>
                </div>
              </Reveal>
            )}
          </div>

          <div className="w-full lg:w-80 relative">
            <Search className="absolute left-4 top-1/2 -translate-y-1/2 w-4 h-4" style={{ color: 'var(--text-subtle)' }} />
            <input
              type="text"
              value={searchInput}
              onChange={(e) => setSearchInput(e.target.value)}
              placeholder={t('searchPlaceholder')}
              className="input-base w-full pl-11 pr-4 py-3 rounded-xl text-sm"
            />
          </div>
        </div>

        {/* Kategori filtreleri */}
        <div className="flex flex-wrap items-center gap-2 sm:gap-2.5 mb-8">
          <button
            type="button"
            onClick={() => {
              setActiveCat('all');
              setPage(1);
            }}
            className={`filter-pill px-4 py-2.5 rounded-xl text-xs sm:text-sm font-semibold flex items-center gap-2 cursor-pointer ${
              activeCat === 'all' ? 'active' : ''
            }`}
          >
            {t('catAll')}
            <span className="count-badge px-2 py-0.5 text-xs rounded-full">
              {categories.reduce((a, c) => a + (c.projectCount || 0), 0)}
            </span>
          </button>
          {categories.map((c) => (
            <button
              key={c.id}
              type="button"
              onClick={() => {
                setActiveCat(c.slug);
                setPage(1);
              }}
              className={`filter-pill px-4 py-2.5 rounded-xl text-xs sm:text-sm font-semibold flex items-center gap-2 cursor-pointer ${
                activeCat === c.slug ? 'active' : ''
              }`}
            >
              <SiteIcon name={c.icon} className="w-4 h-4" />
              {c.title}
              <span className="count-badge px-2 py-0.5 text-xs rounded-full">{c.projectCount || 0}</span>
            </button>
          ))}
        </div>

        {/* Bilgi şeridi */}
        <div className="flex flex-wrap items-center justify-between gap-3 mb-6 text-xs sm:text-sm" style={{ color: 'var(--text-subtle)' }}>
          <div>
            Toplam <strong style={{ color: 'var(--text-main)' }}>{total}</strong> içerikten{' '}
            <strong style={{ color: 'var(--text-main)' }}>
              {from} - {to}
            </strong>{' '}
            arası gösteriliyor
          </div>
          <div className="font-semibold" style={{ color: 'var(--text-main)' }}>
            Sayfa {page} / {pages}
          </div>
        </div>

        {error && (
          <div className="rounded-xl border px-4 py-3 text-sm mb-6" style={{ backgroundColor: 'rgba(239,68,68,0.08)', borderColor: 'rgba(239,68,68,0.3)', color: '#dc2626' }}>
            {error}
          </div>
        )}

        {/* Izgara */}
        {loading ? (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5 sm:gap-6">
            {Array.from({ length: 6 }).map((_, i) => (
              <div
                key={i}
                className="rounded-2xl border overflow-hidden animate-pulse"
                style={{ backgroundColor: 'var(--bg-elevated)', borderColor: 'var(--border-color)', height: 320 }}
              />
            ))}
          </div>
        ) : projects.length === 0 ? (
          <div className="text-center py-16 rounded-3xl border" style={{ backgroundColor: 'var(--bg-main)', borderColor: 'var(--border-color)' }}>
            <div className="w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4" style={{ backgroundColor: 'var(--accent-soft)', color: 'var(--accent)' }}>
              <Search className="w-7 h-7" />
            </div>
            <h3 className="font-display font-bold text-lg" style={{ color: 'var(--text-main)' }}>
              {t('emptyTitle')}
            </h3>
            <p className="text-sm mt-1 mb-5" style={{ color: 'var(--text-muted)' }}>
              {t('emptyDesc')}
            </p>
            <button
              type="button"
              onClick={() => {
                setActiveCat('all');
                setSearchInput('');
                setPage(1);
              }}
              className="px-5 py-2.5 rounded-xl btn-primary text-sm font-semibold"
            >
              {t('emptyBtn')}
            </button>
          </div>
        ) : (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5 sm:gap-6">
            {projects.map((p, i) => (
              <Reveal key={p.id} delay={(i % 3) * 0.05}>
                <div className="project-card rounded-2xl overflow-hidden flex flex-col h-full group">
                  <div className="relative h-40 overflow-hidden">
                    {p.thumb ? (
                      <img src={p.thumb} alt={p.title} className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500" loading="lazy" />
                    ) : (
                      <div
                        className="w-full h-full flex items-center justify-center"
                        style={{ background: 'linear-gradient(135deg, var(--accent), var(--accent-2))' }}
                      >
                        <SiteIcon name={p.icon || p.categories?.icon} className="w-12 h-12 text-white/90" />
                      </div>
                    )}
                    <div className="absolute inset-0" style={{ background: 'linear-gradient(180deg, rgba(6,11,25,0.05), rgba(6,11,25,0.45))' }} />
                    {p.tag && (
                      <span className="absolute top-3 left-3 px-2.5 py-1 rounded-lg bg-white/95 text-[11px] font-bold" style={{ color: 'var(--text-main)' }}>
                        {p.tag}
                      </span>
                    )}
                    {Number(p.featured) === 1 && (
                      <span className="absolute top-3 right-3 px-2.5 py-1 rounded-lg text-[11px] font-bold text-white" style={{ background: 'linear-gradient(135deg, var(--accent), var(--accent-2))' }}>
                        Öne Çıkan
                      </span>
                    )}
                  </div>

                  <div className="p-5 flex flex-col flex-1">
                    <div className="flex items-center gap-2 mb-2 flex-wrap">
                      <span
                        className="inline-flex items-center gap-1.5 px-2 py-0.5 rounded-md text-[11px] font-semibold"
                        style={{ backgroundColor: 'var(--accent-soft)', color: 'var(--accent)' }}
                      >
                        <BookOpen className="w-3 h-3" />
                        {p.ders || p.categories?.title || 'Ders'}
                      </span>
                      {p.sinif_duzeyleri && (
                        <span className="text-[11px] font-medium" style={{ color: 'var(--text-subtle)' }}>
                          {p.sinif_duzeyleri}
                        </span>
                      )}
                    </div>
                    <h3 className="font-display font-bold text-base leading-snug mb-2" style={{ color: 'var(--text-main)' }}>
                      {p.title}
                    </h3>
                    <p className="text-xs sm:text-sm leading-relaxed flex-1 mb-4" style={{ color: 'var(--text-muted)' }}>
                      {p.spot || ''}
                    </p>
                    <button
                      type="button"
                      onClick={() => setSelected(p)}
                      className="w-full inline-flex items-center justify-center gap-2 px-4 py-2.5 rounded-xl btn-primary text-sm font-semibold"
                    >
                      <PlayCircle className="w-4 h-4" />
                      {t('startSimBtn')}
                    </button>
                  </div>
                </div>
              </Reveal>
            ))}
          </div>
        )}

        {/* Sayfalama */}
        {!loading && pages > 1 && (
          <div className="mt-12 pt-8 border-t flex flex-col sm:flex-row items-center justify-between gap-4" style={{ borderColor: 'var(--border-color)' }}>
            <p className="text-xs sm:text-sm text-center sm:text-left" style={{ color: 'var(--text-subtle)' }}>
              {t('paginationHint')}
            </p>
            <nav className="flex flex-wrap items-center justify-center gap-1.5" aria-label="Sayfalama">
              <button
                type="button"
                disabled={page === 1}
                onClick={() => setPage((p) => Math.max(1, p - 1))}
                className="p-2 rounded-lg btn-outline disabled:opacity-40 disabled:cursor-not-allowed"
              >
                <ChevronLeft className="w-4 h-4" />
              </button>
              {pageNumbers.map((n, i) =>
                n === '...' ? (
                  <span key={`gap-${i}`} className="px-2 text-sm" style={{ color: 'var(--text-subtle)' }}>
                    …
                  </span>
                ) : (
                  <button
                    key={n}
                    type="button"
                    onClick={() => setPage(n)}
                    className={`px-3.5 py-2 rounded-lg text-sm font-semibold cursor-pointer ${n === page ? 'btn-primary' : 'btn-outline'}`}
                  >
                    {n}
                  </button>
                ),
              )}
              <button
                type="button"
                disabled={page === pages}
                onClick={() => setPage((p) => Math.min(pages, p + 1))}
                className="p-2 rounded-lg btn-outline disabled:opacity-40 disabled:cursor-not-allowed"
              >
                <ChevronRight className="w-4 h-4" />
              </button>
            </nav>
          </div>
        )}
      </div>

      {selected && <ProjectModal project={selected} onClose={() => setSelected(null)} />}
    </section>
  );
}

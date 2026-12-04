import { useEffect, useState } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import { PlayCircle, Building2, Award, Handshake, ChevronLeft, ChevronRight } from 'lucide-react';
import { useSite } from '../../context/SiteContext';
import { Reveal } from '../Reveal';
import type { Slide } from '../../lib/types';

export function HeroSlider({ slides }: { slides: Slide[] }) {
  const { t, settings, dark } = useSite();
  const hero = settings.hero || {};
  const [index, setIndex] = useState(0);
  const hasSlides = slides.length > 0;

  useEffect(() => {
    if (!hasSlides) return;
    const id = setInterval(() => setIndex((i) => (i + 1) % slides.length), 7000);
    return () => clearInterval(id);
  }, [hasSlides, slides.length]);

  const badges = Array.isArray(hero.badges) && hero.badges.length ? hero.badges : [
    { text: t('badgeMaarif'), tone: 'primary' },
    { text: t('badge2019'), tone: 'outline' },
    { text: t('badgeOrgm'), tone: 'soft' },
  ];

  const stats = Array.isArray(hero.stats) && hero.stats.length ? hero.stats : [
    { value: "2019'dan", label: 'Beri Kesintisiz Ar-Ge & Üretim' },
    { value: 'ORGM', label: 'Ortak Yürütülen Başarılı Projeler' },
    { value: '%100', label: 'Maarif Modeli Beceri Odaklı Yapı' },
    { value: '48+', label: 'Yayında Olan İnteraktif Modül' },
  ];

  const slide = hasSlides ? slides[index % slides.length] : null;

  return (
    <section
      id="anasayfa"
      className="relative pt-28 pb-16 sm:pt-32 sm:pb-20 lg:pt-40 lg:pb-28 hero-surface tech-grid overflow-hidden border-b"
      style={{ borderColor: 'var(--border-color)' }}
    >
      {slide?.gorsel && (
        <div className="absolute inset-0">
          <img
            src={slide.gorsel}
            alt=""
            className="w-full h-full object-cover"
            style={{ opacity: dark ? 0.42 : 0.22, filter: 'saturate(1.15) contrast(1.05)' }}
          />
          <div
            className="absolute inset-0"
            style={{
              background: dark
                ? 'linear-gradient(180deg, rgba(6,11,25,0.45), rgba(6,11,25,0.25) 45%, var(--bg-main) 92%)'
                : 'linear-gradient(180deg, rgba(37,99,235,0.12), rgba(248,250,252,0.35) 45%, var(--bg-main) 88%)',
            }}
          />
        </div>
      )}

      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 relative z-10">
        <div className="max-w-4xl mx-auto text-center">
          <div className="inline-flex flex-wrap items-center justify-center gap-2 sm:gap-2.5 mb-7">
            {badges.map((b: any, i: number) => (
              <span
                key={i}
                className={`inline-flex items-center gap-2 px-3.5 py-1.5 rounded-full text-xs font-semibold shadow-sm border ${
                  b.tone === 'primary' ? 'text-white' : ''
                }`}
                style={
                  b.tone === 'primary'
                    ? { background: 'linear-gradient(135deg, var(--accent), var(--accent-2))', borderColor: 'transparent' }
                    : b.tone === 'soft'
                      ? { backgroundColor: 'var(--accent-soft)', borderColor: 'transparent', color: 'var(--accent)' }
                      : { backgroundColor: 'var(--bg-surface)', borderColor: 'var(--border-color)', color: 'var(--text-main)' }
                }
              >
                {b.tone === 'primary' && <span className="w-2 h-2 rounded-full bg-emerald-400 animate-pulse" />}
                {b.tone === 'outline' && <Award className="w-3.5 h-3.5" style={{ color: 'var(--accent)' }} />}
                {b.tone === 'soft' && <Handshake className="w-3.5 h-3.5" />}
                {b.text}
              </span>
            ))}
          </div>

          <AnimatePresence mode="wait">
            <motion.div
              key={slide ? slide.id : 'default'}
              initial={{ opacity: 0, y: 18 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: -12 }}
              transition={{ duration: 0.45 }}
            >
              <h1
                className="font-display font-extrabold text-3xl sm:text-5xl lg:text-6xl tracking-tight leading-[1.15] mb-6"
                style={{ color: 'var(--text-main)' }}
              >
                {slide ? (
                  slide.baslik
                ) : (
                  <>
                    {hero.titleTop || 'Geleceğin Eğitimini'}
                    <br className="hidden sm:block" />
                    <span className="gradient-text">{hero.titleHighlight || 'Etkileşimli Simülasyonlarla'}</span>{' '}
                    {hero.titleBottom || 'İnşa Ediyoruz'}
                  </>
                )}
              </h1>
              <p
                className="text-base sm:text-xl leading-relaxed max-w-3xl mx-auto mb-10"
                style={{ color: 'var(--text-muted)' }}
              >
                {slide ? slide.spot : hero.description}
              </p>
            </motion.div>
          </AnimatePresence>

          <div className="flex flex-col sm:flex-row items-center justify-center gap-4">
            <a
              href="#kutuphane"
              className="w-full sm:w-auto inline-flex items-center justify-center gap-2.5 px-8 py-4 rounded-2xl btn-primary font-semibold text-base shadow-xl"
            >
              <PlayCircle className="w-5 h-5" />
              {slide?.button_text || t('heroBtnExplore')}
            </a>
            <a
              href="#iletisim"
              className="collab-card w-full sm:w-auto inline-flex items-center justify-center gap-2.5 px-8 py-4 rounded-2xl font-semibold text-base"
              style={{ color: 'var(--text-main)' }}
            >
              <Building2 className="w-5 h-5" style={{ color: 'var(--accent)' }} />
              {t('heroBtnPartner')}
            </a>
          </div>

          {hasSlides && (
            <div className="mt-8 flex items-center justify-center gap-2">
              <button
                type="button"
                aria-label="Önceki"
                onClick={() => setIndex((i) => (i - 1 + slides.length) % slides.length)}
                className="p-2 rounded-lg btn-outline"
              >
                <ChevronLeft className="w-4 h-4" />
              </button>
              {slides.map((s, i) => (
                <button
                  key={s.id}
                  type="button"
                  aria-label={`Slayt ${i + 1}`}
                  onClick={() => setIndex(i)}
                  className="h-2 rounded-full transition-all"
                  style={
                    i === index
                      ? { width: 26, background: 'var(--accent)' }
                      : { width: 8, background: 'var(--border-color)' }
                  }
                />
              ))}
              <button
                type="button"
                aria-label="Sonraki"
                onClick={() => setIndex((i) => (i + 1) % slides.length)}
                className="p-2 rounded-lg btn-outline"
              >
                <ChevronRight className="w-4 h-4" />
              </button>
            </div>
          )}
        </div>

        <Reveal
          className="mt-14 sm:mt-16 pt-10 border-t grid grid-cols-2 lg:grid-cols-4 gap-4 sm:gap-5 max-w-5xl mx-auto"
          delay={0.1}
        >
          {stats.map((s: any, i: number) => (
            <div key={i} className="collab-card reveal p-4 sm:p-5 rounded-2xl text-center">
              <div
                className="font-display font-extrabold text-2xl sm:text-3xl"
                style={{
                  color:
                    i === 0
                      ? 'var(--text-main)'
                      : i === 1
                        ? 'var(--accent)'
                        : i === 2
                          ? '#14b8a6'
                          : '#6366f1',
                }}
              >
                {s.value}
              </div>
              <div className="text-xs sm:text-sm font-medium mt-1" style={{ color: 'var(--text-subtle)' }}>
                {s.label}
              </div>
            </div>
          ))}
        </Reveal>
      </div>
    </section>
  );
}

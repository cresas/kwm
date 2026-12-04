import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import {
  X, Maximize2, Minimize2, ExternalLink, MonitorPlay, AlertTriangle, RefreshCw, Copy, Check,
} from 'lucide-react';
import { useSite } from '../../context/SiteContext';
import { SiteIcon } from '../../lib/icons';
import type { Project } from '../../lib/types';

const DESIGN_WIDTH = 1280;

type FrameCheck = { embeddable: boolean | null; reason: string; status: number | null };

export function ProjectModal({ project, onClose }: { project: Project; onClose: () => void }) {
  const { t } = useSite();
  const [fit, setFit] = useState(true);
  const [scale, setScale] = useState(1);
  const [box, setBox] = useState({ w: 1280, h: 600 });
  const [loaded, setLoaded] = useState(false);
  const [slow, setSlow] = useState(false);
  const [check, setCheck] = useState<FrameCheck | null>(null);
  const [checking, setChecking] = useState(true);
  const [fullscreen, setFullscreen] = useState(false);
  const [copied, setCopied] = useState(false);
  const containerRef = useRef<HTMLDivElement | null>(null);

  const directUrl = project.url || project.embed_url || '';
  const embedUrl = project.embed_url || project.url || '';
  const blocked = check?.embeddable === false;

  useEffect(() => {
    document.body.style.overflow = 'hidden';
    const onKey = (e: KeyboardEvent) => {
      if (e.key === 'Escape') onClose();
    };
    window.addEventListener('keydown', onKey);
    return () => {
      document.body.style.overflow = '';
      window.removeEventListener('keydown', onKey);
    };
  }, [onClose]);

  // Sunucu tarafında gömme başlıklarını kontrol et (X-Frame-Options / CSP)
  useEffect(() => {
    let cancelled = false;
    setChecking(true);
    setCheck(null);
    fetch(`/api/frame-check?url=${encodeURIComponent(embedUrl)}`)
      .then((r) => r.json())
      .then((data: FrameCheck) => {
        if (!cancelled) setCheck(data);
      })
      .catch(() => {
        if (!cancelled) {
          setCheck({ embeddable: null, reason: 'Gömme kontrolü yapılamadı.', status: null });
        }
      })
      .finally(() => {
        if (!cancelled) setChecking(false);
      });
    return () => {
      cancelled = true;
    };
  }, [embedUrl]);

  // Yavaş yükleme uyarısı
  useEffect(() => {
    if (loaded) return;
    const id = setTimeout(() => setSlow(true), 9000);
    return () => clearTimeout(id);
  }, [loaded]);

  // Ekrana sığdırma ölçeği
  useEffect(() => {
    const el = containerRef.current;
    if (!el) return;
    const update = () => {
      const w = el.clientWidth;
      const h = el.clientHeight;
      setBox({ w, h });
      setScale(fit ? Math.min(1.2, Math.max(0.3, w / DESIGN_WIDTH)) : 1);
    };
    update();
    const ro = new ResizeObserver(update);
    ro.observe(el);
    return () => ro.disconnect();
  }, [fit]);

  const iframeHeight = fit
    ? Math.max(420, Math.round(box.h / scale))
    : Math.max(560, box.h);

  const copyLink = useCallback(async () => {
    try {
      await navigator.clipboard.writeText(directUrl);
      setCopied(true);
      setTimeout(() => setCopied(false), 1800);
    } catch {
      /* yoksay */
    }
  }, [directUrl]);

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-slate-950/90 backdrop-blur-sm p-2 sm:p-5">
      <div
        className={`w-full ${fullscreen ? 'max-w-[100vw] h-[100vh] rounded-none' : 'max-w-6xl h-[92vh] rounded-2xl'} shadow-2xl flex flex-col overflow-hidden border`}
        style={{ backgroundColor: 'var(--bg-surface)', borderColor: 'var(--border-color)' }}
      >
        {/* Üst bar */}
        <div
          className={`bg-slate-900 text-white px-3 sm:px-5 py-2.5 flex flex-wrap items-center justify-between gap-2 shrink-0 border-b border-slate-800 ${
            fullscreen ? 'h-14' : ''
          }`}
        >
          <div className="flex items-center gap-2 sm:gap-3 min-w-0 flex-1">
            <span
              className="px-2.5 py-1 rounded-md text-[11px] sm:text-xs font-bold shrink-0 text-white"
              style={{ backgroundColor: 'var(--accent)' }}
            >
              {project.categories?.title || project.ders || 'Simülasyon'}
            </span>
            <h3 className="font-display font-bold text-xs sm:text-base truncate">{project.title}</h3>
          </div>
          <div className="flex items-center gap-1.5 shrink-0">
            <button
              type="button"
              onClick={() => setFit((v) => !v)}
              className="px-2.5 py-1.5 rounded-lg bg-white/10 hover:bg-white/20 text-[11px] sm:text-xs font-semibold flex items-center gap-1.5"
            >
              {fit ? <MonitorPlay className="w-3.5 h-3.5" /> : <Maximize2 className="w-3.5 h-3.5" />}
              <span className="hidden sm:inline">{fit ? t('modalFitScreen') : t('modalFullScale')}</span>
            </button>
            <a
              href={directUrl}
              target="_blank"
              rel="noreferrer noopener"
              className="px-2.5 py-1.5 rounded-lg bg-white/10 hover:bg-white/20 text-[11px] sm:text-xs font-semibold flex items-center gap-1.5"
            >
              <ExternalLink className="w-3.5 h-3.5" />
              <span className="hidden sm:inline">{t('modalNewTab')}</span>
            </a>
            <button
              type="button"
              onClick={() => setFullscreen((v) => !v)}
              className="px-2.5 py-1.5 rounded-lg bg-white/10 hover:bg-white/20 text-[11px] sm:text-xs font-semibold flex items-center gap-1.5"
            >
              {fullscreen ? <Minimize2 className="w-3.5 h-3.5" /> : <Maximize2 className="w-3.5 h-3.5" />}
              <span className="hidden md:inline">{fullscreen ? t('modalExitFullscreen') : t('modalFullscreen')}</span>
            </button>
            <button
              type="button"
              onClick={onClose}
              aria-label={t('modalClose')}
              className="p-2 rounded-lg bg-white/10 hover:bg-white/20"
            >
              <X className="w-4 h-4" />
            </button>
          </div>
        </div>

        {/* Gömme alanı */}
        <div className="relative flex-1 min-h-0" style={{ backgroundColor: 'var(--bg-main)' }} ref={containerRef}>
          {checking && (
            <div className="absolute inset-0 flex items-center justify-center" style={{ color: 'var(--text-muted)' }}>
              <div className="flex flex-col items-center gap-3">
                <RefreshCw className="w-6 h-6 animate-spin" style={{ color: 'var(--accent)' }} />
                <span className="text-sm">{t('embedChecking')}</span>
              </div>
            </div>
          )}

          {!checking && blocked && (
            <div className="absolute inset-0 flex items-center justify-center p-6">
              <div
                className="max-w-lg w-full rounded-2xl border p-6 text-center"
                style={{ backgroundColor: 'var(--bg-surface)', borderColor: 'var(--border-color)' }}
              >
                <div className="w-14 h-14 rounded-2xl mx-auto mb-4 flex items-center justify-center" style={{ backgroundColor: 'rgba(245,158,11,0.14)', color: '#f59e0b' }}>
                  <AlertTriangle className="w-7 h-7" />
                </div>
                <h4 className="font-display font-bold text-lg mb-2" style={{ color: 'var(--text-main)' }}>
                  {t('embedBlocked')}
                </h4>
                <p className="text-sm mb-5" style={{ color: 'var(--text-muted)' }}>
                  {check?.reason}
                </p>
                <div className="flex flex-col sm:flex-row gap-3 justify-center">
                  <a
                    href={directUrl}
                    target="_blank"
                    rel="noreferrer noopener"
                    className="inline-flex items-center justify-center gap-2 px-5 py-3 rounded-xl btn-primary text-sm font-semibold"
                  >
                    <ExternalLink className="w-4 h-4" />
                    {t('openDirect')}
                  </a>
                  <button
                    type="button"
                    onClick={copyLink}
                    className="inline-flex items-center justify-center gap-2 px-5 py-3 rounded-xl btn-outline text-sm font-semibold"
                  >
                    {copied ? <Check className="w-4 h-4" /> : <Copy className="w-4 h-4" />}
                    {copied ? 'Kopyalandı' : 'Bağlantıyı Kopyala'}
                  </button>
                </div>
              </div>
            </div>
          )}

          {!checking && !blocked && (
            <div className="w-full h-full overflow-auto">
              <div
                style={{
                  width: DESIGN_WIDTH,
                  height: iframeHeight,
                  transform: `scale(${scale})`,
                  transformOrigin: 'top left',
                  margin: '0 auto',
                }}
              >
                <iframe
                  key={embedUrl}
                  src={embedUrl}
                  title={project.title}
                  className="w-full border-0"
                  style={{ width: DESIGN_WIDTH, height: iframeHeight, background: '#ffffff' }}
                  allow="fullscreen; accelerometer; gyroscope; autoplay; clipboard-write"
                  loading="lazy"
                  onLoad={() => setLoaded(true)}
                  referrerPolicy="no-referrer-when-downgrade"
                />
              </div>
            </div>
          )}

          {!checking && !blocked && !loaded && slow && (
            <div
              className="absolute bottom-4 left-1/2 -translate-x-1/2 max-w-md rounded-xl border px-4 py-3 flex items-start gap-3 shadow-lg"
              style={{ backgroundColor: 'var(--bg-surface)', borderColor: 'var(--border-color)' }}
            >
              <AlertTriangle className="w-5 h-5 shrink-0 mt-0.5" style={{ color: '#f59e0b' }} />
              <div className="text-xs sm:text-sm" style={{ color: 'var(--text-muted)' }}>
                <strong style={{ color: 'var(--text-main)' }}>{t('embedTimeout')}</strong> — {t('embedTimeoutDesc')}{' '}
                <a href={directUrl} target="_blank" rel="noreferrer noopener" className="font-semibold underline" style={{ color: 'var(--accent)' }}>
                  {t('openDirect')}
                </a>
              </div>
            </div>
          )}
        </div>
      </div>
    </div>
  );
}

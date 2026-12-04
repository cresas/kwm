import { createContext, useContext, useEffect, useMemo, useState, useCallback } from 'react';
import type { ReactNode } from 'react';

export type Settings = {
  site?: Record<string, any>;
  theme?: Record<string, any>;
  hero?: Record<string, any>;
  seo?: Record<string, any>;
  footer?: Record<string, any>;
  about?: Record<string, any>;
  areas?: Record<string, any>;
  [key: string]: any;
};

type Integrations = {
  sheets?: { configured: boolean; webAppUrlMasked?: string; lastSync?: any; lastPull?: any };
};

type Lang = 'tr' | 'en';

type SiteContextValue = {
  settings: Settings;
  integrations: Integrations;
  loading: boolean;
  error: string | null;
  reload: () => Promise<void>;
  dark: boolean;
  setDark: (v: boolean) => void;
  lang: Lang;
  setLang: (v: Lang) => void;
  t: (key: string, fallback?: string) => string;
};

const SiteContext = createContext<SiteContextValue | null>(null);

const DEFAULTS: Settings = {
  site: {
    siteTitle: 'E-dijitalim',
    siteSlogan: 'EdTech & Simülasyon Stüdyosu',
  },
};

export function SiteProvider({ children }: { children: ReactNode }) {
  const [settings, setSettings] = useState<Settings>(DEFAULTS);
  const [integrations, setIntegrations] = useState<Integrations>({});
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [dark, setDarkState] = useState<boolean>(() => {
    const stored = localStorage.getItem('edijtalim-theme');
    if (stored) return stored === 'dark';
    return window.matchMedia('(prefers-color-scheme: dark)').matches;
  });
  const [lang, setLangState] = useState<Lang>(() => (localStorage.getItem('edijtalim-lang') as Lang) || 'tr');

  const reload = useCallback(async () => {
    try {
      setError(null);
      const res = await fetch('/api/settings');
      if (!res.ok) throw new Error('Ayarlar yüklenemedi');
      const data = await res.json();
      setSettings({ ...DEFAULTS, ...(data.settings || {}) });
      setIntegrations(data.integrations || {});
    } catch (err: any) {
      setError(err.message || 'Ayarlar yüklenirken hata oluştu');
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    reload();
  }, [reload]);

  useEffect(() => {
    const root = document.documentElement;
    root.classList.toggle('dark', dark);
    localStorage.setItem('edijtalim-theme', dark ? 'dark' : 'light');
  }, [dark]);

  useEffect(() => {
    localStorage.setItem('edijtalim-lang', lang);
    document.documentElement.lang = lang;
  }, [lang]);

  // Yöneticinin tanımladığı ana/ara renkler + koyu mod arka planı uygula
  useEffect(() => {
    const theme = settings.theme || {};
    const root = document.documentElement;
    if (theme.primary) root.style.setProperty('--accent', theme.primary);
    if (theme.secondary) root.style.setProperty('--accent-2', theme.secondary);
    if (dark && theme.darkBg) {
      root.style.setProperty('--bg-main', theme.darkBg);
      root.style.setProperty('--bg-surface', theme.darkSurface || '#0f172a');
    } else if (!dark && theme.lightBg) {
      root.style.setProperty('--bg-main', theme.lightBg);
      root.style.setProperty('--bg-surface', theme.lightSurface || '#ffffff');
    }
    const seo = settings.seo || {};
    document.title = seo.title || settings.site?.siteTitle || 'E-dijitalim';
    const meta = document.querySelector('meta[name="description"]');
    if (meta && seo.description) meta.setAttribute('content', seo.description);
  }, [settings, dark]);

  const setDark = useCallback((v: boolean) => setDarkState(v), []);
  const setLang = useCallback((v: Lang) => setLangState(v), []);

  const t = useCallback(
    (key: string, fallback?: string) => {
      const dict: Record<Lang, Record<string, string>> = translations;
      return dict[lang][key] || dict.tr[key] || fallback || key;
    },
    [lang],
  );

  const value = useMemo(
    () => ({ settings, integrations, loading, error, reload, dark, setDark, lang, setLang, t }),
    [settings, integrations, loading, error, reload, dark, setDark, lang, setLang, t],
  );

  return <SiteContext.Provider value={value}>{children}</SiteContext.Provider>;
}

export function useSite() {
  const ctx = useContext(SiteContext);
  if (!ctx) throw new Error('useSite must be used within SiteProvider');
  return ctx;
}

const translations: Record<Lang, Record<string, string>> = {
  tr: {
    navAbout: 'Hakkımızda & Vizyon',
    navAreas: 'Üretim Alanlarımız',
    navLibrary: 'Simülasyon Kütüphanesi',
    navCta: 'Yayınevi İş Birliği',
    themeDark: 'Koyu Mod',
    themeLight: 'Açık Mod',
    adminPanel: 'Yönetim Paneli',
    badgeMaarif: 'Türkiye Yüzyılı Maarif Modeli ile Uyumlu Üretim',
    badge2019: '2019\'dan Beri Dijital Eğitimde Öncü',
    badgeOrgm: 'ORGM Ortak Proje Deneyimi',
    heroBtnExplore: 'İçerikleri Canlı İncele',
    heroBtnPartner: 'Yayınevi İş Birliği / İletişim',
    catAll: 'Tümü',
    catPhysics: 'Fizik Simülasyonları',
    libBadge: 'Canlı Etkileşimli Portfolyo',
    libTitle: 'Yayınlanan Simülasyon ve İçeriklerimiz',
    searchPlaceholder: 'Simülasyon, ders veya konu ara...',
    startSimBtn: 'Simülasyonu Başlat',
    openDirect: 'Doğrudan Aç',
    emptyTitle: 'Aramanızla eşleşen içerik bulunamadı',
    emptyDesc: 'Farklı bir anahtar kelime deneyin veya tüm kategorileri görüntüleyin.',
    emptyBtn: 'Tüm İçerikleri Göster',
    paginationHint: 'Sayfalar arası geçiş yaparak tüm içerikleri inceleyebilirsiniz.',
    loading: 'Yükleniyor...',
    sending: 'Gönderiliyor...',
    formTitle: 'Proje & İş Birliği Talebi Oluşturun',
    formSubtitle: 'Bilgilerinizi bırakın, demo sunum ve katalog detaylarıyla size dönüş yapalım.',
    labelName: 'Adınız Soyadınız *',
    labelOrg: 'Yayınevi / Kurum Adı *',
    labelEmail: 'Kurumsal E-Posta *',
    labelPhone: 'Telefon',
    labelInterest: 'İlgilendiğiniz Alan',
    labelGrades: 'Sınıf Düzeyleri',
    labelMessage: 'Proje Notunuz',
    btnSubmit: 'İş Birliği Talebini Gönder',
    feedbackTitle: 'Talebiniz Başarıyla Alındı!',
    feedbackDesc: 'Proje ekibimiz en kısa sürede sizinle iletişime geçecektir.',
    newsletterTitle: 'E-Bülten',
    newsletterDesc: 'Yeni simülasyon ve üretim haberlerimiz için e-posta listemize katılın.',
    newsletterOk: 'Kaydınız alındı. Teşekkürler!',
    modalFitScreen: 'Ekrana Sığdır',
    modalFullScale: '%100 Boyut',
    modalNewTab: 'Yeni Sekmede Aç',
    modalFullscreen: 'Tam Ekran',
    modalExitFullscreen: 'Küçült',
    modalClose: 'Kapat',
    embedBlocked: 'Bu proje iframe içinde gösterilmeyi engelliyor',
    embedChecking: 'Gömme izni kontrol ediliyor...',
    embedTimeout: 'Simülasyon uzun süredir yüklenmiyor olabilir',
    embedTimeoutDesc: 'Bazı siteler iframe içinde açılmayı engeller veya çok yavaş yüklenir.',
    dataStoreFallback: 'Google E-Tablolar bağlantısı yapılandırılmadı — içerikler yedek veri deposundan sunuluyor.',
  },
  en: {
    navAbout: 'About & Vision',
    navAreas: 'Production Scope',
    navLibrary: 'Simulation Library',
    navCta: 'Publisher Partnership',
    themeDark: 'Dark Mode',
    themeLight: 'Light Mode',
    adminPanel: 'Admin Panel',
    badgeMaarif: 'Aligned with Türkiye Century Maarif Model',
    badge2019: 'Pioneering Digital Education Since 2019',
    badgeOrgm: 'ORGM Joint Project Track Record',
    heroBtnExplore: 'Explore Live Modules',
    heroBtnPartner: 'Publisher Partnership / Contact',
    catAll: 'All',
    catPhysics: 'Physics Simulations',
    libBadge: 'Live Interactive Portfolio',
    libTitle: 'Published Simulations & Interactive Content',
    searchPlaceholder: 'Search simulation, subject or topic...',
    startSimBtn: 'Launch Simulation',
    openDirect: 'Open Directly',
    emptyTitle: 'No content matches your search',
    emptyDesc: 'Try another keyword or view all categories.',
    emptyBtn: 'Show All Content',
    paginationHint: 'Browse across pages to see every module.',
    loading: 'Loading...',
    sending: 'Sending...',
    formTitle: 'Create a Project & Partnership Request',
    formSubtitle: 'Leave your details and we will get back with a demo and catalogue.',
    labelName: 'Full Name *',
    labelOrg: 'Publisher / Institution *',
    labelEmail: 'Corporate E-Mail *',
    labelPhone: 'Phone',
    labelInterest: 'Area of Interest',
    labelGrades: 'Grade Levels',
    labelMessage: 'Project Note',
    btnSubmit: 'Send Partnership Request',
    feedbackTitle: 'Your request has been received!',
    feedbackDesc: 'Our project team will contact you shortly.',
    newsletterTitle: 'Newsletter',
    newsletterDesc: 'Join our list for new simulations and production news.',
    newsletterOk: 'Subscribed. Thank you!',
    modalFitScreen: 'Fit to Screen',
    modalFullScale: '100% Scale',
    modalNewTab: 'Open in New Tab',
    modalFullscreen: 'Fullscreen',
    modalExitFullscreen: 'Exit Fullscreen',
    modalClose: 'Close',
    embedBlocked: 'This project blocks being displayed in an iframe',
    embedChecking: 'Checking embedding permission...',
    embedTimeout: 'The simulation may not be loading',
    embedTimeoutDesc: 'Some sites block iframes or load very slowly.',
    dataStoreFallback: 'Google Sheets connection is not configured — content is served from the fallback store.',
  },
};

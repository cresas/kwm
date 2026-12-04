import { useEffect, useState } from 'react';
import { Navbar } from '../components/site/Navbar';
import { HeroSlider } from '../components/site/HeroSlider';
import { About } from '../components/site/About';
import { Areas } from '../components/site/Areas';
import { Library } from '../components/site/Library';
import { ContactSection } from '../components/site/ContactSection';
import { Footer } from '../components/site/Footer';
import { useSite } from '../context/SiteContext';
import type { Slide } from '../lib/types';

export default function Home() {
  const { integrations, t } = useSite();
  const [slides, setSlides] = useState<Slide[]>([]);
  const [count, setCount] = useState(0);

  useEffect(() => {
    fetch('/api/slider')
      .then((r) => r.json())
      .then((d) => setSlides(d.rows || []))
      .catch(() => setSlides([]));
  }, []);

  useEffect(() => {
    let cancelled = false;
    fetch('/api/projects?limit=1&page=1')
      .then((r) => r.json())
      .then((d) => {
        if (!cancelled) setCount(d.total || 0);
      })
      .catch(() => undefined);
    return () => {
      cancelled = true;
    };
  }, []);

  // Hash ile gelen bağlantılarda (ör. /#kutuphane) doğru bölüme kaydır
  useEffect(() => {
    if (!window.location.hash) return;
    const id = window.location.hash.slice(1);
    const timer = window.setTimeout(() => {
      const el = document.getElementById(id);
      if (el) el.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }, 700);
    return () => window.clearTimeout(timer);
  }, []);

  const sheetsNotice =
    !integrations.sheets?.configured
      ? t('dataStoreFallback')
      : null;

  return (
    <div className="min-h-screen">
      <Navbar libraryCount={count} />
      <HeroSlider slides={slides} />
      <About />
      <Areas />
      <Library fallbackNotice={sheetsNotice} />
      <ContactSection />
      <Footer />
    </div>
  );
}

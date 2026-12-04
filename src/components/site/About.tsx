import { Compass, CheckCircle2 } from 'lucide-react';
import { useSite } from '../../context/SiteContext';
import { Reveal } from '../Reveal';

export function About() {
  const { settings } = useSite();
  const about = settings.about || {};

  const paragraphs: string[] = Array.isArray(about.paragraphs) && about.paragraphs.length
    ? about.paragraphs
    : [
        '2019 yılında Türkiye\'de etkileşimli dijital içerik ekosisteminin doğuşundan bu yana fen, matematik ve sosyal alanlarda yüzlerce etkileşimli modül ürettik.',
        'Geçen iki yılda üretilen Fizik, Kimya ve Hayat Bilgisi simülasyonlarımız akademik ve pedagojik değerlendirme süreçlerinden geçti.',
      ];

  const pillars: any[] = Array.isArray(about.pillars) && about.pillars.length
    ? about.pillars
    : [
        { title: 'Pedagojik Mühendislik', desc: 'Pasif animasyonlar değil; öğrencinin değişkenlerle oynadığı, hipotez kurup test ettiği gerçek formüllerle çalışan sorgulama temelli sanal laboratuvarlar.' },
        { title: 'Mekânsal & Tarihsel Derinlik', desc: 'ArcGIS tarzı katmanlı tarihi haritalar, ticaret yolları ve etkileşimli zaman çizelgeleriyle soyut konular somut keşiflere dönüşür.' },
        { title: 'Erişilebilirlik & Kapsayıcılık', desc: 'ORGM iş birliği deneyimimizle temiz, yüksek kontrastlı, dikkat dağıtmayan ve tüm düzeylerdeki öğrencilere uygun arayüzler.' },
        { title: 'Kusursuz Entegrasyon', desc: 'Akıllı tahtalar (Pardus/Windows), tabletler ve tüm Z-Kitap / SCORM / LMS ekosistemlerinde anında açılan hafif HTML5 mimarisi.' },
      ];

  return (
    <section id="hakkimizda" className="py-16 sm:py-20 lg:py-28" style={{ backgroundColor: 'var(--bg-surface)' }}>
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="grid lg:grid-cols-12 gap-12 lg:gap-16 items-center">
          <div className="lg:col-span-6 space-y-6">
            <Reveal>
              <div className="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-lg badge-accent text-xs font-bold uppercase tracking-wider">
                <Compass className="w-3.5 h-3.5" />
                {about.badge || 'Biz Kimiz & Vizyonumuz'}
              </div>
            </Reveal>
            <Reveal delay={0.05}>
              <h2 className="font-display font-extrabold text-2xl sm:text-4xl leading-tight" style={{ color: 'var(--text-main)' }}>
                {about.title || 'Etkileşimli Öğrenme Teknolojilerinde Yeni Standartlar Üretiyoruz'}
              </h2>
            </Reveal>
            <Reveal delay={0.1}>
              <div className="divider-accent" />
            </Reveal>
            {paragraphs.map((p, i) => (
              <Reveal key={i} delay={0.12 + i * 0.05}>
                <p className="text-sm sm:text-base leading-relaxed" style={{ color: 'var(--text-muted)' }}>
                  {p}
                </p>
              </Reveal>
            ))}
            <Reveal delay={0.25}>
              <div className="rounded-2xl p-5 sm:p-6 border" style={{ backgroundColor: 'var(--bg-main)', borderColor: 'var(--border-color)' }}>
                <div className="flex items-start gap-3">
                  <CheckCircle2 className="w-6 h-6 shrink-0 mt-0.5" style={{ color: 'var(--accent)' }} />
                  <div>
                    <div className="font-display font-bold text-base mb-1" style={{ color: 'var(--text-main)' }}>
                      {about.boxTitle || 'Yayınevleri & Kurumlar için Geliştirme'}
                    </div>
                    <p className="text-sm leading-relaxed" style={{ color: 'var(--text-muted)' }}>
                      {about.boxDesc ||
                        'Z-Kitap içerikleri, dijital öğrenme platformları ve özel simülasyon paketleri için Ar-Ge kapasitemizi iş birliğinize açıyoruz.'}
                    </p>
                  </div>
                </div>
              </div>
            </Reveal>
          </div>

          <div className="lg:col-span-6">
            <Reveal delay={0.15}>
              <div className="relative rounded-3xl overflow-hidden border shadow-2xl" style={{ borderColor: 'var(--border-color)' }}>
                <img
                  src={about.image || '/images/about-lab.jpg'}
                  alt="Etkileşimli eğitim stüdyosu"
                  className="w-full h-72 sm:h-96 object-cover"
                  loading="lazy"
                />
                <div className="absolute inset-0" style={{ background: 'linear-gradient(160deg, rgba(6,11,25,0.15), rgba(6,11,25,0.72))' }} />
                <div className="absolute bottom-0 p-5 sm:p-7">
                  <div className="grid grid-cols-2 gap-3">
                    {pillars.map((p, i) => (
                      <div
                        key={i}
                        className="rounded-xl px-3.5 py-3 backdrop-blur-md border border-white/15 bg-white/10"
                      >
                        <div className="text-white font-semibold text-xs sm:text-sm">{p.title}</div>
                      </div>
                    ))}
                  </div>
                </div>
              </div>
            </Reveal>
          </div>
        </div>

        <div className="grid sm:grid-cols-2 lg:grid-cols-4 gap-5 mt-12">
          {pillars.map((p, i) => (
            <Reveal key={i} delay={i * 0.06}>
              <div className="collab-card rounded-2xl p-5 h-full">
                <div className="font-display font-bold text-sm mb-2" style={{ color: 'var(--text-main)' }}>
                  {p.title}
                </div>
                <p className="text-xs sm:text-sm leading-relaxed" style={{ color: 'var(--text-muted)' }}>
                  {p.desc}
                </p>
              </div>
            </Reveal>
          ))}
        </div>
      </div>
    </section>
  );
}

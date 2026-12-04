import { Boxes } from 'lucide-react';
import { useSite } from '../../context/SiteContext';
import { Reveal } from '../Reveal';
import { SiteIcon } from '../../lib/icons';

export function Areas() {
  const { settings } = useSite();
  const areas = settings.areas || {};

  const items: any[] = Array.isArray(areas.items) && areas.items.length
    ? areas.items
    : [
        { icon: 'zap', title: 'PhET Tarzı Fizik & Kimya Laboratuvarları', desc: 'Canlı grafikler, vektör diyagramları, devre kurma, gaz kanunları ve 3 boyutlu molekül bağları içeren güvenli sanal laboratuvarlar.', tag: 'Gerçek Zamanlı Veri & Grafikler' },
        { icon: 'map', title: 'ArcGIS Tarzı Etkileşimli Tarih & Coğrafya Haritaları', desc: 'Yakınlaştırılabilir, çok katmanlı mekânsal atlaslar: sınırlar, ticaret yolları, seferler ve iklim bölgeleri; etkileşimli bilgi kartlarıyla.', tag: 'Katmanlı Coğrafi Bilgi Sistemi' },
        { icon: 'scroll', title: 'Etkileşimli Zaman Çizelgeleri & İnfografikler', desc: 'Tarihsel olayları neden-sonuç ilişkileriyle birbirine bağlayan akışkan zaman çizelgeleri ve veri panoları.', tag: 'Kronolojik & Tematik Filtreleme' },
        { icon: 'gamepad', title: 'Oyunlaştırılmış Etkinlikler & HTML5 Modülleri', desc: 'Sınıf içi bilgi yarışmaları, kelime bulmacaları, eşleştirme oyunları ve tarayıcı tabanlı araçlar.', tag: 'Akıllı Tahta & Sınıf Katılımı' },
      ];

  return (
    <section
      id="uretim-alanlari"
      className="py-16 sm:py-20 border-t border-b relative overflow-hidden"
      style={{ backgroundColor: 'var(--bg-main)', borderColor: 'var(--border-color)' }}
    >
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="max-w-2xl mb-10">
          <Reveal>
            <div className="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-lg badge-accent text-xs font-bold uppercase tracking-wider mb-3">
              <Boxes className="w-3.5 h-3.5" />
              {areas.badge || 'Çözümler & Üretim Kapsamı'}
            </div>
          </Reveal>
          <Reveal delay={0.05}>
            <h2 className="font-display font-extrabold text-2xl sm:text-4xl" style={{ color: 'var(--text-main)' }}>
              {areas.title || 'Yayınevleri İçin Anahtar Teslim Dijital İçerik Modülleri'}
            </h2>
          </Reveal>
          <Reveal delay={0.1}>
            <p className="mt-3 text-sm sm:text-base" style={{ color: 'var(--text-muted)' }}>
              {areas.description ||
                'Statik ders kitabı kazanımlarını; öğrencinin dokunarak, deneyerek ve keşfederek öğrendiği etkileşimli deneyimlere dönüştürüyoruz.'}
            </p>
          </Reveal>
        </div>

        <div className="grid sm:grid-cols-2 lg:grid-cols-4 gap-5 sm:gap-6">
          {items.map((a, i) => (
            <Reveal key={i} delay={i * 0.07}>
              <div className="collab-card rounded-2xl p-6 h-full flex flex-col">
                <div
                  className="w-12 h-12 rounded-xl flex items-center justify-center mb-4"
                  style={{ backgroundColor: 'var(--accent-soft)', color: 'var(--accent)' }}
                >
                  <SiteIcon name={a.icon} className="w-6 h-6" />
                </div>
                <h3 className="font-display font-bold text-base mb-2" style={{ color: 'var(--text-main)' }}>
                  {a.title}
                </h3>
                <p className="text-sm leading-relaxed flex-1" style={{ color: 'var(--text-muted)' }}>
                  {a.desc}
                </p>
                <span
                  className="mt-4 inline-flex items-center gap-1.5 px-3 py-1.5 rounded-full text-[11px] font-semibold w-fit"
                  style={{ backgroundColor: 'var(--accent-soft)', color: 'var(--accent)' }}
                >
                  {a.tag}
                </span>
              </div>
            </Reveal>
          ))}
        </div>
      </div>
    </section>
  );
}

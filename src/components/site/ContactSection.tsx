import { useState } from 'react';
import { Handshake, Check, Send, AlertCircle, Loader2 } from 'lucide-react';
import { useSite } from '../../context/SiteContext';

const INTERESTS = [
  'PhET Tarzı Fizik & Kimya Simülasyonları',
  'ArcGIS Tarzı Tarih & Coğrafya Haritaları / Zaman Çizelgesi',
  'Hayat Bilgisi & Fen Bilimleri İçerikleri',
  'Oyunlaştırılmış Z-Kitap Etkinlikleri',
  'Tüm Dersler İçin Kapsamlı İş Birliği',
];

type FormState = {
  ad_soyad: string;
  kurum: string;
  eposta: string;
  telefon: string;
  konu: string;
  sinif_duzeyi: string;
  icerik: string;
};

const EMPTY: FormState = {
  ad_soyad: '',
  kurum: '',
  eposta: '',
  telefon: '',
  konu: INTERESTS[0],
  sinif_duzeyi: '',
  icerik: '',
};

export function ContactSection() {
  const { t, settings } = useSite();
  const [form, setForm] = useState<FormState>(EMPTY);
  const [errors, setErrors] = useState<Partial<Record<keyof FormState, string>>>({});
  const [status, setStatus] = useState<'idle' | 'sending' | 'ok' | 'error'>('idle');
  const [serverError, setServerError] = useState('');
  const contact = settings.contact || {};

  const set = (k: keyof FormState, v: string) => {
    setForm((f) => ({ ...f, [k]: v }));
    setErrors((e) => ({ ...e, [k]: undefined }));
  };

  const validate = () => {
    const e: Partial<Record<keyof FormState, string>> = {};
    if (!form.ad_soyad.trim()) e.ad_soyad = 'Ad soyad zorunludur.';
    if (!form.kurum.trim()) e.kurum = 'Yayınevi / kurum adı zorunludur.';
    if (!/^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(form.eposta.trim())) e.eposta = 'Geçerli bir e-posta girin.';
    setErrors(e);
    return Object.keys(e).length === 0;
  };

  const submit = async (ev: React.FormEvent) => {
    ev.preventDefault();
    if (!validate()) return;
    setStatus('sending');
    setServerError('');
    try {
      const res = await fetch('/api/proposals', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(form),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || 'Gönderim başarısız');
      setStatus('ok');
      setForm(EMPTY);
    } catch (err: any) {
      setStatus('error');
      setServerError(err.message || 'Gönderim başarısız');
    }
  };

  const bullets: string[] = Array.isArray(contact.bullets) && contact.bullets.length
    ? contact.bullets
    : [
        'Yayınevinize özel kurumsal kimlik ve marka giydirme',
        'Tüm Z-Kitap motorları, LMS ve akıllı tahtalarla uyumlu çıktı',
        'Hızlı prototipleme ve zamanında anahtar teslim proje yönetimi',
      ];

  return (
    <section
      id="iletisim"
      className="py-16 sm:py-20 lg:py-28 border-t"
      style={{ backgroundColor: 'var(--bg-main)', borderColor: 'var(--border-color)' }}
    >
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="reveal bg-gradient-to-br from-slate-950 via-slate-900 to-blue-950 rounded-3xl p-6 sm:p-12 lg:p-16 text-white shadow-2xl relative overflow-hidden border border-slate-800">
          <div className="absolute -right-20 -top-20 w-96 h-96 rounded-full blur-3xl pointer-events-none" style={{ backgroundColor: 'rgba(37,99,235,0.22)' }} />
          <div className="absolute -left-20 -bottom-20 w-80 h-80 rounded-full blur-3xl pointer-events-none" style={{ backgroundColor: 'rgba(20,184,166,0.16)' }} />

          <div className="grid lg:grid-cols-12 gap-10 sm:gap-12 relative z-10 items-center">
            <div className="lg:col-span-6 space-y-6">
              <span className="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-full bg-white/10 border border-white/15 text-blue-300 text-xs font-bold uppercase tracking-wider">
                <Handshake className="w-3.5 h-3.5" />
                {contact.badge || 'Kurumsal İş Birliği & Üretim'}
              </span>
              <h2 className="font-display font-extrabold text-2xl sm:text-4xl leading-tight">
                {contact.title || 'Yayınlarınızı Türkiye Yüzyılı Maarif Modeli\'ne Birlikte Hazırlayalım'}
              </h2>
              <p className="text-slate-300 text-base sm:text-lg leading-relaxed">
                {contact.description ||
                  'Z-Kitap içerikleri, dijital öğrenme platformları, özel simülasyon paketleri ve etkileşimli harita projeleriniz için tecrübeli Ar-Ge ekibimizle tanışın.'}
              </p>
              <ul className="space-y-3.5 pt-2">
                {bullets.map((b, i) => (
                  <li key={i} className="flex items-center gap-3 text-sm sm:text-base text-slate-200">
                    <span className="w-6 h-6 rounded-full bg-emerald-500/20 text-emerald-400 flex items-center justify-center shrink-0">
                      <Check className="w-3.5 h-3.5" />
                    </span>
                    {b}
                  </li>
                ))}
              </ul>
              {(contact.email || contact.phone) && (
                <div className="pt-2 text-sm text-slate-300 space-y-1">
                  {contact.email && <div>E-posta: {contact.email}</div>}
                  {contact.phone && <div>Telefon: {contact.phone}</div>}
                </div>
              )}
            </div>

            <div className="lg:col-span-6">
              <div
                className="rounded-2xl p-6 sm:p-8 shadow-xl border"
                style={{ backgroundColor: 'var(--bg-surface)', borderColor: 'var(--border-color)', color: 'var(--text-main)' }}
              >
                <h3 className="font-display font-bold text-xl mb-1">{t('formTitle')}</h3>
                <p className="text-sm mb-6" style={{ color: 'var(--text-muted)' }}>
                  {t('formSubtitle')}
                </p>

                <form onSubmit={submit} className="space-y-4" noValidate>
                  <div className="grid sm:grid-cols-2 gap-4">
                    <Field label={t('labelName')} error={errors.ad_soyad}>
                      <input
                        type="text"
                        value={form.ad_soyad}
                        onChange={(e) => set('ad_soyad', e.target.value)}
                        placeholder="Örn: Ahmet Yılmaz"
                        className="input-base w-full px-4 py-3 rounded-xl text-sm"
                      />
                    </Field>
                    <Field label={t('labelOrg')} error={errors.kurum}>
                      <input
                        type="text"
                        value={form.kurum}
                        onChange={(e) => set('kurum', e.target.value)}
                        placeholder="Yayınevi veya kurum adı"
                        className="input-base w-full px-4 py-3 rounded-xl text-sm"
                      />
                    </Field>
                  </div>

                  <div className="grid sm:grid-cols-2 gap-4">
                    <Field label={t('labelEmail')} error={errors.eposta}>
                      <input
                        type="email"
                        value={form.eposta}
                        onChange={(e) => set('eposta', e.target.value)}
                        placeholder="adiniz@yayinevi.com"
                        className="input-base w-full px-4 py-3 rounded-xl text-sm"
                      />
                    </Field>
                    <Field label={t('labelPhone')}>
                      <input
                        type="tel"
                        value={form.telefon}
                        onChange={(e) => set('telefon', e.target.value)}
                        placeholder="0 (5xx) xxx xx xx"
                        className="input-base w-full px-4 py-3 rounded-xl text-sm"
                      />
                    </Field>
                  </div>

                  <div className="grid sm:grid-cols-2 gap-4">
                    <Field label={t('labelInterest')}>
                      <select
                        value={form.konu}
                        onChange={(e) => set('konu', e.target.value)}
                        className="input-base w-full px-4 py-3 rounded-xl text-sm"
                      >
                        {INTERESTS.map((i) => (
                          <option key={i} value={i}>
                            {i}
                          </option>
                        ))}
                      </select>
                    </Field>
                    <Field label={t('labelGrades')}>
                      <input
                        type="text"
                        value={form.sinif_duzeyi}
                        onChange={(e) => set('sinif_duzeyi', e.target.value)}
                        placeholder="Örn: 4-8. sınıf"
                        className="input-base w-full px-4 py-3 rounded-xl text-sm"
                      />
                    </Field>
                  </div>

                  <Field label={t('labelMessage')}>
                    <textarea
                      rows={3}
                      value={form.icerik}
                      onChange={(e) => set('icerik', e.target.value)}
                      placeholder="İhtiyaç duyduğunuz ders, konu ve proje detayları..."
                      className="input-base w-full px-4 py-3 rounded-xl text-sm"
                    />
                  </Field>

                  {status === 'error' && (
                    <div className="flex items-start gap-2 rounded-xl border px-4 py-3 text-sm" style={{ backgroundColor: 'rgba(239,68,68,0.08)', borderColor: 'rgba(239,68,68,0.3)', color: '#dc2626' }}>
                      <AlertCircle className="w-4 h-4 mt-0.5 shrink-0" />
                      {serverError}
                    </div>
                  )}

                  <button
                    type="submit"
                    disabled={status === 'sending'}
                    className="w-full py-3.5 px-6 rounded-xl btn-primary font-semibold text-sm shadow-lg flex items-center justify-center gap-2 cursor-pointer disabled:opacity-70"
                  >
                    {status === 'sending' ? (
                      <>
                        <Loader2 className="w-4 h-4 animate-spin" /> {t('sending')}
                      </>
                    ) : (
                      <>
                        <Send className="w-4 h-4" /> {t('btnSubmit')}
                      </>
                    )}
                  </button>

                  {status === 'ok' && (
                    <div className="flex items-start gap-3 rounded-xl px-4 py-3 text-sm" style={{ backgroundColor: 'rgba(16,185,129,0.1)', color: '#059669' }}>
                      <Check className="w-5 h-5 mt-0.5 shrink-0" />
                      <div>
                        <strong className="font-bold block">{t('feedbackTitle')}</strong>
                        <span className="text-xs opacity-90">{t('feedbackDesc')}</span>
                      </div>
                    </div>
                  )}
                </form>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}

function Field({ label, error, children }: { label: string; error?: string; children: React.ReactNode }) {
  return (
    <div>
      <label className="block text-xs font-bold uppercase tracking-wider mb-1.5" style={{ color: 'var(--text-muted)' }}>
        {label}
      </label>
      {children}
      {error && (
        <div className="text-[11px] mt-1 font-medium" style={{ color: '#dc2626' }}>
          {error}
        </div>
      )}
    </div>
  );
}

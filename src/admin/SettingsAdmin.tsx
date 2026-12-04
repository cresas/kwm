import { useEffect, useState } from 'react';
import { Save, Loader2, Palette, Globe, LayoutTemplate, Search as SearchIcon, MessageSquare, Sparkles } from 'lucide-react';
import { adminFetch } from '../context/AdminAuthContext';
import { useSite } from '../context/SiteContext';
import { Panel, Field, TextInput, TextArea, Button, Notice } from './ui';
import { StringListEditor, ObjectListEditor } from './ListEditor';

const SECTIONS = [
  { key: 'site', label: 'Kurum Bilgileri', icon: Globe },
  { key: 'theme', label: 'Tema & Renkler', icon: Palette },
  { key: 'hero', label: 'Hero & İstatistikler', icon: Sparkles },
  { key: 'seo', label: 'SEO', icon: SearchIcon },
  { key: 'about', label: 'Hakkımızda Metinleri', icon: LayoutTemplate },
  { key: 'areas', label: 'Üretim Alanları', icon: LayoutTemplate },
  { key: 'contact', label: 'İletişim Bölümü', icon: MessageSquare },
  { key: 'footer', label: 'Footer & Linkler', icon: LayoutTemplate },
];

export default function SettingsAdmin() {
  const { settings, reload } = useSite();
  const [section, setSection] = useState('site');
  const [draft, setDraft] = useState<any>({});
  const [saving, setSaving] = useState(false);
  const [message, setMessage] = useState<{ tone: 'success' | 'error'; text: string } | null>(null);

  useEffect(() => {
    setDraft({ ...(settings as any)[section] });
    setMessage(null);
  }, [section, settings]);

  const set = (k: string, v: any) => setDraft((d: any) => ({ ...d, [k]: v }));

  const save = async () => {
    setSaving(true);
    setMessage(null);
    try {
      await adminFetch('/api/settings', { method: 'PUT', body: JSON.stringify({ key: section, value: draft }) });
      await reload();
      setMessage({ tone: 'success', text: 'Ayarlar kaydedildi.' });
    } catch (err: any) {
      setMessage({ tone: 'error', text: err.message });
    } finally {
      setSaving(false);
    }
  };

  return (
    <div className="space-y-5">
      <div className="flex flex-wrap gap-2">
        {SECTIONS.map((s) => (
          <button
            key={s.key}
            type="button"
            onClick={() => setSection(s.key)}
            className={`filter-pill px-4 py-2.5 rounded-xl text-sm font-semibold flex items-center gap-2 cursor-pointer ${section === s.key ? 'active' : ''}`}
          >
            <s.icon className="w-4 h-4" />
            {s.label}
          </button>
        ))}
      </div>

      {message && <Notice tone={message.tone}>{message.text}</Notice>}

      <Panel
        title={SECTIONS.find((s) => s.key === section)?.label || ''}
        description="Bu değişiklikler vitrinde anında görünür; kod bilmeye gerek yoktur."
        actions={
          <Button onClick={save} disabled={saving}>
            {saving ? <Loader2 className="w-4 h-4 animate-spin" /> : <Save className="w-4 h-4" />}
            Kaydet
          </Button>
        }
      >
        <div className="space-y-4">
          {section === 'site' && (
            <>
              <div className="grid sm:grid-cols-2 gap-4">
                <Field label="Site Başlığı">
                  <TextInput value={draft.siteTitle || ''} onChange={(e) => set('siteTitle', e.target.value)} />
                </Field>
                <Field label="Site Sloganı">
                  <TextInput value={draft.siteSlogan || ''} onChange={(e) => set('siteSlogan', e.target.value)} />
                </Field>
              </div>
              <Field label="Kurumsal Özet">
                <TextArea rows={3} value={draft.siteDesc || ''} onChange={(e) => set('siteDesc', e.target.value)} />
              </Field>
              <div className="grid sm:grid-cols-2 gap-4">
                <Field label="Telefon">
                  <TextInput value={draft.tel || ''} onChange={(e) => set('tel', e.target.value)} />
                </Field>
                <Field label="E-posta">
                  <TextInput value={draft.mail || ''} onChange={(e) => set('mail', e.target.value)} />
                </Field>
              </div>
              <div className="grid sm:grid-cols-2 gap-4">
                <Field label="Adres">
                  <TextInput value={draft.adres || ''} onChange={(e) => set('adres', e.target.value)} />
                </Field>
                <Field label="Çalışma Saatleri">
                  <TextInput value={draft.workhour || ''} onChange={(e) => set('workhour', e.target.value)} />
                </Field>
              </div>
            </>
          )}

          {section === 'theme' && (
            <>
              <div className="grid sm:grid-cols-2 gap-4">
                <Field label="Ana Renk" hint="Vurgu, buton ve bağlantı rengi">
                  <div className="flex gap-2">
                    <input
                      type="color"
                      value={draft.primary || '#2563eb'}
                      onChange={(e) => set('primary', e.target.value)}
                      className="w-12 h-10 rounded-lg cursor-pointer"
                    />
                    <TextInput value={draft.primary || ''} onChange={(e) => set('primary', e.target.value)} />
                  </div>
                </Field>
                <Field label="İkincil Renk" hint="Gradyan ve vurgu geçişleri">
                  <div className="flex gap-2">
                    <input
                      type="color"
                      value={draft.secondary || '#0ea5e9'}
                      onChange={(e) => set('secondary', e.target.value)}
                      className="w-12 h-10 rounded-lg cursor-pointer"
                    />
                    <TextInput value={draft.secondary || ''} onChange={(e) => set('secondary', e.target.value)} />
                  </div>
                </Field>
              </div>
              <div className="grid sm:grid-cols-2 gap-4">
                <Field label="Açık Mod Zemin">
                  <TextInput value={draft.lightBg || ''} onChange={(e) => set('lightBg', e.target.value)} placeholder="#f8fafc" />
                </Field>
                <Field label="Koyu Mod Zemin">
                  <TextInput value={draft.darkBg || ''} onChange={(e) => set('darkBg', e.target.value)} placeholder="#060b19" />
                </Field>
              </div>
            </>
          )}

          {section === 'hero' && (
            <>
              <div className="grid sm:grid-cols-2 gap-4">
                <Field label="Başlık (üst satır)">
                  <TextInput value={draft.titleTop || ''} onChange={(e) => set('titleTop', e.target.value)} />
                </Field>
                <Field label="Başlık (vurgulu)">
                  <TextInput value={draft.titleHighlight || ''} onChange={(e) => set('titleHighlight', e.target.value)} />
                </Field>
              </div>
              <Field label="Başlık (alt satır)">
                <TextInput value={draft.titleBottom || ''} onChange={(e) => set('titleBottom', e.target.value)} />
              </Field>
              <Field label="Açıklama">
                <TextArea rows={3} value={draft.description || ''} onChange={(e) => set('description', e.target.value)} />
              </Field>
              <Field label="Üst Rozetler" hint="Her satır bir rozet metnidir">
                <StringListEditor value={draft.badges || []} onChange={(v) => set('badges', v)} addLabel="Rozet Ekle" />
              </Field>
              <Field label="Kurumsal Rakamlar" hint="Başlık: Değer | Alt başlık: Açıklama">
                <ObjectListEditor
                  value={draft.stats || []}
                  onChange={(v) => set('stats', v)}
                  addLabel="Rakam Ekle"
                  fields={[
                    { key: 'value', label: 'Değer', placeholder: '2019’dan' },
                    { key: 'label', label: 'Açıklama', placeholder: 'Beri Kesintisiz Ar-Ge' },
                  ]}
                />
              </Field>
            </>
          )}

          {section === 'seo' && (
            <>
              <Field label="Sayfa Başlığı" hint="Tarayıcı sekmesi ve arama sonuçları">
                <TextInput value={draft.title || ''} onChange={(e) => set('title', e.target.value)} />
              </Field>
              <Field label="Meta Açıklama">
                <TextArea rows={3} value={draft.description || ''} onChange={(e) => set('description', e.target.value)} />
              </Field>
              <Field label="Anahtar Kelimeler (virgülle)">
                <TextInput value={draft.tags || ''} onChange={(e) => set('tags', e.target.value)} />
              </Field>
            </>
          )}

          {section === 'about' && (
            <>
              <Field label="Bölüm Başlığı">
                <TextInput value={draft.title || ''} onChange={(e) => set('title', e.target.value)} />
              </Field>
              <Field label="Paragraflar">
                <StringListEditor value={draft.paragraphs || []} onChange={(v) => set('paragraphs', v)} multiline addLabel="Paragraf Ekle" />
              </Field>
              <Field label="Kutu Başlığı">
                <TextInput value={draft.boxTitle || ''} onChange={(e) => set('boxTitle', e.target.value)} />
              </Field>
              <Field label="Kutu Metni">
                <TextArea rows={2} value={draft.boxDesc || ''} onChange={(e) => set('boxDesc', e.target.value)} />
              </Field>
              <Field label="Görsel URL">
                <TextInput value={draft.image || ''} onChange={(e) => set('image', e.target.value)} />
              </Field>
              <Field label="Öne Çıkan Yetkinlikler">
                <ObjectListEditor
                  value={draft.pillars || []}
                  onChange={(v) => set('pillars', v)}
                  addLabel="Yetkinlik Ekle"
                  fields={[
                    { key: 'title', label: 'Başlık' },
                    { key: 'desc', label: 'Açıklama', multiline: true },
                  ]}
                />
              </Field>
            </>
          )}

          {section === 'areas' && (
            <>
              <Field label="Bölüm Başlığı">
                <TextInput value={draft.title || ''} onChange={(e) => set('title', e.target.value)} />
              </Field>
              <Field label="Bölüm Açıklaması">
                <TextArea rows={2} value={draft.description || ''} onChange={(e) => set('description', e.target.value)} />
              </Field>
              <Field label="Üretim Alanları">
                <ObjectListEditor
                  value={draft.items || []}
                  onChange={(v) => set('items', v)}
                  addLabel="Alan Ekle"
                  fields={[
                    { key: 'icon', label: 'İkon Anahtarı', placeholder: 'zap / flask / map / gamepad' },
                    { key: 'title', label: 'Başlık' },
                    { key: 'desc', label: 'Açıklama', multiline: true },
                    { key: 'tag', label: 'Etiket' },
                  ]}
                />
              </Field>
            </>
          )}

          {section === 'contact' && (
            <>
              <Field label="Bölüm Başlığı">
                <TextInput value={draft.title || ''} onChange={(e) => set('title', e.target.value)} />
              </Field>
              <Field label="Açıklama">
                <TextArea rows={3} value={draft.description || ''} onChange={(e) => set('description', e.target.value)} />
              </Field>
              <div className="grid sm:grid-cols-2 gap-4">
                <Field label="E-posta">
                  <TextInput value={draft.email || ''} onChange={(e) => set('email', e.target.value)} />
                </Field>
                <Field label="Telefon">
                  <TextInput value={draft.phone || ''} onChange={(e) => set('phone', e.target.value)} />
                </Field>
              </div>
              <Field label="Fayda Maddeleri">
                <StringListEditor value={draft.bullets || []} onChange={(v) => set('bullets', v)} multiline addLabel="Madde Ekle" />
              </Field>
            </>
          )}

          {section === 'footer' && (
            <>
              <Field label="Alt Başlık">
                <TextInput value={draft.tagline || ''} onChange={(e) => set('tagline', e.target.value)} />
              </Field>
              <Field label="Kısa Tanıtım">
                <TextArea rows={3} value={draft.about || ''} onChange={(e) => set('about', e.target.value)} />
              </Field>
              <Field label="Telif Metni">
                <TextInput value={draft.copyright || ''} onChange={(e) => set('copyright', e.target.value)} />
              </Field>
              <Field label="Menü Linkleri">
                <ObjectListEditor
                  value={draft.links || []}
                  onChange={(v) => set('links', v)}
                  addLabel="Link Ekle"
                  fields={[
                    { key: 'label', label: 'Başlık' },
                    { key: 'href', label: 'Bağlantı', placeholder: '#kutuphane' },
                  ]}
                />
              </Field>
              <Field label="Sosyal Medya">
                <ObjectListEditor
                  value={draft.socials || []}
                  onChange={(v) => set('socials', v)}
                  addLabel="Bağlantı Ekle"
                  fields={[
                    { key: 'label', label: 'Etiket' },
                    { key: 'href', label: 'Bağlantı', placeholder: 'https://...' },
                  ]}
                />
              </Field>
            </>
          )}
        </div>
      </Panel>
    </div>
  );
}

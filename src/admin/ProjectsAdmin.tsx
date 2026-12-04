import { useEffect, useMemo, useState } from 'react';
import { Plus, Pencil, Trash2, X, Search, Loader2, ExternalLink, ShieldAlert } from 'lucide-react';
import { adminFetch } from '../context/AdminAuthContext';
import { Panel, Field, TextInput, TextArea, Select, Button, LoadingBlock, EmptyState, Notice } from './ui';
import type { Category, Project } from '../lib/types';

const EMPTY = {
  title: '',
  slug: '',
  spot: '',
  icerik: '',
  url: '',
  embed_url: '',
  thumb: '',
  icon: 'atom',
  tag: '',
  category_id: '',
  ders: '',
  sinif_duzeyleri: '',
  beceriler: '',
  tags: '',
  meta_desc: '',
  sira: 0,
  durum: 1,
  featured: 0,
};

export default function ProjectsAdmin() {
  const [rows, setRows] = useState<Project[]>([]);
  const [categories, setCategories] = useState<Category[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [form, setForm] = useState<any>(null);
  const [saving, setSaving] = useState(false);
  const [search, setSearch] = useState('');
  const [frameInfo, setFrameInfo] = useState<string>('');
  const [checking, setChecking] = useState(false);

  const load = async () => {
    setLoading(true);
    try {
      const data = await adminFetch('/api/projects?all=1&limit=100');
      setRows(data.rows || []);
    } catch (err: any) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    load();
    adminFetch('/api/categories')
      .then((d) => setCategories(d.rows || []))
      .catch(() => setCategories([]));
  }, []);

  const filtered = useMemo(() => {
    const q = search.trim().toLowerCase();
    if (!q) return rows;
    return rows.filter(
      (r) =>
        (r.title || '').toLowerCase().includes(q) ||
        (r.ders || '').toLowerCase().includes(q) ||
        (r.categories?.title || '').toLowerCase().includes(q),
    );
  }, [rows, search]);

  const openNew = () => {
    setForm({ ...EMPTY, category_id: categories[0]?.id || '' });
    setFrameInfo('');
  };

  const openEdit = (p: Project) => {
    setForm({
      ...EMPTY,
      ...p,
      category_id: p.category_id || '',
      thumb: p.thumb || '',
      embed_url: p.embed_url || '',
    });
    setFrameInfo('');
  };

  const save = async () => {
    if (!form) return;
    setSaving(true);
    setError('');
    try {
      const payload = { ...form };
      if (payload.category_id === '') payload.category_id = null;
      if (form.id) await adminFetch('/api/projects', { method: 'PUT', body: JSON.stringify(payload) });
      else await adminFetch('/api/projects', { method: 'POST', body: JSON.stringify(payload) });
      setForm(null);
      await load();
    } catch (err: any) {
      setError(err.message);
    } finally {
      setSaving(false);
    }
  };

  const remove = async (p: Project) => {
    if (!window.confirm(`“${p.title}” projesi silinsin mi?`)) return;
    try {
      await adminFetch('/api/projects', { method: 'DELETE', body: JSON.stringify({ id: p.id }) });
      await load();
    } catch (err: any) {
      setError(err.message);
    }
  };

  const checkFrame = async () => {
    const url = form?.embed_url || form?.url;
    if (!url) return;
    setChecking(true);
    setFrameInfo('');
    try {
      const res = await fetch(`/api/frame-check?url=${encodeURIComponent(url)}`);
      const data = await res.json();
      setFrameInfo(
        data.embeddable === false
          ? `Gömme engellendi: ${data.reason}`
          : data.embeddable === true
            ? `Gömme uygun. ${data.reason}`
            : data.reason,
      );
    } catch {
      setFrameInfo('Kontrol yapılamadı.');
    } finally {
      setChecking(false);
    }
  };

  const uploadThumb = async (file: File) => {
    const reader = new FileReader();
    reader.onload = async () => {
      const base64 = String(reader.result).split(',')[1];
      try {
        const data = await adminFetch('/api/upload', {
          method: 'POST',
          body: JSON.stringify({ fileName: file.name, fileBase64: base64, contentType: file.type, folder: 'projeler' }),
        });
        setForm((f: any) => ({ ...f, thumb: data.url }));
      } catch (err: any) {
        setError(err.message);
      }
    };
    reader.readAsDataURL(file);
  };

  return (
    <div className="space-y-5">
      {error && <Notice tone="error">{error}</Notice>}

      <Panel
        title="Portfoly Projeleri"
        description="Simülasyon, harita, zaman çizelgesi ve oyun içeriklerini buradan yönetin."
        actions={
          <>
            <div className="relative">
              <Search className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4" style={{ color: 'var(--text-subtle)' }} />
              <input
                value={search}
                onChange={(e) => setSearch(e.target.value)}
                placeholder="Ara..."
                className="input-base pl-9 pr-3 py-2 rounded-xl text-sm w-52"
              />
            </div>
            <Button onClick={openNew}>
              <Plus className="w-4 h-4" /> Yeni Proje
            </Button>
          </>
        }
      >
        {loading ? (
          <LoadingBlock />
        ) : filtered.length === 0 ? (
          <EmptyState title="Kayıt bulunamadı" description="Filtreyi değiştirin veya yeni bir proje ekleyin." />
        ) : (
          <div className="overflow-x-auto -mx-2 px-2">
            <table className="w-full text-sm min-w-[760px]">
              <thead>
                <tr className="text-left text-xs uppercase tracking-wider" style={{ color: 'var(--text-subtle)' }}>
                  <th className="py-2.5 pr-3 font-bold">Proje</th>
                  <th className="py-2.5 pr-3 font-bold">Kategori</th>
                  <th className="py-2.5 pr-3 font-bold">Ders</th>
                  <th className="py-2.5 pr-3 font-bold">Sıra</th>
                  <th className="py-2.5 pr-3 font-bold">Durum</th>
                  <th className="py-2.5 font-bold text-right">İşlemler</th>
                </tr>
              </thead>
              <tbody>
                {filtered.map((p) => (
                  <tr key={p.id} className="table-row border-t" style={{ borderColor: 'var(--border-color)' }}>
                    <td className="py-3 pr-3">
                      <div className="font-semibold" style={{ color: 'var(--text-main)' }}>
                        {p.title}
                      </div>
                      <a
                        href={p.url}
                        target="_blank"
                        rel="noreferrer"
                        className="text-xs inline-flex items-center gap-1 hover:underline"
                        style={{ color: 'var(--accent)' }}
                      >
                        <ExternalLink className="w-3 h-3" /> bağlantı
                      </a>
                    </td>
                    <td className="py-3 pr-3 text-xs" style={{ color: 'var(--text-muted)' }}>
                      {p.categories?.title || '—'}
                    </td>
                    <td className="py-3 pr-3 text-xs" style={{ color: 'var(--text-muted)' }}>
                      {p.ders || '—'}
                    </td>
                    <td className="py-3 pr-3 text-xs" style={{ color: 'var(--text-muted)' }}>
                      {p.sira}
                    </td>
                    <td className="py-3 pr-3">
                      <span
                        className="px-2.5 py-1 rounded-full text-[11px] font-bold"
                        style={{
                          backgroundColor: Number(p.durum) === 1 ? 'rgba(16,185,129,0.14)' : 'rgba(148,163,184,0.18)',
                          color: Number(p.durum) === 1 ? '#059669' : '#64748b',
                        }}
                      >
                        {Number(p.durum) === 1 ? 'Yayında' : 'Taslak'}
                      </span>
                    </td>
                    <td className="py-3 text-right">
                      <div className="inline-flex items-center gap-1.5">
                        <button type="button" onClick={() => openEdit(p)} className="p-2 rounded-lg btn-outline" aria-label="Düzenle">
                          <Pencil className="w-3.5 h-3.5" />
                        </button>
                        <button type="button" onClick={() => remove(p)} className="p-2 rounded-lg text-red-500 hover:bg-red-500/10" aria-label="Sil">
                          <Trash2 className="w-3.5 h-3.5" />
                        </button>
                      </div>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        )}
      </Panel>

      {form && (
        <div className="fixed inset-0 z-50 flex items-start justify-center overflow-y-auto p-3 sm:p-6" style={{ backgroundColor: 'rgba(6,11,25,0.72)' }}>
          <div className="w-full max-w-3xl rounded-2xl my-4" style={{ backgroundColor: 'var(--bg-surface)', border: '1px solid var(--border-color)' }}>
            <div className="flex items-center justify-between px-5 py-4 border-b" style={{ borderColor: 'var(--border-color)' }}>
              <h3 className="font-display font-bold text-lg" style={{ color: 'var(--text-main)' }}>
                {form.id ? 'Projeyi Düzenle' : 'Yeni Proje'}
              </h3>
              <button type="button" onClick={() => setForm(null)} className="p-2 rounded-lg btn-outline">
                <X className="w-4 h-4" />
              </button>
            </div>

            <div className="p-5 grid sm:grid-cols-2 gap-4">
              <div className="sm:col-span-2">
                <Field label="Başlık *">
                  <TextInput value={form.title} onChange={(e) => setForm({ ...form, title: e.target.value })} />
                </Field>
              </div>
              <Field label="Kısa Özet (kart açıklaması)">
                <TextArea rows={2} value={form.spot} onChange={(e) => setForm({ ...form, spot: e.target.value })} />
              </Field>
              <Field label="Etiket / Üst Başlık" hint="Kartın köşesinde görünür (örn: Elektrik & Devreler)">
                <TextInput value={form.tag} onChange={(e) => setForm({ ...form, tag: e.target.value })} />
              </Field>
              <Field label="Kategori">
                <Select value={form.category_id} onChange={(e) => setForm({ ...form, category_id: e.target.value })}>
                  <option value="">Kategori seçin</option>
                  {categories.map((c) => (
                    <option key={c.id} value={c.id}>
                      {c.title}
                    </option>
                  ))}
                </Select>
              </Field>
              <Field label="Ders" hint="Örn: Fizik, Kimya, Tarih, Türkçe">
                <TextInput value={form.ders} onChange={(e) => setForm({ ...form, ders: e.target.value })} />
              </Field>
              <Field label="Sınıf Düzeyleri" hint="Örn: 4-8. sınıf">
                <TextInput value={form.sinif_duzeyleri} onChange={(e) => setForm({ ...form, sinif_duzeyleri: e.target.value })} />
              </Field>
              <Field label="Maarif Becerileri" hint="Beceri odaklı kazanım notu">
                <TextInput value={form.beceriler} onChange={(e) => setForm({ ...form, beceriler: e.target.value })} />
              </Field>
              <Field label="İkon Anahtarı" hint="atom, zap, flask, map, gamepad, waves, circuit vb.">
                <TextInput value={form.icon} onChange={(e) => setForm({ ...form, icon: e.target.value })} />
              </Field>
              <div className="sm:col-span-2">
                <Field label="İçerik / Açıklama">
                  <TextArea rows={4} value={form.icerik} onChange={(e) => setForm({ ...form, icerik: e.target.value })} />
                </Field>
              </div>
              <Field label="Canlı Bağlantı (URL) *">
                <TextInput value={form.url} onChange={(e) => setForm({ ...form, url: e.target.value })} placeholder="https://..." />
              </Field>
              <Field label="Iframe / Gömme URL'si" hint="Boşsa canlı bağlantı kullanılır.">
                <TextInput value={form.embed_url} onChange={(e) => setForm({ ...form, embed_url: e.target.value })} />
              </Field>
              <div className="sm:col-span-2">
                <Field label="Kapak Görseli" hint="Görsel URL'si veya dosya yükleyin (PNG/JPG/WebP, max 8 MB).">
                  <div className="flex flex-col sm:flex-row gap-2">
                    <TextInput value={form.thumb} onChange={(e) => setForm({ ...form, thumb: e.target.value })} placeholder="/images/... veya https://" />
                    <label className="btn-outline px-4 py-2.5 rounded-xl text-sm font-semibold cursor-pointer flex items-center justify-center whitespace-nowrap">
                      Dosya Yükle
                      <input
                        type="file"
                        accept="image/*"
                        className="hidden"
                        onChange={(e) => {
                          const f = e.target.files?.[0];
                          if (f) uploadThumb(f);
                        }}
                      />
                    </label>
                  </div>
                </Field>
                {form.thumb && (
                  <img src={form.thumb} alt="" className="mt-2 h-24 rounded-lg object-cover border" style={{ borderColor: 'var(--border-color)' }} />
                )}
              </div>
              <Field label="SEO Açıklama">
                <TextInput value={form.meta_desc} onChange={(e) => setForm({ ...form, meta_desc: e.target.value })} />
              </Field>
              <Field label="Anahtar Kelimeler (virgülle)">
                <TextInput value={form.tags} onChange={(e) => setForm({ ...form, tags: e.target.value })} />
              </Field>
              <Field label="Sıra">
                <TextInput type="number" value={form.sira} onChange={(e) => setForm({ ...form, sira: Number(e.target.value) })} />
              </Field>
              <div className="flex items-end gap-4">
                <label className="flex items-center gap-2 text-sm font-semibold" style={{ color: 'var(--text-main)' }}>
                  <input
                    type="checkbox"
                    checked={Number(form.durum) === 1}
                    onChange={(e) => setForm({ ...form, durum: e.target.checked ? 1 : 0 })}
                  />
                  Yayında
                </label>
                <label className="flex items-center gap-2 text-sm font-semibold" style={{ color: 'var(--text-main)' }}>
                  <input
                    type="checkbox"
                    checked={Number(form.featured) === 1}
                    onChange={(e) => setForm({ ...form, featured: e.target.checked ? 1 : 0 })}
                  />
                  Öne çıkan
                </label>
              </div>

              <div className="sm:col-span-2 flex flex-wrap items-center gap-2">
                <Button type="button" variant="outline" onClick={checkFrame} disabled={checking}>
                  {checking ? <Loader2 className="w-4 h-4 animate-spin" /> : <ShieldAlert className="w-4 h-4" />}
                  Iframe Gömme Kontrolü
                </Button>
                {frameInfo && (
                  <span className="text-xs" style={{ color: 'var(--text-muted)' }}>
                    {frameInfo}
                  </span>
                )}
              </div>
            </div>

            <div className="flex items-center justify-end gap-2 px-5 py-4 border-t" style={{ borderColor: 'var(--border-color)' }}>
              <Button variant="outline" onClick={() => setForm(null)}>
                Vazgeç
              </Button>
              <Button onClick={save} disabled={saving}>
                {saving ? <Loader2 className="w-4 h-4 animate-spin" /> : null}
                Kaydet
              </Button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}

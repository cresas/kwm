import { useEffect, useState } from 'react';
import { Plus, Pencil, Trash2, Loader2, X } from 'lucide-react';
import { adminFetch } from '../context/AdminAuthContext';
import { Panel, Field, TextInput, TextArea, Select, Button, LoadingBlock, Notice } from './ui';
import type { Slide } from '../lib/types';

const EMPTY = { baslik: '', spot: '', url: '', button_text: 'İncele', gorsel: '', area: 'left', sira: 0, durum: 1 };

export default function SliderAdmin() {
  const [rows, setRows] = useState<Slide[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [form, setForm] = useState<any>(null);
  const [saving, setSaving] = useState(false);

  const load = async () => {
    setLoading(true);
    try {
      const data = await adminFetch('/api/slider?all=1');
      setRows(data.rows || []);
    } catch (err: any) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    load();
  }, []);

  const save = async () => {
    setSaving(true);
    setError('');
    try {
      if (form.id) await adminFetch('/api/slider', { method: 'PUT', body: JSON.stringify(form) });
      else await adminFetch('/api/slider', { method: 'POST', body: JSON.stringify(form) });
      setForm(null);
      await load();
    } catch (err: any) {
      setError(err.message);
    } finally {
      setSaving(false);
    }
  };

  const remove = async (s: Slide) => {
    if (!window.confirm('Bu slayt silinsin mi?')) return;
    try {
      await adminFetch('/api/slider', { method: 'DELETE', body: JSON.stringify({ id: s.id }) });
      await load();
    } catch (err: any) {
      setError(err.message);
    }
  };

  const uploadImage = async (file: File) => {
    const reader = new FileReader();
    reader.onload = async () => {
      const base64 = String(reader.result).split(',')[1];
      try {
        const data = await adminFetch('/api/upload', {
          method: 'POST',
          body: JSON.stringify({ fileName: file.name, fileBase64: base64, contentType: file.type, folder: 'slider' }),
        });
        setForm((f: any) => ({ ...f, gorsel: data.url }));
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
        title="Hero Slider"
        description="Vitrinin üst bölümündeki dönen içerik kartları. Slayt yoksa varsayılan hero metni kullanılır."
        actions={
          <Button onClick={() => setForm({ ...EMPTY })}>
            <Plus className="w-4 h-4" /> Yeni Slayt
          </Button>
        }
      >
        {loading ? (
          <LoadingBlock />
        ) : rows.length === 0 ? (
          <p className="text-sm" style={{ color: 'var(--text-muted)' }}>
            Henüz slayt yok.
          </p>
        ) : (
          <ul className="space-y-2">
            {rows.map((s) => (
              <li key={s.id} className="rounded-xl border p-3 flex items-center gap-3" style={{ borderColor: 'var(--border-color)' }}>
                {s.gorsel ? (
                  <img src={s.gorsel} alt="" className="w-16 h-12 rounded-lg object-cover" />
                ) : (
                  <div className="w-16 h-12 rounded-lg" style={{ background: 'linear-gradient(135deg, var(--accent), var(--accent-2))' }} />
                )}
                <div className="flex-1 min-w-0">
                  <div className="font-semibold text-sm truncate" style={{ color: 'var(--text-main)' }}>
                    {s.baslik}
                  </div>
                  <div className="text-xs truncate" style={{ color: 'var(--text-subtle)' }}>
                    {s.button_text || 'İncele'} · sıra {s.sira} · {Number(s.durum) === 1 ? 'aktif' : 'pasif'}
                  </div>
                </div>
                <button type="button" onClick={() => setForm({ ...s })} className="p-2 rounded-lg btn-outline" aria-label="Düzenle">
                  <Pencil className="w-3.5 h-3.5" />
                </button>
                <button type="button" onClick={() => remove(s)} className="p-2 rounded-lg text-red-500 hover:bg-red-500/10" aria-label="Sil">
                  <Trash2 className="w-3.5 h-3.5" />
                </button>
              </li>
            ))}
          </ul>
        )}
      </Panel>

      {form && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4" style={{ backgroundColor: 'rgba(6,11,25,0.72)' }}>
          <div className="w-full max-w-lg rounded-2xl p-6 space-y-4" style={{ backgroundColor: 'var(--bg-surface)', border: '1px solid var(--border-color)' }}>
            <div className="flex items-center justify-between">
              <h3 className="font-display font-bold text-lg" style={{ color: 'var(--text-main)' }}>
                {form.id ? 'Slaydı Düzenle' : 'Yeni Slayt'}
              </h3>
              <button type="button" onClick={() => setForm(null)} className="p-2 rounded-lg btn-outline">
                <X className="w-4 h-4" />
              </button>
            </div>
            <Field label="Başlık *">
              <TextInput value={form.baslik} onChange={(e) => setForm({ ...form, baslik: e.target.value })} />
            </Field>
            <Field label="Açıklama">
              <TextArea rows={3} value={form.spot} onChange={(e) => setForm({ ...form, spot: e.target.value })} />
            </Field>
            <div className="grid grid-cols-2 gap-4">
              <Field label="Buton Metni">
                <TextInput value={form.button_text} onChange={(e) => setForm({ ...form, button_text: e.target.value })} />
              </Field>
              <Field label="Bağlantı">
                <TextInput value={form.url} onChange={(e) => setForm({ ...form, url: e.target.value })} placeholder="#kutuphane" />
              </Field>
            </div>
            <Field label="Görsel" hint="URL veya dosya yükleyin">
              <div className="flex gap-2">
                <TextInput value={form.gorsel} onChange={(e) => setForm({ ...form, gorsel: e.target.value })} />
                <label className="btn-outline px-4 py-2.5 rounded-xl text-sm font-semibold cursor-pointer flex items-center whitespace-nowrap">
                  Yükle
                  <input
                    type="file"
                    accept="image/*"
                    className="hidden"
                    onChange={(e) => {
                      const f = e.target.files?.[0];
                      if (f) uploadImage(f);
                    }}
                  />
                </label>
              </div>
            </Field>
            <div className="grid grid-cols-2 gap-4">
              <Field label="Sıra">
                <TextInput type="number" value={form.sira} onChange={(e) => setForm({ ...form, sira: Number(e.target.value) })} />
              </Field>
              <Field label="Durum">
                <Select value={form.durum} onChange={(e) => setForm({ ...form, durum: Number(e.target.value) })}>
                  <option value={1}>Aktif</option>
                  <option value={0}>Pasif</option>
                </Select>
              </Field>
            </div>
            <div className="flex justify-end gap-2 pt-2">
              <Button variant="outline" onClick={() => setForm(null)}>
                Vazgeç
              </Button>
              <Button onClick={save} disabled={saving}>
                {saving && <Loader2 className="w-4 h-4 animate-spin" />}
                Kaydet
              </Button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}

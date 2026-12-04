import { useEffect, useState } from 'react';
import { Plus, Pencil, Trash2, Loader2 } from 'lucide-react';
import { adminFetch } from '../context/AdminAuthContext';
import { Panel, Field, TextInput, TextArea, Button, LoadingBlock, Notice } from './ui';
import type { Category } from '../lib/types';

const EMPTY = { title: '', slug: '', icon: 'atom', color: '#2563eb', description: '', sira: 0, durum: 1 };

export default function CategoriesAdmin() {
  const [rows, setRows] = useState<Category[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [form, setForm] = useState<any>(null);
  const [saving, setSaving] = useState(false);

  const load = async () => {
    setLoading(true);
    try {
      const data = await adminFetch('/api/categories');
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
      if (form.id) await adminFetch('/api/categories', { method: 'PUT', body: JSON.stringify(form) });
      else await adminFetch('/api/categories', { method: 'POST', body: JSON.stringify(form) });
      setForm(null);
      await load();
    } catch (err: any) {
      setError(err.message);
    } finally {
      setSaving(false);
    }
  };

  const remove = async (c: Category) => {
    if (!window.confirm(`“${c.title}” kategorisi silinsin mi?`)) return;
    try {
      await adminFetch('/api/categories', { method: 'DELETE', body: JSON.stringify({ id: c.id }) });
      await load();
    } catch (err: any) {
      setError(err.message);
    }
  };

  return (
    <div className="space-y-5">
      {error && <Notice tone="error">{error}</Notice>}

      <Panel
        title="Portfoly Kategorileri"
        description="Ziyaretçiler vitrindeki projeleri bu kategorilere göre filtreler."
        actions={
          <Button onClick={() => setForm({ ...EMPTY })}>
            <Plus className="w-4 h-4" /> Yeni Kategori
          </Button>
        }
      >
        {loading ? (
          <LoadingBlock />
        ) : rows.length === 0 ? (
          <p className="text-sm" style={{ color: 'var(--text-muted)' }}>
            Henüz kategori yok.
          </p>
        ) : (
          <ul className="space-y-2">
            {rows.map((c) => (
              <li key={c.id} className="rounded-xl border p-3 flex items-center gap-3" style={{ borderColor: 'var(--border-color)' }}>
                <span className="w-9 h-9 rounded-lg flex items-center justify-center text-xs font-bold text-white" style={{ backgroundColor: c.color || '#2563eb' }}>
                  {c.icon?.slice(0, 2).toUpperCase()}
                </span>
                <div className="flex-1 min-w-0">
                  <div className="font-semibold text-sm truncate" style={{ color: 'var(--text-main)' }}>
                    {c.title} <span className="text-xs font-normal" style={{ color: 'var(--text-subtle)' }}>· {c.slug}</span>
                  </div>
                  <div className="text-xs" style={{ color: 'var(--text-subtle)' }}>
                    {c.projectCount || 0} proje · sıra {c.sira} · {Number(c.durum) === 1 ? 'aktif' : 'pasif'}
                  </div>
                </div>
                <button type="button" onClick={() => setForm({ ...c })} className="p-2 rounded-lg btn-outline" aria-label="Düzenle">
                  <Pencil className="w-3.5 h-3.5" />
                </button>
                <button type="button" onClick={() => remove(c)} className="p-2 rounded-lg text-red-500 hover:bg-red-500/10" aria-label="Sil">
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
            <h3 className="font-display font-bold text-lg" style={{ color: 'var(--text-main)' }}>
              {form.id ? 'Kategoriyi Düzenle' : 'Yeni Kategori'}
            </h3>
            <Field label="Başlık *">
              <TextInput value={form.title} onChange={(e) => setForm({ ...form, title: e.target.value })} />
            </Field>
            <Field label="Slug" hint="Boş bırakılırsa başlıktan üretilir.">
              <TextInput value={form.slug} onChange={(e) => setForm({ ...form, slug: e.target.value })} />
            </Field>
            <div className="grid grid-cols-2 gap-4">
              <Field label="İkon Anahtarı" hint="atom, zap, flask, map, gamepad">
                <TextInput value={form.icon} onChange={(e) => setForm({ ...form, icon: e.target.value })} />
              </Field>
              <Field label="Renk">
                <input
                  type="color"
                  value={form.color || '#2563eb'}
                  onChange={(e) => setForm({ ...form, color: e.target.value })}
                  className="w-full h-10 rounded-lg cursor-pointer"
                />
              </Field>
            </div>
            <Field label="Açıklama">
              <TextArea rows={2} value={form.description} onChange={(e) => setForm({ ...form, description: e.target.value })} />
            </Field>
            <div className="grid grid-cols-2 gap-4">
              <Field label="Sıra">
                <TextInput type="number" value={form.sira} onChange={(e) => setForm({ ...form, sira: Number(e.target.value) })} />
              </Field>
              <div className="flex items-end pb-2">
                <label className="flex items-center gap-2 text-sm font-semibold" style={{ color: 'var(--text-main)' }}>
                  <input
                    type="checkbox"
                    checked={Number(form.durum) === 1}
                    onChange={(e) => setForm({ ...form, durum: e.target.checked ? 1 : 0 })}
                  />
                  Aktif
                </label>
              </div>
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

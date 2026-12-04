import { useEffect, useState } from 'react';
import { Plus, Pencil, Trash2, Loader2, X } from 'lucide-react';
import { adminFetch } from '../context/AdminAuthContext';
import { Panel, Field, TextInput, TextArea, Button, LoadingBlock, Notice } from './ui';
import type { PageRow } from '../lib/types';

const EMPTY = { slug: '', baslik: '', spot: '', icerik: '', meta_desc: '', tags: '', sira: 0, durum: 1 };

export default function PagesAdmin() {
  const [rows, setRows] = useState<PageRow[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [form, setForm] = useState<any>(null);
  const [saving, setSaving] = useState(false);

  const load = async () => {
    setLoading(true);
    try {
      const data = await adminFetch('/api/pages?all=1');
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
      if (form.id) await adminFetch('/api/pages', { method: 'PUT', body: JSON.stringify(form) });
      else await adminFetch('/api/pages', { method: 'POST', body: JSON.stringify(form) });
      setForm(null);
      await load();
    } catch (err: any) {
      setError(err.message);
    } finally {
      setSaving(false);
    }
  };

  const remove = async (p: PageRow) => {
    if (!window.confirm(`“${p.baslik}” sayfası silinsin mi?`)) return;
    try {
      await adminFetch('/api/pages', { method: 'DELETE', body: JSON.stringify({ id: p.id }) });
      await load();
    } catch (err: any) {
      setError(err.message);
    }
  };

  return (
    <div className="space-y-5">
      {error && <Notice tone="error">{error}</Notice>}

      <Panel
        title="Sayfa Yönetimi"
        description="Kurumsal metinler, SSS ve hizmet açıklamaları gibi statik içerik sayfaları."
        actions={
          <Button onClick={() => setForm({ ...EMPTY })}>
            <Plus className="w-4 h-4" /> Yeni Sayfa
          </Button>
        }
      >
        {loading ? (
          <LoadingBlock />
        ) : rows.length === 0 ? (
          <p className="text-sm" style={{ color: 'var(--text-muted)' }}>
            Henüz sayfa yok.
          </p>
        ) : (
          <ul className="space-y-2">
            {rows.map((p) => (
              <li key={p.id} className="rounded-xl border p-3 flex items-center gap-3" style={{ borderColor: 'var(--border-color)' }}>
                <div className="flex-1 min-w-0">
                  <div className="font-semibold text-sm truncate" style={{ color: 'var(--text-main)' }}>
                    {p.baslik} <span className="text-xs font-normal" style={{ color: 'var(--text-subtle)' }}>· /{p.slug}</span>
                  </div>
                  <div className="text-xs truncate" style={{ color: 'var(--text-subtle)' }}>
                    {p.spot}
                  </div>
                </div>
                <button type="button" onClick={() => setForm({ ...p })} className="p-2 rounded-lg btn-outline" aria-label="Düzenle">
                  <Pencil className="w-3.5 h-3.5" />
                </button>
                <button type="button" onClick={() => remove(p)} className="p-2 rounded-lg text-red-500 hover:bg-red-500/10" aria-label="Sil">
                  <Trash2 className="w-3.5 h-3.5" />
                </button>
              </li>
            ))}
          </ul>
        )}
      </Panel>

      {form && (
        <div className="fixed inset-0 z-50 flex items-start justify-center overflow-y-auto p-4" style={{ backgroundColor: 'rgba(6,11,25,0.72)' }}>
          <div className="w-full max-w-2xl rounded-2xl p-6 space-y-4 my-6" style={{ backgroundColor: 'var(--bg-surface)', border: '1px solid var(--border-color)' }}>
            <div className="flex items-center justify-between">
              <h3 className="font-display font-bold text-lg" style={{ color: 'var(--text-main)' }}>
                {form.id ? 'Sayfayı Düzenle' : 'Yeni Sayfa'}
              </h3>
              <button type="button" onClick={() => setForm(null)} className="p-2 rounded-lg btn-outline">
                <X className="w-4 h-4" />
              </button>
            </div>
            <div className="grid sm:grid-cols-2 gap-4">
              <Field label="Başlık *">
                <TextInput value={form.baslik} onChange={(e) => setForm({ ...form, baslik: e.target.value })} />
              </Field>
              <Field label="Slug" hint="Örn: hakkimizda">
                <TextInput value={form.slug} onChange={(e) => setForm({ ...form, slug: e.target.value })} />
              </Field>
            </div>
            <Field label="Özet">
              <TextInput value={form.spot} onChange={(e) => setForm({ ...form, spot: e.target.value })} />
            </Field>
            <Field label="İçerik">
              <TextArea rows={8} value={form.icerik} onChange={(e) => setForm({ ...form, icerik: e.target.value })} />
            </Field>
            <div className="grid sm:grid-cols-2 gap-4">
              <Field label="SEO Açıklama">
                <TextInput value={form.meta_desc} onChange={(e) => setForm({ ...form, meta_desc: e.target.value })} />
              </Field>
              <Field label="Etiketler">
                <TextInput value={form.tags} onChange={(e) => setForm({ ...form, tags: e.target.value })} />
              </Field>
            </div>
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
                  Yayında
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

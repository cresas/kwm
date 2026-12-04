import { Plus, Trash2, GripVertical } from 'lucide-react';
import { TextInput, TextArea } from './ui';

export function StringListEditor({
  value,
  onChange,
  placeholder,
  addLabel = 'Ekle',
  multiline = false,
}: {
  value: string[];
  onChange: (next: string[]) => void;
  placeholder?: string;
  addLabel?: string;
  multiline?: boolean;
}) {
  const list = Array.isArray(value) ? value : [];
  return (
    <div className="space-y-2">
      {list.map((item, i) => (
        <div key={i} className="flex gap-2 items-start">
          <span className="mt-2.5 text-slate-400 shrink-0">
            <GripVertical className="w-4 h-4" />
          </span>
          {multiline ? (
            <TextArea rows={2} value={item} onChange={(e) => onChange(list.map((v, j) => (j === i ? e.target.value : v)))} />
          ) : (
            <TextInput value={item} onChange={(e) => onChange(list.map((v, j) => (j === i ? e.target.value : v)))} placeholder={placeholder} />
          )}
          <button
            type="button"
            onClick={() => onChange(list.filter((_, j) => j !== i))}
            className="p-2.5 rounded-lg text-red-500 hover:bg-red-500/10 shrink-0"
            aria-label="Sil"
          >
            <Trash2 className="w-4 h-4" />
          </button>
        </div>
      ))}
      <button
        type="button"
        onClick={() => onChange([...list, ''])}
        className="inline-flex items-center gap-1.5 text-xs font-semibold px-3 py-2 rounded-lg btn-outline"
      >
        <Plus className="w-3.5 h-3.5" /> {addLabel}
      </button>
    </div>
  );
}

export function ObjectListEditor<T extends Record<string, any>>({
  value,
  onChange,
  fields,
  addLabel = 'Ekle',
}: {
  value: T[];
  onChange: (next: T[]) => void;
  fields: { key: string; label: string; multiline?: boolean; placeholder?: string }[];
  addLabel?: string;
}) {
  const list = Array.isArray(value) ? value : [];
  const update = (i: number, key: string, val: string) =>
    onChange(list.map((item, j) => (j === i ? { ...item, [key]: val } : item)));

  return (
    <div className="space-y-3">
      {list.map((item, i) => (
        <div key={i} className="rounded-xl border p-3 space-y-2" style={{ borderColor: 'var(--border-color)' }}>
          <div className="flex items-center justify-between">
            <span className="text-[11px] font-bold uppercase tracking-wider" style={{ color: 'var(--text-subtle)' }}>
              #{i + 1}
            </span>
            <button
              type="button"
              onClick={() => onChange(list.filter((_, j) => j !== i))}
              className="p-1.5 rounded-lg text-red-500 hover:bg-red-500/10"
              aria-label="Sil"
            >
              <Trash2 className="w-4 h-4" />
            </button>
          </div>
          {fields.map((f) => (
            <div key={f.key}>
              <label className="block text-[11px] font-bold uppercase tracking-wider mb-1" style={{ color: 'var(--text-subtle)' }}>
                {f.label}
              </label>
              {f.multiline ? (
                <TextArea rows={3} value={item[f.key] ?? ''} placeholder={f.placeholder} onChange={(e) => update(i, f.key, e.target.value)} />
              ) : (
                <TextInput value={item[f.key] ?? ''} placeholder={f.placeholder} onChange={(e) => update(i, f.key, e.target.value)} />
              )}
            </div>
          ))}
        </div>
      ))}
      <button
        type="button"
        onClick={() => onChange([...list, fields.reduce((acc, f) => ({ ...acc, [f.key]: '' }), {}) as T])}
        className="inline-flex items-center gap-1.5 text-xs font-semibold px-3 py-2 rounded-lg btn-outline"
      >
        <Plus className="w-3.5 h-3.5" /> {addLabel}
      </button>
    </div>
  );
}

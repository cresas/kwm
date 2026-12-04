import type { ReactNode } from 'react';

export function Panel({ title, description, actions, children }: { title: string; description?: string; actions?: ReactNode; children: ReactNode }) {
  return (
    <section className="rounded-2xl border p-5 sm:p-6" style={{ backgroundColor: 'var(--bg-surface)', borderColor: 'var(--border-color)' }}>
      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3 mb-5">
        <div>
          <h2 className="font-display font-bold text-lg" style={{ color: 'var(--text-main)' }}>
            {title}
          </h2>
          {description && (
            <p className="text-sm mt-1" style={{ color: 'var(--text-muted)' }}>
              {description}
            </p>
          )}
        </div>
        {actions && <div className="flex flex-wrap items-center gap-2">{actions}</div>}
      </div>
      {children}
    </section>
  );
}

export function Field({ label, hint, error, children }: { label: string; hint?: string; error?: string; children: ReactNode }) {
  return (
    <label className="block">
      <span className="block text-xs font-bold uppercase tracking-wider mb-1.5" style={{ color: 'var(--text-muted)' }}>
        {label}
      </span>
      {children}
      {hint && !error && (
        <span className="block text-[11px] mt-1" style={{ color: 'var(--text-subtle)' }}>
          {hint}
        </span>
      )}
      {error && (
        <span className="block text-[11px] mt-1 font-medium" style={{ color: '#dc2626' }}>
          {error}
        </span>
      )}
    </label>
  );
}

export function TextInput(props: React.InputHTMLAttributes<HTMLInputElement>) {
  return <input {...props} className={`input-base w-full px-3.5 py-2.5 rounded-xl text-sm ${props.className || ''}`} />;
}

export function TextArea(props: React.TextareaHTMLAttributes<HTMLTextAreaElement>) {
  return <textarea {...props} className={`input-base w-full px-3.5 py-2.5 rounded-xl text-sm ${props.className || ''}`} />;
}

export function Select(props: React.SelectHTMLAttributes<HTMLSelectElement>) {
  return <select {...props} className={`input-base w-full px-3.5 py-2.5 rounded-xl text-sm ${props.className || ''}`} />;
}

export function Button({
  children,
  variant = 'primary',
  className = '',
  ...props
}: React.ButtonHTMLAttributes<HTMLButtonElement> & { variant?: 'primary' | 'outline' | 'ghost' | 'danger' }) {
  const styles: Record<string, string> = {
    primary: 'btn-primary',
    outline: 'btn-outline',
    ghost: 'px-3.5 py-2 rounded-xl text-sm font-semibold',
    danger: 'px-3.5 py-2 rounded-xl text-sm font-semibold text-white bg-red-600 hover:bg-red-700',
  };
  return (
    <button
      {...props}
      className={`${styles[variant]} cursor-pointer disabled:opacity-60 disabled:cursor-not-allowed transition-all ${className}`}
    >
      {children}
    </button>
  );
}

export function StatusPill({ status }: { status: number }) {
  const map: Record<number, { label: string; color: string }> = {
    0: { label: 'Yeni', color: '#f59e0b' },
    1: { label: 'Okundu', color: '#3b82f6' },
    2: { label: 'Arşiv', color: '#64748b' },
  };
  const s = map[status] || map[0];
  return (
    <span className="px-2.5 py-1 rounded-full text-[11px] font-bold" style={{ backgroundColor: `${s.color}22`, color: s.color }}>
      {s.label}
    </span>
  );
}

export function LoadingBlock({ label = 'Yükleniyor...' }: { label?: string }) {
  return (
    <div className="flex items-center justify-center gap-3 py-12" style={{ color: 'var(--text-muted)' }}>
      <span className="w-4 h-4 rounded-full border-2 border-current border-t-transparent animate-spin" />
      <span className="text-sm">{label}</span>
    </div>
  );
}

export function EmptyState({ title, description }: { title: string; description?: string }) {
  return (
    <div className="text-center py-12 rounded-2xl border" style={{ backgroundColor: 'var(--bg-main)', borderColor: 'var(--border-color)' }}>
      <p className="font-display font-bold" style={{ color: 'var(--text-main)' }}>
        {title}
      </p>
      {description && (
        <p className="text-sm mt-1" style={{ color: 'var(--text-muted)' }}>
          {description}
        </p>
      )}
    </div>
  );
}

export function Notice({ tone = 'info', children }: { tone?: 'info' | 'success' | 'error' | 'warn'; children: ReactNode }) {
  const colors: Record<string, string> = {
    info: 'rgba(59,130,246,0.08)|rgba(59,130,246,0.3)|#2563eb',
    success: 'rgba(16,185,129,0.08)|rgba(16,185,129,0.3)|#059669',
    error: 'rgba(239,68,68,0.08)|rgba(239,68,68,0.3)|#dc2626',
    warn: 'rgba(245,158,11,0.08)|rgba(245,158,11,0.35)|#d97706',
  };
  const [bg, border, color] = colors[tone].split('|');
  return (
    <div className="rounded-xl border px-4 py-3 text-sm" style={{ backgroundColor: bg, borderColor: border, color }}>
      {children}
    </div>
  );
}

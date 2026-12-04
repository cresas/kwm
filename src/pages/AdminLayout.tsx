import { useState } from 'react';
import { Link, NavLink, Navigate, Outlet, useLocation } from 'react-router-dom';
import {
  Atom, LayoutDashboard, Boxes, Tags, Images, FileText, Inbox, Settings, Table2, ShieldCheck,
  LogOut, Menu, X, ExternalLink, Loader2, KeyRound,
} from 'lucide-react';
import { useAdminAuth } from '../context/AdminAuthContext';

const NAV = [
  { to: '/admin', label: 'Genel Bakış', icon: LayoutDashboard, end: true },
  { to: '/admin/projects', label: 'Projeler', icon: Boxes },
  { to: '/admin/categories', label: 'Kategoriler', icon: Tags },
  { to: '/admin/slider', label: 'Hero Slider', icon: Images },
  { to: '/admin/pages', label: 'Sayfalar', icon: FileText },
  { to: '/admin/inbox', label: 'Gelen Kutusu', icon: Inbox },
  { to: '/admin/settings', label: 'Site Ayarları', icon: Settings },
  { to: '/admin/sheets', label: 'Google E-Tablolar', icon: Table2 },
  { to: '/admin/security', label: 'Güvenlik', icon: ShieldCheck },
];

export default function AdminLayout() {
  const { user, token, loading, logout } = useAdminAuth();
  const [open, setOpen] = useState(false);
  const location = useLocation();

  if (loading) {
    return (
      <div className="min-h-screen flex items-center justify-center" style={{ backgroundColor: 'var(--bg-main)' }}>
        <Loader2 className="w-6 h-6 animate-spin" style={{ color: 'var(--accent)' }} />
      </div>
    );
  }
  if (!token || !user) return <Navigate to="/admin/login" replace />;
  if (user.mustChangePassword) return <ForcePasswordChange />;

  const sidebar = (
    <div className="flex flex-col h-full">
      <Link to="/admin" className="flex items-center gap-3 px-5 py-5 border-b" style={{ borderColor: 'var(--border-color)' }}>
        <div
          className="w-10 h-10 rounded-xl flex items-center justify-center text-white"
          style={{ background: 'linear-gradient(135deg, var(--accent), var(--accent-2))' }}
        >
          <Atom className="w-5 h-5" />
        </div>
        <div>
          <div className="font-display font-extrabold text-base leading-none" style={{ color: 'var(--text-main)' }}>
            E-dijitalim
          </div>
          <div className="text-[11px] mt-1" style={{ color: 'var(--text-subtle)' }}>
            Yönetim Paneli
          </div>
        </div>
      </Link>

      <nav className="flex-1 overflow-y-auto p-3 space-y-1">
        {NAV.map((item) => (
          <NavLink
            key={item.to}
            to={item.to}
            end={item.end}
            onClick={() => setOpen(false)}
            className={({ isActive }) => `admin-nav-item flex items-center gap-3 px-3.5 py-2.5 rounded-xl text-sm font-semibold ${isActive ? 'active' : ''}`}
          >
            <item.icon className="w-4 h-4" />
            {item.label}
          </NavLink>
        ))}
      </nav>

      <div className="p-3 border-t space-y-2" style={{ borderColor: 'var(--border-color)' }}>
        <a
          href="/"
          target="_blank"
          rel="noreferrer"
          className="flex items-center gap-3 px-3.5 py-2.5 rounded-xl text-sm font-semibold admin-nav-item"
        >
          <ExternalLink className="w-4 h-4" />
          Vitri Önizleme
        </a>
        <button
          type="button"
          onClick={() => logout()}
          className="w-full flex items-center gap-3 px-3.5 py-2.5 rounded-xl text-sm font-semibold admin-nav-item text-red-500"
        >
          <LogOut className="w-4 h-4" />
          Çıkış Yap
        </button>
      </div>
    </div>
  );

  return (
    <div className="min-h-screen flex" style={{ backgroundColor: 'var(--bg-main)' }}>
      <aside
        className="hidden lg:flex w-64 shrink-0 flex-col border-r sticky top-0 h-screen"
        style={{ backgroundColor: 'var(--bg-surface)', borderColor: 'var(--border-color)' }}
      >
        {sidebar}
      </aside>

      {open && (
        <div className="lg:hidden fixed inset-0 z-50 flex">
          <div className="w-72 h-full border-r" style={{ backgroundColor: 'var(--bg-surface)', borderColor: 'var(--border-color)' }}>
            {sidebar}
          </div>
          <button type="button" onClick={() => setOpen(false)} className="flex-1" aria-label="Kapat">
            <X className="w-5 h-5" />
          </button>
        </div>
      )}

      <div className="flex-1 min-w-0">
        <header
          className="sticky top-0 z-30 glass-nav px-4 sm:px-6 py-3 flex items-center justify-between gap-3"
          style={{ borderColor: 'var(--border-color)' }}
        >
          <button
            type="button"
            onClick={() => setOpen(true)}
            className="lg:hidden p-2.5 rounded-xl"
            style={{ border: '1px solid var(--border-color)', backgroundColor: 'var(--bg-surface)', color: 'var(--text-main)' }}
            aria-label="Menü"
          >
            <Menu className="w-5 h-5" />
          </button>
          <div className="hidden lg:block">
            <h1 className="font-display font-bold text-lg" style={{ color: 'var(--text-main)' }}>
              {NAV.find((n) => (n.end ? location.pathname === n.to : location.pathname.startsWith(n.to)))?.label || 'Yönetim Paneli'}
            </h1>
            <p className="text-xs" style={{ color: 'var(--text-subtle)' }}>
              Oturum: {user.username} · {user.isim}
            </p>
          </div>
          <div className="flex items-center gap-2">
            <Link to="/" className="text-xs font-semibold px-3 py-2 rounded-lg btn-outline">
              Siteyi Gör
            </Link>
          </div>
        </header>

        <main className="p-4 sm:p-6 lg:p-8 max-w-6xl mx-auto">
          <Outlet />
        </main>
      </div>
    </div>
  );
}

function ForcePasswordChange() {
  const { user, token, setSession } = useAdminAuth();
  const [current, setCurrent] = useState('');
  const [next, setNext] = useState('');
  const [repeat, setRepeat] = useState('');
  const [error, setError] = useState('');
  const [busy, setBusy] = useState(false);

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError('');
    if (next.length < 8) return setError('Yeni şifre en az 8 karakter olmalıdır.');
    if (next !== repeat) return setError('Yeni şifreler eşleşmiyor.');
    setBusy(true);
    try {
      const res = await fetch('/api/auth', {
        method: 'PUT',
        headers: {
          'Content-Type': 'application/json',
          ...(token ? { Authorization: `Bearer ${token}` } : {}),
        },
        body: JSON.stringify({ currentPassword: current, newPassword: next }),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) {
        if (res.status === 401) {
          localStorage.removeItem('edijtalim-admin-token');
          localStorage.removeItem('edijtalim-admin-user');
          window.dispatchEvent(new Event('admin-session-expired'));
          throw new Error('Oturumunuz sona erdi. Lütfen tekrar giriş yapın.');
        }
        throw new Error(data.error || 'Şifre değiştirilemedi');
      }
      setSession(data.token, { ...(user as any), mustChangePassword: false });
    } catch (err: any) {
      setError(err.message || 'Şifre değiştirilemedi');
    } finally {
      setBusy(false);
    }
  };

  return (
    <div className="min-h-screen flex items-center justify-center px-4" style={{ backgroundColor: 'var(--bg-main)' }}>
      <form
        onSubmit={submit}
        className="w-full max-w-md rounded-2xl border p-6 sm:p-8 space-y-4"
        style={{ backgroundColor: 'var(--bg-surface)', borderColor: 'var(--border-color)' }}
      >
        <div className="flex items-center gap-3 mb-2">
          <div className="w-11 h-11 rounded-xl flex items-center justify-center text-white" style={{ background: 'linear-gradient(135deg, var(--accent), var(--accent-2))' }}>
            <KeyRound className="w-5 h-5" />
          </div>
          <div>
            <h1 className="font-display font-bold text-lg" style={{ color: 'var(--text-main)' }}>
              Şifrenizi güncelleyin
            </h1>
            <p className="text-xs" style={{ color: 'var(--text-subtle)' }}>
              Güvenlik için ilk girişte şifre değişikliği zorunludur.
            </p>
          </div>
        </div>

        <input
          type="password"
          value={current}
          onChange={(e) => setCurrent(e.target.value)}
          placeholder="Mevcut şifre"
          className="input-base w-full px-4 py-3 rounded-xl text-sm"
        />
        <input
          type="password"
          value={next}
          onChange={(e) => setNext(e.target.value)}
          placeholder="Yeni şifre (en az 8 karakter)"
          className="input-base w-full px-4 py-3 rounded-xl text-sm"
        />
        <input
          type="password"
          value={repeat}
          onChange={(e) => setRepeat(e.target.value)}
          placeholder="Yeni şifre (tekrar)"
          className="input-base w-full px-4 py-3 rounded-xl text-sm"
        />

        {error && (
          <div className="text-sm rounded-xl border px-4 py-3" style={{ backgroundColor: 'rgba(239,68,68,0.08)', borderColor: 'rgba(239,68,68,0.3)', color: '#dc2626' }}>
            {error}
          </div>
        )}

        <button type="submit" disabled={busy} className="w-full py-3 rounded-xl btn-primary font-semibold text-sm flex items-center justify-center gap-2">
          {busy && <Loader2 className="w-4 h-4 animate-spin" />}
          Şifreyi Kaydet ve Devam Et
        </button>
      </form>
    </div>
  );
}

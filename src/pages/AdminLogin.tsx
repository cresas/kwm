import { useState } from 'react';
import { Navigate } from 'react-router-dom';
import { Atom, ShieldCheck, Loader2, Eye, EyeOff, AlertCircle } from 'lucide-react';
import { useAdminAuth } from '../context/AdminAuthContext';

export default function AdminLogin() {
  const { user, login, loading } = useAdminAuth();
  const [username, setUsername] = useState('admin');
  const [password, setPassword] = useState('');
  const [show, setShow] = useState(false);
  const [error, setError] = useState('');
  const [busy, setBusy] = useState(false);

  if (!loading && user) return <Navigate to="/admin" replace />;

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError('');
    setBusy(true);
    try {
      await login(username.trim(), password);
    } catch (err: any) {
      setError(err.message || 'Giriş başarısız');
    } finally {
      setBusy(false);
    }
  };

  return (
    <div className="min-h-screen flex items-center justify-center px-4 py-10" style={{ backgroundColor: 'var(--bg-main)' }}>
      <div className="w-full max-w-md">
        <div className="flex items-center justify-center gap-3 mb-7">
          <div
            className="w-11 h-11 rounded-xl flex items-center justify-center text-white shadow-lg"
            style={{ background: 'linear-gradient(135deg, var(--accent), var(--accent-2))' }}
          >
            <Atom className="w-6 h-6" />
          </div>
          <div>
            <div className="font-display font-extrabold text-xl" style={{ color: 'var(--text-main)' }}>
              E-dijitalim Yönetim Paneli
            </div>
            <div className="text-xs" style={{ color: 'var(--text-subtle)' }}>
              Güvenli yönetim oturumu
            </div>
          </div>
        </div>

        <form
          onSubmit={submit}
          className="rounded-2xl border p-6 sm:p-8 space-y-5"
          style={{ backgroundColor: 'var(--bg-surface)', borderColor: 'var(--border-color)' }}
        >
          <div>
            <label className="block text-xs font-bold uppercase tracking-wider mb-1.5" style={{ color: 'var(--text-muted)' }}>
              Kullanıcı Adı
            </label>
            <input
              type="text"
              value={username}
              onChange={(e) => setUsername(e.target.value)}
              autoComplete="username"
              className="input-base w-full px-4 py-3 rounded-xl text-sm"
            />
          </div>
          <div>
            <label className="block text-xs font-bold uppercase tracking-wider mb-1.5" style={{ color: 'var(--text-muted)' }}>
              Şifre
            </label>
            <div className="relative">
              <input
                type={show ? 'text' : 'password'}
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                autoComplete="current-password"
                className="input-base w-full px-4 py-3 pr-11 rounded-xl text-sm"
              />
              <button
                type="button"
                onClick={() => setShow((v) => !v)}
                className="absolute right-3 top-1/2 -translate-y-1/2 p-1"
                style={{ color: 'var(--text-subtle)' }}
                aria-label="Şifreyi göster"
              >
                {show ? <EyeOff className="w-4 h-4" /> : <Eye className="w-4 h-4" />}
              </button>
            </div>
          </div>

          {error && (
            <div
              className="flex items-start gap-2 rounded-xl border px-4 py-3 text-sm"
              style={{ backgroundColor: 'rgba(239,68,68,0.08)', borderColor: 'rgba(239,68,68,0.3)', color: '#dc2626' }}
            >
              <AlertCircle className="w-4 h-4 mt-0.5 shrink-0" />
              {error}
            </div>
          )}

          <button type="submit" disabled={busy} className="w-full py-3.5 rounded-xl btn-primary font-semibold text-sm flex items-center justify-center gap-2 disabled:opacity-70">
            {busy ? <Loader2 className="w-4 h-4 animate-spin" /> : <ShieldCheck className="w-4 h-4" />}
            Giriş Yap
          </button>

          <div className="text-xs text-center" style={{ color: 'var(--text-subtle)' }}>
            İlk kurulum kimlik bilgileri: <code className="font-semibold">admin</code> /{' '}
            <code className="font-semibold">edijtalim2026</code> — ilk girişte şifre değişikliği zorunludur.
          </div>
        </form>

        <a href="/" className="block text-center mt-6 text-sm hover:underline" style={{ color: 'var(--text-muted)' }}>
          ← Vitrine dön
        </a>
      </div>
    </div>
  );
}

import { useState } from 'react';
import { KeyRound, Loader2, ShieldCheck, LogOut } from 'lucide-react';
import { adminFetch, useAdminAuth } from '../context/AdminAuthContext';
import { Panel, Field, TextInput, Button, Notice } from './ui';

export default function SecurityAdmin() {
  const { user, setSession, logout } = useAdminAuth();
  const [current, setCurrent] = useState('');
  const [next, setNext] = useState('');
  const [repeat, setRepeat] = useState('');
  const [error, setError] = useState('');
  const [okMsg, setOkMsg] = useState('');
  const [busy, setBusy] = useState(false);

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError('');
    setOkMsg('');
    if (next.length < 8) return setError('Yeni şifre en az 8 karakter olmalıdır.');
    if (next !== repeat) return setError('Yeni şifreler eşleşmiyor.');
    setBusy(true);
    try {
      const res = await adminFetch('/api/auth', {
        method: 'PUT',
        body: JSON.stringify({ currentPassword: current, newPassword: next }),
      });
      setSession(res.token, { ...(user as any), mustChangePassword: false });
      setOkMsg('Şifreniz güncellendi. Diğer oturumlar kapatıldı.');
      setCurrent('');
      setNext('');
      setRepeat('');
    } catch (err: any) {
      setError(err.message || 'Şifre değiştirilemedi');
    } finally {
      setBusy(false);
    }
  };

  return (
    <div className="space-y-6 max-w-2xl">
      <Panel title="Şifre Değiştir" description="Yönetici hesabınızın şifresi sunucu tarafında scrypt+salt ile saklanır; istemciye veya herkese açık veri depolarına yazılmaz.">
        <form onSubmit={submit} className="space-y-4">
          <Field label="Mevcut Şifre">
            <TextInput type="password" value={current} onChange={(e) => setCurrent(e.target.value)} autoComplete="current-password" />
          </Field>
          <Field label="Yeni Şifre" hint="En az 8 karakter. Örn: kurumsal-2026!">
            <TextInput type="password" value={next} onChange={(e) => setNext(e.target.value)} autoComplete="new-password" />
          </Field>
          <Field label="Yeni Şifre (Tekrar)">
            <TextInput type="password" value={repeat} onChange={(e) => setRepeat(e.target.value)} autoComplete="new-password" />
          </Field>

          {error && <Notice tone="error">{error}</Notice>}
          {okMsg && <Notice tone="success">{okMsg}</Notice>}

          <div className="flex flex-wrap gap-2">
            <Button type="submit" disabled={busy}>
              {busy ? <Loader2 className="w-4 h-4 animate-spin" /> : <KeyRound className="w-4 h-4" />}
              Şifreyi Güncelle
            </Button>
            <Button type="button" variant="outline" onClick={() => logout()}>
              <LogOut className="w-4 h-4" />
              Oturumu Kapat
            </Button>
          </div>
        </form>
      </Panel>

      <Panel title="Oturum & Güvenlik Özeti">
        <ul className="space-y-2 text-sm" style={{ color: 'var(--text-muted)' }}>
          <li className="flex items-start gap-2">
            <ShieldCheck className="w-4 h-4 mt-0.5 shrink-0" style={{ color: '#059669' }} />
            Oturumlar sunucu tarafında 12 saatlik token ile tutulur; tarayıcıda yalnızca token saklanır.
          </li>
          <li className="flex items-start gap-2">
            <ShieldCheck className="w-4 h-4 mt-0.5 shrink-0" style={{ color: '#059669' }} />
            Başarısız giriş denemeleri IP başına 10 dakika içinde 8 hakla sınırlandırılır.
          </li>
          <li className="flex items-start gap-2">
            <ShieldCheck className="w-4 h-4 mt-0.5 shrink-0" style={{ color: '#059669' }} />
            Şifre değiştirildiğinde diğer tüm oturumlar otomatik kapatılır.
          </li>
          <li className="flex items-start gap-2">
            <ShieldCheck className="w-4 h-4 mt-0.5 shrink-0" style={{ color: '#059669' }} />
            Google E-Tablolar gizli anahtarı yalnızca sunucu tarafında saklanır, panelde maskelenerek gösterilir.
          </li>
        </ul>
      </Panel>
    </div>
  );
}

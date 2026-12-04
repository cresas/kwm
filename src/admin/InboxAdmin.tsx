import { useEffect, useState } from 'react';
import { Mail, FileSignature, Users, Trash2, Loader2, Inbox as InboxIcon } from 'lucide-react';
import { adminFetch } from '../context/AdminAuthContext';
import { Panel, Button, LoadingBlock, EmptyState, Notice, StatusPill } from './ui';

const TABS = [
  { key: 'messages', label: 'İletişim Mesajları', icon: Mail },
  { key: 'proposals', label: 'Yayınevi Teklifleri', icon: FileSignature },
  { key: 'subscribers', label: 'E-Bülten Aboneleri', icon: Users },
];

export default function InboxAdmin() {
  const [tab, setTab] = useState('messages');
  const [rows, setRows] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');

  const load = async () => {
    setLoading(true);
    setError('');
    try {
      const data = await adminFetch(`/api/${tab}`);
      setRows(data.rows || []);
    } catch (err: any) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    load();
  }, [tab]);

  const setStatus = async (row: any, durum: number) => {
    try {
      await adminFetch(`/api/${tab}`, { method: 'PUT', body: JSON.stringify({ id: row.id, durum }) });
      await load();
    } catch (err: any) {
      setError(err.message);
    }
  };

  const remove = async (row: any) => {
    if (!window.confirm('Bu kayıt silinsin mi?')) return;
    try {
      await adminFetch(`/api/${tab}`, { method: 'DELETE', body: JSON.stringify({ id: row.id }) });
      await load();
    } catch (err: any) {
      setError(err.message);
    }
  };

  return (
    <div className="space-y-5">
      {error && <Notice tone="error">{error}</Notice>}

      <div className="flex flex-wrap gap-2">
        {TABS.map((t) => (
          <button
            key={t.key}
            type="button"
            onClick={() => setTab(t.key)}
            className={`filter-pill px-4 py-2.5 rounded-xl text-sm font-semibold flex items-center gap-2 cursor-pointer ${tab === t.key ? 'active' : ''}`}
          >
            <t.icon className="w-4 h-4" />
            {t.label}
          </button>
        ))}
      </div>

      <Panel title={TABS.find((t) => t.key === tab)?.label || ''} description="Kayıtlar Google E-Tablolar bağlantısı yapılandırıldığında ilgili sekmeye de yazılır.">
        {loading ? (
          <LoadingBlock />
        ) : rows.length === 0 ? (
          <EmptyState title="Kayıt yok" description="Bu sekmede henüz kayıt bulunmuyor." />
        ) : (
          <ul className="space-y-3">
            {rows.map((row) => (
              <li key={row.id} className="rounded-xl border p-4" style={{ borderColor: 'var(--border-color)' }}>
                <div className="flex flex-wrap items-start justify-between gap-3">
                  <div className="min-w-0">
                    {tab === 'messages' ? (
                      <>
                        <div className="flex items-center gap-2 flex-wrap">
                          <span className="font-semibold text-sm" style={{ color: 'var(--text-main)' }}>
                            {row.isim}
                          </span>
                          <StatusPill status={row.durum} />
                        </div>
                        <div className="text-xs mt-1" style={{ color: 'var(--text-subtle)' }}>
                          {row.kurum} · {row.eposta} {row.telno ? `· ${row.telno}` : ''}
                        </div>
                        {row.konu && <div className="text-xs mt-1 font-semibold" style={{ color: 'var(--text-muted)' }}>{row.konu}</div>}
                        {row.mesaj && (
                          <p className="text-sm mt-2 whitespace-pre-wrap" style={{ color: 'var(--text-muted)' }}>
                            {row.mesaj}
                          </p>
                        )}
                      </>
                    ) : tab === 'proposals' ? (
                      <>
                        <div className="flex items-center gap-2 flex-wrap">
                          <span className="font-semibold text-sm" style={{ color: 'var(--text-main)' }}>
                            {row.ad_soyad} · {row.kurum}
                          </span>
                          <StatusPill status={row.durum} />
                        </div>
                        <div className="text-xs mt-1" style={{ color: 'var(--text-subtle)' }}>
                          {row.eposta} {row.telefon ? `· ${row.telefon}` : ''} {row.sinif_duzeyi ? `· ${row.sinif_duzeyi}` : ''}
                        </div>
                        {row.konu && <div className="text-xs mt-1 font-semibold" style={{ color: 'var(--text-muted)' }}>{row.konu}</div>}
                        {row.icerik && (
                          <p className="text-sm mt-2 whitespace-pre-wrap" style={{ color: 'var(--text-muted)' }}>
                            {row.icerik}
                          </p>
                        )}
                      </>
                    ) : (
                      <>
                        <span className="font-semibold text-sm" style={{ color: 'var(--text-main)' }}>
                          {row.eposta}
                        </span>
                      </>
                    )}
                  </div>

                  <div className="flex items-center gap-1.5">
                    {tab !== 'subscribers' && (
                      <>
                        {Number(row.durum) !== 1 && (
                          <Button variant="outline" onClick={() => setStatus(row, 1)}>
                            <InboxIcon className="w-3.5 h-3.5" /> Okundu
                          </Button>
                        )}
                        {Number(row.durum) !== 2 && (
                          <Button variant="outline" onClick={() => setStatus(row, 2)}>
                            Arşiv
                          </Button>
                        )}
                      </>
                    )}
                    <button type="button" onClick={() => remove(row)} className="p-2 rounded-lg text-red-500 hover:bg-red-500/10" aria-label="Sil">
                      {loading ? <Loader2 className="w-4 h-4 animate-spin" /> : <Trash2 className="w-4 h-4" />}
                    </button>
                  </div>
                </div>
              </li>
            ))}
          </ul>
        )}
      </Panel>
    </div>
  );
}

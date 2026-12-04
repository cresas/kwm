import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { Boxes, Tags, Inbox, Users, Table2, AlertTriangle, ArrowUpRight } from 'lucide-react';
import { adminFetch } from '../context/AdminAuthContext';
import { Panel, LoadingBlock, StatusPill } from './ui';
import { useSite } from '../context/SiteContext';

export default function Dashboard() {
  const { integrations, reload } = useSite();
  const [data, setData] = useState<any>(null);
  const [error, setError] = useState('');

  useEffect(() => {
    adminFetch('/api/stats')
      .then((d) => setData(d))
      .catch((e) => setError(e.message));
  }, []);

  if (error) {
    return (
      <div className="rounded-xl border px-4 py-3 text-sm" style={{ backgroundColor: 'rgba(239,68,68,0.08)', borderColor: 'rgba(239,68,68,0.3)', color: '#dc2626' }}>
        {error}
      </div>
    );
  }
  if (!data) return <LoadingBlock />;

  const c = data.counts || {};
  const cards = [
    { label: 'Toplam Proje', value: c.projects, sub: `${c.published} yayında`, icon: Boxes, to: '/admin/projects', color: '#2563eb' },
    { label: 'Kategori', value: c.categories, sub: 'portfolyo filtresi', icon: Tags, to: '/admin/categories', color: '#0ea5e9' },
    { label: 'Yeni Mesaj', value: c.unread, sub: `${c.messages} toplam mesaj`, icon: Inbox, to: '/admin/inbox', color: '#f59e0b' },
    { label: 'Teklif Talebi', value: c.newProposals, sub: `${c.proposals} toplam teklif`, icon: AlertTriangle, to: '/admin/inbox', color: '#ef4444' },
    { label: 'E-Bülten', value: c.subscribers, sub: 'abone kaydı', icon: Users, to: '/admin/inbox', color: '#14b8a6' },
    { label: 'Sayfa & Slider', value: `${c.pages}/${c.slider}`, sub: 'sayfa / slayt', icon: Table2, to: '/admin/pages', color: '#6366f1' },
  ];

  return (
    <div className="space-y-6">
      <div className="grid sm:grid-cols-2 xl:grid-cols-3 gap-4">
        {cards.map((card) => (
          <Link
            key={card.label}
            to={card.to}
            className="rounded-2xl border p-5 flex items-start gap-4 transition-all hover:-translate-y-0.5"
            style={{ backgroundColor: 'var(--bg-surface)', borderColor: 'var(--border-color)' }}
          >
            <span className="w-11 h-11 rounded-xl flex items-center justify-center shrink-0" style={{ backgroundColor: `${card.color}1a`, color: card.color }}>
              <card.icon className="w-5 h-5" />
            </span>
            <div className="flex-1">
              <div className="font-display font-extrabold text-2xl" style={{ color: 'var(--text-main)' }}>
                {card.value}
              </div>
              <div className="text-sm font-semibold" style={{ color: 'var(--text-main)' }}>
                {card.label}
              </div>
              <div className="text-xs" style={{ color: 'var(--text-subtle)' }}>
                {card.sub}
              </div>
            </div>
            <ArrowUpRight className="w-4 h-4" style={{ color: 'var(--text-subtle)' }} />
          </Link>
        ))}
      </div>

      <div
        className="rounded-2xl border p-5 flex flex-col sm:flex-row sm:items-center gap-4"
        style={{
          backgroundColor: integrations.sheets?.configured ? 'rgba(16,185,129,0.07)' : 'rgba(245,158,11,0.07)',
          borderColor: integrations.sheets?.configured ? 'rgba(16,185,129,0.3)' : 'rgba(245,158,11,0.3)',
        }}
      >
        <Table2 className="w-6 h-6 shrink-0" style={{ color: integrations.sheets?.configured ? '#059669' : '#d97706' }} />
        <div className="flex-1">
          <div className="font-semibold text-sm" style={{ color: 'var(--text-main)' }}>
            {integrations.sheets?.configured
              ? 'Google E-Tablolar bağlantısı yapılandırıldı'
              : 'Google E-Tablolar bağlantısı yapılandırılmadı'}
          </div>
          <div className="text-xs" style={{ color: 'var(--text-muted)' }}>
            {integrations.sheets?.configured
              ? `Web App: ${integrations.sheets.webAppUrlMasked} · Son aktarım: ${integrations.sheets.lastSync?.at ? new Date(integrations.sheets.lastSync.at).toLocaleString('tr-TR') : '—'}`
              : 'İçerikler şu anda yedek veri deposundan sunuluyor. Bağlantıyı “Google E-Tablolar” bölümünden kurabilirsiniz.'}
          </div>
        </div>
        <div className="flex gap-2">
          <Link to="/admin/sheets" className="px-4 py-2 rounded-xl btn-primary text-xs font-semibold">
            Bağlantıyı Yönet
          </Link>
          <button type="button" onClick={reload} className="px-4 py-2 rounded-xl btn-outline text-xs font-semibold">
            Durumu Yenile
          </button>
        </div>
      </div>

      <div className="grid lg:grid-cols-2 gap-6">
        <Panel title="Son İletişim Mesajları" description="Vitrin iletişim formundan gelen kayıtlar">
          {data.recentMessages.length === 0 ? (
            <p className="text-sm" style={{ color: 'var(--text-muted)' }}>
              Henüz mesaj yok.
            </p>
          ) : (
            <ul className="space-y-3">
              {data.recentMessages.map((m: any) => (
                <li key={m.id} className="rounded-xl border p-3" style={{ borderColor: 'var(--border-color)' }}>
                  <div className="flex items-center justify-between gap-3 mb-1">
                    <span className="font-semibold text-sm" style={{ color: 'var(--text-main)' }}>
                      {m.isim}
                    </span>
                    <StatusPill status={m.durum} />
                  </div>
                  <div className="text-xs" style={{ color: 'var(--text-subtle)' }}>
                    {m.kurum} · {m.eposta}
                  </div>
                </li>
              ))}
            </ul>
          )}
        </Panel>

        <Panel title="Son Yayınevi Teklif Talepleri" description="İş birliği formundan gelen kayıtlar">
          {data.recentProposals.length === 0 ? (
            <p className="text-sm" style={{ color: 'var(--text-muted)' }}>
              Henüz teklif talebi yok.
            </p>
          ) : (
            <ul className="space-y-3">
              {data.recentProposals.map((p: any) => (
                <li key={p.id} className="rounded-xl border p-3" style={{ borderColor: 'var(--border-color)' }}>
                  <div className="flex items-center justify-between gap-3 mb-1">
                    <span className="font-semibold text-sm" style={{ color: 'var(--text-main)' }}>
                      {p.ad_soyad} · {p.kurum}
                    </span>
                    <StatusPill status={p.durum} />
                  </div>
                  <div className="text-xs" style={{ color: 'var(--text-subtle)' }}>
                    {p.konu}
                  </div>
                </li>
              ))}
            </ul>
          )}
        </Panel>
      </div>
    </div>
  );
}

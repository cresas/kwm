import { useEffect, useState } from 'react';
import { Table2, PlugZap, RefreshCw, Download, Upload, Loader2, Check, X, ExternalLink, KeyRound, Copy } from 'lucide-react';
import { adminFetch } from '../context/AdminAuthContext';
import { Panel, Field, TextInput, Button, Notice, LoadingBlock } from './ui';

const TABS_DOC: [string, string][] = [
  ['ayarlar', 'id, key, value, updated_at'],
  ['kategoriler', 'id, slug, title, icon, color, description, sira, durum'],
  ['projeler', 'id, slug, title, spot, icerik, url, embed_url, thumb, icon, tag, category_id, ders, sinif_duzeyleri, beceriler, tags, meta_desc, sira, durum, featured'],
  ['slider', 'id, baslik, spot, url, button_text, gorsel, area, sira, durum'],
  ['sayfalar', 'id, slug, baslik, spot, icerik, meta_desc, tags, sira, durum'],
  ['mesajlar', 'id, isim, eposta, telno, kurum, konu, mesaj, durum'],
  ['teklifler', 'id, ad_soyad, eposta, telefon, kurum, konu, sinif_duzeyi, icerik, durum'],
  ['ebulten', 'id, eposta'],
];

export default function SheetsAdmin() {
  const [config, setConfig] = useState<any>(null);
  const [state, setState] = useState<any>({});
  const [loading, setLoading] = useState(true);
  const [url, setUrl] = useState('');
  const [secret, setSecret] = useState('');
  const [busy, setBusy] = useState('');
  const [message, setMessage] = useState<{ tone: 'success' | 'error' | 'warn' | 'info'; text: string } | null>(null);
  const [copied, setCopied] = useState(false);

  const load = async () => {
    setLoading(true);
    try {
      const data = await adminFetch('/api/sheets');
      setConfig(data.config);
      setState(data.state || {});
    } catch (err: any) {
      setMessage({ tone: 'error', text: err.message });
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    load();
  }, []);

  const saveConfig = async () => {
    setBusy('save');
    setMessage(null);
    try {
      const data = await adminFetch('/api/sheets', {
        method: 'PUT',
        body: JSON.stringify({ webAppUrl: url, secret }),
      });
      setConfig(data.config);
      setMessage({
        tone: 'success',
        text: `Bağlantı doğrulandı.${data.spreadsheet ? ` E-Tablo: ${data.spreadsheet}` : ''}`,
      });
      setSecret('');
    } catch (err: any) {
      setMessage({ tone: 'error', text: err.message });
    } finally {
      setBusy('');
    }
  };

  const action = async (act: string) => {
    setBusy(act);
    setMessage(null);
    try {
      const data = await adminFetch('/api/sheets', { method: 'POST', body: JSON.stringify({ action: act }) });
      if (act === 'sync') {
        const total = Object.values(data.summary || {}).reduce((a: any, b: any) => a + Number(b), 0);
        setMessage({ tone: 'success', text: `${total} satır E-Tablolara aktarıldı.` });
      } else if (act === 'pull') {
        const total = Object.values(data.summary || {}).reduce((a: any, b: any) => a + Number(b), 0);
        setMessage({ tone: 'success', text: `${total} satır E-Tablodan içe aktarıldı.` });
      } else if (act === 'schema') {
        setMessage({ tone: 'success', text: 'E-Tablo sekmeleri ve başlık satırları oluşturuldu.' });
      } else {
        setMessage({ tone: 'success', text: 'Bağlantı başarıyla test edildi.' });
      }
      await load();
    } catch (err: any) {
      setMessage({ tone: 'error', text: err.message });
    } finally {
      setBusy('');
    }
  };

  const copyCode = async () => {
    try {
      const res = await fetch('/apps-script/Code.gs');
      const text = await res.text();
      await navigator.clipboard.writeText(text);
      setCopied(true);
      setTimeout(() => setCopied(false), 1800);
    } catch {
      /* yoksay */
    }
  };

  if (loading) return <LoadingBlock />;

  const configured = config?.configured;

  return (
    <div className="space-y-5">
      {message && <Notice tone={message.tone}>{message.text}</Notice>}

      <div
        className="rounded-2xl border p-5"
        style={{
          backgroundColor: configured ? 'rgba(16,185,129,0.07)' : 'rgba(245,158,11,0.07)',
          borderColor: configured ? 'rgba(16,185,129,0.3)' : 'rgba(245,158,11,0.3)',
        }}
      >
        <div className="flex items-start gap-3">
          {configured ? (
            <Check className="w-6 h-6 shrink-0 mt-0.5" style={{ color: '#059669' }} />
          ) : (
            <X className="w-6 h-6 shrink-0 mt-0.5" style={{ color: '#d97706' }} />
          )}
          <div>
            <div className="font-display font-bold" style={{ color: 'var(--text-main)' }}>
              {configured ? 'Google E-Tablolar bağlantısı aktif' : 'Google E-Tablolar bağlantısı yapılandırılmadı'}
            </div>
            <p className="text-sm mt-1" style={{ color: 'var(--text-muted)' }}>
              {configured
                ? `Web App: ${config.webAppUrlMasked} · Gizli anahtar: ${config.secretMasked} · Son aktarım: ${
                    state.lastSync?.at ? new Date(state.lastSync.at).toLocaleString('tr-TR') : '—'
                  }`
                : 'Uygulama şu anda yedek veri deposundan okuyor ve yazıyor. Aşağıdaki alanları doldurup kaydederek Google E-Tablolar katmanını etkinleştirin.'}
            </p>
          </div>
        </div>
      </div>

      <Panel
        title="Bağlantı Ayarları"
        description="Web App URL'si ve gizli anahtar yalnızca sunucuda saklanır; istemciye maskeli olarak döner."
      >
        <div className="space-y-4">
          <Field label="Apps Script Web App URL" hint="Dağıt > Web uygulaması > /exec adresi">
            <TextInput
              value={url}
              onChange={(e) => setUrl(e.target.value)}
              placeholder="https://script.google.com/macros/s/AKfycb.../exec"
            />
          </Field>
          <Field label="Gizli Anahtar" hint="Script Özellikleri > Script Özellikleri > EDIJITALIM_SECRET değeriyle aynı olmalı.">
            <div className="flex gap-2">
              <TextInput type="password" value={secret} onChange={(e) => setSecret(e.target.value)} placeholder="••••••••••" />
              <Button onClick={saveConfig} disabled={busy === 'save' || !url || !secret}>
                {busy === 'save' ? <Loader2 className="w-4 h-4 animate-spin" /> : <PlugZap className="w-4 h-4" />}
                Kaydet & Test Et
              </Button>
            </div>
          </Field>
        </div>
      </Panel>

      <Panel title="Veri Aktarımı" description="E-Tablo sekmeleri ile uygulama verisi arasında senkronizasyon.">
        <div className="flex flex-wrap gap-2">
          <Button variant="outline" onClick={() => action('test')} disabled={!configured || !!busy}>
            {busy === 'test' ? <Loader2 className="w-4 h-4 animate-spin" /> : <PlugZap className="w-4 h-4" />}
            Bağlantıyı Test Et
          </Button>
          <Button variant="outline" onClick={() => action('schema')} disabled={!configured || !!busy}>
            {busy === 'schema' ? <Loader2 className="w-4 h-4 animate-spin" /> : <Table2 className="w-4 h-4" />}
            E-Tablo Yapısını Oluştur
          </Button>
          <Button onClick={() => action('sync')} disabled={!configured || !!busy}>
            {busy === 'sync' ? <Loader2 className="w-4 h-4 animate-spin" /> : <Upload className="w-4 h-4" />}
            E-Tabloya Aktar
          </Button>
          <Button variant="outline" onClick={() => action('pull')} disabled={!configured || !!busy}>
            {busy === 'pull' ? <Loader2 className="w-4 h-4 animate-spin" /> : <Download className="w-4 h-4" />}
            E-Tablodan İçe Aktar
          </Button>
        </div>
        <p className="text-xs mt-3" style={{ color: 'var(--text-subtle)' }}>
          “E-Tabloya Aktar” uygulamadaki tüm içeriği E-Tablolara yazar; “E-Tablodan İçe Aktar” sekmede yapılan
          değişiklikleri uygulamaya taşır. Yönetici kimlik bilgileri ve oturumlar asla E-Tabloya yazılmaz.
        </p>
      </Panel>

      <Panel title="Kurulum Adımları" description="Google tarafında yapılacaklar (5 dakika)">
        <ol className="space-y-2 text-sm list-decimal pl-5" style={{ color: 'var(--text-muted)' }}>
          <li>Yeni bir Google E-Tablosu oluşturun ve Uzantılar → Apps Script menüsünü açın.</li>
          <li>Aşağıdaki Code.gs dosyasını yapıştırın (Projede: apps-script/Code.gs).</li>
          <li>Proje Ayarları → Script Özellikleri bölümüne EDIJITALIM_SECRET anahtarıyla rastgele bir gizli değer ekleyin.</li>
          <li>Dağıt → Yeni dağıtım → Web uygulaması; “Ben” ve “Herkes” erişimiyle yayınlayın.</li>
          <li>Oluşan /exec URL’si ve gizli anahtarı yukarıdaki forma girip kaydedin.</li>
        </ol>
        <div className="flex flex-wrap gap-2 mt-4">
          <a href="/apps-script/Code.gs" download className="px-4 py-2 rounded-xl btn-outline text-sm font-semibold inline-flex items-center gap-2">
            <Download className="w-4 h-4" /> Code.gs indir
          </a>
          <button type="button" onClick={copyCode} className="px-4 py-2 rounded-xl btn-outline text-sm font-semibold inline-flex items-center gap-2">
            {copied ? <Check className="w-4 h-4" /> : <Copy className="w-4 h-4" />}
            {copied ? 'Kopyalandı' : 'Kodu kopyala'}
          </button>
          <a href="/docs/GOOGLE-SHEETS-KURULUM.md" target="_blank" rel="noreferrer" className="px-4 py-2 rounded-xl btn-outline text-sm font-semibold inline-flex items-center gap-2">
            <ExternalLink className="w-4 h-4" /> Kurulum rehberi
          </a>
        </div>
      </Panel>

      <Panel title="E-Tablo Sekme & Sütun Yapısı" description="Uygulamanın okuyup yazdığı sekmeler">
        <div className="overflow-x-auto">
          <table className="w-full text-sm min-w-[520px]">
            <thead>
              <tr className="text-left text-xs uppercase tracking-wider" style={{ color: 'var(--text-subtle)' }}>
                <th className="py-2 pr-4 font-bold">Sekme</th>
                <th className="py-2 font-bold">Sütunlar</th>
              </tr>
            </thead>
            <tbody>
              {TABS_DOC.map(([name, cols]) => (
                <tr key={name} className="border-t" style={{ borderColor: 'var(--border-color)' }}>
                  <td className="py-2.5 pr-4 font-mono text-xs font-semibold" style={{ color: 'var(--accent)' }}>
                    {name}
                  </td>
                  <td className="py-2.5 text-xs" style={{ color: 'var(--text-muted)' }}>
                    {cols}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </Panel>

      <Panel title="Güvenlik Notu">
        <p className="text-sm flex items-start gap-2" style={{ color: 'var(--text-muted)' }}>
          <KeyRound className="w-4 h-4 mt-0.5 shrink-0" style={{ color: 'var(--accent)' }} />
          Gizli anahtar yalnızca sunucu tarafında saklanır ve istemciye maskeli döner. Yönetici hesabı şifresi ve
          oturum token’ları Google E-Tablolar’a hiçbir koşulda yazılmaz.
        </p>
      </Panel>
    </div>
  );
}

# E‑dijitalim — Etkileşimli Eğitim Stüdyosu Vitrini + Yönetim Paneli

Türkiye Yüzyılı Maarif Modeli vizyonuyla uyumlu **PhET tarzı fen simülasyonları**,
**ArcGIS tarzı tarihi haritalar**, **etkileşimli zaman çizelgeleri** ve **eğitsel oyunlar**
üreten bir EdTech / dijital içerik ajansı vitrini; PHP‑PDO ve MySQL bağımlılığı olmayan,
verileri **Google E‑Tablolar (Apps Script Web App) / JSON** üzerinden okuyup yazan
bir API katmanı ve tam donanımlı bir yönetim paneli.

---

## 1. Ek analizi ve sınırlar

| Ek | Durum | Not |
| --- | --- | --- |
| `1796325085592_lj7brbswv.sql` | Var | phpMyAdmin dökümü, 85 tablo, MySQL/MariaDB 10.6 |
| `1796325085632_j5fl81bu2.sql` | Var | **Birebir aynı dosya** (aynı MD5: `88894483c72857201ce8ae03308a5284`) |
| `1796325085687_o842clhwc.html` | Var | E‑dijitalim vitrin tasarım referansı (varsayılan tema) |
| `plus.agenabusinessgroup.com.zip` | **Yok** | Varmış gibi varsayılmadı |
| `indexis.html` (2. HTML) | **Yok** | Varmış gibi varsayılmadı |

**Gizli bilgi politikası:** Dökümdeki `ayarlar.smtp_pass` (SMTP şifresi) ve
`yonetici.pass_sifre` (MD5 yönetici hash'i) hiçbir istemci koduna, genel çıktıya veya
herkese açık sekmeye aktarılmadı. Yönetici şifresi uygulamada **scrypt + rastgele salt**
ile yeniden üretildi. Dökümdeki üye/ödeme/SMS tabloları da taşınmadı.

**Taşınan içerik:** Eski CMS'in *yapısı* (sayfa, slider, proje, kategori, mesaj, teklif,
ayar, yönetici tabloları) modernize edilip yeniden uygulandı. Eski kurumsal/e‑ticaret
içeriği (ör. "Maslak 1453", "NİDAKULE ATAŞEHİR") bu vitrinin konusu olmadığı için
aktarılmadı; yerine canlı simülasyon bağlantıları ve Maarif Modeli odaklı metinler kullanıldı.

---

## 2. Mimari

```
React (Vite + TS + Tailwind v4)
   │  fetch('/api/...')
   ▼
Vercel Serverless API (api/*.js)          ← CORS + doğrulama + oturum
   │  api/_lib/store.js (veri erişim katmanı)
   ├──▶ Google Apps Script Web App  (JSON okuma/yazma)   ← yönetici yapılandırmasıyla
   └──▶ Postgres (yedek/operasyon deposu)                ← her yazma buraya da kaydedilir
```

- **Yönetim paneli:** `/admin` → sunucu tarafı oturum token'ı (12 saat), PBKDF‑benzeri
  `scrypt` + salt, IP başına 8 deneme / 10 dakika hız limiti, ilk girişte zorunlu şifre değişimi.
- **Vitrin:** kategori filtreleri + arama + sayfalama, **tam ekran iframe modal** (otomatik
  "Ekrana Sığdır" ölçekleme, %100 mod, tam ekran, yeni sekme). Bir site iframe'i engelliyorsa
  sunucu tarafında `X-Frame-Options` / CSP `frame-ancestors` kontrolü yapılır, kullanıcı bilgilendirilir
  ve **doğrudan açma** bağlantısı sunulur (`api/frame-check.js`).
- **Gerçek veri:** Tüm liste/CRUD işlemleri API route → veri katmanı üzerinden yapılır;
  frontend'de sabit (mock) dizi yoktur.

---

## 3. Google E‑Tablolar katmanı

| Dosya | İçerik |
| --- | --- |
| `apps-script/Code.gs` | Tam Apps Script Web App kodu (`doGet`, `doPost`, `ping`, `schema`, `list`, `upsert`, `remove`, `sync`, hücre enjeksiyonu koruması) |
| `docs/GOOGLE-SHEETS-KURULUM.md` | Kurulum, sekme/sütun şeması, veri akışı, yayınlama adımları |
| `docs/SQL-MIGRATION-MAP.md` | Eski SQL tablosu → yeni şema eşleme tablosu |
| `scripts/sql-to-sheets.mjs` | phpMyAdmin dökümünü sekme başına CSV'ye çeviren araç (gizli tabloları otomatik atlar) |

Sekmeler: `ayarlar, kategoriler, projeler, slider, sayfalar, mesajlar, teklifler, ebulten`.
Yönetici kimlik bilgileri ve oturumlar **asla** E‑Tabloya yazılmaz.

Panelde **Google E‑Tablar** bölümünden Web App URL'si + gizli anahtar girilir, bağlantı
anında test edilir, "E‑Tablo Yapısını Oluştur" ile sekmeler hazırlanır, "E‑Tabloya Aktar /
E‑Tablodan İçe Aktar" ile veri iki yönlü taşınır. Gizli anahtar yalnızca sunucuda saklanır,
istemciye maskeli döner.

> Bağlantı kurulana kadar arayüz **"Google E‑Tablolar bağlantısı yapılandırılmadı —
> içerikler yedek veri deposundan sunuluyor"** durumunu gösterir. Aktif olmayan bir bağlantı
> aktif gibi gösterilmez.

---

## 4. Yönetim paneli

Başlangıç kimlik bilgileri: **kullanıcı adı `admin`**, **şifre `edijtalim2026`**
(ilk girişte değiştirme zorunludur; panelden değiştirilebilir).

Bölümler: Genel Bakış · Projeler (CRUD + görsel yükleme + iframe gömme kontrolü) ·
Kategoriler · Hero Slider · Sayfalar · Gelen Kutusu (mesajlar / teklifler / e‑bülten) ·
Site Ayarları (kurum bilgileri, tema renkleri, hero & istatistikler, SEO, hakkımızda metinleri,
üretim alanları, iletişim bölümü, footer linkleri) · Google E‑Tablolar · Güvenlik.

---

## 5. Veritabanı şeması (yedek/operasyon deposu)

| Tablo | Kolonlar (özet) |
| --- | --- |
| `settings` | id, key, value (jsonb), updated_at |
| `admin_users` | id, username, password_hash, salt, isim, must_change |
| `sessions` | id, token, admin_id → admin_users, expires_at |
| `categories` | id, slug, title, icon, color, description, sira, durum |
| `projects` | id, slug, title, spot, icerik, url, embed_url, thumb, icon, tag, category_id → categories, ders, sinif_duzeyleri, beceriler, tags, meta_desc, sira, durum, featured, views |
| `slider` | id, baslik, spot, url, button_text, gorsel, area, sira, durum |
| `pages` | id, slug, baslik, spot, icerik, meta_desc, tags, sira, durum |
| `messages` | id, isim, eposta, telno, kurum, konu, mesaj, durum |
| `proposals` | id, ad_soyad, eposta, telefon, kurum, konu, sinif_duzeyi, icerik, durum |
| `subscribers` | id, eposta |

Mesaj/teklif kayıtları `durum` alanıyla (0 Yeni · 1 Okundu · 2 Arşiv) yönetilir.

---

## 6. Kurulum & çalıştırma

```bash
npm install
npm run dev        # geliştirme (Vite)
npm run build      # tsc -b && vite build
npm run preview    # dist önizleme
```

**Yayınlama:** Proje Vercel'e bağlandığında `api/` klasörü serverless fonksiyonlara dönüşür.
`vercel.json` içinde SPA yönlendirme (`/admin` yenilemesi) ve ortam değişkenleri tanımlıdır.
Supabase erişimi **yalnızca sunucu tarafında** (service role) kullanılır; tarayıcıya
service role anahtarı verilmez.

**Dosya yapısı**

```
api/                Vercel serverless route'ları (+ _lib/ ortak katman)
apps-script/Code.gs Google Apps Script Web App kodu
scripts/            SQL → CSV dönüştürücü
docs/               kurulum rehberi + SQL eşleme tablosu
src/components/     vitrin bileşenleri (Navbar, Hero, About, Areas, Library, Modal, Footer)
src/admin/          yönetim paneli modülleri
src/context/        SiteContext (ayarlar/tema/i18n) + AdminAuthContext (oturum)
src/lib/            tipler, ikon eşlemesi
public/             statik dosyalar (Code.gs indirme, docs, görseller)
reference/          ekte gelen orijinal dosyalar (analiz girdisi, dağıtıma dahil edilmez)
```

---

## 7. Doğrulanması gereken noktalar

- **Müfredat uyumu:** Proje kayıtlarındaki `beceriler`, `sinif_duzeyleri` ve `ders`
  alanları Maarif Modeli vizyonuna göre *tasarlandı*; **resmî MEB kazanım listeleriyle
  birebir doğrulama yapılmamıştır** — bu doğrulama yayınevi ile ortak yapılmalıdır.
- **Canlı proje bağlantıları:** 15 proje gerçek, yayınlanmış uygulamalara bağlıdır; iframe
  uyumluluğu her açılışta sunucu tarafında kontrol edilir, gömme engellenen projeler
  kullanıcıya doğrudan bağlantıyla sunulur.
- **Google E‑Tablolar:** Bağlantı kullanıcı tarafından kurulana kadar kapalıdır; paneldeki
  durum göstergesi bunu açıkça belirtir.
- **Üretim güvenliği:** Bu ortamdaki paylaşılan önizleme veritabanında RLS satır düzeyinde
  etkinleştirilemedi (araç seti DDL çalıştıramıyor). Üretime geçerken aşağıdaki SQL ile
  RLS açılmalıdır:

```sql
alter table admin_users enable row level security;
alter table sessions   enable row level security;
-- (içerik tabloları da API üzerinden servis rolüyle okunduğu için kapatılabilir)
create policy "service_role_only_admin_users" on admin_users for all using (false);
```

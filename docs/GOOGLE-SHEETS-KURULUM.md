# Google E-Tablolar Entegrasyonu — Kurulum & Yayınlama Rehberi

Bu proje, eski PHP/MySQL (PDO) altyapısının yerini alan **Vercel + React** vitrini ve
yönetim panelidir. Uygulama verileri iki katmanda tutulabilir:

| Katman | Rol |
| --- | --- |
| **Yedek/operasyon veri deposu** | Vercel API routes üzerinden erişilen Postgres (Supabase) — kurulum gerektirmez, app ilk açılışta buradan okur. |
| **Google E-Tablolar (Apps Script Web App)** | Yöneticinin kendi yapılandırdığı JSON veri katmanı. Yapılandırıldığında okuma/yazma ve tam senkronizasyon bu katmana da (tercihe göre öncelikli olarak) yapılır. |

> **Dürüstlük notu:** Google E-Tablolar bağlantısı, yönetici panelinde Web App URL'si ve
> gizli anahtar kaydedilene kadar **aktif değildir**. Bu durumda arayüz
> "Google E-Tablolar bağlantısı yapılandırılmadı — içerikler yedek veri deposundan
> sunuluyor" durumunu gösterir.

## 1. Google tarafı (5 dakika)

1. Yeni bir Google E-Tablosu oluşturun (örn. `E-dijitalim Veri`).
2. **Uzantılar → Apps Script** menüsünü açın.
3. `apps-script/Code.gs` dosyasının içeriğini `Code.gs` dosyasına yapıştırın.
4. **Proje Ayarları → Script Özellikleri** bölümüne şu gizli özelliği ekleyin:
   - Ad: `EDIJITALIM_SECRET`
   - Değer: uzun rastgele bir anahtar (örn. `openssl rand -hex 32` çıktısı)
5. **Dağıt → Yeni dağıtım → Web uygulaması**
   - Şu şekilde çalıştır: *Ben*
   - Şu kullanıcılara erişimi olan: *Herkes*
6. Oluşan `https://script.google.com/macros/s/.../exec` adresini kopyalayın.

## 2. Yönetim paneli tarafı

1. `/admin` adresine giriş yapın (ilk kurulum: `admin` / `edijtalim2026` — ilk girişte
   değiştirilmesi zorunludur).
2. **Google E-Tablolar** bölümünde Web App URL'si + gizli anahtarı girin ve kaydedin.
   Panel, kimlik bilgilerini anında test eder (`ping`).
3. **E-Tablo Yapısını Oluştur** düğmesi, tüm sekmeleri ve başlık satırlarını oluşturur.
4. **E-Tabloya Aktar** tüm içerik sekmelerini günceller; **E-Tablodan İçe Aktar**
   sekmedeki değişiklikleri uygulamaya geri taşır.

Gizli anahtar yalnızca sunucu tarafında saklanır; panelde maskeli gösterilir ve
istemciye/E-Tablonun herkese açık sekmelerine asla yazılmaz.

## 3. E-Tablo sekme ve sütun yapısı

| Sekme | Sütunlar |
| --- | --- |
| `ayarlar` | id, key, value, updated_at |
| `kategoriler` | id, slug, title, icon, color, description, sira, durum |
| `projeler` | id, slug, title, spot, icerik, url, embed_url, thumb, icon, tag, category_id, ders, sinif_duzeyleri, beceriler, tags, meta_desc, sira, durum, featured |
| `slider` | id, baslik, spot, url, button_text, gorsel, area, sira, durum |
| `sayfalar` | id, slug, baslik, spot, icerik, meta_desc, tags, sira, durum |
| `mesajlar` | id, isim, eposta, telno, kurum, konu, mesaj, durum |
| `teklifler` | id, ad_soyad, eposta, telefon, kurum, konu, sinif_duzeyi, icerik, durum |
| `ebulten` | id, eposta |

`value`, `icerik`, `beceriler` gibi alanlar JSON olarak saklanabilir; Apps Script
nesneleri otomatik olarak JSON dizesine çevirir.

**Bilinçli olarak dışarıda bırakılanlar:** yönetici kimlik bilgileri (`admin_users`)
ve oturumlar (`sessions`) E-Tabloya hiçbir koşulda yazılmaz.

## 4. Eski SQL dökümünü E-Tabloya taşıma

`scripts/sql-to-sheets.mjs` aracı, phpMyAdmin dökümünü her tablo için bir CSV'ye
dönüştürür:

```bash
node scripts/sql-to-sheets.mjs kurumsal.sql ./sheets-csv
```

- Yönetici şifresi, üye/ödeme ve SMTP kimlik bilgileri içeren tablolar **otomatik
  atlanır** (`SKIPPED_TABLES`), hassas sütunlar (`smtp_pass`, `pass_sifre`, …)
  hiçbir CSV'ye yazılmaz.
- CSV değerleri `=`/`+`/`-`/`@` ile başlıyorsa hücre enjeksiyonuna karşı
  güvenli hale getirilir.
- Ardından her CSV, E-Tabloda aynı adlı sekmeye **Dosya → İçe Aktar → Ekle** ile
  yüklenir ve sütun adları yukarıdaki tabloyla eşleştirilir.
- Eski içeriğin *anlamlı* taşınması (proje → projeler, haber → sayfalar, iletişim
  kayıtları → mesajlar) bir eşleme adımı gerektirir: eski şemadaki `proje`, `slider`,
  `mesaj`, `teklif_form` tabloları birebir eşleşir; kategori kimlikleri
  (`proje_kat`) yeni `kategoriler` sekmelerinde yeniden numaralandırılmalıdır.
  Bu eşleme tablosu `docs/SQL-MIGRATION-MAP.md` dosyasında verilmiştir.

## 5. Veri akışı (uygulama tarafı)

```
React (Vite) ──> /api/<kaynak>  ──> api/_lib/store.js
                                       ├── Google Apps Script Web App (JSON)   ← yapılandırıldıysa okuma/yazma + ayna
                                       └── Postgres (yedek depo)               ← her yazı buraya da kaydedilir
```

- **Okuma:** Sheets yapılandırıldıysa önce Apps Script'ten (`list`) okunur; istek
  başarısızsa otomatik olarak yedek depoya düşer ve kaynağı loglar.
- **Yazma:** Yedek depoya yazar, ardından aynı kaydı `upsert` aksiyonuyla
  E-Tabloya aynalar. E-Tablo erişilemezse yazma başarısız olmaz (sonraki
  "E-Tabloya Aktar" ile telafi edilir).
- **Silme:** İki katmanda da silinir.

## 6. Yayınlama adımları

```bash
npm install
npm run build
# Vercel'e deploy (deploy_to_vercel aracı kullanılıyor)
```

İlk açılışta uygulama, ayarları ve içeriği yedek depodan getirir. Yönetici
E-Tablolar bağlantısını tamamladıktan sonra panel üst bilgisinde "Google E-Tablolar
bağlı" durumu ve son senkronizasyon zamanı görünür.

## 7. Doğrulanması gereken noktalar

- Eski SQL dökümündeki gerçek içerik (proje açıklamaları, haberler) kurumsal bir
  ajansa aittir; bu projede **kullanılmadı** — örnek içerik yerine canlı
  simülasyon bağlantıları ve Maarif Modeli odaklı metinler kullanıldı.
- Maarif Modeli beceri/kazanım eşlemeleri proje kayıtlarında serbest metin
  (`beceriler`, `sinif_duzeyleri`) olarak tutulur; **resmi MEB kazanım
  listeleriyle birebir doğrulama yapılmamıştır** ve bu doğrulama yayınevi ile
  yapılmalıdır.

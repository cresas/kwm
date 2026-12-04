# Eski SQL → Yeni şema eşleme tablosu

Eski döküm (`kurumsal.sql`, phpMyAdmin / MySQL) ile yeni veri katmanı arasındaki
eşlemeler. Eski şema 85 tablolu genel amaçlı bir kurumsal/e-ticaret CMS'idir;
bu projede yalnızca vitrinde kullanılan bölümler taşınır.

| Eski tablo | Yeni tablo / sekme | Not |
| --- | --- | --- |
| `ayarlar` | `ayarlar` (key/value jsonb) | Satır bazlı şema → anahtar/değer şeması. `smtp_pass`, analytics kodları gibi alanlar taşınmaz. |
| `yonetici` | `admin_users` | Şifre MD5 → scrypt(salt) ile yeniden üretilir. **Eski hash asla taşınmaz.** |
| — | `sessions` | Eski CMS'te yok; sunucu tarafı oturumlar için eklendi. |
| `proje_kat` | `kategoriler` | `baslik→title`, `sira→sira`, `durum→durum`, `slug` yeniden üretilir. |
| `proje` | `projeler` | `baslik→title`, `spot→spot`, `icerik→icerik`, `gorsel→thumb`, `url→url`, `embed→embed_url`, `kat_id→category_id`, `tags/meta_desc/durum` aynen. |
| `slider` | `slider` | `baslik/spot/url/button_text/gorsel/area/sira/durum` birebir. |
| `about_page`, `htmlsayfa`, `sss` | `pages` | Serbest içerik sayfaları tek tabloda toplanır. |
| `mesaj` | `mesajlar` | `isim/eposta/telno/mesaj/durum` + `kurum`, `konu` alanları eklendi. |
| `teklif_form` | `teklifler` | `ad_soyad/eposta/telefon/firma_bilgileri→kurum/teklif_konu→konu/icerik/durum`. |
| `ebulten` | `ebulten` | Birebir. |
| `header_menu`, `footer_menu` | `footer` ayarı (JSON) | Vitrin tek sayfa olduğu için menü ayarlarda JSON dizi olarak tutulur. |
| `page_header` | `hero` ayarı | Tek sayfa mimarisinde hero/kapak içerikleri ayar bölümünde. |
| `urun*`, `siparis*`, `uyeler*`, `kargo`, `odeme_ayar`, `banka`, `katalog`, `paywant_user`, `sms*` | — | E-ticaret/üyelik modülleri kapsam dışıdır ve taşınmaz. |

Eşleme aracı: `node scripts/sql-to-sheets.mjs kurumsal.sql ./sheets-csv`
(gizli tabloları otomatik atlar).

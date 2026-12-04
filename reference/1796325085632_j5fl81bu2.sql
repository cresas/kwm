-- phpMyAdmin SQL Dump
-- version 4.9.11
-- https://www.phpmyadmin.net/
--
-- Anamakine: localhost:3306
-- Üretim Zamanı: 05 Eyl 2023, 04:18:10
-- Sunucu sürümü: 10.6.14-MariaDB-cll-lve
-- PHP Sürümü: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `agenabusinessgro_plus`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `about_ayar`
--

CREATE TABLE `about_ayar` (
  `id` int(11) NOT NULL,
  `width` varchar(2) NOT NULL,
  `padding` varchar(22) NOT NULL,
  `font_weight` varchar(22) NOT NULL,
  `back_color` varchar(22) NOT NULL,
  `divider` varchar(222) NOT NULL,
  `baslik_color` varchar(22) NOT NULL,
  `meta_desc` text NOT NULL,
  `tags` text NOT NULL,
  `text_color` varchar(22) NOT NULL,
  `button_bg` varchar(22) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `about_ayar`
--

INSERT INTO `about_ayar` (`id`, `width`, `padding`, `font_weight`, `back_color`, `divider`, `baslik_color`, `meta_desc`, `tags`, `text_color`, `button_bg`) VALUES
(1, '1', '40', 'bold', 'F8F8F8', 'divider', '0', '12', '2,22', '333333', 'danger');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `about_page`
--

CREATE TABLE `about_page` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `spot` text DEFAULT NULL,
  `icerik` text DEFAULT NULL,
  `galeri_id` varchar(22) DEFAULT NULL,
  `dil` varchar(11) DEFAULT NULL,
  `counter` varchar(2) DEFAULT NULL,
  `beceri` varchar(2) DEFAULT NULL,
  `counter_bgcolor` varchar(22) DEFAULT NULL,
  `counter_textcolor` varchar(22) DEFAULT NULL,
  `seo_url` varchar(222) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `about_page`
--

INSERT INTO `about_page` (`id`, `baslik`, `spot`, `icerik`, `galeri_id`, `dil`, `counter`, `beceri`, `counter_bgcolor`, `counter_textcolor`, `seo_url`) VALUES
(1, 'Hakkımızda', 'Biz Kimiz?', '<p>Agena Business Group danışmanlık , sağlık , proje ve &uuml;r&uuml;n geliştirme hizmetleri ile bir &ccedil;ok alanda faaliyet g&ouml;steren bir şirketler topluluğudur. Ulusal ve uluslararası şirket ve bireylere danışmanlık, sosyal g&uuml;venlik sağlık, iş vergi, kişisel verilerin korunması, yatırım teşvikleri sunmak prove ve &uuml;r&uuml;n hizmetleri gibi bir &ccedil;ok alanda hizmet vermekteyiz. Hizmet kalitesini y&uuml;ksek seviyeye taşımak ve m&uuml;şterilerin her birine aynı &ouml;zende davranmak &ouml;nceliğimizdir. Amacımız uzman ve yetkin ekibimizle sizlere yeni bakış a&ccedil;ıları getirmek ve &ccedil;&ouml;z&uuml;m odaklı hizmet sunmaktır.</p>\r\n<p>Bireylerin işletmelerin ana faaliyet konuları, varlık sebepleri dışında kalan t&uuml;m iş s&uuml;re&ccedil;lerinde, teknolojiden faydalanarak geliştirdiğimiz yazılımlarla verimlilik esasıyla asiste hizmetler sunmaktayız.</p>\r\n<p>Bu Sayede g&uuml;n&uuml;m&uuml;z iş d&uuml;nyasında, farklı uzmanlık alanları işletmeler ve bireysel m&uuml;şterilerimiz adına &uuml;stlenerek m&uuml;şterilerimizin asıl işlerine konsantrasyonuna imkan tanımaktayız.</p>', '', 'tr', '0', '0', 'FFFFFF', 'FFFFFF', 'hakkimizda'),
(3, 'About Us', 'adassadsad', '<p>adasd</p>', '', 'en', '1', '1', '333333', 'FFFFFF', 'about-us');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `ayarlar`
--

CREATE TABLE `ayarlar` (
  `id` int(12) NOT NULL,
  `site_url` varchar(222) NOT NULL,
  `site_baslik` varchar(222) NOT NULL,
  `site_slogan` varchar(222) NOT NULL,
  `site_desc` text NOT NULL,
  `site_tags` text NOT NULL,
  `site_tel` varchar(222) NOT NULL,
  `site_whatsapp` varchar(222) NOT NULL,
  `site_mail` varchar(222) NOT NULL,
  `smtp_durum` varchar(2) NOT NULL,
  `smtp_bildirim_mail` varchar(222) NOT NULL,
  `smtp_mail` varchar(222) NOT NULL,
  `smtp_host` varchar(222) NOT NULL,
  `smtp_port` varchar(11) NOT NULL,
  `smtp_pass` varchar(222) NOT NULL,
  `smtp_protokol` varchar(22) NOT NULL,
  `analytics_code` text NOT NULL,
  `yandex_code` text NOT NULL,
  `canli_destek_kodu` text NOT NULL,
  `site_logo` varchar(222) NOT NULL,
  `site_mobil_logo` text NOT NULL,
  `site_favicon` varchar(222) NOT NULL,
  `site_footer_logo` varchar(222) NOT NULL,
  `site_gsm` varchar(222) NOT NULL,
  `adres_bilgisi` text NOT NULL,
  `copyright_1` text NOT NULL,
  `copyright_2` text NOT NULL,
  `site_maps_kodu` text NOT NULL,
  `site_workhour` text NOT NULL,
  `site_bg_color` varchar(22) NOT NULL,
  `dots_color` varchar(22) NOT NULL,
  `ticaret_text_home` varchar(2) NOT NULL,
  `ticaret_text_urun` varchar(2) NOT NULL,
  `ticaret_text_sepet` varchar(2) NOT NULL,
  `ticaret_text_color` varchar(22) NOT NULL,
  `ticaret_text_icon` varchar(22) NOT NULL,
  `ticaret_text_border` varchar(22) NOT NULL,
  `ticaret_text_back` varchar(22) NOT NULL,
  `sosyal_icon_tip` varchar(2) NOT NULL,
  `site_captcha` varchar(1) NOT NULL,
  `site_loader` varchar(2) NOT NULL,
  `totop` varchar(2) NOT NULL,
  `totop_bg` varchar(22) NOT NULL,
  `totop_icon` varchar(22) NOT NULL,
  `totop_bottom` varchar(22) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `ayarlar`
--

INSERT INTO `ayarlar` (`id`, `site_url`, `site_baslik`, `site_slogan`, `site_desc`, `site_tags`, `site_tel`, `site_whatsapp`, `site_mail`, `smtp_durum`, `smtp_bildirim_mail`, `smtp_mail`, `smtp_host`, `smtp_port`, `smtp_pass`, `smtp_protokol`, `analytics_code`, `yandex_code`, `canli_destek_kodu`, `site_logo`, `site_mobil_logo`, `site_favicon`, `site_footer_logo`, `site_gsm`, `adres_bilgisi`, `copyright_1`, `copyright_2`, `site_maps_kodu`, `site_workhour`, `site_bg_color`, `dots_color`, `ticaret_text_home`, `ticaret_text_urun`, `ticaret_text_sepet`, `ticaret_text_color`, `ticaret_text_icon`, `ticaret_text_border`, `ticaret_text_back`, `sosyal_icon_tip`, `site_captcha`, `site_loader`, `totop`, `totop_bg`, `totop_icon`, `totop_bottom`) VALUES
(1, 'https://plus.agenabusinessgroup.com/', 'Agena Plus', 'Agena Plus', 'Agena Plus', 'kurumsal site, e-ticaret sitesi, Yeni Nesil Dijital Kurumsal Firma Yazılımı, sanal pos,web tasarım', '0531 501 60 49', '905315016049', 'info@agenabusinessgroup.com', '1', 'info@agenabusinessgroup.com', 'info@agenabusinessgroup.com', 'smtp.yoncu.com', '587', 'Agenabsnm4!', 'tls', '<!-- Analytics Kodu !-->', '<!-- Yandex Metrica Kodu !-->', '', '6686133700143-849-LOGO 100.png', '5127241800633-819-LOGO 200.png', 'favicon.ico', '4342069427825-755-LOGO 200.png', '+90 5315016049', 'CEVİZLİ MAH. COŞKUNLAR SK. NO: 16 -18 İÇ KAPI NO: 24 MALTEPE/ İSTANBUL', 'Copyright 2022 - All Right Reserved.', 'Tüm hakları saklıdır.', '<iframe src=\"https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d195884.9608966264!2d32.622682510264205!3d39.90329227971212!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x14d347d520732db1%3A0xbdc57b0c0842b8d!2sTekirdag!5e0!3m2!1str!2str!4v1512676910668\"  frameborder=\"0\" style=\"border:0\" allowfullscreen></iframe>', 'Hafta İçi :<b> </b>09:00 - 18:00<br>Pazar Günü&nbsp;: KAPALI<br><br><br>', 'FAFAFA', '5362FF', '1', '1', '1', '0', '0', 'EBEBEB', 'FFFFFF', '0', '1', '0', '1', '559129', 'FFFFFF', '30');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `bakim`
--

CREATE TABLE `bakim` (
  `id` int(11) NOT NULL,
  `durum` varchar(2) DEFAULT NULL,
  `bg` text NOT NULL,
  `text_color` varchar(22) NOT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `spot` text DEFAULT NULL,
  `iletisim` varchar(2) NOT NULL,
  `logo_durum` varchar(2) NOT NULL,
  `logo` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `bakim`
--

INSERT INTO `bakim` (`id`, `durum`, `bg`, `text_color`, `baslik`, `spot`, `iletisim`, `logo_durum`, `logo`) VALUES
(1, '0', '4870352339930-108-portfolio-detail-bg.jpg', 'FFFFFF', 'KISA SÜRELİĞİNE YOKUZ', 'Daha iyi hizmet verebilmek adına yenileniyoruz', '1', '1', '5420466684736-313-4770095390267-175-531908405-381-1106271480-11-logoasd.png');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `banka`
--

CREATE TABLE `banka` (
  `id` int(11) NOT NULL,
  `gorsel` text NOT NULL,
  `sira` int(2) NOT NULL,
  `banka_adi` varchar(222) NOT NULL,
  `hesap_sahibi` varchar(222) NOT NULL,
  `sube` varchar(22) NOT NULL,
  `hesap_no` varchar(222) NOT NULL,
  `iban` varchar(222) NOT NULL,
  `durum` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `beceri`
--

CREATE TABLE `beceri` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `oran` varchar(22) DEFAULT NULL,
  `sira` int(11) DEFAULT NULL,
  `dil` varchar(22) DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `beceri`
--

INSERT INTO `beceri` (`id`, `baslik`, `oran`, `sira`, `dil`, `durum`) VALUES
(1, 'SEO Danışmanlığı', '95', 1, 'tr', '1'),
(2, 'Sosyal Medya Yönetimi', '85', 2, 'tr', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `beceri_ayar`
--

CREATE TABLE `beceri_ayar` (
  `id` int(11) NOT NULL,
  `back_color` varchar(22) NOT NULL,
  `width` varchar(2) NOT NULL,
  `padding` varchar(22) NOT NULL,
  `font_weight` varchar(22) NOT NULL,
  `divider` varchar(22) NOT NULL,
  `baslik_color` varchar(22) NOT NULL,
  `spot_color` varchar(22) NOT NULL,
  `bar_text_color` varchar(22) NOT NULL,
  `bar_bg` varchar(22) NOT NULL,
  `bar_sub_bg` varchar(22) NOT NULL,
  `meta_desc` text NOT NULL,
  `tags` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `beceri_ayar`
--

INSERT INTO `beceri_ayar` (`id`, `back_color`, `width`, `padding`, `font_weight`, `divider`, `baslik_color`, `spot_color`, `bar_text_color`, `bar_bg`, `bar_sub_bg`, `meta_desc`, `tags`) VALUES
(1, 'F8F8F8', '1', '65', 'bold', 'divider', 'FFFFFF', '666666', 'A61E42', 'E8B62D', 'F3F3F3', 'me', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `belge`
--

CREATE TABLE `belge` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `gorsel` text DEFAULT NULL,
  `sira` int(11) DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `belge`
--

INSERT INTO `belge` (`id`, `baslik`, `gorsel`, `sira`, `durum`) VALUES
(7, 'İkinci', '7342508379369-910-249747524-154-3.jpg', 2, '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `belge_ayar`
--

CREATE TABLE `belge_ayar` (
  `id` int(11) NOT NULL,
  `back_color` varchar(22) NOT NULL,
  `padding` varchar(22) NOT NULL,
  `width` varchar(2) NOT NULL,
  `baslik_color` varchar(22) NOT NULL,
  `spot_color` varchar(22) NOT NULL,
  `font_weight` varchar(22) NOT NULL,
  `divider` varchar(22) NOT NULL,
  `belge_limit` varchar(2) NOT NULL,
  `tags` text NOT NULL,
  `meta_desc` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `belge_ayar`
--

INSERT INTO `belge_ayar` (`id`, `back_color`, `padding`, `width`, `baslik_color`, `spot_color`, `font_weight`, `divider`, `belge_limit`, `tags`, `meta_desc`) VALUES
(1, 'FFFFFF', '60', '1', '0', '666666', 'bold', 'divider', '10', 'etiket', 'aciklama');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `blog`
--

CREATE TABLE `blog` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `spot` text DEFAULT NULL,
  `gorsel` text DEFAULT NULL,
  `icerik` text DEFAULT NULL,
  `anasayfa` varchar(2) DEFAULT NULL,
  `tags` text DEFAULT NULL,
  `meta_desc` text DEFAULT NULL,
  `hit` int(11) DEFAULT 0,
  `tarih` datetime DEFAULT NULL,
  `dil` varchar(22) DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `blog`
--

INSERT INTO `blog` (`id`, `baslik`, `spot`, `gorsel`, `icerik`, `anasayfa`, `tags`, `meta_desc`, `hit`, `tarih`, `dil`, `durum`) VALUES
(7, 'Depreme hazırlıkta kentsel dönüşüme öncelik verilmeli', 'Bir kaç hafta önce , 17 Ağustos büyük Marmara depreminin yıldönümüydü. 23 yıl önce yaşanan büyük felakette, resmi rakamlara göre 18 bin 373 kişi hayatını kaybetti, 285 bin 211 ev 42 bin 900 işyeri hasar gördü, yüz binlerce kişi de evsiz kaldı. Depremin üzerinden 23 yıl geçmesine rağmen acılar ise tazeliğini koruyor.', '3032810877322-429-kentsel2.png', '<div class=\"v-image news-image mb-3\">\r\n<figure><picture data-iesrc=\"https://i.dunya.com/2/850/479/storage/files/images/2021/08/17/17-agustos-YOh8_cover.jpg\" data-alt=\"Depreme hazırlıkta kentsel d&ouml;n&uuml;ş&uuml;me &ouml;ncelik verilmeli\" data-loaded=\"true\"><img alt=\"Depreme hazırlıkta kentsel d&ouml;n&uuml;ş&uuml;me &ouml;ncelik verilmeli\" /></picture></figure>\r\n</div>\r\n<div class=\"content-text\">\r\n<p>T&uuml;rkiye&rsquo;nin deprem kuşağında yer aldığı ger&ccedil;eği, aradan ge&ccedil;en s&uuml;rede defalarca kendini hatırlatsa da, Kentsel D&ouml;n&uuml;ş&uuml;m Yasası&rsquo;na rağmen &ccedil;&uuml;r&uuml;k yapılar konusunda hala yeterince yol katedilemedi. Son yapılan araştırmalara g&ouml;re, T&uuml;rkiye genelinde hala yaklaşık 6,5 milyon yapı depreme dayanıksız.</p>\r\n<p>Kamu kurum ve kuruluşları, inşaat sekt&ouml;r&uuml; temsilcileri, sivil toplum &ouml;rg&uuml;tleri ve inşaat şirketleri, &ouml;zellikle beklenen İstanbul depremi &ouml;ncesi &ccedil;&uuml;r&uuml;k yapıların d&ouml;n&uuml;ş&uuml;m&uuml;nde &ccedil;ok hızlı davranılması g&ouml;r&uuml;ş&uuml;nde buluşuyor.</p>\r\n<h2>Depreme hazırlanmak memleket meselesi</h2>\r\n<p>T&uuml;rk Girişim ve İş D&uuml;nyası Konfederasyonu (T&Uuml;RKONFED) Başkanı S&uuml;leyman S&ouml;nmez: &ldquo;Kentsel d&ouml;n&uuml;ş&uuml;m, depreme dayanıklı bina stoku inşasında arzulanan seviyenin &ccedil;ok gerisinde. Marmara Depremi&rsquo;nin İstanbul&rsquo;da yaratacağı etkiyi bir memleket meselesi olarak g&ouml;r&uuml;yoruz. Sadece deprem değil t&uuml;m doğal afetler ile iklim değişikliği kaynaklı felaketlere hazırlanmak ve risklerimizi azaltmanın bir memleket meselesi olduğunu d&uuml;ş&uuml;n&uuml;yoruz.&rdquo;</p>\r\n<h2>T&Uuml;RKİYE HAZIR BETON BİRLİĞİ BAŞKANI YAVUZ IŞIK: D&ouml;n&uuml;ş&uuml;mler acilen yapılmalı</h2>\r\n<p>&ldquo;T&uuml;rkiye Deprem Tehlike Haritasına g&ouml;re n&uuml;fusumuzun %70&rsquo;ten fazlası deprem tehlikesi y&uuml;ksek b&ouml;lgelerde yaşıyor. Her yıl on binlerce yeni konut yapılsa da n&uuml;fusun &ouml;nemli bir oranı h&acirc;len depreme dayanıksız eski yapılarda ikamet ediyor. Ne zaman, nerede ve ne şiddette olacağını bilemediğimiz deprem, yeni acılara neden olmadan riskli yapıların acilen d&ouml;n&uuml;şt&uuml;r&uuml;lmesi gerekmekte. Resm&icirc; verilere g&ouml;re 6,7 milyon konut risk altındadır. Yılda 100- 200 bin adet konut d&ouml;n&uuml;ş&uuml;m&uuml; ile bu risk kısa vadede maalesef ortadan kalkmayacaktır.&rdquo;</p>\r\n<h2>T&Uuml;KİYE İNŞAAT MALZEMESİ SANAYİCİLERİ DERNEĞİ (İMSAD) BAŞKANI TAYFUN K&Uuml;&Ccedil;&Uuml;KOĞLU: Her bina i&ccedil;in &ouml;zel re&ccedil;ete oluşturulmalı</h2>\r\n<p>&ldquo;Kandilli Rasathanesi verilerine g&ouml;re, İstanbul&rsquo;da yaşanması muhtemel 7,5 civarında bir depremde mega kentte bulunan yaklaşık 1,2 milyon binadan 491 bininin hasar alması bekleniyor. S&ouml;z konusu senaryoda 13 bin 492 binanın &ccedil;ok ağır, 39 bin 325 binanın ağır, 136 bin 746 binanın orta, 300 bin 963 binanın ise hafif hasar alacağı &ouml;ng&ouml;r&uuml;l&uuml;yor. Bu tablo karşısında İstanbul i&ccedil;in en acil ihtiya&ccedil;, binaların durumlarının tespit edilmesi ve her bir bina i&ccedil;in &ouml;zel re&ccedil;etenin oluşturulmasıdır. &rdquo;</p>\r\n<p>&nbsp;</p>\r\n<h2>ISI SU SES VE YANGIN YALITIMCILARI DERNEĞİ BAŞKANI EMRULLAH ERUSLU: Kentsel d&ouml;n&uuml;ş&uuml;m fırsat</h2>\r\n<p>&ldquo;Depremin yol a&ccedil;tığı yıkımların en &ouml;nemli nedenlerinden birinin yapının taşıma g&uuml;c&uuml;n&uuml; etkileyen korozyon olduğu bir ger&ccedil;ek. Bir yapının ana unsurları olan demir ve betonu, suyun olumsuz etkilerinden yalıtımla koruyarak binalarımızı depremin etkilerine karşı g&uuml;&ccedil;l&uuml; hale getirmeliyiz. Sağlıklı binalara sahip olmak i&ccedil;in kentsel d&ouml;n&uuml;ş&uuml;m&uuml; fırsat olarak g&ouml;r&uuml;yoruz.&rdquo;</p>\r\n<h2>ODE YALITIM PAZARLAMA DİREKT&Ouml;R&Uuml; OZAN TURAN: Su alan binalar daha dayanıksız</h2>\r\n<p>&ldquo;Bir binanın iskeleti ne kadar g&uuml;&ccedil;l&uuml; ve sağlamsa bina da aynı derecede g&uuml;&ccedil;l&uuml; ve sağlam olur. &Ouml;zellikle binanın iskeletini oluşturan taşıyıcı kolonlardaki demir, korozyondan ne kadar etkin korunursa yapı da o kadar etkin korunur ve &ouml;mr&uuml; uzar. &rdquo;</p>\r\n<h2>KOCAELİ B&Uuml;Y&Uuml;KŞEHİR BELEDİYE BAŞKANI TAHİR B&Uuml;Y&Uuml;KAKIN: Riskli alanların tespitini yaptık</h2>\r\n<p>&ldquo;Belediyemizce &lsquo;Kentsel D&ouml;n&uuml;ş&uuml;m Strateji Belgesi&rsquo;ni hazırladık. Bu &ccedil;alışmayla kentteki riskli alanların tespitini yapıyor ve fizibilite hesaplarını oluşturuyoruz. Toplam bin 100 hektar alanda, 43 farklı b&ouml;lgede, et&uuml;t &ccedil;alışması yapıldı, 19 bin bağımsız birim d&ouml;n&uuml;ş&uuml;m i&ccedil;in tespit edildi.&rdquo;</p>\r\n<h2>Risk maalesef &ccedil;ok b&uuml;y&uuml;k</h2>\r\n<h2>İSTANBUL B&Uuml;Y&Uuml;KŞEHİR BELEDİYE BAŞKANI EKREM İMAMOĞLU:</h2>\r\n<p>&ldquo;İstanbul&rsquo;un deprem riski bug&uuml;ne kadar bize ifade edilenden ne yazık ki &ccedil;ok ama &ccedil;ok b&uuml;y&uuml;k. 500 bine yakın orta hasarlı, 90 bine yakın ağır ve &ccedil;ok ağır hasarlı binamız var. Belki bunun daha &uuml;st&uuml;ne &ccedil;ıkabilir bir sonu&ccedil;la karşı karşıyayız. Burada bir &ccedil;ırpıda ifade ettiğimiz 600 bin yapıda İstanbullunun, hepimizin &ccedil;ocukları ve aileler yaşıyor. Depreme hazırlık &ccedil;alışmaları kapsamında 102 bin bina ziyaret edildi. Ne yazık ki vatandaşlarımız bunun sadece 29 bininde bize izin verdi. Bakın y&uuml;zde 30 d&uuml;zeyinde. Yani insanlarımız binalarının test edilmesini, sağlamlığının kontrol edilmesini bile istemek konusunda sıkıntı yaşıyorlar. Depremle y&uuml;zleşmek istemediklerini g&ouml;rd&uuml;k.&rdquo;</p>\r\n<h2>İstanbul&rsquo;da 5 bin 633 toplanma alanı var</h2>\r\n<h2>İ&Ccedil;İŞLERİ BAKANI S&Uuml;LEYMAN SOYLU:</h2>\r\n<p>&ldquo;Olası İstanbul depremi &ouml;ncesi megakentte &ouml;nceki yıllar kişi başı 1,12 metrekare olan afet toplanma alanını bug&uuml;n 3,37 metrekareye y&uuml;kselttik. Toplam sayı İstanbul&rsquo;da 1864 idi, şu anda 5 bin 633 toplanma alanı var. T&uuml;rkiye&rsquo;de 28 bin 474 toplanma alanının y&uuml;zde 75&rsquo;inde, İstanbul&rsquo;daki toplanma alanlarının ise y&uuml;zde 56&rsquo;sında telefon, elektrik, su, kanalizasyon ve diğer altyapı işlemleri hazır. İstanbul&rsquo;da afet durumlarında barınma kapasitesini 1 milyon 390 bin 172&rsquo;ye ulaştırdık. 140 farklı noktada &ccedil;adır kent veya konteyner kent kapasitesi ise 997 bin kişiye y&uuml;kseltilmiştir. Dolayısıyla toplamda 2,3 milyon kişilik bir barınma kapasitemiz İstanbul&rsquo;da hazırlanmıştır. Ne olursa olsun anında afet b&ouml;lgesine ulaştık.&rdquo;</p>\r\n</div>', '1', '', '', 33, '2019-09-05 17:48:42', 'tr', '1'),
(8, 'Türk lirasıyla ihracat 382 milyon liraya yükseldi', 'Türk lirasıyla ihracat 382 milyon liraya yükseldi. Türk lirasıyla ihracat ağustosta geçen yılın aynı ayına göre yüzde 109 artarak 10 milyar 382 milyon liraya yükseldi.', '6624466840099-24-ithalat.png', '<p><a href=\"https://www.trthaber.com/etiket/ticaret/\" target=\"_blank\" rel=\"noopener\">Ticaret</a>&nbsp;Bakanlığı verilerinden yaptığı derlemeye g&ouml;re, ağustosta ihracat ge&ccedil;en yılın aynı ayına g&ouml;re y&uuml;zde 13 artışla 21,3 milyar&nbsp;<a href=\"https://www.trthaber.com/etiket/dolar/\" target=\"_blank\" rel=\"noopener\">dolar</a>&nbsp;olurken yılın 8 ayında 165,6 milyar dolarlık ihracat ger&ccedil;ekleştirildi. Ağustosta dış ticaret hacmi ise ge&ccedil;en yılın aynı d&ouml;nemine g&ouml;re y&uuml;zde 28 artışla 54 milyar dolara y&uuml;kseldi. Ağustos ayı ithalatı ise 32,6 milyar dolar oldu.</p>\r\n<p>T&uuml;rkiye\'nin dış ticaret hacmindeki artışa paralel olarak T&uuml;rk lirasıyla dış ticaret de y&uuml;kseliş eğilimini s&uuml;rd&uuml;rd&uuml;.</p>\r\n<p>T&uuml;rk lirasıyla ihracat ocakta 7 milyar 27 milyon lira, ithalat ise 12 milyar 135 milyon lira olurken dış ticaret hacmi 19 milyar 162 milyon lira olarak kayıtlara ge&ccedil;ti.&nbsp;<a href=\"https://www.trthaber.com/etiket/ihracat/\" target=\"_blank\" rel=\"noopener\">İhracat</a>&nbsp;şubatta 8 milyar 573 milyon lira, ithalat 13 milyar 514 milyon lira, dış ticaret hacmi 22 milyar 87 milyon lira oldu. Martta ise s&ouml;z konusu ihracat 9 milyar 275 milyon lira, ithalat 17 milyar 157 milyon lira, dış ticaret hacmi 26 milyar 432 milyon lira olarak hesaplandı.</p>\r\n<p>Nisanda T&uuml;rk lirasıyla ihracat 8 milyar 421 milyon liraya, ithalat 17 milyar 590 milyon liraya, dış ticaret hacmi de 26 milyar 11 milyon liraya ulaştı. Mayısta ihracat 7 milyar 442 milyon lira, ithalat, 19 milyar 92 milyon lira, ticaret hacmi ise 26 milyar 534 milyon lira oldu.</p>\r\n<p>T&uuml;rk lirasıyla ihracat haziranda 9 milyar 939 milyon lira, ithalat 22 milyar 288 milyon lira oldu. Dış ticaret hacmi de 32 milyar 226 milyon lira olarak hesaplandı. S&ouml;z konusu ihracat tutarı, temmuzda 7 milyar 953 milyon lira, ithalat 18 milyar 582 milyon lira, dış ticaret hacmi ise 26 milyar 535 milyon lira olarak kayıtlara ge&ccedil;ti.</p>\r\n<p><strong>T&uuml;rk lirasıyla dış ticaret hacmi ağustosta 34 milyar 177 milyon lira oldu</strong></p>\r\n<p>T&uuml;rk lirasıyla ihracat ağustosta ise ge&ccedil;en yılın aynı ayına g&ouml;re y&uuml;zde 109 artarak 10 milyar 382 milyon liraya y&uuml;kseldi. Bu d&ouml;nemde T&uuml;rk lirasıyla ithalat 23 milyar 795 milyar lira olurken dış ticaret hacmi ise 34 milyar 177 milyon lira olarak belirlendi.</p>\r\n<p>İhracat bu yılın ocak-ağustos d&ouml;neminde ise ge&ccedil;en yılın aynı d&ouml;nemine kıyasla y&uuml;zde 75 artarak 69 milyar 11 milyon lira oldu. Bu d&ouml;nemde T&uuml;rk lirasıyla ithalat 144 milyar 151 milyon lira, dış ticaret hacmi ise 213 milyar 162 milyon lira olarak kaydedildi.</p>\r\n<p>Ağustosta&nbsp;<a href=\"https://www.trthaber.com/etiket/turk-lirasi/\" target=\"_blank\" rel=\"noopener\">T&uuml;rk lirası</a>&nbsp;ile ihracat yapılan &uuml;lke sayısı 164, ihracat yapan firma sayısı ise 6 bin 439 olarak ger&ccedil;ekleşti. Temmuzda &uuml;lke sayısı 159, ihracat yapan firma sayısı da 5 bin 529 idi.</p>', '1', '', '', 41, '2019-09-05 17:52:26', 'tr', '1'),
(9, 'Etkin iletişim gücünün işletmelere sağladığı faydalar', '\"Etkin iletişim iş yaşamında önemli bir güçtür. Bu güce sahip olan işletmelerin/ çalışanların başarı puanları her zaman daha yüksektir. Etkin bir iletişim, ait olduğu her yere tahminimizin ötesinde faydalar getirir.”', '4640754879406-334-etki.png', '<p>Hangi işletme olursa olsun, personelin &lsquo;etkin iletişim&rsquo; puanının y&uuml;ksek olması, ilgili işletmeye beklentinin &ouml;tesinde faydalar getirir. İşletme i&ccedil;inde etkin iletişimin olmayışı, zaman kayıpları, ekipler arası &ccedil;atışma, verimsizlik vb. olumsuz iş &ccedil;ıktılarına sebep olurken, etkin bir iletişim atmosferi, &ccedil;alışanlar arasında bir ahenk oluşmasını sağlayarak, verimliliği ve k&acirc;rlılığı y&uuml;kselten &ccedil;ok &ouml;nemli bir unsurdur. Ayrıca g&uuml;n&uuml;m&uuml;zde iş hataların &ccedil;oğunun yetersiz iletişimden kaynaklandığını da unutmamamız gerekir.</p>\r\n<p>Potansiyel g&uuml;c&uuml;n&uuml; artırmayı planlayan bir işletmenin, &lsquo;etkin iletişim&rsquo; k&uuml;lt&uuml;r&uuml;n&uuml;, t&uuml;m personeli i&ccedil;in d&uuml;zenli bir şekilde oluşturduğu iletişim eğitimleriyle ve t&uuml;m y&ouml;neticilerine sağlayacağı liderlik eğitimleriyle geliştirmesi beklenir. Bir işletmenin &ouml;zellikle bu iki alanda &ouml;zel &ccedil;alışmalar yapması, gelecekte iletişim kaynaklı bir&ccedil;ok problemin &ccedil;ıkmasını engelleyecektir.</p>\r\n<p>&nbsp;</p>\r\n<p>Etkin bir iletişim k&uuml;lt&uuml;r&uuml;n&uuml;n -beklentinin &ccedil;ok &ouml;tesinde- işletmelere sağladığı bazı faydalar aşağıdaki gibidir:</p>\r\n<h2>Zaman kayıplarını azaltır</h2>\r\n<p>Ş&ouml;yle bir d&uuml;ş&uuml;nd&uuml;ğ&uuml;m&uuml;zde işletme i&ccedil;inde gelişen bir&ccedil;ok zaman kaybının k&ouml;t&uuml; iletişim kaynaklı olduğunu g&ouml;rebilmemiz zor değildir; yeterince dinlememek, empati yoksunu davranışlar, şefkati engelleyen &ouml;n yargılar vb. Bu tarz yaklaşımlar &ccedil;oğu zaman yanlış iş &ccedil;ıktılarına sebep olur, d&uuml;zeltmek ise zaman kayıplarına&hellip; Zaman kayıpları ise, işletmeye &ouml;nemli miktarlarda para kaybettirir. Ekipler etkin iletişim sanatına h&acirc;kim olduklarında ise, etkin dinleme ve anlama yetenekleri gelişir ve ortaya &ccedil;ıkan bu durum zaman kayıplarını &ccedil;ok &ouml;nemli bir oranda azaltır.</p>\r\n<h2>Muhtemel &ccedil;ıkabilecek &ccedil;atışmaları &ouml;nler</h2>\r\n<p>G&uuml;n&uuml;m&uuml;zde işletme i&ccedil;inde veya dışında, ortaya &ccedil;ıkan bir&ccedil;ok &ccedil;atışmanın ana sebebi, iletişimle ilgili aksaklıklardan oluşuyor. İnsanlar birbirini yeterince dinlemiyor, gereksiz bir s&uuml;rekli haklı olma &ccedil;abası da bu s&uuml;recin tuzu, biberi oluyor. Modern iş yaşamında, &ccedil;atışmaların oluşması ka&ccedil;ınılmazdır. Fakat bunun en aza indirilmesi ve etkin bir şekilde &ccedil;&ouml;z&uuml;me kavuşturulması yine işletme personelinin&nbsp;iletişim başarısı ile yakından ilintilidir.</p>\r\n<h2>&Ccedil;alışanlar arasında bir ahenk oluşur</h2>\r\n<p>Empati bir organizasyon i&ccedil;indeki uyumu y&uuml;kselten, insanların birbirine daha şefkatli bir şekilde yaklaşmasını sağlayan, etkin iletişimin en &ouml;nemli unsurlarından biridir. Bir ekip i&ccedil;inde insanlar birbirlerine ger&ccedil;ek empati ile yaklaştığında, harika bir ahenk oluşur ve bencil davranışlar ortadan kalkmış olur. Ve insanların birbirini ger&ccedil;ekten &ouml;nemsediği bir ekipte &ccedil;atışmalar en aza iner. &ldquo;Empati, &ouml;fkenin merhemidir&rdquo; der Daniel Goleman.</p>\r\n<h2>Verimlilik, k&acirc;rlılık ve iş kalitesi y&uuml;kselir</h2>\r\n<p>Tabii ki yukarıda oluşabilecek t&uuml;m faydalar, iş kalitesini, verimliliği, buna bağlı olarak k&acirc;rlılığı y&uuml;kseltir. Ve bu durum &ccedil;alışanların motivasyonuna da pozitif etki eder.</p>\r\n<h2>İşletmenin, paydaşları karşısındaki imajı g&uuml;&ccedil;lenir</h2>\r\n<p>Personelin etkin bir iletişime sahip olmasının en &ouml;nemli faydalarından biri de paydaşlar karşısındaki imajının g&uuml;&ccedil;lenmesidir. İmajı giderek g&uuml;&ccedil;lenen bir işletme rakiplerine oranla m&uuml;şteriler ve &ccedil;alışanlar tarafından daha &ccedil;ok tercih edilir.</p>\r\n<p>Etkin iletişimin faydaları sadece yukarıdakilerle sınırlı değildir. Etkin iletişim aynı zamanda, inovasyon, takım olabilmek, &ccedil;alışan bağlılığı, m&uuml;şteri ilişkileri, satış g&uuml;c&uuml;, &ccedil;alışan motivasyonu vb. bir&ccedil;ok konuda daha başarılı işler &ccedil;ıkarılmasının &ouml;n&uuml;n&uuml; a&ccedil;ar. Evet, etkin bir iletişim g&uuml;c&uuml;, ait olduğu yere beklentimizin &ouml;tesinde faydalar getirir. Etkin iletişimle ilgili olarak yukarıdaki t&uuml;m faydaları g&ouml;z &ouml;n&uuml;nde bulundurduğumuzda, bu alana ger&ccedil;ek&ccedil;i bir yatırım yapılması, işletmenin geleceği ve yaşam s&uuml;resi bakımından son derece &ouml;nemli olduğu aşik&acirc;rdır. İletişim eğitimleri, y&ouml;neticilere sunulacak olan liderlik eğitimi ile birleştiğinde organizasyona olan etkisi &ccedil;ok daha y&uuml;ksek olacaktır. &Ccedil;&uuml;nk&uuml; etkin liderlik anlayışının yeterince h&acirc;kim olmadığı bir işletmede hangi eğitim olursa olsun, personele olan pozitif etkisi sınırlı kalır.</p>', '1', '', '', 64, '2019-09-05 17:56:57', 'tr', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `blog_ayar`
--

CREATE TABLE `blog_ayar` (
  `id` int(11) NOT NULL,
  `back_color` varchar(22) NOT NULL,
  `width` varchar(2) NOT NULL,
  `padding` varchar(22) NOT NULL,
  `font_weight` varchar(22) NOT NULL,
  `baslik_color` varchar(222) NOT NULL,
  `spot_color` varchar(22) NOT NULL,
  `divider` varchar(22) NOT NULL,
  `box_bg_color` varchar(22) NOT NULL,
  `box_header_color` varchar(22) NOT NULL,
  `box_spot_color` varchar(22) NOT NULL,
  `box_more_color` varchar(22) NOT NULL,
  `blog_limit` varchar(22) NOT NULL,
  `border_radius` varchar(2) NOT NULL,
  `tags` text NOT NULL,
  `meta_desc` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `blog_ayar`
--

INSERT INTO `blog_ayar` (`id`, `back_color`, `width`, `padding`, `font_weight`, `baslik_color`, `spot_color`, `divider`, `box_bg_color`, `box_header_color`, `box_spot_color`, `box_more_color`, `blog_limit`, `border_radius`, `tags`, `meta_desc`) VALUES
(1, 'F8F8F8', '1', '65', 'bold', '0', '666666', 'divider', 'F8F8F8', '0', '666666', 'E05168', '3', '5', '', '');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `cerez_ayar`
--

CREATE TABLE `cerez_ayar` (
  `id` int(11) NOT NULL,
  `durum` varchar(2) DEFAULT NULL,
  `dil` varchar(22) DEFAULT NULL,
  `spot` text DEFAULT NULL,
  `link` text DEFAULT NULL,
  `link_text` text DEFAULT NULL,
  `button_text` varchar(222) DEFAULT NULL,
  `button_bg` varchar(22) DEFAULT NULL,
  `button_text_color` varchar(22) DEFAULT NULL,
  `bg_color` varchar(22) DEFAULT NULL,
  `bg_text_color` varchar(22) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `cerez_ayar`
--

INSERT INTO `cerez_ayar` (`id`, `durum`, `dil`, `spot`, `link`, `link_text`, `button_text`, `button_bg`, `button_text_color`, `bg_color`, `bg_text_color`) VALUES
(2, '1', 'tr', 'Deneyiminizi daha iyi hale getirmek için bu web sitesinde çerezleri kullanıyoruz. Devam ederek çerez kullanımımızı kabul etmiş oluyorsunuz', 'sayfa/gizlilik-sozlesmesi', 'Şartlar ve Koşullar', 'Anladım', '243559', '7FBD44', '374768', 'FFFFFF');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `dil`
--

CREATE TABLE `dil` (
  `id` int(11) NOT NULL,
  `baslik` varchar(22) DEFAULT NULL,
  `kisa_ad` varchar(3) DEFAULT NULL,
  `icerik` text DEFAULT NULL,
  `sira` int(11) DEFAULT NULL,
  `flag` varchar(222) DEFAULT NULL,
  `varsayilan` varchar(22) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `dil`
--

INSERT INTO `dil` (`id`, `baslik`, `kisa_ad`, `icerik`, `sira`, `flag`, `varsayilan`) VALUES
(53, 'Türkçe', 'tr', '<?php\r\n$diller[\'buradasiniz\'] = \"Buradasınız\";\r\n$diller[\'anasayfa\'] = \"Anasayfa\";\r\n$diller[\'arama-area\']   = \"Aramak istediğiniz ürünün bilgisini veya kodunu girin enter\'a basın\";\r\n$diller[\'arama-sonuclari\'] = \"Arama Sonuçları\";\r\n$diller[\'arama-sonuc-bulunamadi\'] = \"Aradığınız kelime veya cümleye ait ürün bulunamadı!\";\r\n$diller[\'mega-menu-baslik\'] = \"YENİ SEZON İNDİRİMLERİ\";\r\n$diller[\'mega-menu-icerik\'] = \"Bir Çok Üründe Geçerli Olmak Üzere İnanılmaz İndirim Sezonu Başladı.\";\r\n$diller[\'mega-menu-button\'] = \"ALIŞVERİŞE BAŞLA\";\r\n$diller[\'populer-urunler\'] = \"POPÜLER ÜRÜNLER\";\r\n$diller[\'kategoriler\'] = \"KATEGORİLER\";\r\n$diller[\'tum-kategoriler\'] = \"TÜM KATEGORİLER\";\r\n$diller[\'sepetiniz\'] = \"Sepetiniz\";\r\n$diller[\'teslimat-ve-odeme\'] = \"Teslimat ve Ödeme Yönteminiz\";\r\n$diller[\'odeme-bilgileri\'] = \"Ödeme Bilgileriniz\";\r\n$diller[\'sepete-git\'] = \"SEPETE GİT\";\r\n$diller[\'hizmetlerimiz\'] = \"Hizmetlerimiz\";\r\n$diller[\'hizmetlerimiz-aciklamasi\'] = \"Verdiğimiz hizmetlere aşağıdan ulaşabilirsiniz\";\r\n$diller[\'urunlerimiz\'] = \"ÜRÜNLERİMİZ\";\r\n$diller[\'urunlerimiz-aciklamasi\'] = \"Kredi kartına taksit imkanı ile ürünlerimizi satın alabilirsiniz\";\r\n$diller[\'incele\'] = \"İNCELE\";\r\n$diller[\'populer\'] = \"Popüler\";\r\n$diller[\'yeni\'] = \"Yeni\";\r\n$diller[\'urun-gruplari\'] =\"ÜRÜN GRUPLARI\";\r\n$diller[\'urunlere-git\'] =\"Ürünlere Git\";\r\n$diller[\'pricing-table\'] = \"Pricing Table\";\r\n$diller[\'pricing-aciklamasi\'] = \"Aşağıdaki tabloları inceleyerek kendinize en uygun paketi seçebilirsiniz\";\r\n$diller[\'pricing-button-yazisi\'] = \"SATIN AL\";\r\n$diller[\'pricing-tavsiye\'] =\"TAVSİYE EDİLEN\";\r\n$diller[\'blog\'] = \"BLOG\";\r\n$diller[\'blog-aciklamasi\'] = \"Bizden son haberlere ve duyurulara ulaşmak için aşağıdaki listelere gözatabilirsiniz\";\r\n$diller[\'blog-devamini-oku\'] = \"Devamını Oku\";\r\n$diller[\'blog-detay-populer\'] = \"Popüler Yazılar\";\r\n$diller[\'proje\'] = \"PROJELER\";\r\n$diller[\'proje-aciklamasi\'] = \"Bugüne kadar yaptığımız çalışmalara aşağıdan ulaşabilirsiniz\";\r\n$diller[\'proje-tumu\'] = \"TÜMÜ\";\r\n$diller[\'ekip\'] = \"PROFESYONEL EKİBİMİZ\";\r\n$diller[\'ekip-aciklamasi\'] = \"Yaptığımız güzel işleri kimler yapıyor merak ediyorsanız aşağıdan ulaşabilirsiniz\";\r\n$diller[\'ozellik\'] = \"Özellikler Neler?\";\r\n$diller[\'ozellik-aciklamasi\'] = \"Bu alanda satış yaptığınız ürününüze ait özellikleri sıralayabilirsiniz\";\r\n$diller[\'ozellik-tumu\'] = \"TÜM ÖZELLİKLER\";\r\n$diller[\'yorum\'] = \"Müşterilerimizin Yorumları\";\r\n$diller[\'yorum-aciklamasi\'] = \"Birlikte çalıştığımız müşterilerimiz hakkımızda neler söyledi?\";\r\n$diller[\'ebulten\'] = \"E-Bülten Aboneliği\";\r\n$diller[\'ebulten-aciklamasi\'] = \"Tüm gelişmelerden ve indirimlerden haberdar olmak istiyorsanız e-bülten aboneliğine kayıt olun.\";\r\n$diller[\'ebulten-placeholder\'] = \"Lütfen E-Posta Adresinizi Girin\";\r\n$diller[\'ebulten-submit\'] = \"ABONE OL\";\r\n$diller[\'marka\'] = \"MARKALAR\";\r\n$diller[\'marka-aciklamasi\'] = \"Partnerlerimiz ve referanslarımız\";\r\n$diller[\'footer-hakkimizda-devami\'] = \"Devamı\";\r\n$diller[\'calisma-saatleri\'] = \"ÇALIŞMA SAATLERİ\";\r\n$diller[\'kurumsal\'] = \"KURUMSAL\";\r\n$diller[\'baglantilar\'] = \"BAĞLANTILAR\";\r\n$diller[\'video\'] = \"VİDEOLAR\";\r\n$diller[\'video-aciklamasi\'] = \"Firmamıza ait yapılan çalışamalardan oluşan kolaj videolar\";\r\n$diller[\'videoyu-izle\'] = \"Videoyu İzle\";\r\n$diller[\'belge\'] = \"BELGELERİMİZ\";\r\n$diller[\'belge-aciklamasi\'] = \"Firmamıza ait tüm sertifika ve belgeler\";\r\n$diller[\'belge-incele\'] = \"İNCELE\";\r\n$diller[\'beceri\'] = \"UZMANLIKLARIMIZ\";\r\n$diller[\'beceri-aciklamasi\'] = \"Duis vel nibh at velit scelerisque suscipit. Nunc sed turpis. Fusce egestas elit eget lorem. Sed cursus turpis vitae tortor\";\r\n$diller[\'katalog\'] = \"E-Katalog\";\r\n$diller[\'katalog-aciklamasi\'] = \"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris scelerisque lacus quis nibh pulvinar dignissim. Duis sagittis nisi et sem aliquet, non ultrices risus egestas. Nam et varius libero\";\r\n$diller[\'banka-hesap\'] = \"Hesap Numaralarımız\";\r\n$diller[\'banka-hesap-aciklamasi\'] = \"EFT/Havale seçeneği ile satın alımı gerçekleştirdiyseniz lütfen aşağıdaki hesap bilgilerimizden birine gönderim yapınız\";\r\n$diller[\'banka-adi\'] = \"BANKA\";\r\n$diller[\'banka-hesap-sahibi\'] = \"HESAP SAHİBİ\";\r\n$diller[\'banka-sube\'] = \"ŞUBE KODU\";\r\n$diller[\'banka-hesap-no\'] = \"HESAP NUMARASI\";\r\n$diller[\'banka-iban\'] = \"IBAN\";\r\n$diller[\'foto-galeri\'] = \"Foto Galeri\";\r\n$diller[\'foto-galeri-aciklamasi\'] = \"Firmamıza ait fotoğraf albümlerine aşağıdan ulaşabilirsiniz\";\r\n$diller[\'insan-kaynaklari\'] = \"İnsan Kaynakları\";\r\n$diller[\'insan-kaynaklari-aciklamasi\'] = \"Firmamızdaki boş pozisyonlar için formu doldurarak iş başvurusunda bulunabilirsiniz\";\r\n$diller[\'isim-soyisim\'] = \"İsim Soyisim\";\r\n$diller[\'dogum-tarihi\'] = \"Doğum Tarihiniz\";\r\n$diller[\'dogum-tarihi-kisa\'] = \"gg/aa/yyyy\";\r\n$diller[\'cinsiyetiniz\'] = \"Cinsiyetiniz\";\r\n$diller[\'secim-yap\'] = \"Seçim Yapın\";\r\n$diller[\'erkek\'] = \"Erkek\";\r\n$diller[\'kadin\'] = \"Kadın\";\r\n$diller[\'medeni-haliniz\'] = \"Medeni Haliniz\";\r\n$diller[\'evli\'] = \"Evli\";\r\n$diller[\'bekar\'] = \"Bekar\";\r\n$diller[\'kan-grubu\'] = \"Kan Grubunuz\";\r\n$diller[\'telefon-numaraniz\'] = \"Telefon Numaranız\";\r\n$diller[\'email-adresiniz\'] = \"E-Mail Adresiniz\";\r\n$diller[\'il\'] = \"Şehir\";\r\n$diller[\'ilce\'] = \"İlçe\";\r\n$diller[\'askerlik\'] = \"Askerlik Durumu\";\r\n$diller[\'askerlik-aciklamasi\'] = \"Tecilli ise süresini belirtiniz\";\r\n$diller[\'ehliyet\'] = \"Ehliyetiniz var mı?\";\r\n$diller[\'ehliyet-aciklamasi\'] = \"Var ise hangisi olduğunu belirtiniz\";\r\n$diller[\'egitim-durumu\'] = \"Eğitim Durumunuz\";\r\n$diller[\'yabanci-dil-durumu\'] = \"Yabancı Dil Durumunuz\";\r\n$diller[\'calisma-tecrubeleri\'] = \"Önceki Çalışma Deneyimleriniz\";\r\n$diller[\'bilgi-referans\'] = \"Kısaca Hakkınızda ve Referanslarınız\";\r\n$diller[\'form-eksiksiz-doldur-alani\'] = \"Lütfen tüm alanları eksiksiz doldurunuz.\";\r\n$diller[\'diger-bilgileriniz\'] = \"Diğer Bilgileriniz\";\r\n$diller[\'guvenlik-kodu\'] = \"Güvenlik Kodu\";\r\n$diller[\'basvuruyu-gonder\'] = \"Başvuruyu Gönder\";\r\n$diller[\'button-tamam\'] = \"TAMAM\";\r\n$diller[\'post-basarili\'] = \"BAŞARILI!\";\r\n$diller[\'post-basvuru-basarili-aciklamasi\'] = \"Başvurunuz bize ulaşmıştır. En kısa sürede sizinle iletişime geçilecektir.\";\r\n$diller[\'post-iletisim-basarili-aciklamasi\'] = \"Mesajınız bize ulaşmıştır.\";\r\n$diller[\'post-hata\'] = \"HATA!\";\r\n$diller[\'post-guvenlik-kod-hata\'] = \"Güvenlik Kodunu Yanlış Girdiniz.\";\r\n$diller[\'paylas\'] = \"Paylaşın\";\r\n$diller[\'etiketler\'] = \"Etiketler\";\r\n$diller[\'iletisim-title\'] = \"İletişim\";\r\n$diller[\'iletisime-gec\'] = \"İletişime Geçin\";\r\n$diller[\'bize-yazin\'] = \"Bize Yazın\";\r\n$diller[\'iletisim-isim\'] = \"İsim\";\r\n$diller[\'iletisim-mail\'] = \"E-Posta\";\r\n$diller[\'iletisim-telno\'] = \"Telefon\";\r\n$diller[\'iletisim-mesaj\'] = \"Mesaj\";\r\n$diller[\'iletisim-button-gonder\'] = \"Mesajı Gönder\";\r\n$diller[\'proje-adi\'] = \"PROJE ADI\";\r\n$diller[\'proje-baslangic\'] = \"BAŞLAMA\";\r\n$diller[\'proje-bitis\'] = \"BİTİŞ\";\r\n$diller[\'proje-link\'] = \"Proje Web Sitesi\";\r\n$diller[\'proje-hakkinda\'] = \"PROJE HAKKINDA\";\r\n$diller[\'proje-ulasim\'] = \"ULAŞIM\";\r\n$diller[\'proje-galeri\'] = \"GALERİ\";\r\n$diller[\'proje-videosu\'] = \"PROJE VİDEOSU\";\r\n$diller[\'urun-toplam-sayi\'] = \"Toplam ürün sayısı\";\r\n$diller[\'urun-siralama-yeni\'] = \"En Yeni Ürünler\";\r\n$diller[\'urun-siralama-populer\'] = \"Popüler Ürünler\";\r\n$diller[\'urun-siralama-artan\'] = \"Fiyatı Artan\";\r\n$diller[\'urun-siralama-azalan\'] = \"Fiyatı Azalan\";\r\n$diller[\'urun-kategorileri\'] = \"ÜRÜN KATEGORİLERİ\";\r\n$diller[\'urun-sayi-yazisi\'] = \"Ürün\";\r\n$diller[\'urun-arayin\'] = \"ÜRÜN ARAYIN\";\r\n$diller[\'urun-ara-button-yazi\'] = \"ARA\";\r\n$diller[\'urun-ara-input-aciklama\'] = \"Kelime veya ürün kodu\";\r\n$diller[\'sayfalama-ilk\'] = \"İlk\";\r\n$diller[\'sayfalama-onceki\'] = \"Önceki\";\r\n$diller[\'sayfalama-sonraki\'] = \"Sonraki\";\r\n$diller[\'sayfalama-son\'] = \"Son\";\r\n$diller[\'urun-kodu\'] = \"Ürün Kodu\";\r\n$diller[\'kategori\'] = \"Kategori\";\r\n$diller[\'stok-durumu\'] = \"Stok Durumu\";\r\n$diller[\'stok-mevcut\'] = \"Mevcut\";\r\n$diller[\'stok-yok\'] = \"Stokta Yok\";\r\n$diller[\'stok-adet-yazisi\'] = \"Adet\";\r\n$diller[\'kargo-ucreti\'] = \"Kargo Ücreti\";\r\n$diller[\'kargo-ucretsiz\'] = \"Ücretsiz Kargo\";\r\n$diller[\'kargo-limit-aciklamasi\'] = \"ve Üzeri Alışverişlerinizde Kargo Bedava!\";\r\n$diller[\'sepete-ekle\'] = \"SEPETE EKLE\";\r\n$diller[\'whatsapp-siparis\'] = \"WHATSAPP\'TAN SİPARİŞ\";\r\n$diller[\'normal-siparis\'] = \"SİPARİŞ VER\";\r\n$diller[\'urun-detay-aciklama\'] = \"AÇIKLAMA\";\r\n$diller[\'urun-detay-ekbilgi\'] = \"EK BİLGİLER\";\r\n$diller[\'urun-detay-video\'] = \"ÜRÜN VİDEOSU\";\r\n$diller[\'benzer-urunler\'] = \"BENZER ÜRÜNLER\";\r\n$diller[\'normal-siparis-gonder\'] = \"Siparişi Gönder\";\r\n$diller[\'modal-kapat\'] = \"Kapat\";\r\n$diller[\'siparis-isim\'] = \"İsim Soyisim\";\r\n$diller[\'siparis-eposta\'] = \"E-Posta Adresiniz\";\r\n$diller[\'siparis-tel\'] = \"Telefon Numaranız\";\r\n$diller[\'siparis-urun\'] = \"Sipariş Edilen Ürün ve Ürün Kodu\";\r\n$diller[\'siparis-sehir\'] = \"İlçe / Şehir\";\r\n$diller[\'siparis-postakodu\'] = \"Posta Kodu\";\r\n$diller[\'siparis-adres\'] = \"Adresiniz\";\r\n$diller[\'siparis-not\'] = \"Sipariş İle İlgili Notunuz\";\r\n$diller[\'normal-siparis-basarili\'] = \"Siparişiniz Başarılı\";\r\n$diller[\'normal-siparis-basarili-aciklamasi\'] = \"Siparişiniz elimize ulaştı. En Kısa Sürede Sizinle İletişime Geçilecektir.\";\r\n$diller[\'kupon-kodu\'] = \"Kupon Kodu\";\r\n$diller[\'kupon-kodu-button\'] = \"GÜNCELLE\";\r\n$diller[\'sepet-urun\'] = \"ÜRÜN\";\r\n$diller[\'sepet-birim-fiyat\'] = \"BİRİM FİYATI\";\r\n$diller[\'sepet-adet\'] = \"ADET\";\r\n$diller[\'sepet-toplam-1\'] = \"TOPLAM\";\r\n$diller[\'sepet-toplam-2\'] = \"SEPET TOPLAMI\";\r\n$diller[\'siparis-detaylari\'] = \"SİPARİŞ DETAYLARI\";\r\n$diller[\'alisverise-devam\'] = \"ALIŞVERİŞE DEVAM ET\";\r\n$diller[\'ara-toplam\'] = \"Ara Toplam\";\r\n$diller[\'kdv\'] = \"KDV\";\r\n$diller[\'kargo-bedeli\'] = \"Kargo Bedeli\";\r\n$diller[\'sepet-ilerle-button\'] = \"ONAYLA VE İLERLE\";\r\n$diller[\'sepet-bos-aciklamasi\'] = \"Alışveriş sepetiniz boş!\";\r\n$diller[\'odeme-yontemi-secin\'] = \"ÖDEME YÖNTEMİ SEÇİN\";\r\n$diller[\'odeme-isim\'] = \"Adınız\";\r\n$diller[\'odeme-soyisim\'] = \"Soyadınız\";\r\n$diller[\'odeme-eposta\'] = \"E-Posta\";\r\n$diller[\'odeme-tel\'] = \"Telefon Numaranız\";\r\n$diller[\'odeme-sehir\'] = \"Şehir\";\r\n$diller[\'odeme-ilce\'] = \"İlçe\";\r\n$diller[\'odeme-postakodu\'] = \"Posta Kodu\";\r\n$diller[\'odeme-adres\'] = \"Sipariş Adresiniz\";\r\n$diller[\'odeme-not\'] = \"Sipariş İle İlgili Notunuz\";\r\n$diller[\'odeme-tur-kredi-karti\'] = \"Kredi Kartı / Banka Kartı\";\r\n$diller[\'odeme-tur-kredi-karti-aciklamasi\'] = \"Kredi kartınızın taksit avantajlarıyla satın alabilirsiniz\";\r\n$diller[\'odeme-tur-havale\'] = \"Havale / EFT\";\r\n$diller[\'odeme-tur-havale-aciklamasi\'] = \"Havale - Eft seçeneği ile satın almak için siparişinizin ardından banka hesap numaralarımızdan birisine ödemeniz gereken tutarı eksiksiz göndermeniz gerekmektedir\";\r\n$diller[\"mesafeli-satis-sozlesmesi\"] = \"Mesafeli Satış Sözleşmesi\";\r\n$diller[\"mesafeli-satis-sozlesmesi-onay\"] = \"Mesafeli Satış Sözleşmesini Onaylıyorum\";\r\n$diller[\'odemeye-gec\'] = \"ÖDEMEYE GEÇ\";\r\n$diller[\'siparis-sonucu\'] = \"Sipariş Sonucu\";\r\n$diller[\'siparis-basarili\'] = \"Siparişiniz başarıyla oluşturulmuştur.\";\r\n$diller[\'eft-havale-basarili-aciklamasi\'] = \"Siparişinizin tamamlanabilmesi için lütfen ödeyeceğiniz tutarı eksiksiz olarak hesap numaralarımızdan birisine gönderip bize bilgi veriniz\";\r\n$diller[\'siparis-numaraniz\'] = \"Sipariş Numaranız\";\r\n$diller[\'odenecek-tutar\'] = \"Ödenecek Tutar\";\r\n$diller[\'banka-hesap-numaralarimiz\'] = \"BANKA HESAP NUMARALARIMIZ\";\r\n$diller[\'sss\'] = \"Sık Sorulan Sorular\";\r\n$diller[\'sss-aciklamasi\'] = \"Firmamız hakkında tüm merak ettiklerinizi aşağıdaki sorular içinde bulabilirsiniz\";\r\n$diller[\'modul-hakkimizda-devami\'] = \"DEVAMI\";\r\n$diller[\'varyant-secin-yazisi\'] = \"Seçim Yapın\";\r\n$diller[\'404-aciklama\'] = \"Üzgünüz! Aradığınız sayfayı bulamadık. Tekrardan anasayfaya gidebilirsiniz\";\r\n$diller[\'form-eksik-alan\'] = \"Lütfen Tüm Alanları Eksiksiz Doldurunuz\";\r\n$diller[\'urunler-mobil-kategoriler-yazisi\'] = \"ÜRÜN KATEGORİLERİ\";\r\n$diller[\'uyelik-header\'] = \"Üyelik/Giriş\";\r\n$diller[\'uyelik-header-ok\'] = \"Hesabım\";\r\n$diller[\'uyelik-giris-yapilmamis\'] = \"Üye Girişi Yapılmamış!\";\r\n$diller[\'uyelik-kisa-aciklama\'] = \"Dev fırsatlardan veya kampanyalardan yararlanmak için hemen üye olun!\";\r\n$diller[\'uyelik-giris-button\'] = \"Üye Girişi\";\r\n$diller[\'uyelik-uye-ol-button\'] = \"Yeni Üyelik\";\r\n$diller[\'uyelik-giris-sayfa-baslik\'] = \"Üye Girişi Sayfası\";\r\n$diller[\'uyelik-giris-sayfa-uyelik-baslik\'] = \"Üye Değil misiniz?\";\r\n$diller[\'uyelik-giris-sayfa-uyelik-aciklama\'] = \"Ürünlerimizi satın alabilmek ve bir çok kampanya\'dan faydalanabilmek için üye olmanız gerekmektedir.\";\r\n$diller[\'hemen-uye-olun\'] = \"Hemen Üye Olun\";\r\n$diller[\'uye-girisi\'] = \"Üye Girişi\";\r\n$diller[\'uye-girisi-eposta\'] = \"E-Posta Adresiniz\";\r\n$diller[\'uye-girisi-sifre\'] = \"Şifreniz\";\r\n$diller[\'uye-girisi-hatirla\'] = \"Beni Hatırla\";\r\n$diller[\'uye-girisi-unuttum\'] = \"Şifremi Unuttum!\";\r\n$diller[\'uye-girisi-button\'] = \"GİRİŞ YAP\";\r\n$diller[\'uyepanel-hesap\'] = \"Hesap Bilgileriniz\";\r\n$diller[\'uyepanel-sifredegis\'] = \"Şifrenizi Değiştirin\";\r\n$diller[\'uyepanel-siparis\'] = \"Siparişleriniz\";\r\n$diller[\'uyepanel-adresler\'] = \"Kayıtlı Adresleriniz\";\r\n$diller[\'uyepanel-destek\'] = \"Destek Mesajları\";\r\n$diller[\'uyepanel-cikis\'] = \"Çıkış Yapın\";\r\n$diller[\'yeni-uyelik-sayfa-baslik\'] = \"Yeni Üyelik Formu\";\r\n$diller[\'yeni-uyelik-isim\'] = \"İsim\";\r\n$diller[\'yeni-uyelik-soyisim\'] = \"Soyisim\";\r\n$diller[\'yeni-uyelik-telefon\'] = \"Telefon Numaranız\";\r\n$diller[\'yeni-uyelik-eposta\'] = \"E-Posta Adresiniz\";\r\n$diller[\'yeni-uyelik-sifre\'] = \"Şifreniz\";\r\n$diller[\'yeni-uyelik-sifre-tekrar\'] = \"Şifreniz Tekrar\";\r\n$diller[\'yeni-uyelik-tc\'] = \"TC Kimlik Numaranız\";\r\n$diller[\'yeni-uyelik-cinsiyet\'] = \"Cinsiyetiniz\";\r\n$diller[\'yeni-uyelik-erkek\'] = \"Erkek\";\r\n$diller[\'yeni-uyelik-kadin\'] = \"Kadın\";\r\n$diller[\'yeni-uyelik-sozlesme\'] = \"Üyelik Sözleşmesini Onaylıyorum\";\r\n$diller[\'yeni-uyelik-button\'] = \"ÜYE OL\";\r\n$diller[\'uyelik-sozlesmesi\'] = \"Üyelik Sözleşmesi\";\r\n$diller[\'yeni-uyelik-basarili\'] = \"Üyeliğiniz Başarıyla Oluşturulmuştur\";\r\n$diller[\'yeni-uyelik-basarili-aciklama\'] = \"Yukarıdaki hesabım alanına tıklayarak hesabınızla ilgili herşeyi bulabilirsiniz\";\r\n$diller[\'uyelik-sifre-degistir\'] = \"Şifrenizi Değiştirmek İçin Tıklayın\";\r\n$diller[\'uyelik-sifre-aciklama\'] = \"Güvenliğiniz için tahmin edilemez bir şifre belirleyin\";\r\n$diller[\'uyelik-sifre-eski\'] = \"Mevcut Şifreniz\";\r\n$diller[\'uyelik-sifre-yeni\'] = \"Yeni Şifreniz\";\r\n$diller[\'uyelik-sifre-yeni-tekrar\'] = \"Yeni Şifreniz Tekrar\";\r\n$diller[\'uyelik-guncelle-button\'] = \"Güncelle\";\r\n$diller[\'uyelik-guncellendi-yazisi\'] = \"Bilgileriniz Güncellenmiştir\";\r\n$diller[\'uyelik-bos-alan\'] = \"Boş Alan Bırakılamaz!\";\r\n$diller[\'uyelik-yanlis-bilgiler\'] = \"Bilgileriniz Yanlış!\";\r\n$diller[\'uyelik-gecersiz-eposta\'] = \"Geçerli Bir E-Posta Adresi Girin!\";\r\n$diller[\'uyelik-eposta-mevcut\'] = \"Bu E-Posta Adresini Kullanamazsınız!\";\r\n$diller[\'uyelik-sifre-hata\'] = \"Mevcut şifrenizi yanlış girdiniz\";\r\n$diller[\'uyelik-sifre-hata-2\'] = \"Yeni şifreniz ile tekrarı aynı değil\";\r\n$diller[\'uyelik-sifre-hata-3\'] = \"Mevcut şifreniz yenisi ile aynı olamaz!\";\r\n$diller[\'uyelik-bilgi-destek\'] = \"Siparişleriniz ile ilgili soru veya problemleriniz için <strong>destek mesajları</strong> alanından bize mesaj gönderebilirsiniz\";\r\n$diller[\'uyelik-siparis-siralama-bilgi\'] = \"En son verilen siparişlerden ilk verilenlere doğru sıralanır\";\r\n$diller[\'uyelik-siparis-no\'] = \"Sipariş Numarası\";\r\n$diller[\'uyelik-siparis-sahibi\'] = \"Sipariş Sahibi\";\r\n$diller[\'uyelik-siparis-tur\'] = \"Ödeme Yöntemi\";\r\n$diller[\'uyelik-siparis-durum\'] = \"Sipariş Durumu\";\r\n$diller[\'uyelik-siparis-eposta\'] = \"Alıcı E-Posta Adresi\";\r\n$diller[\'uyelik-siparis-telefon\'] = \"Alıcı Telefon Numarası\";\r\n$diller[\'uyelik-siparis-adres\'] = \"Sipariş Adresi\";\r\n$diller[\'uyelik-siparis-fatura-adres\'] = \"Fatura Adresi\";\r\n$diller[\'uyelik-siparis-adet-yazisi\'] = \"Adet Ürün\";\r\n$diller[\'uyelik-siparis-tarih\'] = \"Sipariş Tarihi\";\r\n$diller[\'uyelik-siparis-toplam\'] = \"Toplam\";\r\n$diller[\'uyelik-siparis-button\'] = \"SİPARİŞ DETAYI\";\r\n$diller[\'uyelik-siparis-durum-yeni\'] = \"Yeni Sipariş\";\r\n$diller[\'uyelik-siparis-durum-odeme\'] = \"Ödeme Bekleniyor\";\r\n$diller[\'uyelik-siparis-durum-hazirlanma\'] = \"Hazırlanıyor\";\r\n$diller[\'uyelik-siparis-durum-tedarik\'] = \"Tedarik Ediliyor\";\r\n$diller[\'uyelik-siparis-durum-kargolandi\'] = \"Kargoya Verildi\";\r\n$diller[\'uyelik-siparis-durum-tamamlandi\'] = \"Tamamlandı\";\r\n$diller[\'uyelik-siparis-durum-iptal\'] = \"İptal Edildi\";\r\n$diller[\'uyelik-siparis-bulunamadi\'] = \"Henüz siparişiniz bulunmamaktadır. Hemen alışveriş yaparak fırsatlardan faydalanabilirsiniz\";\r\n$diller[\'uyelik-siparis-detay-baslik\'] = \"Numaralı Siparişinizin Detayları\";\r\n$diller[\'uyelik-siparis-detay-urunler\'] = \"Sipariş Edilen Ürün veya Ürünler\";\r\n$diller[\'uyelik-geridon-button-yazisi\'] = \"Geri Dön\";\r\n$diller[\'uyelik-siparis-urun-birim\'] = \"BİRİM FİYAT\";\r\n$diller[\'uyelik-siparis-urun-adet\'] = \"ADET\";\r\n$diller[\'uyelik-siparis-urun-kdv\'] = \"TOPLAM KDV\";\r\n$diller[\'uyelik-siparis-urun-kargo\'] = \"KARGO ÜCRETİ\";\r\n$diller[\'uyelik-siparis-urun-toplam\'] = \"TOPLAM\";\r\n$diller[\'uyelik-siparis-urun-kargofirma\'] = \"KARGO FİRMASI\";\r\n$diller[\'uyelik-siparis-urun-takipno\'] = \"TAKİP NUMARASI\";\r\n$diller[\'uyelik-adres-yok\'] = \"Henüz adres eklenmemiş. Sipariş verebilmek için adres tanımlaması yapmanız gerekmektedir.\";\r\n$diller[\'uyelik-adres-ekle\'] = \"YENİ ADRES EKLE\";\r\n$diller[\'uyelik-adres-duzenle\'] = \"ADRESİ DÜZENLE\";\r\n$diller[\'uyelik-adres-basligi\'] = \"Adres Başlığı\";\r\n$diller[\'uyelik-adres-sehir\'] = \"Şehir\";\r\n$diller[\'uyelik-adres-ilce\'] = \"İlçe\";\r\n$diller[\'uyelik-adres-postakodu\'] = \"Posta Kodu\";\r\n$diller[\'uyelik-adres-adres\'] = \"Sipariş Adresiniz\";\r\n$diller[\'uyelik-adres-adres-fatura\'] = \"Fatura Adresiniz\";\r\n$diller[\'uyelik-adres-ekle-button\'] = \"Adresi Ekle\";\r\n$diller[\'uyelik-adres-duzenle-button\'] = \"Adresi Düzenle\";\r\n$diller[\'uyelik-adres-ekle-basarili\'] = \"Adres Bilgileriniz Eklenmiştir\";\r\n$diller[\'uyelik-adres-guncelle-basarili\'] = \"Adres Bilgileriniz Güncellenmiştir\";\r\n$diller[\'uyelik-adres-button-duzenle\'] = \"Düzenle\";\r\n$diller[\'uyelik-adres-button-sil\'] = \"Adresi Sil\";\r\n$diller[\'uyelik-adres-sil-uyari\'] = \"Seçtiğiniz adresin silinmesini istiyor musunuz?\";\r\n$diller[\'uyelik-adres-sil-iptal\'] = \"İptal\";\r\n$diller[\'uyelik-adres-sil\'] = \"Evet Sil\";\r\n$diller[\'uyelik-adres-sil-basarili\'] = \"Seçtiğiniz Adres Silinmiştir\";\r\n$diller[\'uyelik-destek-mesaj-yok\'] = \" Sipariş veya diğer konularda herhangi bir destek hizmeti almak için lütfen bize mesaj gönderin\";\r\n$diller[\'uyelik-destek-yeni\'] = \"YENİ DESTEK TALEBİ\";\r\n$diller[\'uyelik-destek-olusturulma-tarih\'] = \"Oluşturulma Tarihi\";\r\n$diller[\'uyelik-destek-son-tarih\'] = \"Son İşlem Tarihi\";\r\n$diller[\'uyelik-destek-no\'] = \"Destek No\";\r\n$diller[\'uyelik-destek-mesajiniz\'] = \"Mesajınız\";\r\n$diller[\'uyelik-destek-siparisno-uyari\'] = \"Sipariş ile ilgili destek talepleriniz için sipariş numaranızı eklemeyi unutmayınız\";\r\n$diller[\'uyelik-destek-konu\'] = \"Konu\";\r\n$diller[\'uyelik-destek-durum\'] = \"Durumu\";\r\n$diller[\'uyelik-destek-acik\'] = \"Açık\";\r\n$diller[\'uyelik-destek-cevaplandi\'] = \"Cevaplandı\";\r\n$diller[\'uyelik-destek-incele\'] = \"TALEBİ İNCELE\";\r\n$diller[\'uyelik-destek-detay-baslik\'] = \"Numaralı Destek Talebiniz\";\r\n$diller[\'uyelik-destek-mesajlar\'] = \"Mesajlar\";\r\n$diller[\'uyelik-destek-yeni-mesaj-gonder\'] = \"YENİ MESAJ GÖNDER\";\r\n$diller[\'uyelik-destek-mesaj-destek-birimi\'] = \"DESTEK BİRİMİ\";\r\n$diller[\'uyelik-destek-mesaj-gonder\'] = \"GÖNDER\";\r\n$diller[\'uyelik-destek-mesaj-basarili-yazisi\'] = \"Mesajınız Başarıyla Gönderilmiştir\";\r\n$diller[\'uyelik-destek-mesaj-hat-yazisi\'] = \"Boş Alan Bırakılamaz!\";\r\n$diller[\'uyepanel-kullanici-menusu\'] = \"KULLANICI MENÜSÜ\";\r\n$diller[\'uyegiris-modal-baslik\'] = \"İlerleyebilmek İçin Giriş Yapmalısınız\";\r\n$diller[\'uyegiris-modal-aciklama\'] = \"En uygun fiyat ve hızlı alışveriş garantisi\";\r\n$diller[\'uyegiris-modal-uyelik-yok\'] = \"ÜYELİĞİNİZ YOK MU?\";\r\n$diller[\'uyelik-siparis-uyari-yazisi\'] = \"UYARI!\";\r\n$diller[\'uyelik-sifemi-unuttum-bilgi\'] = \"BİLGİLENDİRME\";\r\n$diller[\'reset-my-password\'] = \"ŞİFREMİ SIFIRLA\";\r\n$diller[\'uyelik-sifemi-unuttum-bilgi-aciklama\'] = \"Girdiğiniz e-posta adresi eğer geçerli ise size bir e-posta gönderilecektir. Gönderilen mesaj içerisindeki adrese tıklayarak yeni şifrenizi oluşturabilirsiniz\";\r\n$diller[\'uyelik-sifre-sifirla-title\'] = \"Şifrenizi Sıfırlayın\";\r\n$diller[\'uyelik-sifemi-unuttum-basarili-baslik\'] = \"BAŞARILI\";\r\n$diller[\'uyelik-sifemi-unuttum-basarili-aciklama\'] = \"Şifrenizi sıfırlayabileceğiniz link e-posta adresinize gönderilmiştir\";\r\n$diller[\'urun-detay-yorum-baslik\'] = \"ÜRÜN YORUMLARI\";\r\n$diller[\'urun-detay-yorum-degerlendirme\'] = \"Değerlendirme\";\r\n$diller[\'urun-detay-toplam-yorum-degerlendirme-yazisi\'] = \"değerlendirme ve yorum\";\r\n$diller[\'urun-detay-yorum-yapin-yazisi\'] = \"Yorum Yapın\";\r\n$diller[\'urun-detay-yorum-uyelik-uyarisi\'] = \"Yorum yapabilmek için giriş yapmanız gerekmektedir.\";\r\n$diller[\'urun-detay-yorum-uyelik-button-yazisi\'] = \"ÜYE GİRİŞİ / YENİ ÜYELİK\";\r\n$diller[\'urun-detay-yorum-bilgi-yazisi\'] = \"Bu ürüne yorum yazmak için aşağıdaki butonu kullanabilirsiniz.\";\r\n$diller[\'urun-detay-yorum-yap-button-yazisi\'] = \"YORUM YAPMAK İÇİN TIKLAYIN\";\r\n$diller[\'urun-detay-yorum-ortalama-yazisi\'] = \"Bu ürünün toplam değerlendirme ortalaması\";\r\n$diller[\'urun-detay-modal-urunu-degerlendirin\'] = \"Bu Ürünü Değerlendirin\";\r\n$diller[\'urun-detay-modal-puaniniz\'] = \"Puanınızı Seçin\";\r\n$diller[\'urun-detay-modal-yorum-basliginiz\'] = \"Yorum Başlığınız\";\r\n$diller[\'urun-detay-modal-yorumunuz\'] = \"Yorumunuz\";\r\n$diller[\'urun-detay-modal-gizlilik\'] = \"İsmim ve Soyismim Gizlensin\";\r\n$diller[\'urun-detay-modal-yorumu-gonder-button-yazisi\'] = \"Yorumu Gönder\";\r\n$diller[\'urun-detay-yorum-basarili-baslik\'] = \"Yorumunuz Gönderilmiştir\";\r\n$diller[\'urun-detay-yorum-basarili-aciklama\'] = \"Yorumunuz onaylandıktan sonra yayınlanacaktır. Değerlendirmeniz için teşekkür ederiz\";\r\n$diller[\'urun-detay-yorum-uye-girisi-basarili\'] = \"Giriş Başarılı\";\r\n$diller[\'urun-detay-yorum-uye-girisi-basarili-aciklamasi\'] = \"Şimdi yorumunuzu yazabilirsiniz\";\r\n$diller[\'urun-detay-daha-fazla-yorum-goster\'] = \"Daha Fazla Yorum Göster\";\r\n$diller[\'urun-detay-daha-fazla-yorum-bitis\'] = \"Başka Yorum Bulunamadı\";\r\n$diller[\'urun-detay-yorum-yok\'] = \"Henüz Yorum Eklenmemiş!\";\r\n$diller[\'urun-detay-degerlendirme-yok\'] = \"Bu ürün için değerlendirme yapılmamış!\";\r\n$diller[\'urun-detay-yorum-bos-alan-baslik\'] = \"Hata Oluştu\";\r\n$diller[\'urun-detay-yorum-bos-alan-aciklama\'] = \"Boş alan bırakamazsınız\";\r\n$diller[\'uyelik-uye-yorumlari\'] = \"Ürün Yorumlarınız\";\r\n$diller[\'uyelik-uye-yorumlar-sayisi-yazisi\'] = \"Toplam yorum ve değerlendirme sayınız\";\r\n$diller[\'uyelik-uye-yorum-bulunamadi-yazisi\'] = \"Henüz hiç bir ürüne yorum ve değerlendirme yapılmamış.\";\r\n$diller[\'uyelik-uye-onay-bekleyen-yazisi\'] = \"ONAY BEKLEYEN\";\r\n$diller[\'uyelik-uye-onaylanan-yazisi\'] = \"ONAYLANAN\";\r\n$diller[\'uyelik-uye-urun-oyunuz\'] = \"Bu ürün için verdiğiniz oy\";\r\n$diller[\'topheader-teklif-button-yazisi\'] = \"TEKLİF AL\";\r\n$diller[\'topheader-siparis-takip-button-yazisi\'] = \"SİPARİŞ TAKİP\";\r\n$diller[\'teklif-form-baslik\'] = \"Bizden Teklif Alın\";\r\n$diller[\'teklif-form-aciklama\'] = \"Projeleriniz için bize detaylı bilgi verip fiyat teklifi alabilirsiniz. Lütfen tüm alanları doldurup aklınızdaki projeyi detaylarıyla yazınız\";\r\n$diller[\'teklif-form-isim\'] = \"Adınız Soyadınız\";\r\n$diller[\'teklif-form-eposta\'] = \"E-Posta Adresiniz\";\r\n$diller[\'teklif-form-tel\'] = \"Telefon Numaranız\";\r\n$diller[\'teklif-form-firma-bilgi\'] = \"Firmanız Hakkında Kısa Bilgi\";\r\n$diller[\'teklif-form-konu\'] = \"Proje Konusu\";\r\n$diller[\'teklif-form-icerik\'] = \"Projeniz Hakkında Detaylar\";\r\n$diller[\'teklif-form-dosya\'] = \"Ek Dosya\";\r\n$diller[\'teklif-form-gonder-button\'] = \"Teklif Talebinde Bulun\";\r\n$diller[\'teklif-form-hatali-eposta-uyari\'] = \"Lütfen Geçerli Bir E-Posta Adresi Giriniz\";\r\n$diller[\'teklif-form-hatali-dosya-tipi\'] = \"Belirtilen dosya tipleri harici uzantı kullanılamaz\";\r\n$diller[\'teklif-form-basarili-yazisi\'] = \"Projeniz incelenip en kısa sürede tarafınıza teklif yapılacaktır\";\r\n$diller[\'siparis-takip-baslik\'] = \"Sipariş Takip\";\r\n$diller[\'siparis-takip-aciklama\'] = \"Siparişinizin son durumunu öğrenmek için lütfen sipariş numaranızı giriniz\";\r\n$diller[\'siparis-takip-button\'] = \"Siparişi Sorgula\";\r\n$diller[\'siparis-takip-tekrar-sorgula-button\'] = \"Yeni Bir Sipariş Sorgulayın\";\r\n$diller[\'siparis-takip-bulunamadi\'] = \"Herhangi bir sipariş bulunamadı!\";\r\n$diller[\'siparis-takip-no\'] = \"Sipariş Numarası\";\r\n$diller[\'siparis-takip-order-sahibi\'] = \"Sipariş Sahibi\";\r\n$diller[\'siparis-takip-order-tur\'] = \"Ödeme Yöntemi\";\r\n$diller[\'siparis-takip-order-durum\'] = \"Sipariş Durumu\";\r\n$diller[\'siparis-takip-order-eposta\'] = \"Alıcı E-Posta Adresi\";\r\n$diller[\'siparis-takip-order-telefon\'] = \"Alıcı Telefon Numarası\";\r\n$diller[\'siparis-takip-order-adres\'] = \"Sipariş Adresi\";\r\n$diller[\'siparis-takip-order-fatura-adres\'] = \"Fatura Adresi\";\r\n$diller[\'siparis-takip-order-adet-yazisi\'] = \"Adet Ürün\";\r\n$diller[\'siparis-takip-order-tarih\'] = \"Sipariş Tarihi\";\r\n$diller[\'siparis-takip-order-toplam\'] = \"Toplam\";\r\n$diller[\'siparis-takip-order-button\'] = \"SİPARİŞ DETAYI\";\r\n$diller[\'siparis-takip-order-durum-yeni\'] = \"Yeni Sipariş\";\r\n$diller[\'siparis-takip-order-durum-odeme\'] = \"Ödeme Bekleniyor\";\r\n$diller[\'siparis-takip-order-durum-hazirlanma\'] = \"Hazırlanıyor\";\r\n$diller[\'siparis-takip-order-durum-tedarik\'] = \"Tedarik Ediliyor\";\r\n$diller[\'siparis-takip-order-durum-kargolandi\'] = \"Kargoya Verildi\";\r\n$diller[\'siparis-takip-order-durum-tamamlandi\'] = \"Tamamlandı\";\r\n$diller[\'siparis-takip-order-durum-iptal\'] = \"İptal Edildi\";\r\n$diller[\'siparis-takip-order-detay-baslik\'] = \"Numaralı Siparişinizin Detayları\";\r\n$diller[\'siparis-takip-order-detay-urunler\'] = \"Sipariş Edilen Ürün veya Ürünler\";\r\n$diller[\'siparis-takip-order-urun-birim\'] = \"BİRİM FİYAT\";\r\n$diller[\'siparis-takip-order-urun-adet\'] = \"ADET\";\r\n$diller[\'siparis-takip-order-urun-kdv\'] = \"TOPLAM KDV\";\r\n$diller[\'siparis-takip-order-urun-kargo\'] = \"KARGO ÜCRETİ\";\r\n$diller[\'siparis-takip-order-urun-toplam\'] = \"TOPLAM\";\r\n$diller[\'siparis-takip-order-urun-kargofirma\'] = \"KARGO FİRMASI\";\r\n$diller[\'siparis-takip-order-urun-takipno\'] = \"TAKİP NUMARASI\";\r\n?>', 1, 'tr', '1');
INSERT INTO `dil` (`id`, `baslik`, `kisa_ad`, `icerik`, `sira`, `flag`, `varsayilan`) VALUES
(54, 'İngilizce', 'en', '<?php\r\n$diller[\'buradasiniz\'] = \"Buradasınız\";\r\n$diller[\'anasayfa\'] = \"Anasayfa\";\r\n$diller[\'arama-area\']   = \"Aramak istediğiniz ürünün bilgisini veya kodunu girin enter\'a basın\";\r\n$diller[\'arama-sonuclari\'] = \"Arama Sonuçları\";\r\n$diller[\'arama-sonuc-bulunamadi\'] = \"Aradığınız kelime veya cümleye ait ürün bulunamadı!\";\r\n$diller[\'mega-menu-baslik\'] = \"YENİ SEZON İNDİRİMLERİ\";\r\n$diller[\'mega-menu-icerik\'] = \"Bir Çok Üründe Geçerli Olmak Üzere İnanılmaz İndirim Sezonu Başladı.\";\r\n$diller[\'mega-menu-button\'] = \"ALIŞVERİŞE BAŞLA\";\r\n$diller[\'populer-urunler\'] = \"POPÜLER ÜRÜNLER\";\r\n$diller[\'kategoriler\'] = \"KATEGORİLER\";\r\n$diller[\'tum-kategoriler\'] = \"TÜM KATEGORİLER\";\r\n$diller[\'sepetiniz\'] = \"Sepetiniz\";\r\n$diller[\'teslimat-ve-odeme\'] = \"Teslimat ve Ödeme Yönteminiz\";\r\n$diller[\'odeme-bilgileri\'] = \"Ödeme Bilgileriniz\";\r\n$diller[\'sepete-git\'] = \"SEPETE GİT\";\r\n$diller[\'hizmetlerimiz\'] = \"Hizmetlerimiz\";\r\n$diller[\'hizmetlerimiz-aciklamasi\'] = \"Verdiğimiz hizmetlere aşağıdan ulaşabilirsiniz\";\r\n$diller[\'urunlerimiz\'] = \"ÜRÜNLERİMİZ\";\r\n$diller[\'urunlerimiz-aciklamasi\'] = \"Kredi kartına taksit imkanı ile ürünlerimizi satın alabilirsiniz\";\r\n$diller[\'incele\'] = \"İNCELE\";\r\n$diller[\'populer\'] = \"Popüler\";\r\n$diller[\'yeni\'] = \"Yeni\";\r\n$diller[\'urun-gruplari\'] =\"ÜRÜN GRUPLARI\";\r\n$diller[\'urunlere-git\'] =\"Ürünlere Git\";\r\n$diller[\'pricing-table\'] = \"Pricing Table\";\r\n$diller[\'pricing-aciklamasi\'] = \"Aşağıdaki tabloları inceleyerek kendinize en uygun paketi seçebilirsiniz\";\r\n$diller[\'pricing-button-yazisi\'] = \"SATIN AL\";\r\n$diller[\'pricing-tavsiye\'] =\"TAVSİYE EDİLEN\";\r\n$diller[\'blog\'] = \"BLOG\";\r\n$diller[\'blog-aciklamasi\'] = \"Bizden son haberlere ve duyurulara ulaşmak için aşağıdaki listelere gözatabilirsiniz\";\r\n$diller[\'blog-devamini-oku\'] = \"Devamını Oku\";\r\n$diller[\'blog-detay-populer\'] = \"Popüler Yazılar\";\r\n$diller[\'proje\'] = \"PROJELER\";\r\n$diller[\'proje-aciklamasi\'] = \"Bugüne kadar yaptığımız çalışmalara aşağıdan ulaşabilirsiniz\";\r\n$diller[\'proje-tumu\'] = \"TÜMÜ\";\r\n$diller[\'ekip\'] = \"PROFESYONEL EKİBİMİZ\";\r\n$diller[\'ekip-aciklamasi\'] = \"Yaptığımız güzel işleri kimler yapıyor merak ediyorsanız aşağıdan ulaşabilirsiniz\";\r\n$diller[\'ozellik\'] = \"Özellikler Neler?\";\r\n$diller[\'ozellik-aciklamasi\'] = \"Bu alanda satış yaptığınız ürününüze ait özellikleri sıralayabilirsiniz\";\r\n$diller[\'ozellik-tumu\'] = \"TÜM ÖZELLİKLER\";\r\n$diller[\'yorum\'] = \"Müşterilerimizin Yorumları\";\r\n$diller[\'yorum-aciklamasi\'] = \"Birlikte çalıştığımız müşterilerimiz hakkımızda neler söyledi?\";\r\n$diller[\'ebulten\'] = \"E-Bülten Aboneliği\";\r\n$diller[\'ebulten-aciklamasi\'] = \"Tüm gelişmelerden ve indirimlerden haberdar olmak istiyorsanız e-bülten aboneliğine kayıt olun.\";\r\n$diller[\'ebulten-placeholder\'] = \"Lütfen E-Posta Adresinizi Girin\";\r\n$diller[\'ebulten-submit\'] = \"ABONE OL\";\r\n$diller[\'marka\'] = \"MARKALAR\";\r\n$diller[\'marka-aciklamasi\'] = \"Partnerlerimiz ve referanslarımız\";\r\n$diller[\'footer-hakkimizda-devami\'] = \"Devamı\";\r\n$diller[\'calisma-saatleri\'] = \"ÇALIŞMA SAATLERİ\";\r\n$diller[\'kurumsal\'] = \"KURUMSAL\";\r\n$diller[\'baglantilar\'] = \"BAĞLANTILAR\";\r\n$diller[\'video\'] = \"VİDEOLAR\";\r\n$diller[\'video-aciklamasi\'] = \"Firmamıza ait yapılan çalışamalardan oluşan kolaj videolar\";\r\n$diller[\'videoyu-izle\'] = \"Videoyu İzle\";\r\n$diller[\'belge\'] = \"BELGELERİMİZ\";\r\n$diller[\'belge-aciklamasi\'] = \"Firmamıza ait tüm sertifika ve belgeler\";\r\n$diller[\'belge-incele\'] = \"İNCELE\";\r\n$diller[\'beceri\'] = \"UZMANLIKLARIMIZ\";\r\n$diller[\'beceri-aciklamasi\'] = \"Duis vel nibh at velit scelerisque suscipit. Nunc sed turpis. Fusce egestas elit eget lorem. Sed cursus turpis vitae tortor\";\r\n$diller[\'katalog\'] = \"E-Katalog\";\r\n$diller[\'katalog-aciklamasi\'] = \"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris scelerisque lacus quis nibh pulvinar dignissim. Duis sagittis nisi et sem aliquet, non ultrices risus egestas. Nam et varius libero\";\r\n$diller[\'banka-hesap\'] = \"Hesap Numaralarımız\";\r\n$diller[\'banka-hesap-aciklamasi\'] = \"EFT/Havale seçeneği ile satın alımı gerçekleştirdiyseniz lütfen aşağıdaki hesap bilgilerimizden birine gönderim yapınız\";\r\n$diller[\'banka-adi\'] = \"BANKA\";\r\n$diller[\'banka-hesap-sahibi\'] = \"HESAP SAHİBİ\";\r\n$diller[\'banka-sube\'] = \"ŞUBE KODU\";\r\n$diller[\'banka-hesap-no\'] = \"HESAP NUMARASI\";\r\n$diller[\'banka-iban\'] = \"IBAN\";\r\n$diller[\'foto-galeri\'] = \"Foto Galeri\";\r\n$diller[\'foto-galeri-aciklamasi\'] = \"Firmamıza ait fotoğraf albümlerine aşağıdan ulaşabilirsiniz\";\r\n$diller[\'insan-kaynaklari\'] = \"İnsan Kaynakları\";\r\n$diller[\'insan-kaynaklari-aciklamasi\'] = \"Firmamızdaki boş pozisyonlar için formu doldurarak iş başvurusunda bulunabilirsiniz\";\r\n$diller[\'isim-soyisim\'] = \"İsim Soyisim\";\r\n$diller[\'dogum-tarihi\'] = \"Doğum Tarihiniz\";\r\n$diller[\'dogum-tarihi-kisa\'] = \"gg/aa/yyyy\";\r\n$diller[\'cinsiyetiniz\'] = \"Cinsiyetiniz\";\r\n$diller[\'secim-yap\'] = \"Seçim Yapın\";\r\n$diller[\'erkek\'] = \"Erkek\";\r\n$diller[\'kadin\'] = \"Kadın\";\r\n$diller[\'medeni-haliniz\'] = \"Medeni Haliniz\";\r\n$diller[\'evli\'] = \"Evli\";\r\n$diller[\'bekar\'] = \"Bekar\";\r\n$diller[\'kan-grubu\'] = \"Kan Grubunuz\";\r\n$diller[\'telefon-numaraniz\'] = \"Telefon Numaranız\";\r\n$diller[\'email-adresiniz\'] = \"E-Mail Adresiniz\";\r\n$diller[\'il\'] = \"Şehir\";\r\n$diller[\'ilce\'] = \"İlçe\";\r\n$diller[\'askerlik\'] = \"Askerlik Durumu\";\r\n$diller[\'askerlik-aciklamasi\'] = \"Tecilli ise süresini belirtiniz\";\r\n$diller[\'ehliyet\'] = \"Ehliyetiniz var mı?\";\r\n$diller[\'ehliyet-aciklamasi\'] = \"Var ise hangisi olduğunu belirtiniz\";\r\n$diller[\'egitim-durumu\'] = \"Eğitim Durumunuz\";\r\n$diller[\'yabanci-dil-durumu\'] = \"Yabancı Dil Durumunuz\";\r\n$diller[\'calisma-tecrubeleri\'] = \"Önceki Çalışma Deneyimleriniz\";\r\n$diller[\'bilgi-referans\'] = \"Kısaca Hakkınızda ve Referanslarınız\";\r\n$diller[\'form-eksiksiz-doldur-alani\'] = \"Lütfen tüm alanları eksiksiz doldurunuz.\";\r\n$diller[\'diger-bilgileriniz\'] = \"Diğer Bilgileriniz\";\r\n$diller[\'guvenlik-kodu\'] = \"Güvenlik Kodu\";\r\n$diller[\'basvuruyu-gonder\'] = \"Başvuruyu Gönder\";\r\n$diller[\'button-tamam\'] = \"TAMAM\";\r\n$diller[\'post-basarili\'] = \"BAŞARILI!\";\r\n$diller[\'post-basvuru-basarili-aciklamasi\'] = \"Başvurunuz bize ulaşmıştır. En kısa sürede sizinle iletişime geçilecektir.\";\r\n$diller[\'post-iletisim-basarili-aciklamasi\'] = \"Mesajınız bize ulaşmıştır.\";\r\n$diller[\'post-hata\'] = \"HATA!\";\r\n$diller[\'post-guvenlik-kod-hata\'] = \"Güvenlik Kodunu Yanlış Girdiniz.\";\r\n$diller[\'paylas\'] = \"Paylaşın\";\r\n$diller[\'etiketler\'] = \"Etiketler\";\r\n$diller[\'iletisim-title\'] = \"İletişim\";\r\n$diller[\'iletisime-gec\'] = \"İletişime Geçin\";\r\n$diller[\'bize-yazin\'] = \"Bize Yazın\";\r\n$diller[\'iletisim-isim\'] = \"İsim\";\r\n$diller[\'iletisim-mail\'] = \"E-Posta\";\r\n$diller[\'iletisim-telno\'] = \"Telefon\";\r\n$diller[\'iletisim-mesaj\'] = \"Mesaj\";\r\n$diller[\'iletisim-button-gonder\'] = \"Mesajı Gönder\";\r\n$diller[\'proje-adi\'] = \"PROJE ADI\";\r\n$diller[\'proje-baslangic\'] = \"BAŞLAMA\";\r\n$diller[\'proje-bitis\'] = \"BİTİŞ\";\r\n$diller[\'proje-link\'] = \"Proje Web Sitesi\";\r\n$diller[\'proje-hakkinda\'] = \"PROJE HAKKINDA\";\r\n$diller[\'proje-ulasim\'] = \"ULAŞIM\";\r\n$diller[\'proje-galeri\'] = \"GALERİ\";\r\n$diller[\'proje-videosu\'] = \"PROJE VİDEOSU\";\r\n$diller[\'urun-toplam-sayi\'] = \"Toplam ürün sayısı\";\r\n$diller[\'urun-siralama-yeni\'] = \"En Yeni Ürünler\";\r\n$diller[\'urun-siralama-populer\'] = \"Popüler Ürünler\";\r\n$diller[\'urun-siralama-artan\'] = \"Fiyatı Artan\";\r\n$diller[\'urun-siralama-azalan\'] = \"Fiyatı Azalan\";\r\n$diller[\'urun-kategorileri\'] = \"ÜRÜN KATEGORİLERİ\";\r\n$diller[\'urun-sayi-yazisi\'] = \"Ürün\";\r\n$diller[\'urun-arayin\'] = \"ÜRÜN ARAYIN\";\r\n$diller[\'urun-ara-button-yazi\'] = \"ARA\";\r\n$diller[\'urun-ara-input-aciklama\'] = \"Kelime veya ürün kodu\";\r\n$diller[\'sayfalama-ilk\'] = \"İlk\";\r\n$diller[\'sayfalama-onceki\'] = \"Önceki\";\r\n$diller[\'sayfalama-sonraki\'] = \"Sonraki\";\r\n$diller[\'sayfalama-son\'] = \"Son\";\r\n$diller[\'urun-kodu\'] = \"Ürün Kodu\";\r\n$diller[\'kategori\'] = \"Kategori\";\r\n$diller[\'stok-durumu\'] = \"Stok Durumu\";\r\n$diller[\'stok-mevcut\'] = \"Mevcut\";\r\n$diller[\'stok-yok\'] = \"Stokta Yok\";\r\n$diller[\'stok-adet-yazisi\'] = \"Adet\";\r\n$diller[\'kargo-ucreti\'] = \"Kargo Ücreti\";\r\n$diller[\'kargo-ucretsiz\'] = \"Ücretsiz Kargo\";\r\n$diller[\'kargo-limit-aciklamasi\'] = \"ve Üzeri Alışverişlerinizde Kargo Bedava!\";\r\n$diller[\'sepete-ekle\'] = \"SEPETE EKLE\";\r\n$diller[\'whatsapp-siparis\'] = \"WHATSAPP\'TAN SİPARİŞ\";\r\n$diller[\'normal-siparis\'] = \"SİPARİŞ VER\";\r\n$diller[\'urun-detay-aciklama\'] = \"AÇIKLAMA\";\r\n$diller[\'urun-detay-ekbilgi\'] = \"EK BİLGİLER\";\r\n$diller[\'urun-detay-video\'] = \"ÜRÜN VİDEOSU\";\r\n$diller[\'benzer-urunler\'] = \"BENZER ÜRÜNLER\";\r\n$diller[\'normal-siparis-gonder\'] = \"Siparişi Gönder\";\r\n$diller[\'modal-kapat\'] = \"Kapat\";\r\n$diller[\'siparis-isim\'] = \"İsim Soyisim\";\r\n$diller[\'siparis-eposta\'] = \"E-Posta Adresiniz\";\r\n$diller[\'siparis-tel\'] = \"Telefon Numaranız\";\r\n$diller[\'siparis-urun\'] = \"Sipariş Edilen Ürün ve Ürün Kodu\";\r\n$diller[\'siparis-sehir\'] = \"İlçe / Şehir\";\r\n$diller[\'siparis-postakodu\'] = \"Posta Kodu\";\r\n$diller[\'siparis-adres\'] = \"Adresiniz\";\r\n$diller[\'siparis-not\'] = \"Sipariş İle İlgili Notunuz\";\r\n$diller[\'normal-siparis-basarili\'] = \"Siparişiniz Başarılı\";\r\n$diller[\'normal-siparis-basarili-aciklamasi\'] = \"Siparişiniz elimize ulaştı. En Kısa Sürede Sizinle İletişime Geçilecektir.\";\r\n$diller[\'kupon-kodu\'] = \"Kupon Kodu\";\r\n$diller[\'kupon-kodu-button\'] = \"GÜNCELLE\";\r\n$diller[\'sepet-urun\'] = \"ÜRÜN\";\r\n$diller[\'sepet-birim-fiyat\'] = \"BİRİM FİYATI\";\r\n$diller[\'sepet-adet\'] = \"ADET\";\r\n$diller[\'sepet-toplam-1\'] = \"TOPLAM\";\r\n$diller[\'sepet-toplam-2\'] = \"SEPET TOPLAMI\";\r\n$diller[\'siparis-detaylari\'] = \"SİPARİŞ DETAYLARI\";\r\n$diller[\'alisverise-devam\'] = \"ALIŞVERİŞE DEVAM ET\";\r\n$diller[\'ara-toplam\'] = \"Ara Toplam\";\r\n$diller[\'kdv\'] = \"KDV\";\r\n$diller[\'kargo-bedeli\'] = \"Kargo Bedeli\";\r\n$diller[\'sepet-ilerle-button\'] = \"ONAYLA VE İLERLE\";\r\n$diller[\'sepet-bos-aciklamasi\'] = \"Alışveriş sepetiniz boş!\";\r\n$diller[\'odeme-yontemi-secin\'] = \"ÖDEME YÖNTEMİ SEÇİN\";\r\n$diller[\'odeme-isim\'] = \"Adınız\";\r\n$diller[\'odeme-soyisim\'] = \"Soyadınız\";\r\n$diller[\'odeme-eposta\'] = \"E-Posta\";\r\n$diller[\'odeme-tel\'] = \"Telefon Numaranız\";\r\n$diller[\'odeme-sehir\'] = \"Şehir\";\r\n$diller[\'odeme-ilce\'] = \"İlçe\";\r\n$diller[\'odeme-postakodu\'] = \"Posta Kodu\";\r\n$diller[\'odeme-adres\'] = \"Sipariş Adresiniz\";\r\n$diller[\'odeme-not\'] = \"Sipariş İle İlgili Notunuz\";\r\n$diller[\'odeme-tur-kredi-karti\'] = \"Kredi Kartı / Banka Kartı\";\r\n$diller[\'odeme-tur-kredi-karti-aciklamasi\'] = \"Kredi kartınızın taksit avantajlarıyla satın alabilirsiniz\";\r\n$diller[\'odeme-tur-havale\'] = \"Havale / EFT\";\r\n$diller[\'odeme-tur-havale-aciklamasi\'] = \"Havale - Eft seçeneği ile satın almak için siparişinizin ardından banka hesap numaralarımızdan birisine ödemeniz gereken tutarı eksiksiz göndermeniz gerekmektedir\";\r\n$diller[\"mesafeli-satis-sozlesmesi\"] = \"Mesafeli Satış Sözleşmesi\";\r\n$diller[\"mesafeli-satis-sozlesmesi-onay\"] = \"Mesafeli Satış Sözleşmesini Onaylıyorum\";\r\n$diller[\'odemeye-gec\'] = \"ÖDEMEYE GEÇ\";\r\n$diller[\'siparis-sonucu\'] = \"Sipariş Sonucu\";\r\n$diller[\'siparis-basarili\'] = \"Siparişiniz başarıyla oluşturulmuştur.\";\r\n$diller[\'eft-havale-basarili-aciklamasi\'] = \"Siparişinizin tamamlanabilmesi için lütfen ödeyeceğiniz tutarı eksiksiz olarak hesap numaralarımızdan birisine gönderip bize bilgi veriniz\";\r\n$diller[\'siparis-numaraniz\'] = \"Sipariş Numaranız\";\r\n$diller[\'odenecek-tutar\'] = \"Ödenecek Tutar\";\r\n$diller[\'banka-hesap-numaralarimiz\'] = \"BANKA HESAP NUMARALARIMIZ\";\r\n$diller[\'sss\'] = \"Sık Sorulan Sorular\";\r\n$diller[\'sss-aciklamasi\'] = \"Firmamız hakkında tüm merak ettiklerinizi aşağıdaki sorular içinde bulabilirsiniz\";\r\n$diller[\'modul-hakkimizda-devami\'] = \"DEVAMI\";\r\n$diller[\'varyant-secin-yazisi\'] = \"Seçim Yapın\";\r\n$diller[\'404-aciklama\'] = \"Üzgünüz! Aradığınız sayfayı bulamadık. Tekrardan anasayfaya gidebilirsiniz\";\r\n$diller[\'form-eksik-alan\'] = \"Lütfen Tüm Alanları Eksiksiz Doldurunuz\";\r\n$diller[\'urunler-mobil-kategoriler-yazisi\'] = \"ÜRÜN KATEGORİLERİ\";\r\n$diller[\'uyelik-header\'] = \"Üyelik/Giriş\";\r\n$diller[\'uyelik-header-ok\'] = \"Hesabım\";\r\n$diller[\'uyelik-giris-yapilmamis\'] = \"Üye Girişi Yapılmamış!\";\r\n$diller[\'uyelik-kisa-aciklama\'] = \"Dev fırsatlardan veya kampanyalardan yararlanmak için hemen üye olun!\";\r\n$diller[\'uyelik-giris-button\'] = \"Üye Girişi\";\r\n$diller[\'uyelik-uye-ol-button\'] = \"Yeni Üyelik\";\r\n$diller[\'uyelik-giris-sayfa-baslik\'] = \"Üye Girişi Sayfası\";\r\n$diller[\'uyelik-giris-sayfa-uyelik-baslik\'] = \"Üye Değil misiniz?\";\r\n$diller[\'uyelik-giris-sayfa-uyelik-aciklama\'] = \"Ürünlerimizi satın alabilmek ve bir çok kampanya\'dan faydalanabilmek için üye olmanız gerekmektedir.\";\r\n$diller[\'hemen-uye-olun\'] = \"Hemen Üye Olun\";\r\n$diller[\'uye-girisi\'] = \"Üye Girişi\";\r\n$diller[\'uye-girisi-eposta\'] = \"E-Posta Adresiniz\";\r\n$diller[\'uye-girisi-sifre\'] = \"Şifreniz\";\r\n$diller[\'uye-girisi-hatirla\'] = \"Beni Hatırla\";\r\n$diller[\'uye-girisi-unuttum\'] = \"Şifremi Unuttum!\";\r\n$diller[\'uye-girisi-button\'] = \"GİRİŞ YAP\";\r\n$diller[\'uyepanel-hesap\'] = \"Hesap Bilgileriniz\";\r\n$diller[\'uyepanel-sifredegis\'] = \"Şifrenizi Değiştirin\";\r\n$diller[\'uyepanel-siparis\'] = \"Siparişleriniz\";\r\n$diller[\'uyepanel-adresler\'] = \"Kayıtlı Adresleriniz\";\r\n$diller[\'uyepanel-destek\'] = \"Destek Mesajları\";\r\n$diller[\'uyepanel-cikis\'] = \"Çıkış Yapın\";\r\n$diller[\'yeni-uyelik-sayfa-baslik\'] = \"Yeni Üyelik Formu\";\r\n$diller[\'yeni-uyelik-isim\'] = \"İsim\";\r\n$diller[\'yeni-uyelik-soyisim\'] = \"Soyisim\";\r\n$diller[\'yeni-uyelik-telefon\'] = \"Telefon Numaranız\";\r\n$diller[\'yeni-uyelik-eposta\'] = \"E-Posta Adresiniz\";\r\n$diller[\'yeni-uyelik-sifre\'] = \"Şifreniz\";\r\n$diller[\'yeni-uyelik-sifre-tekrar\'] = \"Şifreniz Tekrar\";\r\n$diller[\'yeni-uyelik-tc\'] = \"TC Kimlik Numaranız\";\r\n$diller[\'yeni-uyelik-cinsiyet\'] = \"Cinsiyetiniz\";\r\n$diller[\'yeni-uyelik-erkek\'] = \"Erkek\";\r\n$diller[\'yeni-uyelik-kadin\'] = \"Kadın\";\r\n$diller[\'yeni-uyelik-sozlesme\'] = \"Üyelik Sözleşmesini Onaylıyorum\";\r\n$diller[\'yeni-uyelik-button\'] = \"ÜYE OL\";\r\n$diller[\'uyelik-sozlesmesi\'] = \"Üyelik Sözleşmesi\";\r\n$diller[\'yeni-uyelik-basarili\'] = \"Üyeliğiniz Başarıyla Oluşturulmuştur\";\r\n$diller[\'yeni-uyelik-basarili-aciklama\'] = \"Yukarıdaki hesabım alanına tıklayarak hesabınızla ilgili herşeyi bulabilirsiniz\";\r\n$diller[\'uyelik-sifre-degistir\'] = \"Şifrenizi Değiştirmek İçin Tıklayın\";\r\n$diller[\'uyelik-sifre-aciklama\'] = \"Güvenliğiniz için tahmin edilemez bir şifre belirleyin\";\r\n$diller[\'uyelik-sifre-eski\'] = \"Mevcut Şifreniz\";\r\n$diller[\'uyelik-sifre-yeni\'] = \"Yeni Şifreniz\";\r\n$diller[\'uyelik-sifre-yeni-tekrar\'] = \"Yeni Şifreniz Tekrar\";\r\n$diller[\'uyelik-guncelle-button\'] = \"Güncelle\";\r\n$diller[\'uyelik-guncellendi-yazisi\'] = \"Bilgileriniz Güncellenmiştir\";\r\n$diller[\'uyelik-bos-alan\'] = \"Boş Alan Bırakılamaz!\";\r\n$diller[\'uyelik-yanlis-bilgiler\'] = \"Bilgileriniz Yanlış!\";\r\n$diller[\'uyelik-gecersiz-eposta\'] = \"Geçerli Bir E-Posta Adresi Girin!\";\r\n$diller[\'uyelik-eposta-mevcut\'] = \"Bu E-Posta Adresini Kullanamazsınız!\";\r\n$diller[\'uyelik-sifre-hata\'] = \"Mevcut şifrenizi yanlış girdiniz\";\r\n$diller[\'uyelik-sifre-hata-2\'] = \"Yeni şifreniz ile tekrarı aynı değil\";\r\n$diller[\'uyelik-sifre-hata-3\'] = \"Mevcut şifreniz yenisi ile aynı olamaz!\";\r\n$diller[\'uyelik-bilgi-destek\'] = \"Siparişleriniz ile ilgili soru veya problemleriniz için <strong>destek mesajları</strong> alanından bize mesaj gönderebilirsiniz\";\r\n$diller[\'uyelik-siparis-siralama-bilgi\'] = \"En son verilen siparişlerden ilk verilenlere doğru sıralanır\";\r\n$diller[\'uyelik-siparis-no\'] = \"Sipariş Numarası\";\r\n$diller[\'uyelik-siparis-sahibi\'] = \"Sipariş Sahibi\";\r\n$diller[\'uyelik-siparis-tur\'] = \"Ödeme Yöntemi\";\r\n$diller[\'uyelik-siparis-durum\'] = \"Sipariş Durumu\";\r\n$diller[\'uyelik-siparis-eposta\'] = \"Alıcı E-Posta Adresi\";\r\n$diller[\'uyelik-siparis-telefon\'] = \"Alıcı Telefon Numarası\";\r\n$diller[\'uyelik-siparis-adres\'] = \"Sipariş Adresi\";\r\n$diller[\'uyelik-siparis-fatura-adres\'] = \"Fatura Adresi\";\r\n$diller[\'uyelik-siparis-adet-yazisi\'] = \"Adet Ürün\";\r\n$diller[\'uyelik-siparis-tarih\'] = \"Sipariş Tarihi\";\r\n$diller[\'uyelik-siparis-toplam\'] = \"Toplam\";\r\n$diller[\'uyelik-siparis-button\'] = \"SİPARİŞ DETAYI\";\r\n$diller[\'uyelik-siparis-durum-yeni\'] = \"Yeni Sipariş\";\r\n$diller[\'uyelik-siparis-durum-odeme\'] = \"Ödeme Bekleniyor\";\r\n$diller[\'uyelik-siparis-durum-hazirlanma\'] = \"Hazırlanıyor\";\r\n$diller[\'uyelik-siparis-durum-tedarik\'] = \"Tedarik Ediliyor\";\r\n$diller[\'uyelik-siparis-durum-kargolandi\'] = \"Kargoya Verildi\";\r\n$diller[\'uyelik-siparis-durum-tamamlandi\'] = \"Tamamlandı\";\r\n$diller[\'uyelik-siparis-durum-iptal\'] = \"İptal Edildi\";\r\n$diller[\'uyelik-siparis-bulunamadi\'] = \"Henüz siparişiniz bulunmamaktadır. Hemen alışveriş yaparak fırsatlardan faydalanabilirsiniz\";\r\n$diller[\'uyelik-siparis-detay-baslik\'] = \"Numaralı Siparişinizin Detayları\";\r\n$diller[\'uyelik-siparis-detay-urunler\'] = \"Sipariş Edilen Ürün veya Ürünler\";\r\n$diller[\'uyelik-geridon-button-yazisi\'] = \"Geri Dön\";\r\n$diller[\'uyelik-siparis-urun-birim\'] = \"BİRİM FİYAT\";\r\n$diller[\'uyelik-siparis-urun-adet\'] = \"ADET\";\r\n$diller[\'uyelik-siparis-urun-kdv\'] = \"TOPLAM KDV\";\r\n$diller[\'uyelik-siparis-urun-kargo\'] = \"KARGO ÜCRETİ\";\r\n$diller[\'uyelik-siparis-urun-toplam\'] = \"TOPLAM\";\r\n$diller[\'uyelik-siparis-urun-kargofirma\'] = \"KARGO FİRMASI\";\r\n$diller[\'uyelik-siparis-urun-takipno\'] = \"TAKİP NUMARASI\";\r\n$diller[\'uyelik-adres-yok\'] = \"Henüz adres eklenmemiş. Sipariş verebilmek için adres tanımlaması yapmanız gerekmektedir.\";\r\n$diller[\'uyelik-adres-ekle\'] = \"YENİ ADRES EKLE\";\r\n$diller[\'uyelik-adres-duzenle\'] = \"ADRESİ DÜZENLE\";\r\n$diller[\'uyelik-adres-basligi\'] = \"Adres Başlığı\";\r\n$diller[\'uyelik-adres-sehir\'] = \"Şehir\";\r\n$diller[\'uyelik-adres-ilce\'] = \"İlçe\";\r\n$diller[\'uyelik-adres-postakodu\'] = \"Posta Kodu\";\r\n$diller[\'uyelik-adres-adres\'] = \"Sipariş Adresiniz\";\r\n$diller[\'uyelik-adres-adres-fatura\'] = \"Fatura Adresiniz\";\r\n$diller[\'uyelik-adres-ekle-button\'] = \"Adresi Ekle\";\r\n$diller[\'uyelik-adres-duzenle-button\'] = \"Adresi Düzenle\";\r\n$diller[\'uyelik-adres-ekle-basarili\'] = \"Adres Bilgileriniz Eklenmiştir\";\r\n$diller[\'uyelik-adres-guncelle-basarili\'] = \"Adres Bilgileriniz Güncellenmiştir\";\r\n$diller[\'uyelik-adres-button-duzenle\'] = \"Düzenle\";\r\n$diller[\'uyelik-adres-button-sil\'] = \"Adresi Sil\";\r\n$diller[\'uyelik-adres-sil-uyari\'] = \"Seçtiğiniz adresin silinmesini istiyor musunuz?\";\r\n$diller[\'uyelik-adres-sil-iptal\'] = \"İptal\";\r\n$diller[\'uyelik-adres-sil\'] = \"Evet Sil\";\r\n$diller[\'uyelik-adres-sil-basarili\'] = \"Seçtiğiniz Adres Silinmiştir\";\r\n$diller[\'uyelik-destek-mesaj-yok\'] = \" Sipariş veya diğer konularda herhangi bir destek hizmeti almak için lütfen bize mesaj gönderin\";\r\n$diller[\'uyelik-destek-yeni\'] = \"YENİ DESTEK TALEBİ\";\r\n$diller[\'uyelik-destek-olusturulma-tarih\'] = \"Oluşturulma Tarihi\";\r\n$diller[\'uyelik-destek-son-tarih\'] = \"Son İşlem Tarihi\";\r\n$diller[\'uyelik-destek-no\'] = \"Destek No\";\r\n$diller[\'uyelik-destek-mesajiniz\'] = \"Mesajınız\";\r\n$diller[\'uyelik-destek-siparisno-uyari\'] = \"Sipariş ile ilgili destek talepleriniz için sipariş numaranızı eklemeyi unutmayınız\";\r\n$diller[\'uyelik-destek-konu\'] = \"Konu\";\r\n$diller[\'uyelik-destek-durum\'] = \"Durumu\";\r\n$diller[\'uyelik-destek-acik\'] = \"Açık\";\r\n$diller[\'uyelik-destek-cevaplandi\'] = \"Cevaplandı\";\r\n$diller[\'uyelik-destek-incele\'] = \"TALEBİ İNCELE\";\r\n$diller[\'uyelik-destek-detay-baslik\'] = \"Numaralı Destek Talebiniz\";\r\n$diller[\'uyelik-destek-mesajlar\'] = \"Mesajlar\";\r\n$diller[\'uyelik-destek-yeni-mesaj-gonder\'] = \"YENİ MESAJ GÖNDER\";\r\n$diller[\'uyelik-destek-mesaj-destek-birimi\'] = \"DESTEK BİRİMİ\";\r\n$diller[\'uyelik-destek-mesaj-gonder\'] = \"GÖNDER\";\r\n$diller[\'uyelik-destek-mesaj-basarili-yazisi\'] = \"Mesajınız Başarıyla Gönderilmiştir\";\r\n$diller[\'uyelik-destek-mesaj-hat-yazisi\'] = \"Boş Alan Bırakılamaz!\";\r\n$diller[\'uyepanel-kullanici-menusu\'] = \"KULLANICI MENÜSÜ\";\r\n$diller[\'uyegiris-modal-baslik\'] = \"İlerleyebilmek İçin Giriş Yapmalısınız\";\r\n$diller[\'uyegiris-modal-aciklama\'] = \"En uygun fiyat ve hızlı alışveriş garantisi\";\r\n$diller[\'uyegiris-modal-uyelik-yok\'] = \"ÜYELİĞİNİZ YOK MU?\";\r\n$diller[\'uyelik-siparis-uyari-yazisi\'] = \"UYARI!\";\r\n$diller[\'uyelik-sifemi-unuttum-bilgi\'] = \"BİLGİLENDİRME\";\r\n$diller[\'reset-my-password\'] = \"ŞİFREMİ SIFIRLA\";\r\n$diller[\'uyelik-sifemi-unuttum-bilgi-aciklama\'] = \"Girdiğiniz e-posta adresi eğer geçerli ise size bir e-posta gönderilecektir. Gönderilen mesaj içerisindeki adrese tıklayarak yeni şifrenizi oluşturabilirsiniz\";\r\n$diller[\'uyelik-sifre-sifirla-title\'] = \"Şifrenizi Sıfırlayın\";\r\n$diller[\'uyelik-sifemi-unuttum-basarili-baslik\'] = \"BAŞARILI\";\r\n$diller[\'uyelik-sifemi-unuttum-basarili-aciklama\'] = \"Şifrenizi sıfırlayabileceğiniz link e-posta adresinize gönderilmiştir\";\r\n$diller[\'urun-detay-yorum-baslik\'] = \"ÜRÜN YORUMLARI\";\r\n$diller[\'urun-detay-yorum-degerlendirme\'] = \"Değerlendirme\";\r\n$diller[\'urun-detay-toplam-yorum-degerlendirme-yazisi\'] = \"değerlendirme ve yorum\";\r\n$diller[\'urun-detay-yorum-yapin-yazisi\'] = \"Yorum Yapın\";\r\n$diller[\'urun-detay-yorum-uyelik-uyarisi\'] = \"Yorum yapabilmek için giriş yapmanız gerekmektedir.\";\r\n$diller[\'urun-detay-yorum-uyelik-button-yazisi\'] = \"ÜYE GİRİŞİ / YENİ ÜYELİK\";\r\n$diller[\'urun-detay-yorum-bilgi-yazisi\'] = \"Bu ürüne yorum yazmak için aşağıdaki butonu kullanabilirsiniz.\";\r\n$diller[\'urun-detay-yorum-yap-button-yazisi\'] = \"YORUM YAPMAK İÇİN TIKLAYIN\";\r\n$diller[\'urun-detay-yorum-ortalama-yazisi\'] = \"Bu ürünün toplam değerlendirme ortalaması\";\r\n$diller[\'urun-detay-modal-urunu-degerlendirin\'] = \"Bu Ürünü Değerlendirin\";\r\n$diller[\'urun-detay-modal-puaniniz\'] = \"Puanınızı Seçin\";\r\n$diller[\'urun-detay-modal-yorum-basliginiz\'] = \"Yorum Başlığınız\";\r\n$diller[\'urun-detay-modal-yorumunuz\'] = \"Yorumunuz\";\r\n$diller[\'urun-detay-modal-gizlilik\'] = \"İsmim ve Soyismim Gizlensin\";\r\n$diller[\'urun-detay-modal-yorumu-gonder-button-yazisi\'] = \"Yorumu Gönder\";\r\n$diller[\'urun-detay-yorum-basarili-baslik\'] = \"Yorumunuz Gönderilmiştir\";\r\n$diller[\'urun-detay-yorum-basarili-aciklama\'] = \"Yorumunuz onaylandıktan sonra yayınlanacaktır. Değerlendirmeniz için teşekkür ederiz\";\r\n$diller[\'urun-detay-yorum-uye-girisi-basarili\'] = \"Giriş Başarılı\";\r\n$diller[\'urun-detay-yorum-uye-girisi-basarili-aciklamasi\'] = \"Şimdi yorumunuzu yazabilirsiniz\";\r\n$diller[\'urun-detay-daha-fazla-yorum-goster\'] = \"Daha Fazla Yorum Göster\";\r\n$diller[\'urun-detay-daha-fazla-yorum-bitis\'] = \"Başka Yorum Bulunamadı\";\r\n$diller[\'urun-detay-yorum-yok\'] = \"Henüz Yorum Eklenmemiş!\";\r\n$diller[\'urun-detay-degerlendirme-yok\'] = \"Bu ürün için değerlendirme yapılmamış!\";\r\n$diller[\'urun-detay-yorum-bos-alan-baslik\'] = \"Hata Oluştu\";\r\n$diller[\'urun-detay-yorum-bos-alan-aciklama\'] = \"Boş alan bırakamazsınız\";\r\n$diller[\'uyelik-uye-yorumlari\'] = \"Ürün Yorumlarınız\";\r\n$diller[\'uyelik-uye-yorumlar-sayisi-yazisi\'] = \"Toplam yorum ve değerlendirme sayınız\";\r\n$diller[\'uyelik-uye-yorum-bulunamadi-yazisi\'] = \"Henüz hiç bir ürüne yorum ve değerlendirme yapılmamış.\";\r\n$diller[\'uyelik-uye-onay-bekleyen-yazisi\'] = \"ONAY BEKLEYEN\";\r\n$diller[\'uyelik-uye-onaylanan-yazisi\'] = \"ONAYLANAN\";\r\n$diller[\'uyelik-uye-urun-oyunuz\'] = \"Bu ürün için verdiğiniz oy\";\r\n$diller[\'topheader-teklif-button-yazisi\'] = \"TEKLİF AL\";\r\n$diller[\'topheader-siparis-takip-button-yazisi\'] = \"SİPARİŞ TAKİP\";\r\n$diller[\'teklif-form-baslik\'] = \"Bizden Teklif Alın\";\r\n$diller[\'teklif-form-aciklama\'] = \"Projeleriniz için bize detaylı bilgi verip fiyat teklifi alabilirsiniz. Lütfen tüm alanları doldurup aklınızdaki projeyi detaylarıyla yazınız\";\r\n$diller[\'teklif-form-isim\'] = \"Adınız Soyadınız\";\r\n$diller[\'teklif-form-eposta\'] = \"E-Posta Adresiniz\";\r\n$diller[\'teklif-form-tel\'] = \"Telefon Numaranız\";\r\n$diller[\'teklif-form-firma-bilgi\'] = \"Firmanız Hakkında Kısa Bilgi\";\r\n$diller[\'teklif-form-konu\'] = \"Proje Konusu\";\r\n$diller[\'teklif-form-icerik\'] = \"Projeniz Hakkında Detaylar\";\r\n$diller[\'teklif-form-dosya\'] = \"Ek Dosya\";\r\n$diller[\'teklif-form-gonder-button\'] = \"Teklif Talebinde Bulun\";\r\n$diller[\'teklif-form-hatali-eposta-uyari\'] = \"Lütfen Geçerli Bir E-Posta Adresi Giriniz\";\r\n$diller[\'teklif-form-hatali-dosya-tipi\'] = \"Belirtilen dosya tipleri harici uzantı kullanılamaz\";\r\n$diller[\'teklif-form-basarili-yazisi\'] = \"Projeniz incelenip en kısa sürede tarafınıza teklif yapılacaktır\";\r\n$diller[\'siparis-takip-baslik\'] = \"Sipariş Takip\";\r\n$diller[\'siparis-takip-aciklama\'] = \"Siparişinizin son durumunu öğrenmek için lütfen sipariş numaranızı giriniz\";\r\n$diller[\'siparis-takip-button\'] = \"Siparişi Sorgula\";\r\n$diller[\'siparis-takip-tekrar-sorgula-button\'] = \"Yeni Bir Sipariş Sorgulayın\";\r\n$diller[\'siparis-takip-bulunamadi\'] = \"Herhangi bir sipariş bulunamadı!\";\r\n$diller[\'siparis-takip-no\'] = \"Sipariş Numarası\";\r\n$diller[\'siparis-takip-order-sahibi\'] = \"Sipariş Sahibi\";\r\n$diller[\'siparis-takip-order-tur\'] = \"Ödeme Yöntemi\";\r\n$diller[\'siparis-takip-order-durum\'] = \"Sipariş Durumu\";\r\n$diller[\'siparis-takip-order-eposta\'] = \"Alıcı E-Posta Adresi\";\r\n$diller[\'siparis-takip-order-telefon\'] = \"Alıcı Telefon Numarası\";\r\n$diller[\'siparis-takip-order-adres\'] = \"Sipariş Adresi\";\r\n$diller[\'siparis-takip-order-fatura-adres\'] = \"Fatura Adresi\";\r\n$diller[\'siparis-takip-order-adet-yazisi\'] = \"Adet Ürün\";\r\n$diller[\'siparis-takip-order-tarih\'] = \"Sipariş Tarihi\";\r\n$diller[\'siparis-takip-order-toplam\'] = \"Toplam\";\r\n$diller[\'siparis-takip-order-button\'] = \"SİPARİŞ DETAYI\";\r\n$diller[\'siparis-takip-order-durum-yeni\'] = \"Yeni Sipariş\";\r\n$diller[\'siparis-takip-order-durum-odeme\'] = \"Ödeme Bekleniyor\";\r\n$diller[\'siparis-takip-order-durum-hazirlanma\'] = \"Hazırlanıyor\";\r\n$diller[\'siparis-takip-order-durum-tedarik\'] = \"Tedarik Ediliyor\";\r\n$diller[\'siparis-takip-order-durum-kargolandi\'] = \"Kargoya Verildi\";\r\n$diller[\'siparis-takip-order-durum-tamamlandi\'] = \"Tamamlandı\";\r\n$diller[\'siparis-takip-order-durum-iptal\'] = \"İptal Edildi\";\r\n$diller[\'siparis-takip-order-detay-baslik\'] = \"Numaralı Siparişinizin Detayları\";\r\n$diller[\'siparis-takip-order-detay-urunler\'] = \"Sipariş Edilen Ürün veya Ürünler\";\r\n$diller[\'siparis-takip-order-urun-birim\'] = \"BİRİM FİYAT\";\r\n$diller[\'siparis-takip-order-urun-adet\'] = \"ADET\";\r\n$diller[\'siparis-takip-order-urun-kdv\'] = \"TOPLAM KDV\";\r\n$diller[\'siparis-takip-order-urun-kargo\'] = \"KARGO ÜCRETİ\";\r\n$diller[\'siparis-takip-order-urun-toplam\'] = \"TOPLAM\";\r\n$diller[\'siparis-takip-order-urun-kargofirma\'] = \"KARGO FİRMASI\";\r\n$diller[\'siparis-takip-order-urun-takipno\'] = \"TAKİP NUMARASI\";\r\n?>', 2, 'gb', '0');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `ebulten`
--

CREATE TABLE `ebulten` (
  `id` int(11) NOT NULL,
  `eposta` varchar(222) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `ebulten`
--

INSERT INTO `ebulten` (`id`, `eposta`) VALUES
(1, 'cevikbilisim@gmail.com'),
(2, 'demo@demositex.com'),
(3, 'dev.engin.karabay@gmail.com'),
(4, 'emre@emre.com'),
(5, 'rainboysterss@gmail.com'),
(6, 'semaemrem@gmail.com'),
(7, 'uxoky@mailto.plus');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `ebulten_ayar`
--

CREATE TABLE `ebulten_ayar` (
  `id` int(11) NOT NULL,
  `width` varchar(2) NOT NULL,
  `baslik_color` varchar(22) NOT NULL,
  `spot_color` varchar(22) NOT NULL,
  `tip` varchar(2) NOT NULL,
  `back_color` varchar(22) NOT NULL,
  `back_bg` text NOT NULL,
  `padding` varchar(22) NOT NULL,
  `area` varchar(22) NOT NULL,
  `input_bg_color` varchar(22) NOT NULL,
  `input_text_color` varchar(22) NOT NULL,
  `button_bg_color` varchar(22) NOT NULL,
  `button_text_color` varchar(22) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `ebulten_ayar`
--

INSERT INTO `ebulten_ayar` (`id`, `width`, `baslik_color`, `spot_color`, `tip`, `back_color`, `back_bg`, `padding`, `area`, `input_bg_color`, `input_text_color`, `button_bg_color`, `button_text_color`) VALUES
(1, '1', 'FFFFFF', 'FFFFFF', '1', '0', '3799571069912-914-enewsletter5.jpg', '180', 'center', 'FFFFFF', '333333', '7FBD44', 'FFFFFF');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `ekip`
--

CREATE TABLE `ekip` (
  `id` int(11) NOT NULL,
  `isim` varchar(222) DEFAULT NULL,
  `pozisyon` varchar(222) DEFAULT NULL,
  `gorsel` text DEFAULT NULL,
  `mail` varchar(222) DEFAULT NULL,
  `tel` varchar(30) DEFAULT NULL,
  `sira` int(11) DEFAULT NULL,
  `dil` varchar(22) DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `ekip`
--

INSERT INTO `ekip` (`id`, `isim`, `pozisyon`, `gorsel`, `mail`, `tel`, `sira`, `dil`, `durum`) VALUES
(1, 'Murat Şimşek', 'Supervisor CEO', 'ekip.png', '', '', 1, 'tr', '1'),
(2, 'Selma Durak', 'Designer', 'ekip2.png', '', '', 2, 'tr', '1'),
(3, 'Murat Duruer', 'Kurul Başkanı', '5535880657844-385-820776883-930-0e4d31fc3fb996f92b7be88f3f418036.jpg', '', '', 3, 'tr', '1'),
(5, 'Süleyman Burhan', 'Yardımcı Başkan', '4682444287464-922-936733960-799-assadsasda.png', '', '', 4, 'tr', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `ekip_ayar`
--

CREATE TABLE `ekip_ayar` (
  `id` int(11) NOT NULL,
  `back_color` varchar(22) NOT NULL,
  `width` varchar(2) NOT NULL,
  `padding` varchar(22) NOT NULL,
  `divider` varchar(22) NOT NULL,
  `baslik_color` varchar(22) NOT NULL,
  `spot_color` varchar(22) NOT NULL,
  `font_weight` varchar(22) NOT NULL,
  `ekip_limit` varchar(22) NOT NULL,
  `tags` text NOT NULL,
  `meta_desc` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `ekip_ayar`
--

INSERT INTO `ekip_ayar` (`id`, `back_color`, `width`, `padding`, `divider`, `baslik_color`, `spot_color`, `font_weight`, `ekip_limit`, `tags`, `meta_desc`) VALUES
(1, 'F8F8F8', '1', '65', 'divider', '0', '666666', 'bold', '6', '1', '2s');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `ekip_sosyal`
--

CREATE TABLE `ekip_sosyal` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `icon` varchar(222) DEFAULT NULL,
  `ekip_id` varchar(22) DEFAULT NULL,
  `url` text DEFAULT NULL,
  `sira` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `ekip_sosyal`
--

INSERT INTO `ekip_sosyal` (`id`, `baslik`, `icon`, `ekip_id`, `url`, `sira`) VALUES
(1, 'Facebook', 'fa-facebook', '1', '##', 1),
(3, 'Instagram', 'fa-instagram', '1', '#', 3),
(4, 'Linkedin', 'fa-linkedin', '1', '#\r\n', 4),
(5, 'Twitter', 'fa-twitter', '1', '#', 2),
(7, 'Facebook', 'fa-facebook', '2', '#', 1),
(8, 'Twitter', 'fa-twitter', '2', '#', 2),
(9, 'İnstagram', 'fa-instagram', '2', '#', 3),
(11, 'Facebook', 'fa-facebook', '3', '#', 1),
(12, 'İnstagram', 'fa-instagram', '3', '#', 2),
(13, 'Linkedin', 'fa-linkedin', '3', '#', 3),
(14, 'Twitter', 'fa-twitter', '5', '#', 1),
(15, 'İnstagram', 'fa-instagram', '5', '#', 2),
(16, 'Apple', 'fa-apple', '5', '#', 3),
(17, 'Amazon', 'fa-amazon', '5', '#', 4);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `footer_ayar`
--

CREATE TABLE `footer_ayar` (
  `id` int(11) NOT NULL,
  `tip` varchar(2) DEFAULT NULL,
  `width` varchar(2) DEFAULT NULL,
  `gorsel_onay` varchar(2) NOT NULL,
  `gorsel` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `footer_ayar`
--

INSERT INTO `footer_ayar` (`id`, `tip`, `width`, `gorsel_onay`, `gorsel`) VALUES
(1, '0', '0', '1', '8756122151389-443-1277696767-21-card-info.png');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `footer_menu`
--

CREATE TABLE `footer_menu` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `url` text DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL,
  `dil` varchar(22) DEFAULT NULL,
  `yer` varchar(2) DEFAULT NULL,
  `sira` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `footer_menu`
--

INSERT INTO `footer_menu` (`id`, `baslik`, `url`, `durum`, `dil`, `yer`, `sira`) VALUES
(7, 'Hakkımızda', '', '1', 'tr', '0', 1),
(8, 'Gizlilik Sözleşmesi', '', '1', 'tr', '0', 2),
(9, 'Ekibimiz', '', '1', 'tr', '0', 3),
(10, 'E-Katalog', '#', '1', 'tr', '0', 4),
(11, 'İnsan Kaynakları', '#', '1', 'tr', '0', 5),
(12, 'Hesap Numaralarımız', '#', '1', 'tr', '0', 6),
(13, 'Ürünlerimiz', '#', '1', 'tr', '1', 1),
(14, 'Projelerimiz', '#', '1', 'tr', '1', 2),
(15, 'Markalarımız', '#', '1', 'tr', '1', 3),
(16, 'Blog ve Haberler', '#', '1', 'tr', '1', 4),
(17, 'Fotoğraf Galerisi', '#', '1', 'tr', '1', 5),
(18, 'Video Galeri', '#', '1', 'tr', '1', 6),
(19, 'Sistem Özellikleri', '#', '1', 'tr', '0', 7),
(20, 'Bize Ulaşın', '#', '1', 'tr', '0', 8);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `galeri_ayar`
--

CREATE TABLE `galeri_ayar` (
  `id` int(11) NOT NULL,
  `width` varchar(2) DEFAULT NULL,
  `padding` varchar(22) DEFAULT NULL,
  `back_color` varchar(22) DEFAULT NULL,
  `galeri_limit` varchar(2) DEFAULT NULL,
  `border_radius` varchar(22) DEFAULT NULL,
  `box_hover_color` varchar(22) NOT NULL,
  `box_icon_color` varchar(22) NOT NULL,
  `tags` text NOT NULL,
  `meta_desc` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `galeri_ayar`
--

INSERT INTO `galeri_ayar` (`id`, `width`, `padding`, `back_color`, `galeri_limit`, `border_radius`, `box_hover_color`, `box_icon_color`, `tags`, `meta_desc`) VALUES
(1, '1', '65', '374768', '4', '5', 'FFF', '', '1', '22222');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `galeri_kat`
--

CREATE TABLE `galeri_kat` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `tags` text DEFAULT NULL,
  `meta_desc` text DEFAULT NULL,
  `gorsel` text DEFAULT NULL,
  `anasayfa` varchar(2) DEFAULT NULL,
  `sira` int(5) DEFAULT NULL,
  `dil` varchar(22) DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `galeri_kat`
--

INSERT INTO `galeri_kat` (`id`, `baslik`, `tags`, `meta_desc`, `gorsel`, `anasayfa`, `sira`, `dil`, `durum`) VALUES
(1, 'OFİS ORTAMIMIZ', '2', '1', '6338002867996-228-756391988-769-The-Hive-Cafe-Mockup-Small-Cup.jpg', '1', 1, 'tr', '1'),
(2, 'ÜRÜN DEPOLARIMIZ', '', '', '63522495329-704-849334376-560-coffee-mug-mockup-01-a-1170x701.jpg', '1', 2, 'tr', '1'),
(3, 'ÖZEL ÇEKİM FOTOĞRAFLAR', '', '', '3834962369874-79-1299667159-169-free-coffee-cup-paper-lid-mockup-psd-1000x702.jpg', '1', 3, 'tr', '1'),
(4, 'EKİP ARKADAŞLARIMIZ', '', '', '6332469978369-899-1013369257-833-black-mug-mockup_qscuky.jpg', '1', 4, 'tr', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `galeri_resim`
--

CREATE TABLE `galeri_resim` (
  `id` int(11) NOT NULL,
  `gorsel` text DEFAULT NULL,
  `kat_id` varchar(22) DEFAULT NULL,
  `sira` int(5) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `galeri_resim`
--

INSERT INTO `galeri_resim` (`id`, `gorsel`, `kat_id`, `sira`) VALUES
(13, '0437139683403063800-social-marketing-strategy-media-digital-png-file-hd.png', '1', 0),
(14, '11685506147332756391988-769-The-Hive-Cafe-Mockup-Small-Cup.jpg', '1', 1),
(15, '26857877704314849334376-560-coffee-mug-mockup-01-a-1170x701.jpg', '1', 2),
(16, '331136245746161013369257-833-black-mug-mockup_qscuky.jpg', '1', 3),
(17, '423898197291411299667159-169-free-coffee-cup-paper-lid-mockup-psd-1000x702.jpg', '1', 4),
(18, '56884059570729future-search-ss-1920_hitvlz.jpg', '1', 5);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `header_ayar`
--

CREATE TABLE `header_ayar` (
  `id` int(11) NOT NULL,
  `durum` varchar(1) NOT NULL DEFAULT '1',
  `padding` varchar(11) NOT NULL,
  `back_color` varchar(11) NOT NULL,
  `text_color` varchar(11) NOT NULL,
  `font` varchar(222) NOT NULL,
  `header_width` varchar(22) NOT NULL,
  `header_limit` varchar(2) NOT NULL,
  `topheader_width` varchar(2) NOT NULL,
  `sosyal` varchar(2) NOT NULL DEFAULT '1',
  `tel` varchar(2) NOT NULL DEFAULT '1',
  `tel_2` varchar(2) NOT NULL,
  `whatsapp` varchar(2) NOT NULL DEFAULT '1',
  `mail` varchar(2) NOT NULL DEFAULT '1',
  `border_color` varchar(11) NOT NULL,
  `icon_color` varchar(22) NOT NULL,
  `arama_button` varchar(2) NOT NULL,
  `dil_secim` varchar(2) NOT NULL,
  `mega_gorsel` varchar(222) NOT NULL,
  `font_weight` varchar(22) NOT NULL,
  `font_size` varchar(22) NOT NULL,
  `menu_hover_color` varchar(22) NOT NULL,
  `menu_text_color` varchar(22) NOT NULL,
  `menu_text_hover_color` varchar(22) NOT NULL,
  `mobil_bg` text NOT NULL,
  `mobil_bar_color` varchar(22) NOT NULL,
  `header_menu_bg` varchar(22) DEFAULT NULL,
  `arama_button_bg` varchar(22) DEFAULT NULL,
  `dil_border` varchar(22) DEFAULT NULL,
  `menu_bg` varchar(11) NOT NULL,
  `header_tip` varchar(2) NOT NULL,
  `menu_align` varchar(2) NOT NULL,
  `arama_button_color` varchar(11) NOT NULL,
  `header2_cart_bg` varchar(11) NOT NULL,
  `header2_menu_border` varchar(11) NOT NULL,
  `header2_menu_height` varchar(11) NOT NULL,
  `header2_bottom_margin` varchar(11) NOT NULL,
  `uyelik_icon` varchar(255) NOT NULL,
  `uyelik_icon_color` varchar(255) NOT NULL,
  `header2_uyelik_bg` varchar(255) NOT NULL,
  `teklif_button` varchar(22) NOT NULL,
  `siparis_takip_button` varchar(22) NOT NULL,
  `teklif_button_bg` varchar(22) NOT NULL,
  `siparis_takip_button_bg` varchar(22) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `header_ayar`
--

INSERT INTO `header_ayar` (`id`, `durum`, `padding`, `back_color`, `text_color`, `font`, `header_width`, `header_limit`, `topheader_width`, `sosyal`, `tel`, `tel_2`, `whatsapp`, `mail`, `border_color`, `icon_color`, `arama_button`, `dil_secim`, `mega_gorsel`, `font_weight`, `font_size`, `menu_hover_color`, `menu_text_color`, `menu_text_hover_color`, `mobil_bg`, `mobil_bar_color`, `header_menu_bg`, `arama_button_bg`, `dil_border`, `menu_bg`, `header_tip`, `menu_align`, `arama_button_color`, `header2_cart_bg`, `header2_menu_border`, `header2_menu_height`, `header2_bottom_margin`, `uyelik_icon`, `uyelik_icon_color`, `header2_uyelik_bg`, `teklif_button`, `siparis_takip_button`, `teklif_button_bg`, `siparis_takip_button_bg`) VALUES
(1, '1', '5', '374768', 'FFFFFF', 'raleway', '0', '9', '0', '1', '1', '1', '1', '1', '243559', 'C6D7FF', '1', '1', '5276636374182-373-1046184266-410-firsat.jpg', 'normal', '13px', '243559', 'FFFFFF', '88BE55', '243559', 'FFFFFF', '243559', 'FFFFFF', '88BE55', 'FFD859', '1', '0', '2B2B2B', 'light', 'E1B055', '50px', '', 'fa fa-user-circle-o', '88BE55', 'secondary', '1', '1', 'danger', 'secondary');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `header_menu`
--

CREATE TABLE `header_menu` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) NOT NULL,
  `url` text NOT NULL,
  `ust_id` int(22) NOT NULL,
  `sira` int(11) NOT NULL,
  `dil` varchar(22) NOT NULL,
  `mega_durum` varchar(2) NOT NULL,
  `durum` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `header_menu`
--

INSERT INTO `header_menu` (`id`, `baslik`, `url`, `ust_id`, `sira`, `dil`, `mega_durum`, `durum`) VALUES
(1, 'Anasayfa', 'index.html', 0, 1, 'tr', '0', '1'),
(2, 'Ürünler', 'urunler', 0, 3, 'tr', '1', '1'),
(3, 'Hakkımızda', 'kurumsal/hakkimizda', 9, 1, 'tr', '0', '1'),
(6, 'Ekibimiz', 'ekibimiz', 9, 5, 'tr', '0', '1'),
(7, 'Projeler', 'projeler', 0, 4, 'tr', '0', '1'),
(8, 'Homepage ', 'index.html', 0, 1, 'en', '0', '1'),
(9, 'Kurumsal', '', 0, 2, 'tr', '0', '1'),
(10, 'Sayfalar', '', 9, 2, 'tr', '0', '1'),
(11, 'Gizlilik Sözleşmesi', 'sayfa/gizlilik-sozlesmesi', 10, 1, 'tr', '0', '1'),
(12, 'Hizmetler', 'hizmetler', 0, 5, 'tr', '0', '1'),
(13, 'Markalar', 'markalar', 0, 6, 'tr', '0', '1'),
(14, 'Haberler', 'bloglar', 0, 7, 'tr', '0', '1'),
(15, 'Galeri', '', 0, 8, 'tr', '0', '1'),
(16, 'İletişim', 'iletisim', 0, 9, 'tr', '0', '1'),
(17, 'Özellikler', 'ozellikler', 9, 8, 'tr', '0', '1'),
(18, 'Belgelerimiz', 'belgeler', 10, 3, 'tr', '0', '1'),
(19, 'Paket Fiyatları', 'paketler', 9, 5, 'tr', '0', '1'),
(20, 'Foto Galeri', 'foto-galeri', 15, 1, 'tr', '0', '1'),
(21, 'Video Galeri', 'video-galeri', 15, 2, 'tr', '0', '1'),
(22, 'E-Katalog', 'e-katalog', 9, 8, 'tr', '0', '1'),
(23, 'Hesap Numaralarımız', 'hesap-numaralarimiz', 9, 9, 'tr', '0', '1'),
(24, 'İnsan Kaynakları', 'insan-kaynaklari', 9, 10, 'tr', '0', '1'),
(25, 'Uzmanlıklarımız', 'uzmanliklarimiz', 9, 10, 'tr', '0', '1'),
(26, 'Sık Sorulan Sorular', 'sss', 9, 11, 'tr', '0', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `hit`
--

CREATE TABLE `hit` (
  `id` int(11) NOT NULL,
  `gun` int(11) NOT NULL DEFAULT 1,
  `ay` int(11) NOT NULL DEFAULT 1,
  `yil` int(11) NOT NULL DEFAULT 1,
  `simdi` int(11) NOT NULL DEFAULT 1,
  `sayac` int(11) NOT NULL DEFAULT 1,
  `ip` varchar(100) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_turkish_ci;

--
-- Tablo döküm verisi `hit`
--

INSERT INTO `hit` (`id`, `gun`, `ay`, `yil`, `simdi`, `sayac`, `ip`) VALUES
(1, 11, 2, 2020, 1, 75, '::1'),
(2, 12, 2, 2020, 1, 10, '::1'),
(3, 10, 4, 2020, 1, 120, '::1'),
(4, 10, 4, 2020, 1, 12, '178.241.195.94'),
(5, 10, 4, 2020, 1, 6, '85.97.142.20'),
(6, 10, 4, 2020, 1, 5, '176.227.109.184'),
(7, 10, 4, 2020, 1, 1, '85.105.192.87'),
(8, 11, 4, 2020, 1, 1, '176.220.156.51'),
(9, 11, 4, 2020, 1, 1, '85.97.142.20'),
(10, 11, 4, 2020, 1, 1, '95.7.209.142'),
(11, 11, 4, 2020, 1, 1, '159.146.65.75'),
(12, 13, 4, 2020, 1, 18, '85.97.142.20'),
(13, 13, 4, 2020, 1, 8, '78.190.152.5'),
(14, 14, 4, 2020, 1, 1, '66.249.66.49'),
(15, 14, 4, 2020, 1, 1, '85.97.142.20'),
(16, 14, 4, 2020, 1, 1, '88.236.135.233'),
(17, 14, 4, 2020, 1, 1, '94.120.10.168'),
(18, 15, 4, 2020, 1, 9, '85.97.142.20'),
(19, 15, 4, 2020, 1, 6, '46.196.64.137'),
(20, 16, 4, 2020, 1, 1, '95.10.239.229'),
(21, 16, 4, 2020, 1, 3, '85.97.142.20'),
(22, 16, 4, 2020, 1, 13, '85.100.67.173'),
(23, 16, 4, 2020, 1, 2, '46.196.64.137'),
(24, 17, 4, 2020, 1, 1, '5.46.128.9'),
(25, 19, 4, 2020, 1, 1, '78.190.154.158'),
(26, 20, 4, 2020, 1, 1, '81.213.141.109'),
(27, 21, 4, 2020, 1, 1, '78.190.145.87'),
(28, 21, 4, 2020, 1, 1, '151.135.83.7'),
(29, 21, 4, 2020, 1, 1, '85.110.103.146'),
(30, 21, 4, 2020, 1, 1, '176.55.144.188'),
(31, 22, 4, 2020, 1, 1, '213.194.76.106'),
(32, 22, 4, 2020, 1, 1, '78.190.151.182'),
(33, 23, 4, 2020, 1, 1, '78.190.151.182'),
(34, 23, 4, 2020, 1, 2, '95.14.193.143'),
(35, 24, 4, 2020, 1, 1, '46.106.26.93'),
(36, 25, 4, 2020, 1, 1, '178.246.29.203'),
(37, 26, 4, 2020, 1, 1, '88.230.186.174'),
(38, 26, 4, 2020, 1, 3, '85.110.103.146'),
(39, 26, 4, 2020, 1, 1, '95.70.132.47'),
(40, 26, 4, 2020, 1, 2, '5.176.135.23'),
(41, 26, 4, 2020, 1, 2, '5.176.129.254'),
(42, 26, 4, 2020, 1, 1, '5.176.153.55'),
(43, 27, 4, 2020, 1, 2, '78.190.156.59'),
(44, 27, 4, 2020, 1, 3, '195.155.214.188'),
(45, 28, 4, 2020, 1, 1, '88.247.64.158'),
(46, 29, 4, 2020, 1, 3, '88.231.135.35'),
(47, 29, 4, 2020, 1, 2, '78.190.148.4'),
(48, 29, 4, 2020, 1, 2, '88.230.1.174'),
(49, 30, 4, 2020, 1, 1, '5.24.32.107'),
(50, 30, 4, 2020, 1, 1, '95.12.34.117'),
(51, 1, 5, 2020, 1, 1, '212.133.254.66'),
(52, 1, 5, 2020, 1, 1, '5.177.207.100'),
(53, 3, 5, 2020, 1, 1, '5.176.154.58'),
(54, 4, 5, 2020, 1, 1, '188.58.55.86'),
(55, 4, 5, 2020, 1, 1, '5.177.228.238'),
(56, 5, 5, 2020, 1, 1, '88.231.57.103'),
(57, 6, 5, 2020, 1, 1, '5.24.159.94'),
(58, 7, 5, 2020, 1, 1, '212.125.10.50'),
(59, 8, 5, 2020, 1, 2, '109.228.250.202'),
(60, 9, 5, 2020, 1, 1, '85.106.195.64'),
(61, 9, 5, 2020, 1, 1, '178.245.50.164'),
(62, 9, 5, 2020, 1, 2, '78.190.157.168'),
(63, 10, 5, 2020, 1, 1, '185.195.48.90'),
(64, 10, 5, 2020, 1, 1, '78.180.24.4'),
(65, 10, 5, 2020, 1, 1, '78.190.157.168'),
(66, 10, 5, 2020, 1, 1, '78.190.155.227'),
(67, 12, 5, 2020, 1, 1, '176.54.188.150'),
(68, 13, 5, 2020, 1, 3, '178.245.59.201'),
(69, 13, 5, 2020, 1, 1, '85.107.94.203'),
(70, 13, 5, 2020, 1, 17, '149.140.96.18'),
(71, 13, 5, 2020, 1, 2, '178.245.33.50'),
(72, 13, 5, 2020, 1, 4, '78.190.155.104'),
(73, 13, 5, 2020, 1, 2, '78.171.193.58'),
(74, 13, 5, 2020, 1, 1, '188.3.66.84'),
(75, 14, 5, 2020, 1, 8, '31.206.201.185'),
(76, 14, 5, 2020, 1, 4, '188.57.72.253'),
(77, 15, 5, 2020, 1, 1, '37.130.79.101'),
(78, 15, 5, 2020, 1, 1, '66.249.76.15'),
(79, 15, 5, 2020, 1, 1, '66.249.64.209'),
(80, 16, 5, 2020, 1, 13, '17.58.98.61'),
(81, 16, 5, 2020, 1, 1, '88.244.101.233'),
(82, 16, 5, 2020, 1, 1, '159.146.18.17'),
(83, 17, 5, 2020, 1, 1, '85.99.217.15'),
(84, 19, 5, 2020, 1, 7, '37.130.78.217'),
(85, 19, 5, 2020, 1, 1, '88.228.70.190'),
(86, 19, 5, 2020, 1, 1, '88.248.137.66'),
(87, 20, 5, 2020, 1, 1, '95.173.249.32'),
(88, 21, 5, 2020, 1, 1, '88.236.67.70'),
(89, 22, 5, 2020, 1, 2, '5.176.234.103'),
(90, 23, 5, 2020, 1, 1, '78.191.188.200'),
(91, 23, 5, 2020, 1, 1, '88.236.27.232'),
(92, 23, 5, 2020, 1, 6, '88.230.54.115'),
(93, 23, 5, 2020, 1, 5, '178.246.219.40'),
(94, 24, 5, 2020, 1, 3, '94.123.197.52'),
(95, 24, 5, 2020, 1, 1, '85.110.75.2'),
(96, 26, 5, 2020, 1, 1, '66.249.66.51'),
(97, 26, 5, 2020, 1, 1, '66.249.66.49'),
(98, 28, 5, 2020, 1, 2, '78.180.55.26'),
(99, 28, 5, 2020, 1, 2, '5.176.66.223'),
(100, 29, 5, 2020, 1, 1, '178.245.37.133'),
(101, 29, 5, 2020, 1, 1, '217.131.246.209'),
(102, 1, 6, 2020, 1, 1, '95.12.77.98'),
(103, 1, 6, 2020, 1, 4, '176.55.192.174'),
(104, 1, 6, 2020, 1, 2, '85.107.94.254'),
(105, 2, 6, 2020, 1, 1, '178.247.2.153'),
(106, 3, 6, 2020, 1, 2, '78.190.72.189'),
(107, 3, 6, 2020, 1, 5, '95.182.183.49'),
(108, 4, 6, 2020, 1, 1, '66.249.76.19'),
(109, 4, 6, 2020, 1, 1, '66.249.76.17'),
(110, 4, 6, 2020, 1, 1, '88.242.130.18'),
(111, 5, 6, 2020, 1, 3, '185.195.48.90'),
(112, 6, 6, 2020, 1, 1, '88.230.110.11'),
(113, 8, 6, 2020, 1, 1, '17.58.98.62'),
(114, 8, 6, 2020, 1, 2, '5.176.222.92'),
(115, 9, 6, 2020, 1, 1, '176.55.166.155'),
(116, 9, 6, 2020, 1, 4, '88.247.111.153'),
(117, 9, 6, 2020, 1, 14, '62.210.149.60'),
(118, 9, 6, 2020, 1, 1, '78.180.62.9'),
(119, 10, 6, 2020, 1, 10, '62.210.149.60'),
(120, 11, 6, 2020, 1, 10, '62.210.149.60'),
(121, 11, 6, 2020, 1, 1, '88.240.89.138'),
(122, 11, 6, 2020, 1, 1, '88.247.111.153'),
(123, 11, 6, 2020, 1, 1, '78.182.3.122'),
(124, 11, 6, 2020, 1, 1, '78.161.190.44'),
(125, 11, 6, 2020, 1, 1, '88.241.85.229'),
(126, 12, 6, 2020, 1, 18, '62.210.149.60'),
(127, 12, 6, 2020, 1, 2, '88.241.86.152'),
(128, 13, 6, 2020, 1, 1, '46.197.116.132'),
(129, 13, 6, 2020, 1, 1, '95.15.193.219'),
(130, 13, 6, 2020, 1, 7, '62.210.149.60'),
(131, 14, 6, 2020, 1, 1, '37.154.117.55'),
(132, 14, 6, 2020, 1, 5, '62.210.149.60'),
(133, 15, 6, 2020, 1, 9, '62.210.149.60'),
(134, 15, 6, 2020, 1, 1, '178.245.75.67'),
(135, 15, 6, 2020, 1, 1, '178.245.78.52'),
(136, 15, 6, 2020, 1, 2, '88.242.64.195'),
(137, 16, 6, 2020, 1, 3, '95.70.244.168'),
(138, 16, 6, 2020, 1, 1, '176.238.23.156'),
(139, 16, 6, 2020, 1, 1, '88.254.13.151'),
(140, 17, 6, 2020, 1, 1, '78.187.255.43'),
(141, 17, 6, 2020, 1, 4, '17.58.98.61'),
(142, 18, 6, 2020, 1, 6, '62.210.149.60'),
(143, 18, 6, 2020, 1, 1, '78.187.88.19'),
(144, 18, 6, 2020, 1, 3, '185.224.2.43'),
(145, 18, 6, 2020, 1, 3, '94.123.125.205'),
(146, 20, 6, 2020, 1, 16, '62.210.149.60'),
(147, 22, 6, 2020, 1, 1, '88.252.0.198'),
(148, 24, 6, 2020, 1, 10, '62.210.149.60'),
(149, 25, 6, 2020, 1, 1, '31.155.235.169'),
(150, 26, 6, 2020, 1, 2, '176.55.211.206'),
(151, 26, 6, 2020, 1, 2, '85.105.37.164'),
(152, 27, 6, 2020, 1, 1, '88.229.53.107'),
(153, 27, 6, 2020, 1, 1, '178.245.56.122'),
(154, 28, 6, 2020, 1, 1, '66.249.64.211'),
(155, 28, 6, 2020, 1, 1, '66.249.64.207'),
(156, 28, 6, 2020, 1, 2, '176.234.196.145'),
(157, 28, 6, 2020, 1, 16, '88.237.246.226'),
(158, 29, 6, 2020, 1, 1, '176.218.232.233'),
(159, 30, 6, 2020, 1, 3, '78.180.90.211'),
(160, 30, 6, 2020, 1, 1, '88.241.84.153'),
(161, 30, 6, 2020, 1, 6, '85.99.178.26'),
(162, 30, 6, 2020, 1, 1, '95.12.116.109'),
(163, 3, 7, 2020, 1, 1, '95.10.206.83'),
(164, 4, 7, 2020, 1, 1, '88.241.82.114'),
(165, 5, 7, 2020, 1, 1, '66.249.64.207'),
(166, 5, 7, 2020, 1, 1, '66.249.64.211'),
(167, 5, 7, 2020, 1, 8, '88.230.176.245'),
(168, 5, 7, 2020, 1, 76, '176.54.69.0'),
(169, 5, 7, 2020, 1, 2, '178.245.57.36'),
(170, 5, 7, 2020, 1, 1, '46.104.48.14'),
(171, 5, 7, 2020, 1, 1, '78.191.91.241'),
(172, 6, 7, 2020, 1, 2, '88.236.65.16'),
(173, 6, 7, 2020, 1, 2, '46.106.116.253'),
(174, 6, 7, 2020, 1, 1, '46.106.115.201'),
(175, 7, 7, 2020, 1, 7, '62.210.149.60'),
(176, 7, 7, 2020, 1, 7, '212.133.233.233'),
(177, 7, 7, 2020, 1, 13, '176.54.109.64'),
(178, 7, 7, 2020, 1, 1, '5.177.173.252'),
(179, 7, 7, 2020, 1, 1, '27.55.90.25'),
(180, 8, 7, 2020, 1, 2, '17.58.98.61'),
(181, 8, 7, 2020, 1, 1, '85.153.206.112'),
(182, 8, 7, 2020, 1, 9, '78.187.135.157'),
(183, 8, 7, 2020, 1, 1, '83.66.149.205'),
(184, 8, 7, 2020, 1, 1, '46.196.200.31'),
(185, 8, 7, 2020, 1, 1, '37.130.101.139'),
(186, 9, 7, 2020, 1, 1, '62.210.149.60'),
(187, 9, 7, 2020, 1, 1, '176.40.247.139'),
(188, 9, 7, 2020, 1, 8, '195.177.206.65'),
(189, 9, 7, 2020, 1, 17, '176.54.69.185'),
(190, 10, 7, 2020, 1, 3, '17.58.98.61'),
(191, 10, 7, 2020, 1, 4, '176.40.243.53'),
(192, 10, 7, 2020, 1, 24, '5.24.144.125'),
(193, 10, 7, 2020, 1, 3, '176.54.109.90'),
(194, 10, 7, 2020, 1, 53, '178.241.215.32'),
(195, 10, 7, 2020, 1, 3, '88.241.80.45'),
(196, 10, 7, 2020, 1, 1, '176.227.113.21'),
(197, 10, 7, 2020, 1, 1, '213.238.167.116'),
(198, 10, 7, 2020, 1, 2, '78.164.134.93'),
(199, 10, 7, 2020, 1, 1, '178.241.193.208'),
(200, 10, 7, 2020, 1, 2, '31.142.238.61'),
(201, 10, 7, 2020, 1, 1, '176.236.192.157'),
(202, 11, 7, 2020, 1, 39, '78.188.10.38'),
(203, 11, 7, 2020, 1, 2, '17.58.98.61'),
(204, 11, 7, 2020, 1, 1, '24.133.208.88'),
(205, 12, 7, 2020, 1, 2, '17.58.98.61'),
(206, 12, 7, 2020, 1, 1, '62.210.149.60'),
(207, 13, 7, 2020, 1, 4, '78.188.178.89'),
(208, 13, 7, 2020, 1, 3, '178.245.32.214'),
(209, 13, 7, 2020, 1, 1, '66.249.75.179'),
(210, 13, 7, 2020, 1, 1, '66.249.75.177'),
(211, 13, 7, 2020, 1, 3, '94.123.203.1'),
(212, 13, 7, 2020, 1, 1, '17.58.98.61'),
(213, 14, 7, 2020, 1, 1, '62.210.149.60'),
(214, 14, 7, 2020, 1, 1, '17.58.98.61'),
(215, 14, 7, 2020, 1, 3, '176.55.215.129'),
(216, 14, 7, 2020, 1, 3, '85.103.108.237'),
(217, 15, 7, 2020, 1, 5, '17.58.98.61'),
(218, 15, 7, 2020, 1, 1, '62.210.149.60'),
(219, 16, 7, 2020, 1, 1, '17.58.98.61'),
(220, 16, 7, 2020, 1, 11, '62.210.149.60'),
(221, 17, 7, 2020, 1, 1, '17.58.98.61'),
(222, 18, 7, 2020, 1, 4, '17.58.98.61'),
(223, 18, 7, 2020, 1, 1, '178.241.222.171'),
(224, 19, 7, 2020, 1, 4, '17.58.98.61'),
(225, 20, 7, 2020, 1, 5, '17.58.98.61'),
(226, 20, 7, 2020, 1, 6, '176.54.125.176'),
(227, 20, 7, 2020, 1, 2, '88.241.85.134'),
(228, 20, 7, 2020, 1, 1, '178.241.218.165'),
(229, 20, 7, 2020, 1, 1, '62.210.149.60'),
(230, 21, 7, 2020, 1, 3, '17.58.98.61'),
(231, 21, 7, 2020, 1, 15, '62.210.149.60'),
(232, 22, 7, 2020, 1, 8, '17.58.98.61'),
(233, 22, 7, 2020, 1, 2, '88.227.61.36'),
(234, 22, 7, 2020, 1, 1, '94.54.20.230'),
(235, 22, 7, 2020, 1, 1, '66.249.75.177'),
(236, 22, 7, 2020, 1, 1, '66.249.75.179'),
(237, 23, 7, 2020, 1, 4, '88.247.111.153'),
(238, 23, 7, 2020, 1, 4, '176.54.127.126'),
(239, 24, 7, 2020, 1, 1, '78.188.98.33'),
(240, 26, 7, 2020, 1, 21, '78.175.57.82'),
(241, 27, 7, 2020, 1, 1, '85.100.155.36'),
(242, 29, 7, 2020, 1, 1, '17.58.98.61'),
(243, 1, 8, 2020, 1, 2, '62.210.149.60'),
(244, 5, 8, 2020, 1, 1, '17.58.98.61'),
(245, 5, 8, 2020, 1, 1, '3.87.172.240'),
(246, 8, 8, 2020, 1, 1, '78.160.204.96'),
(247, 9, 8, 2020, 1, 2, '188.119.40.87'),
(248, 9, 8, 2020, 1, 1, '66.249.64.209'),
(249, 10, 8, 2020, 1, 3, '46.1.7.249'),
(250, 10, 8, 2020, 1, 2, '78.182.103.145'),
(251, 10, 8, 2020, 1, 1, '176.54.172.229'),
(252, 10, 8, 2020, 1, 2, '78.175.241.163'),
(253, 11, 8, 2020, 1, 1, '46.106.187.225'),
(254, 11, 8, 2020, 1, 1, '5.46.199.139'),
(255, 11, 8, 2020, 1, 1, '188.3.41.174'),
(256, 14, 8, 2020, 1, 1, '66.249.75.175'),
(257, 14, 8, 2020, 1, 1, '66.249.75.173'),
(258, 14, 8, 2020, 1, 1, '88.225.227.51'),
(259, 15, 8, 2020, 1, 1, '176.55.154.42'),
(260, 16, 8, 2020, 1, 1, '31.223.11.58'),
(261, 16, 8, 2020, 1, 1, '17.58.98.62'),
(262, 18, 8, 2020, 1, 1, '17.58.98.61'),
(263, 19, 8, 2020, 1, 1, '17.58.98.62'),
(264, 19, 8, 2020, 1, 1, '17.58.98.61'),
(265, 22, 8, 2020, 1, 1, '173.252.95.5'),
(266, 22, 8, 2020, 1, 1, '173.252.95.10'),
(267, 23, 8, 2020, 1, 1, '46.154.85.140'),
(268, 24, 8, 2020, 1, 1, '88.241.84.254'),
(269, 24, 8, 2020, 1, 6, '85.100.71.35'),
(270, 24, 8, 2020, 1, 1, '176.227.102.232'),
(271, 24, 8, 2020, 1, 2, '188.57.112.98'),
(272, 25, 8, 2020, 1, 1, '85.100.71.35'),
(273, 25, 8, 2020, 1, 1, '88.241.84.254'),
(274, 26, 8, 2020, 1, 1, '5.47.120.219'),
(275, 26, 8, 2020, 1, 1, '17.58.98.61'),
(276, 31, 8, 2020, 1, 1, '185.195.64.219'),
(277, 31, 8, 2020, 1, 1, '151.135.206.187'),
(278, 31, 8, 2020, 1, 1, '176.41.178.17'),
(279, 31, 8, 2020, 1, 1, '5.46.135.89'),
(280, 31, 8, 2020, 1, 2, '31.206.139.13'),
(281, 31, 8, 2020, 1, 1, '85.100.69.140'),
(282, 1, 9, 2020, 1, 1, '66.249.66.45'),
(283, 1, 9, 2020, 1, 1, '66.249.66.43'),
(284, 2, 9, 2020, 1, 1, '31.145.151.41'),
(285, 3, 9, 2020, 1, 1, '195.142.199.44'),
(286, 3, 9, 2020, 1, 3, '176.54.83.48'),
(287, 3, 9, 2020, 1, 8, '37.155.236.123'),
(288, 3, 9, 2020, 1, 1, '188.57.149.82'),
(289, 5, 9, 2020, 1, 1, '78.185.242.74'),
(290, 5, 9, 2020, 1, 1, '66.249.66.141'),
(291, 6, 9, 2020, 1, 1, '66.249.76.29'),
(292, 6, 9, 2020, 1, 1, '176.43.211.198'),
(293, 6, 9, 2020, 1, 1, '176.55.53.25'),
(294, 7, 9, 2020, 1, 1, '62.210.149.60'),
(295, 8, 9, 2020, 1, 1, '66.249.66.139'),
(296, 8, 9, 2020, 1, 1, '185.117.149.57'),
(297, 9, 9, 2020, 1, 3, '78.185.134.103'),
(298, 9, 9, 2020, 1, 1, '85.105.227.99'),
(299, 10, 9, 2020, 1, 2, '85.107.64.136'),
(300, 10, 9, 2020, 1, 1, '81.215.198.220'),
(301, 10, 9, 2020, 1, 1, '178.240.7.80'),
(302, 11, 9, 2020, 1, 45, '5.24.122.44'),
(303, 11, 9, 2020, 1, 1, '164.68.96.208'),
(304, 12, 9, 2022, 1, 1133, '46.1.232.33'),
(305, 12, 9, 2022, 1, 5, '77.111.244.25'),
(306, 12, 9, 2022, 1, 6, '185.11.15.132'),
(307, 12, 9, 2022, 1, 1, '176.235.75.196'),
(308, 12, 9, 2022, 1, 1, '176.235.75.4'),
(309, 12, 9, 2022, 1, 1, '107.178.200.222'),
(310, 12, 9, 2022, 1, 1, '66.102.9.110'),
(311, 12, 9, 2022, 1, 11, '185.200.100.189'),
(312, 12, 9, 2022, 1, 1, '66.102.9.113'),
(313, 12, 9, 2022, 1, 1, '185.200.100.184'),
(314, 13, 9, 2022, 1, 32, '46.1.232.33'),
(315, 14, 9, 2022, 1, 57, '46.1.232.33'),
(316, 14, 9, 2022, 1, 11, '66.249.65.171'),
(317, 14, 9, 2022, 1, 5, '66.249.65.173'),
(318, 14, 9, 2022, 1, 2, '66.249.65.175'),
(319, 14, 9, 2022, 1, 1, '46.1.232.107'),
(320, 14, 9, 2022, 1, 2, '195.142.66.159'),
(321, 15, 9, 2022, 1, 11, '46.1.232.107'),
(322, 15, 9, 2022, 1, 1, '195.142.66.159'),
(323, 15, 9, 2022, 1, 2, '66.249.65.173'),
(324, 16, 9, 2022, 1, 2, '66.249.76.77'),
(325, 17, 9, 2022, 1, 12, '46.1.232.107'),
(326, 17, 9, 2022, 1, 1, '195.211.77.140'),
(327, 17, 9, 2022, 1, 1, '195.74.76.198'),
(328, 17, 9, 2022, 1, 1, '205.169.39.49'),
(329, 17, 9, 2022, 1, 2, '82.193.104.168'),
(330, 17, 9, 2022, 1, 2, '39.110.218.101'),
(331, 17, 9, 2022, 1, 6, '139.162.196.18'),
(332, 17, 9, 2022, 1, 3, '188.166.147.46'),
(333, 17, 9, 2022, 1, 3, '139.59.168.195'),
(334, 17, 9, 2022, 1, 4, '216.131.114.7'),
(335, 17, 9, 2022, 1, 2, '52.56.122.99'),
(336, 17, 9, 2022, 1, 2, '128.90.183.17'),
(337, 17, 9, 2022, 1, 2, '92.10.124.17'),
(338, 17, 9, 2022, 1, 2, '207.204.229.7'),
(339, 17, 9, 2022, 1, 4, '146.199.19.189'),
(340, 17, 9, 2022, 1, 2, '185.108.105.165'),
(341, 17, 9, 2022, 1, 2, '89.252.132.42'),
(342, 17, 9, 2022, 1, 2, '197.242.156.56'),
(343, 17, 9, 2022, 1, 1, '20.230.24.177'),
(344, 17, 9, 2022, 1, 2, '92.38.180.62'),
(345, 17, 9, 2022, 1, 2, '64.145.93.27'),
(346, 17, 9, 2022, 1, 1, '79.104.53.14'),
(347, 17, 9, 2022, 1, 4, '31.142.116.185'),
(348, 17, 9, 2022, 1, 1, '176.235.75.196'),
(349, 17, 9, 2022, 1, 2, '162.142.125.211'),
(350, 17, 9, 2022, 1, 2, '167.94.138.44'),
(351, 17, 9, 2022, 1, 1, '66.249.81.80'),
(352, 17, 9, 2022, 1, 2, '66.249.81.68'),
(353, 17, 9, 2022, 1, 1, '66.249.81.78'),
(354, 17, 9, 2022, 1, 2, '69.4.89.106'),
(355, 17, 9, 2022, 1, 1, '212.143.94.254'),
(356, 18, 9, 2022, 1, 2, '133.242.174.119'),
(357, 18, 9, 2022, 1, 2, '133.242.140.127'),
(358, 18, 9, 2022, 1, 1, '93.119.227.19'),
(359, 18, 9, 2022, 1, 1, '93.119.227.19'),
(360, 18, 9, 2022, 1, 6, '31.142.116.185'),
(361, 18, 9, 2022, 1, 2, '51.75.141.254'),
(362, 18, 9, 2022, 1, 2, '84.17.46.193'),
(363, 18, 9, 2022, 1, 2, '94.46.220.95'),
(364, 18, 9, 2022, 1, 2, '89.252.132.43'),
(365, 18, 9, 2022, 1, 3, '146.199.19.189'),
(366, 18, 9, 2022, 1, 2, '161.35.246.138'),
(367, 18, 9, 2022, 1, 2, '20.199.106.211'),
(368, 18, 9, 2022, 1, 2, '212.102.57.17'),
(369, 18, 9, 2022, 1, 2, '89.252.132.23'),
(370, 18, 9, 2022, 1, 2, '88.109.144.102'),
(371, 18, 9, 2022, 1, 2, '87.249.139.227'),
(372, 18, 9, 2022, 1, 2, '159.242.234.185'),
(373, 18, 9, 2022, 1, 2, '216.131.84.8'),
(374, 18, 9, 2022, 1, 4, '102.165.41.53'),
(375, 18, 9, 2022, 1, 2, '128.90.169.69'),
(376, 18, 9, 2022, 1, 2, '202.43.6.4'),
(377, 18, 9, 2022, 1, 2, '51.255.62.15'),
(378, 18, 9, 2022, 1, 1, '51.255.62.14'),
(379, 18, 9, 2022, 1, 1, '51.255.62.0'),
(380, 18, 9, 2022, 1, 3, '183.129.153.157'),
(381, 19, 9, 2022, 1, 2, '87.249.139.227'),
(382, 19, 9, 2022, 1, 2, '216.131.114.6'),
(383, 19, 9, 2022, 1, 1, '92.16.217.109'),
(384, 19, 9, 2022, 1, 2, '146.199.19.189'),
(385, 19, 9, 2022, 1, 2, '92.38.180.49'),
(386, 19, 9, 2022, 1, 1, '161.35.246.138'),
(387, 19, 9, 2022, 1, 2, '191.101.31.35'),
(388, 19, 9, 2022, 1, 5, '46.1.232.107'),
(389, 19, 9, 2022, 1, 2, '167.248.133.117'),
(390, 20, 9, 2022, 1, 2, '46.1.232.107'),
(391, 21, 9, 2022, 1, 11, '46.1.232.107'),
(392, 21, 9, 2022, 1, 1, '35.237.4.214'),
(393, 21, 9, 2022, 1, 1, '54.36.148.125'),
(394, 21, 9, 2022, 1, 7, '5.24.171.178'),
(395, 21, 9, 2022, 1, 1, '178.244.135.174'),
(396, 21, 9, 2022, 1, 1, '54.36.148.69'),
(397, 21, 9, 2022, 1, 1, '54.36.148.177'),
(398, 21, 9, 2022, 1, 1, '54.36.149.95'),
(399, 21, 9, 2022, 1, 1, '54.36.148.117'),
(400, 21, 9, 2022, 1, 1, '54.36.148.37'),
(401, 21, 9, 2022, 1, 1, '54.36.148.120'),
(402, 21, 9, 2022, 1, 1, '54.36.148.36'),
(403, 21, 9, 2022, 1, 1, '54.36.149.42'),
(404, 21, 9, 2022, 1, 1, '54.36.148.197'),
(405, 21, 9, 2022, 1, 1, '54.36.148.102'),
(406, 22, 9, 2022, 1, 1, '54.36.149.7'),
(407, 22, 9, 2022, 1, 1, '54.36.148.28'),
(408, 22, 9, 2022, 1, 1, '54.36.148.239'),
(409, 22, 9, 2022, 1, 2, '54.36.148.152'),
(410, 22, 9, 2022, 1, 2, '54.36.148.255'),
(411, 22, 9, 2022, 1, 1, '54.36.148.53'),
(412, 22, 9, 2022, 1, 1, '54.36.149.76'),
(413, 22, 9, 2022, 1, 1, '54.36.149.38'),
(414, 22, 9, 2022, 1, 1, '54.36.149.32'),
(415, 22, 9, 2022, 1, 1, '54.36.148.145'),
(416, 22, 9, 2022, 1, 1, '54.36.148.79'),
(417, 22, 9, 2022, 1, 2, '54.36.148.105'),
(418, 22, 9, 2022, 1, 1, '54.36.149.104'),
(419, 22, 9, 2022, 1, 1, '54.36.148.201'),
(420, 22, 9, 2022, 1, 1, '54.36.149.90'),
(421, 22, 9, 2022, 1, 1, '54.36.149.98'),
(422, 22, 9, 2022, 1, 1, '54.36.148.156'),
(423, 22, 9, 2022, 1, 1, '54.36.148.3'),
(424, 22, 9, 2022, 1, 1, '54.36.149.78'),
(425, 22, 9, 2022, 1, 1, '54.36.148.200'),
(426, 22, 9, 2022, 1, 1, '54.36.148.198'),
(427, 22, 9, 2022, 1, 1, '54.36.149.29'),
(428, 22, 9, 2022, 1, 1, '54.36.148.87'),
(429, 22, 9, 2022, 1, 1, '54.36.148.57'),
(430, 22, 9, 2022, 1, 1, '54.36.148.185'),
(431, 22, 9, 2022, 1, 1, '54.36.148.61'),
(432, 22, 9, 2022, 1, 1, '54.36.148.110'),
(433, 22, 9, 2022, 1, 1, '54.36.148.207'),
(434, 22, 9, 2022, 1, 1, '54.36.148.41'),
(435, 22, 9, 2022, 1, 1, '54.36.149.77'),
(436, 22, 9, 2022, 1, 1, '54.36.149.11'),
(437, 22, 9, 2022, 1, 1, '54.36.148.47'),
(438, 22, 9, 2022, 1, 1, '54.36.148.249'),
(439, 22, 9, 2022, 1, 1, '54.36.148.188'),
(440, 22, 9, 2022, 1, 1, '54.36.148.0'),
(441, 22, 9, 2022, 1, 1, '54.36.149.2'),
(442, 22, 9, 2022, 1, 1, '54.36.148.160'),
(443, 22, 9, 2022, 1, 1, '54.36.148.221'),
(444, 22, 9, 2022, 1, 1, '54.36.148.191'),
(445, 22, 9, 2022, 1, 1, '54.36.148.44'),
(446, 22, 9, 2022, 1, 1, '54.36.148.150'),
(447, 22, 9, 2022, 1, 1, '54.36.148.54'),
(448, 22, 9, 2022, 1, 1, '54.36.148.170'),
(449, 22, 9, 2022, 1, 1, '54.36.148.151'),
(450, 22, 9, 2022, 1, 1, '54.36.148.228'),
(451, 22, 9, 2022, 1, 1, '54.36.149.91'),
(452, 22, 9, 2022, 1, 1, '54.36.148.68'),
(453, 22, 9, 2022, 1, 1, '54.36.148.220'),
(454, 22, 9, 2022, 1, 1, '66.249.76.241'),
(455, 24, 9, 2022, 1, 1, '205.210.31.53'),
(456, 24, 9, 2022, 1, 1, '205.210.31.28'),
(457, 24, 9, 2022, 1, 1, '205.210.31.30'),
(458, 24, 9, 2022, 1, 1, '205.210.31.37'),
(459, 25, 9, 2022, 1, 1, '205.210.31.132'),
(460, 25, 9, 2022, 1, 2, '167.94.138.61'),
(461, 26, 9, 2022, 1, 1, '198.235.24.3'),
(462, 27, 9, 2022, 1, 1, '66.249.65.186'),
(463, 27, 9, 2022, 1, 1, '205.210.31.163'),
(464, 28, 9, 2022, 1, 1, '66.249.79.247'),
(465, 28, 9, 2022, 1, 1, '66.249.79.249'),
(466, 28, 9, 2022, 1, 1, '205.210.31.174'),
(467, 28, 9, 2022, 1, 1, '66.249.66.223'),
(468, 28, 9, 2022, 1, 1, '205.210.31.143'),
(469, 29, 9, 2022, 1, 1, '51.222.253.16'),
(470, 29, 9, 2022, 1, 1, '51.222.253.17'),
(471, 29, 9, 2022, 1, 1, '51.222.253.11'),
(472, 29, 9, 2022, 1, 1, '51.222.253.18'),
(473, 29, 9, 2022, 1, 1, '51.222.253.15'),
(474, 30, 9, 2022, 1, 1, '205.210.31.46'),
(475, 30, 9, 2022, 1, 1, '66.249.66.34'),
(476, 30, 9, 2022, 1, 1, '66.249.66.72'),
(477, 30, 9, 2022, 1, 1, '198.235.24.162'),
(478, 30, 9, 2022, 1, 1, '198.235.24.139'),
(479, 1, 10, 2022, 1, 12, '162.142.125.222'),
(480, 1, 10, 2022, 1, 1, '198.235.24.175'),
(481, 1, 10, 2022, 1, 1, '198.235.24.152'),
(482, 2, 10, 2022, 1, 1, '66.249.66.34'),
(483, 2, 10, 2022, 1, 1, '66.249.66.150'),
(484, 2, 10, 2022, 1, 1, '205.210.31.149'),
(485, 3, 10, 2022, 1, 1, '66.249.66.72'),
(486, 3, 10, 2022, 1, 1, '205.210.31.139'),
(487, 3, 10, 2022, 1, 1, '205.210.31.159'),
(488, 3, 10, 2022, 1, 2, '167.248.133.60'),
(489, 4, 10, 2022, 1, 1, '198.235.24.11'),
(490, 4, 10, 2022, 1, 1, '198.235.24.44'),
(491, 4, 10, 2022, 1, 1, '205.210.31.54'),
(492, 5, 10, 2022, 1, 1, '17.121.114.54'),
(493, 5, 10, 2022, 1, 1, '205.210.31.170'),
(494, 6, 10, 2022, 1, 1, '51.159.102.248'),
(495, 7, 10, 2022, 1, 1, '205.210.31.60'),
(496, 7, 10, 2022, 1, 1, '198.235.24.42'),
(497, 8, 10, 2022, 1, 1, '64.225.25.102'),
(498, 8, 10, 2022, 1, 1, '205.210.31.143'),
(499, 8, 10, 2022, 1, 1, '205.210.31.131'),
(500, 8, 10, 2022, 1, 1, '65.154.226.169'),
(501, 8, 10, 2022, 1, 1, '65.154.226.166'),
(502, 9, 10, 2022, 1, 1, '54.36.148.71'),
(503, 9, 10, 2022, 1, 1, '198.235.24.140'),
(504, 10, 10, 2022, 1, 1, '198.235.24.44'),
(505, 10, 10, 2022, 1, 1, '54.36.148.92'),
(506, 10, 10, 2022, 1, 1, '54.36.149.102'),
(507, 10, 10, 2022, 1, 1, '54.36.149.7'),
(508, 10, 10, 2022, 1, 1, '54.36.148.58'),
(509, 10, 10, 2022, 1, 1, '54.36.149.81'),
(510, 10, 10, 2022, 1, 1, '205.210.31.151'),
(511, 10, 10, 2022, 1, 1, '54.36.148.160'),
(512, 10, 10, 2022, 1, 1, '54.36.148.17'),
(513, 10, 10, 2022, 1, 1, '54.36.148.41'),
(514, 10, 10, 2022, 1, 1, '198.235.24.43'),
(515, 10, 10, 2022, 1, 1, '54.36.149.10'),
(516, 10, 10, 2022, 1, 1, '54.36.148.149'),
(517, 10, 10, 2022, 1, 1, '54.36.149.74'),
(518, 10, 10, 2022, 1, 1, '54.36.148.65'),
(519, 10, 10, 2022, 1, 1, '54.36.148.91'),
(520, 10, 10, 2022, 1, 1, '54.36.148.252'),
(521, 10, 10, 2022, 1, 1, '54.36.148.184'),
(522, 10, 10, 2022, 1, 1, '54.36.148.143'),
(523, 10, 10, 2022, 1, 1, '54.36.148.201'),
(524, 10, 10, 2022, 1, 1, '54.36.148.133'),
(525, 10, 10, 2022, 1, 1, '54.36.148.113'),
(526, 10, 10, 2022, 1, 1, '54.36.148.249'),
(527, 10, 10, 2022, 1, 1, '54.36.148.10'),
(528, 10, 10, 2022, 1, 1, '54.36.148.48'),
(529, 10, 10, 2022, 1, 1, '54.36.148.156'),
(530, 10, 10, 2022, 1, 1, '54.36.149.89'),
(531, 10, 10, 2022, 1, 1, '54.36.148.191'),
(532, 10, 10, 2022, 1, 1, '54.36.148.196'),
(533, 10, 10, 2022, 1, 1, '54.36.149.35'),
(534, 10, 10, 2022, 1, 1, '54.36.149.21'),
(535, 10, 10, 2022, 1, 1, '54.36.148.221'),
(536, 10, 10, 2022, 1, 1, '54.36.149.4'),
(537, 10, 10, 2022, 1, 1, '54.36.148.200'),
(538, 10, 10, 2022, 1, 1, '54.36.148.182'),
(539, 10, 10, 2022, 1, 1, '54.36.149.32'),
(540, 10, 10, 2022, 1, 1, '54.36.148.124'),
(541, 11, 10, 2022, 1, 1, '205.210.31.20'),
(542, 11, 10, 2022, 1, 1, '54.36.148.107'),
(543, 11, 10, 2022, 1, 1, '54.36.148.18'),
(544, 11, 10, 2022, 1, 1, '54.36.148.100'),
(545, 11, 10, 2022, 1, 1, '54.36.148.192'),
(546, 11, 10, 2022, 1, 1, '54.36.149.101'),
(547, 11, 10, 2022, 1, 1, '54.36.149.30'),
(548, 11, 10, 2022, 1, 1, '54.36.149.7'),
(549, 11, 10, 2022, 1, 1, '54.36.148.111'),
(550, 11, 10, 2022, 1, 1, '54.36.148.1'),
(551, 11, 10, 2022, 1, 1, '54.36.148.35'),
(552, 11, 10, 2022, 1, 1, '54.36.148.230'),
(553, 11, 10, 2022, 1, 1, '54.36.148.102'),
(554, 11, 10, 2022, 1, 1, '54.36.148.243'),
(555, 11, 10, 2022, 1, 1, '205.210.31.25'),
(556, 11, 10, 2022, 1, 1, '66.249.64.218'),
(557, 11, 10, 2022, 1, 1, '205.210.31.168'),
(558, 11, 10, 2022, 1, 1, '66.249.64.214'),
(559, 11, 10, 2022, 1, 1, '54.36.148.78'),
(560, 12, 10, 2022, 1, 1, '17.121.112.252'),
(561, 12, 10, 2022, 1, 1, '54.36.149.85'),
(562, 12, 10, 2022, 1, 1, '54.36.148.49'),
(563, 12, 10, 2022, 1, 1, '54.36.148.50'),
(564, 12, 10, 2022, 1, 1, '54.36.148.170'),
(565, 12, 10, 2022, 1, 1, '54.36.148.230'),
(566, 12, 10, 2022, 1, 1, '54.36.148.88'),
(567, 12, 10, 2022, 1, 1, '54.36.148.224'),
(568, 12, 10, 2022, 1, 1, '54.36.148.146'),
(569, 12, 10, 2022, 1, 1, '54.36.148.182'),
(570, 12, 10, 2022, 1, 1, '54.36.149.59'),
(571, 12, 10, 2022, 1, 1, '54.36.148.116'),
(572, 12, 10, 2022, 1, 1, '54.36.148.65'),
(573, 12, 10, 2022, 1, 1, '54.36.148.235'),
(574, 12, 10, 2022, 1, 1, '54.36.148.185'),
(575, 12, 10, 2022, 1, 1, '54.36.148.239'),
(576, 12, 10, 2022, 1, 1, '54.36.149.93'),
(577, 12, 10, 2022, 1, 1, '54.36.148.242'),
(578, 12, 10, 2022, 1, 1, '54.36.148.133'),
(579, 12, 10, 2022, 1, 1, '205.210.31.143'),
(580, 12, 10, 2022, 1, 1, '54.36.148.233'),
(581, 12, 10, 2022, 1, 1, '17.121.114.167'),
(582, 12, 10, 2022, 1, 1, '54.36.148.7'),
(583, 12, 10, 2022, 1, 1, '54.36.148.249'),
(584, 12, 10, 2022, 1, 1, '54.36.148.139'),
(585, 12, 10, 2022, 1, 1, '54.36.148.183'),
(586, 12, 10, 2022, 1, 1, '54.36.148.177'),
(587, 13, 10, 2022, 1, 1, '54.36.148.155'),
(588, 13, 10, 2022, 1, 1, '54.36.148.14'),
(589, 13, 10, 2022, 1, 1, '54.36.149.70'),
(590, 13, 10, 2022, 1, 1, '54.36.148.231'),
(591, 13, 10, 2022, 1, 1, '54.36.148.110'),
(592, 13, 10, 2022, 1, 1, '54.36.148.113'),
(593, 13, 10, 2022, 1, 1, '54.36.149.15'),
(594, 13, 10, 2022, 1, 1, '54.36.148.185'),
(595, 13, 10, 2022, 1, 1, '54.36.148.120'),
(596, 13, 10, 2022, 1, 1, '54.36.148.111'),
(597, 13, 10, 2022, 1, 1, '54.36.148.18'),
(598, 13, 10, 2022, 1, 1, '54.36.148.93'),
(599, 13, 10, 2022, 1, 1, '54.36.148.181'),
(600, 13, 10, 2022, 1, 1, '54.36.148.179'),
(601, 13, 10, 2022, 1, 1, '54.36.149.12'),
(602, 13, 10, 2022, 1, 1, '54.36.149.100'),
(603, 13, 10, 2022, 1, 1, '54.36.148.255'),
(604, 13, 10, 2022, 1, 1, '54.36.149.82'),
(605, 14, 10, 2022, 1, 1, '27.115.124.45'),
(606, 14, 10, 2022, 1, 1, '106.75.173.120'),
(607, 13, 10, 2022, 1, 1, '17.121.115.206'),
(608, 13, 10, 2022, 1, 1, '106.75.162.130'),
(609, 13, 10, 2022, 1, 1, '106.75.173.98'),
(610, 13, 10, 2022, 1, 1, '106.75.134.236'),
(611, 13, 10, 2022, 1, 1, '106.75.103.149'),
(612, 14, 10, 2022, 1, 1, '205.210.31.54'),
(613, 14, 10, 2022, 1, 1, '17.121.114.185'),
(614, 14, 10, 2022, 1, 1, '205.210.31.47'),
(615, 14, 10, 2022, 1, 1, '198.235.24.60'),
(616, 14, 10, 2022, 1, 1, '17.121.112.109'),
(617, 15, 10, 2022, 1, 1, '198.235.24.161'),
(618, 15, 10, 2022, 1, 1, '54.36.148.63'),
(619, 15, 10, 2022, 1, 1, '205.210.31.182'),
(620, 16, 10, 2022, 1, 1, '17.121.115.234'),
(621, 16, 10, 2022, 1, 1, '17.121.113.203'),
(622, 16, 10, 2022, 1, 1, '205.210.31.6'),
(623, 16, 10, 2022, 1, 1, '17.121.112.166'),
(624, 16, 10, 2022, 1, 1, '66.249.64.218'),
(625, 16, 10, 2022, 1, 1, '205.210.31.2'),
(626, 16, 10, 2022, 1, 1, '17.121.115.6'),
(627, 16, 10, 2022, 1, 1, '198.235.24.141'),
(628, 17, 10, 2022, 1, 1, '17.121.113.67'),
(629, 18, 10, 2022, 1, 1, '180.163.220.3'),
(630, 18, 10, 2022, 1, 1, '27.115.124.38'),
(631, 18, 10, 2022, 1, 1, '17.121.112.132'),
(632, 18, 10, 2022, 1, 1, '17.121.115.164'),
(633, 18, 10, 2022, 1, 1, '17.121.112.182'),
(634, 18, 10, 2022, 1, 1, '17.121.113.217'),
(635, 18, 10, 2022, 1, 1, '17.121.114.179'),
(636, 18, 10, 2022, 1, 1, '17.121.113.241'),
(637, 18, 10, 2022, 1, 1, '51.15.251.143'),
(638, 18, 10, 2022, 1, 1, '17.121.115.175'),
(639, 18, 10, 2022, 1, 1, '17.121.112.114'),
(640, 18, 10, 2022, 1, 1, '17.121.114.219'),
(641, 18, 10, 2022, 1, 1, '17.121.114.41'),
(642, 19, 10, 2022, 1, 1, '198.235.24.40'),
(643, 19, 10, 2022, 1, 1, '198.235.24.162'),
(644, 19, 10, 2022, 1, 1, '17.121.115.122'),
(645, 19, 10, 2022, 1, 1, '198.235.24.48'),
(646, 19, 10, 2022, 1, 1, '17.121.112.241'),
(647, 19, 10, 2022, 1, 1, '17.121.115.29'),
(648, 19, 10, 2022, 1, 1, '17.121.115.37'),
(649, 19, 10, 2022, 1, 1, '198.235.24.10'),
(650, 19, 10, 2022, 1, 1, '17.121.115.115'),
(651, 19, 10, 2022, 1, 1, '216.244.66.230'),
(652, 20, 10, 2022, 1, 1, '205.185.122.184'),
(653, 20, 10, 2022, 1, 1, '17.121.113.43'),
(654, 20, 10, 2022, 1, 1, '17.121.113.240'),
(655, 21, 10, 2022, 1, 1, '17.121.112.32'),
(656, 21, 10, 2022, 1, 1, '17.121.115.68'),
(657, 21, 10, 2022, 1, 1, '17.121.113.85'),
(658, 21, 10, 2022, 1, 1, '17.121.113.116'),
(659, 21, 10, 2022, 1, 1, '17.121.114.156'),
(660, 21, 10, 2022, 1, 1, '205.185.121.69'),
(661, 21, 10, 2022, 1, 1, '17.121.115.30'),
(662, 21, 10, 2022, 1, 1, '17.121.114.78'),
(663, 21, 10, 2022, 1, 1, '198.235.24.162'),
(664, 21, 10, 2022, 1, 1, '17.121.112.31'),
(665, 21, 10, 2022, 1, 1, '17.121.115.85'),
(666, 21, 10, 2022, 1, 1, '17.121.114.101'),
(667, 21, 10, 2022, 1, 1, '17.121.114.84'),
(668, 22, 10, 2022, 1, 1, '17.121.113.140'),
(669, 22, 10, 2022, 1, 15, '216.244.66.230'),
(670, 22, 10, 2022, 1, 1, '205.210.31.130'),
(671, 22, 10, 2022, 1, 1, '209.141.36.231'),
(672, 22, 10, 2022, 1, 1, '17.121.112.229'),
(673, 22, 10, 2022, 1, 1, '17.121.114.138'),
(674, 22, 10, 2022, 1, 1, '17.121.112.141'),
(675, 22, 10, 2022, 1, 1, '17.121.114.74'),
(676, 22, 10, 2022, 1, 1, '17.121.112.249'),
(677, 22, 10, 2022, 1, 1, '17.121.112.113'),
(678, 22, 10, 2022, 1, 1, '17.121.113.62'),
(679, 22, 10, 2022, 1, 1, '17.121.112.44'),
(680, 22, 10, 2022, 1, 1, '17.121.113.183'),
(681, 22, 10, 2022, 1, 1, '17.121.112.252'),
(682, 22, 10, 2022, 1, 1, '205.185.116.25'),
(683, 23, 10, 2022, 1, 16, '216.244.66.230'),
(684, 23, 10, 2022, 1, 1, '198.235.24.178'),
(685, 23, 10, 2022, 1, 1, '205.210.31.176'),
(686, 23, 10, 2022, 1, 1, '205.210.31.137'),
(687, 23, 10, 2022, 1, 1, '17.121.114.185'),
(688, 23, 10, 2022, 1, 1, '17.121.115.59'),
(689, 23, 10, 2022, 1, 1, '17.121.113.57'),
(690, 23, 10, 2022, 1, 1, '17.121.113.75'),
(691, 23, 10, 2022, 1, 1, '17.121.115.99'),
(692, 23, 10, 2022, 1, 1, '17.121.112.93'),
(693, 23, 10, 2022, 1, 1, '17.121.114.209'),
(694, 23, 10, 2022, 1, 1, '17.121.114.190'),
(695, 23, 10, 2022, 1, 1, '54.36.148.204'),
(696, 24, 10, 2022, 1, 10, '216.244.66.230'),
(697, 24, 10, 2022, 1, 1, '205.185.121.69'),
(698, 24, 10, 2022, 1, 1, '205.185.122.184'),
(699, 24, 10, 2022, 1, 1, '209.141.36.112'),
(700, 24, 10, 2022, 1, 1, '205.185.116.89'),
(701, 24, 10, 2022, 1, 1, '205.210.31.133'),
(702, 24, 10, 2022, 1, 1, '17.121.114.177'),
(703, 24, 10, 2022, 1, 1, '17.121.115.162'),
(704, 24, 10, 2022, 1, 1, '17.121.115.199'),
(705, 24, 10, 2022, 1, 1, '205.210.31.132'),
(706, 24, 10, 2022, 1, 1, '17.121.113.90'),
(707, 25, 10, 2022, 1, 20, '216.244.66.230'),
(708, 25, 10, 2022, 1, 1, '205.210.31.60'),
(709, 25, 10, 2022, 1, 1, '198.235.24.168'),
(710, 25, 10, 2022, 1, 1, '17.121.113.64'),
(711, 26, 10, 2022, 1, 1, '17.121.112.19'),
(712, 26, 10, 2022, 1, 1, '17.121.115.253'),
(713, 26, 10, 2022, 1, 1, '17.121.112.71'),
(714, 26, 10, 2022, 1, 44, '216.244.66.230'),
(715, 26, 10, 2022, 1, 1, '17.121.112.192'),
(716, 26, 10, 2022, 1, 1, '17.121.114.188'),
(717, 26, 10, 2022, 1, 1, '17.121.114.160'),
(718, 26, 10, 2022, 1, 1, '54.36.148.112'),
(719, 26, 10, 2022, 1, 2, '66.249.64.216'),
(720, 26, 10, 2022, 1, 1, '54.36.148.253'),
(721, 26, 10, 2022, 1, 1, '17.121.113.241'),
(722, 26, 10, 2022, 1, 1, '54.36.149.42'),
(723, 26, 10, 2022, 1, 1, '54.36.148.49'),
(724, 26, 10, 2022, 1, 1, '54.36.149.31'),
(725, 26, 10, 2022, 1, 1, '54.36.149.85'),
(726, 26, 10, 2022, 1, 1, '54.36.148.97'),
(727, 26, 10, 2022, 1, 1, '54.36.149.105'),
(728, 26, 10, 2022, 1, 1, '17.121.115.101'),
(729, 26, 10, 2022, 1, 1, '54.36.148.230'),
(730, 26, 10, 2022, 1, 1, '54.36.149.107'),
(731, 26, 10, 2022, 1, 2, '54.36.149.39'),
(732, 26, 10, 2022, 1, 1, '54.36.148.62'),
(733, 26, 10, 2022, 1, 1, '54.36.148.41'),
(734, 26, 10, 2022, 1, 1, '54.36.149.70'),
(735, 26, 10, 2022, 1, 1, '54.36.148.185'),
(736, 26, 10, 2022, 1, 1, '54.36.148.208'),
(737, 26, 10, 2022, 1, 1, '54.36.148.104'),
(738, 26, 10, 2022, 1, 1, '54.36.148.81'),
(739, 26, 10, 2022, 1, 1, '54.36.148.151'),
(740, 26, 10, 2022, 1, 1, '54.36.149.93'),
(741, 26, 10, 2022, 1, 1, '54.36.149.22'),
(742, 26, 10, 2022, 1, 2, '54.36.148.237'),
(743, 26, 10, 2022, 1, 1, '54.36.149.29'),
(744, 26, 10, 2022, 1, 1, '54.36.148.148'),
(745, 26, 10, 2022, 1, 2, '54.36.149.48'),
(746, 26, 10, 2022, 1, 1, '54.36.148.127'),
(747, 26, 10, 2022, 1, 1, '54.36.149.66'),
(748, 26, 10, 2022, 1, 1, '17.121.112.4'),
(749, 26, 10, 2022, 1, 1, '54.36.148.213'),
(750, 26, 10, 2022, 1, 2, '54.36.148.138'),
(751, 26, 10, 2022, 1, 1, '17.121.113.210'),
(752, 26, 10, 2022, 1, 2, '167.94.138.47'),
(753, 26, 10, 2022, 1, 1, '54.36.149.35'),
(754, 26, 10, 2022, 1, 1, '54.36.148.218'),
(755, 26, 10, 2022, 1, 1, '17.121.115.8'),
(756, 26, 10, 2022, 1, 1, '198.235.24.8'),
(757, 26, 10, 2022, 1, 1, '17.121.115.55'),
(758, 26, 10, 2022, 1, 1, '17.121.115.46'),
(759, 26, 10, 2022, 1, 1, '17.121.114.117'),
(760, 26, 10, 2022, 1, 1, '17.121.115.132'),
(761, 26, 10, 2022, 1, 1, '205.210.31.10'),
(762, 26, 10, 2022, 1, 1, '17.121.113.132'),
(763, 26, 10, 2022, 1, 1, '17.121.115.89'),
(764, 27, 10, 2022, 1, 1, '205.185.122.184'),
(765, 27, 10, 2022, 1, 1, '211.95.50.5'),
(766, 27, 10, 2022, 1, 19, '216.244.66.230'),
(767, 27, 10, 2022, 1, 2, '209.141.36.112'),
(768, 27, 10, 2022, 1, 1, '209.141.36.231'),
(769, 27, 10, 2022, 1, 1, '17.121.115.234'),
(770, 27, 10, 2022, 1, 1, '17.121.115.211'),
(771, 27, 10, 2022, 1, 1, '17.121.113.183'),
(772, 27, 10, 2022, 1, 1, '17.121.115.220'),
(773, 27, 10, 2022, 1, 1, '17.121.112.130'),
(774, 27, 10, 2022, 1, 1, '17.121.113.141'),
(775, 27, 10, 2022, 1, 1, '17.121.115.252'),
(776, 27, 10, 2022, 1, 1, '17.121.112.118'),
(777, 27, 10, 2022, 1, 1, '17.121.114.115'),
(778, 27, 10, 2022, 1, 1, '17.121.113.47'),
(779, 27, 10, 2022, 1, 1, '17.121.114.122'),
(780, 27, 10, 2022, 1, 1, '17.121.113.43'),
(781, 27, 10, 2022, 1, 1, '17.121.114.220'),
(782, 27, 10, 2022, 1, 1, '209.141.34.187'),
(783, 27, 10, 2022, 1, 1, '17.121.114.133'),
(784, 28, 10, 2022, 1, 1, '209.141.34.187'),
(785, 28, 10, 2022, 1, 1, '205.210.31.130'),
(786, 28, 10, 2022, 1, 23, '216.244.66.230'),
(787, 28, 10, 2022, 1, 1, '209.141.35.128'),
(788, 28, 10, 2022, 1, 2, '205.185.121.69'),
(789, 28, 10, 2022, 1, 1, '17.121.113.204'),
(790, 28, 10, 2022, 1, 2, '162.142.125.220'),
(791, 28, 10, 2022, 1, 1, '17.121.112.248'),
(792, 28, 10, 2022, 1, 2, '66.249.64.214'),
(793, 28, 10, 2022, 1, 1, '66.249.64.216'),
(794, 28, 10, 2022, 1, 1, '17.121.112.25'),
(795, 28, 10, 2022, 1, 1, '205.210.31.46'),
(796, 28, 10, 2022, 1, 1, '209.141.36.112'),
(797, 28, 10, 2022, 1, 1, '17.121.112.67'),
(798, 29, 10, 2022, 1, 1, '54.36.148.37'),
(799, 29, 10, 2022, 1, 1, '54.36.148.167'),
(800, 29, 10, 2022, 1, 1, '54.36.149.29'),
(801, 29, 10, 2022, 1, 1, '54.36.148.124'),
(802, 29, 10, 2022, 1, 1, '205.210.31.145'),
(803, 29, 10, 2022, 1, 1, '54.36.149.22'),
(804, 29, 10, 2022, 1, 1, '54.36.148.230'),
(805, 29, 10, 2022, 1, 1, '54.36.148.220'),
(806, 29, 10, 2022, 1, 1, '54.36.148.93'),
(807, 29, 10, 2022, 1, 1, '54.36.149.75'),
(808, 29, 10, 2022, 1, 1, '54.36.149.86'),
(809, 29, 10, 2022, 1, 1, '54.36.148.227'),
(810, 29, 10, 2022, 1, 1, '54.36.148.160'),
(811, 29, 10, 2022, 1, 1, '176.89.28.20'),
(812, 29, 10, 2022, 1, 1, '209.141.49.169'),
(813, 29, 10, 2022, 1, 1, '205.185.122.184'),
(814, 29, 10, 2022, 1, 1, '198.235.24.58'),
(815, 29, 10, 2022, 1, 1, '17.121.115.153'),
(816, 29, 10, 2022, 1, 1, '209.141.35.128'),
(817, 29, 10, 2022, 1, 1, '17.121.113.204'),
(818, 29, 10, 2022, 1, 1, '17.121.115.209'),
(819, 29, 10, 2022, 1, 1, '205.185.121.69'),
(820, 30, 10, 2022, 1, 2, '209.141.36.231'),
(821, 30, 10, 2022, 1, 2, '205.185.122.184'),
(822, 30, 10, 2022, 1, 1, '54.36.149.83'),
(823, 30, 10, 2022, 1, 3, '209.141.35.128'),
(824, 30, 10, 2022, 1, 1, '54.36.149.63'),
(825, 30, 10, 2022, 1, 1, '17.121.113.123'),
(826, 30, 10, 2022, 1, 1, '54.36.148.126'),
(827, 30, 10, 2022, 1, 19, '216.244.66.230'),
(828, 30, 10, 2022, 1, 1, '17.121.115.20'),
(829, 30, 10, 2022, 1, 1, '17.121.115.102'),
(830, 30, 10, 2022, 1, 1, '54.36.148.124'),
(831, 30, 10, 2022, 1, 1, '198.235.24.167'),
(832, 30, 10, 2022, 1, 2, '209.141.36.112'),
(833, 30, 10, 2022, 1, 1, '209.141.49.169'),
(834, 30, 10, 2022, 1, 1, '17.121.112.84'),
(835, 30, 10, 2022, 1, 1, '54.36.148.193'),
(836, 30, 10, 2022, 1, 1, '209.141.51.222'),
(837, 31, 10, 2022, 1, 2, '205.185.121.69'),
(838, 31, 10, 2022, 1, 1, '205.210.31.42'),
(839, 31, 10, 2022, 1, 2, '209.141.55.120'),
(840, 31, 10, 2022, 1, 20, '216.244.66.230'),
(841, 31, 10, 2022, 1, 3, '209.141.49.169'),
(842, 31, 10, 2022, 1, 1, '209.141.35.128'),
(843, 31, 10, 2022, 1, 1, '17.121.115.47'),
(844, 31, 10, 2022, 1, 2, '209.141.36.231'),
(845, 31, 10, 2022, 1, 1, '17.121.112.233'),
(846, 31, 10, 2022, 1, 1, '54.36.149.9'),
(847, 31, 10, 2022, 1, 1, '17.121.113.109'),
(848, 1, 11, 2022, 1, 32, '216.244.66.230'),
(849, 1, 11, 2022, 1, 3, '209.141.36.231'),
(850, 1, 11, 2022, 1, 1, '205.185.116.89'),
(851, 1, 11, 2022, 1, 1, '209.141.35.128'),
(852, 1, 11, 2022, 1, 1, '209.141.49.169'),
(853, 1, 11, 2022, 1, 2, '209.141.51.222'),
(854, 1, 11, 2022, 1, 1, '209.141.34.187'),
(855, 1, 11, 2022, 1, 1, '198.235.24.57'),
(856, 1, 11, 2022, 1, 1, '54.36.148.78'),
(857, 1, 11, 2022, 1, 1, '54.36.148.80'),
(858, 1, 11, 2022, 1, 1, '17.121.115.2'),
(859, 1, 11, 2022, 1, 1, '54.36.148.153'),
(860, 1, 11, 2022, 1, 1, '54.36.148.32'),
(861, 1, 11, 2022, 1, 1, '54.36.148.12'),
(862, 1, 11, 2022, 1, 1, '54.36.148.195'),
(863, 1, 11, 2022, 1, 1, '17.121.113.229'),
(864, 2, 11, 2022, 1, 30, '216.244.66.230'),
(865, 2, 11, 2022, 1, 1, '51.222.253.20'),
(866, 2, 11, 2022, 1, 1, '54.36.149.97'),
(867, 2, 11, 2022, 1, 1, '54.36.148.115'),
(868, 2, 11, 2022, 1, 1, '54.36.148.52'),
(869, 2, 11, 2022, 1, 1, '54.36.149.75'),
(870, 2, 11, 2022, 1, 1, '54.36.149.8'),
(871, 2, 11, 2022, 1, 1, '54.36.149.16'),
(872, 2, 11, 2022, 1, 1, '54.36.148.94'),
(873, 2, 11, 2022, 1, 1, '54.36.148.33'),
(874, 2, 11, 2022, 1, 1, '54.36.148.207'),
(875, 2, 11, 2022, 1, 1, '54.36.148.196'),
(876, 2, 11, 2022, 1, 1, '54.36.149.107'),
(877, 2, 11, 2022, 1, 1, '54.36.148.76'),
(878, 2, 11, 2022, 1, 1, '54.36.149.69'),
(879, 2, 11, 2022, 1, 1, '54.36.148.114'),
(880, 2, 11, 2022, 1, 1, '54.36.148.45'),
(881, 2, 11, 2022, 1, 1, '54.36.148.152'),
(882, 2, 11, 2022, 1, 1, '54.36.149.29'),
(883, 2, 11, 2022, 1, 1, '209.141.36.112'),
(884, 2, 11, 2022, 1, 1, '205.185.122.184'),
(885, 2, 11, 2022, 1, 1, '54.36.148.147'),
(886, 2, 11, 2022, 1, 1, '209.141.55.120'),
(887, 2, 11, 2022, 1, 1, '209.141.49.169'),
(888, 2, 11, 2022, 1, 2, '78.47.26.6'),
(889, 2, 11, 2022, 1, 1, '54.36.149.56'),
(890, 2, 11, 2022, 1, 1, '54.36.149.52'),
(891, 2, 11, 2022, 1, 1, '209.141.35.128'),
(892, 2, 11, 2022, 1, 1, '54.36.149.103'),
(893, 3, 11, 2022, 1, 1, '54.36.148.229'),
(894, 3, 11, 2022, 1, 1, '34.245.126.128'),
(895, 3, 11, 2022, 1, 1, '209.141.36.231'),
(896, 3, 11, 2022, 1, 1, '209.141.34.187'),
(897, 3, 11, 2022, 1, 1, '54.36.148.67'),
(898, 3, 11, 2022, 1, 1, '54.36.148.190'),
(899, 3, 11, 2022, 1, 1, '54.36.148.143'),
(900, 3, 11, 2022, 1, 1, '54.36.148.115'),
(901, 3, 11, 2022, 1, 1, '54.36.148.62'),
(902, 3, 11, 2022, 1, 1, '54.36.148.201'),
(903, 3, 11, 2022, 1, 6, '216.244.66.230'),
(904, 3, 11, 2022, 1, 1, '54.36.149.26'),
(905, 3, 11, 2022, 1, 1, '54.36.148.126'),
(906, 4, 11, 2022, 1, 1, '205.210.31.154'),
(907, 4, 11, 2022, 1, 17, '216.244.66.230'),
(908, 4, 11, 2022, 1, 1, '54.36.148.167'),
(909, 4, 11, 2022, 1, 1, '209.141.33.65'),
(910, 4, 11, 2022, 1, 1, '209.141.34.187'),
(911, 5, 11, 2022, 1, 1, '198.235.24.171'),
(912, 5, 11, 2022, 1, 1, '205.210.31.35'),
(913, 5, 11, 2022, 1, 2, '205.185.116.25'),
(914, 5, 11, 2022, 1, 17, '216.244.66.230'),
(915, 5, 11, 2022, 1, 1, '209.141.35.128'),
(916, 6, 11, 2022, 1, 2, '209.141.49.169'),
(917, 6, 11, 2022, 1, 1, '209.141.35.128'),
(918, 6, 11, 2022, 1, 2, '209.141.36.112'),
(919, 6, 11, 2022, 1, 1, '205.185.122.184'),
(920, 6, 11, 2022, 1, 1, '17.121.114.50'),
(921, 6, 11, 2022, 1, 1, '17.121.113.37'),
(922, 6, 11, 2022, 1, 1, '17.121.112.113'),
(923, 6, 11, 2022, 1, 1, '205.210.31.41'),
(924, 7, 11, 2022, 1, 1, '209.141.51.222'),
(925, 7, 11, 2022, 1, 1, '17.121.114.70'),
(926, 7, 11, 2022, 1, 1, '17.121.113.191'),
(927, 7, 11, 2022, 1, 2, '162.142.125.7'),
(928, 7, 11, 2022, 1, 1, '209.141.35.128'),
(929, 7, 11, 2022, 1, 1, '54.36.148.128'),
(930, 8, 11, 2022, 1, 1, '64.225.59.190'),
(931, 8, 11, 2022, 1, 1, '165.22.46.159'),
(932, 9, 11, 2022, 1, 1, '216.244.66.230'),
(933, 9, 11, 2022, 1, 1, '54.36.149.28'),
(934, 9, 11, 2022, 1, 1, '54.36.149.51'),
(935, 9, 11, 2022, 1, 1, '54.36.149.73'),
(936, 9, 11, 2022, 1, 1, '54.36.148.219'),
(937, 9, 11, 2022, 1, 2, '54.36.148.158'),
(938, 9, 11, 2022, 1, 2, '54.36.148.41'),
(939, 9, 11, 2022, 1, 1, '54.36.148.226'),
(940, 9, 11, 2022, 1, 1, '54.36.148.247'),
(941, 9, 11, 2022, 1, 1, '54.36.148.244'),
(942, 9, 11, 2022, 1, 1, '54.36.148.123'),
(943, 9, 11, 2022, 1, 1, '54.36.149.100'),
(944, 9, 11, 2022, 1, 2, '54.36.149.29'),
(945, 9, 11, 2022, 1, 1, '54.36.148.167'),
(946, 9, 11, 2022, 1, 1, '54.36.148.142'),
(947, 9, 11, 2022, 1, 1, '54.36.148.136'),
(948, 9, 11, 2022, 1, 1, '54.36.148.151'),
(949, 9, 11, 2022, 1, 1, '54.36.148.44'),
(950, 9, 11, 2022, 1, 1, '54.36.148.64'),
(951, 9, 11, 2022, 1, 1, '54.36.149.79'),
(952, 9, 11, 2022, 1, 2, '54.36.148.55'),
(953, 9, 11, 2022, 1, 1, '54.36.148.97'),
(954, 9, 11, 2022, 1, 1, '54.36.149.5'),
(955, 9, 11, 2022, 1, 1, '54.36.148.29'),
(956, 9, 11, 2022, 1, 1, '54.36.148.213'),
(957, 9, 11, 2022, 1, 1, '54.36.148.215'),
(958, 9, 11, 2022, 1, 1, '54.36.148.93'),
(959, 9, 11, 2022, 1, 1, '54.36.149.27'),
(960, 9, 11, 2022, 1, 1, '54.36.149.9'),
(961, 9, 11, 2022, 1, 1, '54.36.148.111'),
(962, 9, 11, 2022, 1, 1, '54.36.148.95'),
(963, 9, 11, 2022, 1, 1, '54.36.149.97'),
(964, 10, 11, 2022, 1, 15, '78.178.62.17'),
(965, 11, 11, 2022, 1, 1, '198.235.24.38'),
(966, 12, 11, 2022, 1, 2, '66.249.64.214'),
(967, 12, 11, 2022, 1, 1, '66.249.64.216'),
(968, 12, 11, 2022, 1, 1, '205.210.31.20'),
(969, 12, 11, 2022, 1, 1, '198.235.24.130'),
(970, 12, 11, 2022, 1, 1, '198.235.24.53'),
(971, 12, 11, 2022, 1, 1, '17.121.114.193'),
(972, 12, 11, 2022, 1, 1, '209.141.34.187'),
(973, 12, 11, 2022, 1, 2, '209.141.55.120'),
(974, 12, 11, 2022, 1, 1, '205.185.116.25'),
(975, 12, 11, 2022, 1, 1, '205.210.31.55'),
(976, 13, 11, 2022, 1, 26, '46.1.12.251'),
(977, 13, 11, 2022, 1, 1, '205.210.31.167'),
(978, 13, 11, 2022, 1, 1, '17.121.112.159'),
(979, 15, 11, 2022, 1, 1, '205.210.31.176'),
(980, 15, 11, 2022, 1, 1, '51.81.167.146'),
(981, 15, 11, 2022, 1, 1, '195.211.77.140'),
(982, 15, 11, 2022, 1, 6, '128.199.221.69'),
(983, 15, 11, 2022, 1, 3, '139.162.51.51'),
(984, 15, 11, 2022, 1, 3, '164.92.224.29'),
(985, 15, 11, 2022, 1, 1, '179.43.169.181'),
(986, 15, 11, 2022, 1, 2, '205.169.39.63'),
(987, 15, 11, 2022, 1, 1, '39.110.218.101'),
(988, 15, 11, 2022, 1, 1, '195.74.76.198'),
(989, 15, 11, 2022, 1, 2, '147.147.220.88'),
(990, 15, 11, 2022, 1, 2, '92.16.216.218'),
(991, 15, 11, 2022, 1, 2, '84.252.95.134'),
(992, 15, 11, 2022, 1, 2, '92.38.180.71'),
(993, 15, 11, 2022, 1, 2, '94.46.220.95'),
(994, 15, 11, 2022, 1, 2, '216.131.88.4'),
(995, 15, 11, 2022, 1, 2, '89.252.132.22'),
(996, 15, 11, 2022, 1, 2, '185.232.22.209'),
(997, 15, 11, 2022, 1, 2, '137.184.244.5'),
(998, 15, 11, 2022, 1, 2, '102.165.41.19'),
(999, 15, 11, 2022, 1, 2, '207.148.93.136'),
(1000, 15, 11, 2022, 1, 2, '93.119.227.91'),
(1001, 15, 11, 2022, 1, 1, '133.242.140.127'),
(1002, 15, 11, 2022, 1, 1, '133.242.174.119'),
(1003, 15, 11, 2022, 1, 1, '205.210.31.12'),
(1004, 15, 11, 2022, 1, 1, '54.164.45.60'),
(1005, 15, 11, 2022, 1, 1, '46.1.12.251'),
(1006, 15, 11, 2022, 1, 1, '198.235.24.129'),
(1007, 15, 11, 2022, 1, 1, '198.235.24.145'),
(1008, 16, 11, 2022, 1, 1, '51.255.62.4'),
(1009, 16, 11, 2022, 1, 1, '51.255.62.5'),
(1010, 16, 11, 2022, 1, 1, '51.255.62.0'),
(1011, 16, 11, 2022, 1, 1, '51.255.62.9'),
(1012, 16, 11, 2022, 1, 1, '51.254.49.111'),
(1013, 16, 11, 2022, 1, 1, '51.254.49.97'),
(1014, 18, 11, 2022, 1, 1, '198.235.24.136'),
(1015, 19, 11, 2022, 1, 1, '198.235.24.169'),
(1016, 19, 11, 2022, 1, 1, '198.235.24.50'),
(1017, 19, 11, 2022, 1, 1, '205.210.31.59'),
(1018, 19, 11, 2022, 1, 1, '51.15.247.214'),
(1019, 19, 11, 2022, 1, 1, '198.235.24.40'),
(1020, 19, 11, 2022, 1, 1, '69.4.87.74'),
(1021, 19, 11, 2022, 1, 1, '69.4.87.74'),
(1022, 19, 11, 2022, 1, 2, '93.119.227.19'),
(1023, 20, 11, 2022, 1, 1, '17.121.113.170'),
(1024, 22, 11, 2022, 1, 3, '205.169.39.63'),
(1025, 22, 11, 2022, 1, 2, '167.94.138.60'),
(1026, 23, 11, 2022, 1, 1, '52.47.207.136'),
(1027, 23, 11, 2022, 1, 1, '205.210.31.186'),
(1028, 23, 11, 2022, 1, 1, '198.235.24.46'),
(1029, 24, 11, 2022, 1, 1, '106.75.34.244'),
(1030, 24, 11, 2022, 1, 1, '54.36.148.15'),
(1031, 24, 11, 2022, 1, 1, '106.75.184.12'),
(1032, 24, 11, 2022, 1, 1, '106.75.215.201'),
(1033, 24, 11, 2022, 1, 1, '120.52.152.19'),
(1034, 24, 11, 2022, 1, 1, '54.36.148.43'),
(1035, 24, 11, 2022, 1, 1, '54.36.148.202'),
(1036, 24, 11, 2022, 1, 1, '54.36.148.166'),
(1037, 24, 11, 2022, 1, 1, '54.36.148.222'),
(1038, 24, 11, 2022, 1, 1, '54.36.148.245'),
(1039, 24, 11, 2022, 1, 1, '54.36.149.53'),
(1040, 24, 11, 2022, 1, 1, '54.36.149.55'),
(1041, 24, 11, 2022, 1, 1, '54.36.148.145'),
(1042, 24, 11, 2022, 1, 1, '54.36.148.108'),
(1043, 24, 11, 2022, 1, 1, '54.36.148.209'),
(1044, 24, 11, 2022, 1, 1, '54.36.148.149'),
(1045, 24, 11, 2022, 1, 1, '54.36.149.42'),
(1046, 24, 11, 2022, 1, 1, '54.36.148.135'),
(1047, 24, 11, 2022, 1, 1, '54.36.148.131'),
(1048, 24, 11, 2022, 1, 1, '54.36.148.208'),
(1049, 24, 11, 2022, 1, 1, '54.36.148.54'),
(1050, 24, 11, 2022, 1, 1, '54.36.148.242'),
(1051, 24, 11, 2022, 1, 1, '54.36.148.172'),
(1052, 24, 11, 2022, 1, 1, '54.36.149.59'),
(1053, 24, 11, 2022, 1, 1, '54.36.148.127'),
(1054, 24, 11, 2022, 1, 1, '54.36.148.80'),
(1055, 24, 11, 2022, 1, 1, '54.36.148.180'),
(1056, 24, 11, 2022, 1, 1, '54.36.148.228'),
(1057, 24, 11, 2022, 1, 1, '54.36.148.63'),
(1058, 25, 11, 2022, 1, 1, '54.36.148.249'),
(1059, 25, 11, 2022, 1, 1, '54.36.149.8'),
(1060, 25, 11, 2022, 1, 1, '54.36.148.124'),
(1061, 25, 11, 2022, 1, 2, '54.36.148.20'),
(1062, 25, 11, 2022, 1, 2, '54.36.148.15'),
(1063, 25, 11, 2022, 1, 1, '54.36.148.174'),
(1064, 25, 11, 2022, 1, 1, '54.36.149.90'),
(1065, 25, 11, 2022, 1, 2, '54.36.148.90'),
(1066, 25, 11, 2022, 1, 1, '54.36.148.110'),
(1067, 25, 11, 2022, 1, 1, '54.36.148.141'),
(1068, 25, 11, 2022, 1, 1, '54.36.148.3'),
(1069, 25, 11, 2022, 1, 1, '54.36.148.78'),
(1070, 25, 11, 2022, 1, 1, '54.36.148.67'),
(1071, 25, 11, 2022, 1, 1, '54.36.148.0'),
(1072, 25, 11, 2022, 1, 2, '54.36.149.56'),
(1073, 25, 11, 2022, 1, 1, '54.36.148.139'),
(1074, 25, 11, 2022, 1, 1, '54.36.149.24'),
(1075, 25, 11, 2022, 1, 1, '54.36.149.53'),
(1076, 25, 11, 2022, 1, 1, '54.36.149.51'),
(1077, 25, 11, 2022, 1, 1, '54.36.149.91'),
(1078, 25, 11, 2022, 1, 1, '54.36.148.41'),
(1079, 25, 11, 2022, 1, 2, '54.36.148.63'),
(1080, 25, 11, 2022, 1, 1, '54.36.148.53'),
(1081, 25, 11, 2022, 1, 1, '54.36.148.148'),
(1082, 25, 11, 2022, 1, 2, '66.249.65.186'),
(1083, 25, 11, 2022, 1, 1, '66.249.65.182'),
(1084, 25, 11, 2022, 1, 1, '66.249.65.184'),
(1085, 25, 11, 2022, 1, 1, '54.36.149.13'),
(1086, 25, 11, 2022, 1, 1, '54.36.148.197'),
(1087, 25, 11, 2022, 1, 1, '54.36.148.140'),
(1088, 25, 11, 2022, 1, 1, '54.36.148.95'),
(1089, 25, 11, 2022, 1, 1, '54.36.148.10'),
(1090, 25, 11, 2022, 1, 1, '54.36.148.195'),
(1091, 25, 11, 2022, 1, 1, '54.36.148.134'),
(1092, 25, 11, 2022, 1, 1, '54.36.149.89'),
(1093, 25, 11, 2022, 1, 1, '54.36.148.77'),
(1094, 25, 11, 2022, 1, 1, '54.36.148.42'),
(1095, 25, 11, 2022, 1, 1, '54.36.148.192'),
(1096, 25, 11, 2022, 1, 1, '54.36.148.167'),
(1097, 25, 11, 2022, 1, 1, '54.36.148.183'),
(1098, 25, 11, 2022, 1, 2, '54.36.148.69'),
(1099, 25, 11, 2022, 1, 2, '54.36.149.100'),
(1100, 25, 11, 2022, 1, 1, '54.36.148.238'),
(1101, 25, 11, 2022, 1, 1, '54.36.149.95'),
(1102, 25, 11, 2022, 1, 1, '54.36.148.150'),
(1103, 25, 11, 2022, 1, 2, '54.36.149.97'),
(1104, 25, 11, 2022, 1, 1, '54.36.148.186'),
(1105, 25, 11, 2022, 1, 1, '54.36.148.224'),
(1106, 25, 11, 2022, 1, 1, '54.36.148.35'),
(1107, 25, 11, 2022, 1, 1, '54.36.148.217'),
(1108, 25, 11, 2022, 1, 1, '54.36.148.164'),
(1109, 25, 11, 2022, 1, 1, '54.36.149.76'),
(1110, 25, 11, 2022, 1, 1, '54.36.148.175'),
(1111, 25, 11, 2022, 1, 1, '54.36.148.49'),
(1112, 25, 11, 2022, 1, 1, '54.36.148.48'),
(1113, 25, 11, 2022, 1, 1, '54.36.148.55'),
(1114, 25, 11, 2022, 1, 1, '54.36.148.66'),
(1115, 25, 11, 2022, 1, 1, '54.36.148.232'),
(1116, 25, 11, 2022, 1, 1, '54.36.149.10'),
(1117, 25, 11, 2022, 1, 1, '54.36.148.137'),
(1118, 25, 11, 2022, 1, 1, '54.36.149.31'),
(1119, 26, 11, 2022, 1, 1, '205.210.31.130'),
(1120, 26, 11, 2022, 1, 1, '66.249.65.186'),
(1121, 26, 11, 2022, 1, 1, '66.249.75.34'),
(1122, 26, 11, 2022, 1, 1, '66.249.65.182'),
(1123, 27, 11, 2022, 1, 54, '154.6.13.14'),
(1124, 27, 11, 2022, 1, 3, '20.251.116.94'),
(1125, 28, 11, 2022, 1, 1, '17.121.114.197'),
(1126, 30, 11, 2022, 1, 1, '198.235.24.162'),
(1127, 30, 11, 2022, 1, 1, '205.210.31.159'),
(1128, 30, 11, 2022, 1, 1, '205.210.31.167'),
(1129, 30, 11, 2022, 1, 2, '167.248.133.45'),
(1130, 2, 12, 2022, 1, 1, '23.225.199.250'),
(1131, 3, 12, 2022, 1, 1, '205.210.31.42'),
(1132, 3, 12, 2022, 1, 1, '205.210.31.34'),
(1133, 3, 12, 2022, 1, 1, '198.235.24.149'),
(1134, 3, 12, 2022, 1, 1, '198.235.24.38'),
(1135, 3, 12, 2022, 1, 1, '54.36.149.44'),
(1136, 4, 12, 2022, 1, 1, '198.235.24.37'),
(1137, 5, 12, 2022, 1, 1, '198.235.24.155'),
(1138, 5, 12, 2022, 1, 1, '205.210.31.57'),
(1139, 5, 12, 2022, 1, 2, '167.94.138.119'),
(1140, 6, 12, 2022, 1, 2, '205.169.39.63'),
(1141, 6, 12, 2022, 1, 1, '205.169.39.23'),
(1142, 6, 12, 2022, 1, 1, '205.169.39.51'),
(1143, 6, 12, 2022, 1, 1, '65.154.226.171'),
(1144, 6, 12, 2022, 1, 1, '205.210.31.43'),
(1145, 6, 12, 2022, 1, 2, '95.5.81.23'),
(1146, 7, 12, 2022, 1, 1, '205.210.31.163'),
(1147, 7, 12, 2022, 1, 1, '198.235.24.11'),
(1148, 7, 12, 2022, 1, 1, '17.121.114.148'),
(1149, 9, 12, 2022, 1, 1, '205.210.31.12'),
(1150, 9, 12, 2022, 1, 1, '199.244.88.222'),
(1151, 9, 12, 2022, 1, 1, '198.235.24.22'),
(1152, 10, 12, 2022, 1, 1, '17.121.114.131'),
(1153, 10, 12, 2022, 1, 1, '198.235.24.136'),
(1154, 10, 12, 2022, 1, 1, '198.235.24.173'),
(1155, 10, 12, 2022, 1, 1, '66.249.64.218'),
(1156, 10, 12, 2022, 1, 1, '198.235.24.60'),
(1157, 11, 12, 2022, 1, 1, '205.210.31.12'),
(1158, 11, 12, 2022, 1, 1, '66.249.64.214'),
(1159, 11, 12, 2022, 1, 1, '66.249.64.216'),
(1160, 11, 12, 2022, 1, 1, '54.36.148.195'),
(1161, 11, 12, 2022, 1, 1, '54.36.148.233'),
(1162, 11, 12, 2022, 1, 2, '54.36.148.116'),
(1163, 11, 12, 2022, 1, 1, '54.36.149.90'),
(1164, 11, 12, 2022, 1, 1, '54.36.148.156'),
(1165, 11, 12, 2022, 1, 1, '54.36.148.164'),
(1166, 11, 12, 2022, 1, 1, '54.36.148.220'),
(1167, 11, 12, 2022, 1, 1, '54.36.148.252'),
(1168, 11, 12, 2022, 1, 1, '54.36.148.208'),
(1169, 11, 12, 2022, 1, 1, '54.36.149.95'),
(1170, 11, 12, 2022, 1, 1, '205.210.31.52'),
(1171, 11, 12, 2022, 1, 1, '54.36.149.94'),
(1172, 11, 12, 2022, 1, 1, '54.36.149.107'),
(1173, 11, 12, 2022, 1, 1, '54.36.148.254'),
(1174, 11, 12, 2022, 1, 1, '54.36.149.41'),
(1175, 12, 12, 2022, 1, 1, '54.36.148.37'),
(1176, 12, 12, 2022, 1, 1, '54.36.148.253'),
(1177, 12, 12, 2022, 1, 1, '54.36.148.35'),
(1178, 12, 12, 2022, 1, 1, '54.36.148.224'),
(1179, 12, 12, 2022, 1, 1, '54.36.148.71'),
(1180, 12, 12, 2022, 1, 1, '54.36.148.246'),
(1181, 12, 12, 2022, 1, 1, '54.36.148.230'),
(1182, 12, 12, 2022, 1, 1, '54.36.148.248'),
(1183, 12, 12, 2022, 1, 1, '54.36.149.64'),
(1184, 12, 12, 2022, 1, 1, '54.36.148.7'),
(1185, 12, 12, 2022, 1, 1, '54.36.148.8'),
(1186, 12, 12, 2022, 1, 1, '54.36.148.31'),
(1187, 12, 12, 2022, 1, 1, '54.36.148.216'),
(1188, 12, 12, 2022, 1, 1, '54.36.148.217'),
(1189, 12, 12, 2022, 1, 1, '54.36.148.91'),
(1190, 12, 12, 2022, 1, 1, '54.36.148.202'),
(1191, 12, 12, 2022, 1, 1, '54.36.149.83'),
(1192, 12, 12, 2022, 1, 1, '54.36.148.124'),
(1193, 12, 12, 2022, 1, 1, '54.36.148.60'),
(1194, 12, 12, 2022, 1, 1, '54.36.148.209'),
(1195, 12, 12, 2022, 1, 1, '54.36.148.64'),
(1196, 12, 12, 2022, 1, 3, '57.128.45.164'),
(1197, 13, 12, 2022, 1, 1, '198.235.24.53'),
(1198, 13, 12, 2022, 1, 1, '54.36.148.35'),
(1199, 13, 12, 2022, 1, 1, '54.36.148.80'),
(1200, 13, 12, 2022, 1, 1, '54.36.148.70'),
(1201, 13, 12, 2022, 1, 1, '54.36.149.47'),
(1202, 13, 12, 2022, 1, 1, '54.36.149.33'),
(1203, 13, 12, 2022, 1, 1, '54.36.149.98'),
(1204, 13, 12, 2022, 1, 1, '54.36.148.180');
INSERT INTO `hit` (`id`, `gun`, `ay`, `yil`, `simdi`, `sayac`, `ip`) VALUES
(1205, 13, 12, 2022, 1, 1, '54.36.149.105'),
(1206, 13, 12, 2022, 1, 1, '54.36.149.92'),
(1207, 13, 12, 2022, 1, 1, '54.36.148.55'),
(1208, 13, 12, 2022, 1, 1, '54.36.148.105'),
(1209, 13, 12, 2022, 1, 1, '54.36.148.143'),
(1210, 13, 12, 2022, 1, 1, '54.36.148.117'),
(1211, 13, 12, 2022, 1, 1, '54.36.149.15'),
(1212, 13, 12, 2022, 1, 1, '205.210.31.130'),
(1213, 14, 12, 2022, 1, 1, '17.121.115.7'),
(1214, 14, 12, 2022, 1, 1, '54.36.148.73'),
(1215, 14, 12, 2022, 1, 1, '54.36.148.237'),
(1216, 14, 12, 2022, 1, 1, '205.210.31.43'),
(1217, 14, 12, 2022, 1, 1, '17.121.115.219'),
(1218, 14, 12, 2022, 1, 2, '17.121.115.188'),
(1219, 14, 12, 2022, 1, 1, '87.236.176.228'),
(1220, 15, 12, 2022, 1, 1, '54.36.148.114'),
(1221, 15, 12, 2022, 1, 1, '54.36.148.197'),
(1222, 15, 12, 2022, 1, 1, '134.209.166.69'),
(1223, 15, 12, 2022, 1, 1, '54.36.148.24'),
(1224, 15, 12, 2022, 1, 1, '54.36.148.88'),
(1225, 15, 12, 2022, 1, 1, '87.236.176.247'),
(1226, 15, 12, 2022, 1, 1, '54.36.149.98'),
(1227, 15, 12, 2022, 1, 1, '54.36.149.4'),
(1228, 15, 12, 2022, 1, 1, '54.36.148.245'),
(1229, 15, 12, 2022, 1, 1, '54.36.148.175'),
(1230, 15, 12, 2022, 1, 1, '54.36.149.14'),
(1231, 15, 12, 2022, 1, 1, '54.36.148.7'),
(1232, 16, 12, 2022, 1, 1, '198.235.24.164'),
(1233, 16, 12, 2022, 1, 1, '54.36.148.99'),
(1234, 16, 12, 2022, 1, 1, '205.210.31.59'),
(1235, 16, 12, 2022, 1, 1, '205.210.31.41'),
(1236, 16, 12, 2022, 1, 1, '54.36.148.20'),
(1237, 16, 12, 2022, 1, 2, '17.121.112.197'),
(1238, 16, 12, 2022, 1, 1, '54.36.148.3'),
(1239, 16, 12, 2022, 1, 1, '54.36.148.25'),
(1240, 16, 12, 2022, 1, 1, '54.36.149.104'),
(1241, 16, 12, 2022, 1, 1, '54.36.149.94'),
(1242, 16, 12, 2022, 1, 1, '54.36.148.18'),
(1243, 16, 12, 2022, 1, 1, '54.36.148.119'),
(1244, 16, 12, 2022, 1, 1, '54.36.148.69'),
(1245, 16, 12, 2022, 1, 1, '54.36.149.63'),
(1246, 16, 12, 2022, 1, 1, '54.36.148.40'),
(1247, 16, 12, 2022, 1, 1, '54.36.149.73'),
(1248, 16, 12, 2022, 1, 1, '54.36.148.97'),
(1249, 17, 12, 2022, 1, 1, '54.36.148.13'),
(1250, 17, 12, 2022, 1, 1, '54.36.148.88'),
(1251, 17, 12, 2022, 1, 1, '54.36.149.93'),
(1252, 17, 12, 2022, 1, 1, '87.236.176.134'),
(1253, 17, 12, 2022, 1, 1, '66.249.64.194'),
(1254, 17, 12, 2022, 1, 1, '205.210.31.135'),
(1255, 17, 12, 2022, 1, 1, '205.210.31.54'),
(1256, 17, 12, 2022, 1, 1, '66.249.64.222'),
(1257, 17, 12, 2022, 1, 1, '54.36.148.46'),
(1258, 17, 12, 2022, 1, 1, '54.36.149.21'),
(1259, 17, 12, 2022, 1, 1, '54.36.148.238'),
(1260, 17, 12, 2022, 1, 1, '54.36.149.99'),
(1261, 17, 12, 2022, 1, 1, '54.36.148.108'),
(1262, 17, 12, 2022, 1, 2, '17.241.227.119'),
(1263, 17, 12, 2022, 1, 1, '205.210.31.57'),
(1264, 17, 12, 2022, 1, 1, '54.36.148.42'),
(1265, 17, 12, 2022, 1, 1, '54.36.149.85'),
(1266, 17, 12, 2022, 1, 1, '54.36.148.76'),
(1267, 17, 12, 2022, 1, 1, '54.36.149.3'),
(1268, 17, 12, 2022, 1, 1, '54.36.148.161'),
(1269, 17, 12, 2022, 1, 1, '54.36.148.4'),
(1270, 18, 12, 2022, 1, 1, '205.210.31.41'),
(1271, 18, 12, 2022, 1, 1, '17.241.227.221'),
(1272, 18, 12, 2022, 1, 1, '205.210.31.182'),
(1273, 18, 12, 2022, 1, 1, '54.36.148.67'),
(1274, 22, 12, 2022, 1, 1, '17.241.219.226'),
(1275, 22, 12, 2022, 1, 1, '17.241.75.223'),
(1276, 22, 12, 2022, 1, 1, '17.241.75.116'),
(1277, 23, 12, 2022, 1, 1, '135.181.192.56'),
(1278, 23, 12, 2022, 1, 2, '167.94.138.120'),
(1279, 23, 12, 2022, 1, 1, '17.241.75.51'),
(1280, 24, 12, 2022, 1, 1, '17.241.75.173'),
(1281, 24, 12, 2022, 1, 1, '35.206.153.39'),
(1282, 26, 12, 2022, 1, 1, '54.36.148.245'),
(1283, 26, 12, 2022, 1, 1, '87.236.176.205'),
(1284, 26, 12, 2022, 1, 1, '87.236.176.178'),
(1285, 27, 12, 2022, 1, 1, '17.241.219.157'),
(1286, 28, 12, 2022, 1, 1, '54.36.148.189'),
(1287, 28, 12, 2022, 1, 1, '54.36.148.42'),
(1288, 28, 12, 2022, 1, 1, '54.36.148.200'),
(1289, 28, 12, 2022, 1, 1, '54.36.148.163'),
(1290, 28, 12, 2022, 1, 1, '54.36.149.41'),
(1291, 28, 12, 2022, 1, 2, '54.36.149.73'),
(1292, 28, 12, 2022, 1, 1, '54.36.148.58'),
(1293, 28, 12, 2022, 1, 1, '54.36.148.99'),
(1294, 28, 12, 2022, 1, 1, '54.36.148.105'),
(1295, 28, 12, 2022, 1, 2, '54.36.149.107'),
(1296, 28, 12, 2022, 1, 1, '54.36.148.201'),
(1297, 28, 12, 2022, 1, 1, '54.36.148.101'),
(1298, 28, 12, 2022, 1, 1, '54.36.148.204'),
(1299, 28, 12, 2022, 1, 1, '54.36.149.89'),
(1300, 28, 12, 2022, 1, 2, '54.36.148.115'),
(1301, 28, 12, 2022, 1, 1, '54.36.148.168'),
(1302, 28, 12, 2022, 1, 1, '54.36.148.119'),
(1303, 28, 12, 2022, 1, 1, '54.36.148.92'),
(1304, 28, 12, 2022, 1, 1, '54.36.148.20'),
(1305, 28, 12, 2022, 1, 2, '54.36.148.157'),
(1306, 28, 12, 2022, 1, 1, '54.36.149.17'),
(1307, 28, 12, 2022, 1, 1, '54.36.148.107'),
(1308, 28, 12, 2022, 1, 1, '54.36.148.39'),
(1309, 28, 12, 2022, 1, 1, '54.36.148.175'),
(1310, 28, 12, 2022, 1, 1, '54.36.148.89'),
(1311, 28, 12, 2022, 1, 1, '54.36.148.45'),
(1312, 28, 12, 2022, 1, 1, '54.36.149.90'),
(1313, 28, 12, 2022, 1, 1, '54.36.148.155'),
(1314, 28, 12, 2022, 1, 1, '54.36.148.215'),
(1315, 28, 12, 2022, 1, 1, '54.36.148.47'),
(1316, 28, 12, 2022, 1, 1, '54.36.149.81'),
(1317, 30, 12, 2022, 1, 1, '17.241.227.167'),
(1318, 30, 12, 2022, 1, 1, '66.249.66.33'),
(1319, 30, 12, 2022, 1, 1, '66.249.66.62'),
(1320, 30, 12, 2022, 1, 1, '17.241.227.40'),
(1321, 31, 12, 2022, 1, 1, '87.236.176.87'),
(1322, 31, 12, 2022, 1, 1, '17.241.227.185'),
(1323, 31, 12, 2022, 1, 1, '17.241.75.229'),
(1324, 1, 1, 2023, 1, 1, '87.236.176.63'),
(1325, 1, 1, 2023, 1, 1, '54.36.148.18'),
(1326, 1, 1, 2023, 1, 1, '54.36.149.106'),
(1327, 1, 1, 2023, 1, 1, '54.36.148.103'),
(1328, 1, 1, 2023, 1, 1, '54.36.149.18'),
(1329, 1, 1, 2023, 1, 1, '54.36.148.65'),
(1330, 1, 1, 2023, 1, 1, '54.36.148.220'),
(1331, 1, 1, 2023, 1, 1, '54.36.149.33'),
(1332, 1, 1, 2023, 1, 1, '54.36.148.4'),
(1333, 1, 1, 2023, 1, 1, '54.36.148.147'),
(1334, 1, 1, 2023, 1, 1, '54.36.148.47'),
(1335, 1, 1, 2023, 1, 1, '54.36.149.75'),
(1336, 1, 1, 2023, 1, 1, '54.36.148.152'),
(1337, 1, 1, 2023, 1, 1, '54.36.149.24'),
(1338, 2, 1, 2023, 1, 2, '17.241.219.48'),
(1339, 2, 1, 2023, 1, 1, '54.36.149.1'),
(1340, 2, 1, 2023, 1, 1, '54.36.148.66'),
(1341, 2, 1, 2023, 1, 1, '54.36.148.218'),
(1342, 2, 1, 2023, 1, 1, '54.36.148.235'),
(1343, 3, 1, 2023, 1, 2, '17.241.75.106'),
(1344, 3, 1, 2023, 1, 1, '17.241.219.227'),
(1345, 3, 1, 2023, 1, 1, '31.223.76.186'),
(1346, 3, 1, 2023, 1, 1, '17.241.75.33'),
(1347, 4, 1, 2023, 1, 1, '66.249.66.136'),
(1348, 4, 1, 2023, 1, 1, '66.249.66.16'),
(1349, 4, 1, 2023, 1, 1, '66.249.66.88'),
(1350, 4, 1, 2023, 1, 1, '66.249.66.33'),
(1351, 4, 1, 2023, 1, 1, '17.241.227.132'),
(1352, 4, 1, 2023, 1, 1, '54.36.148.244'),
(1353, 4, 1, 2023, 1, 1, '54.36.149.60'),
(1354, 5, 1, 2023, 1, 2, '167.94.138.61'),
(1355, 5, 1, 2023, 1, 1, '17.241.75.20'),
(1356, 5, 1, 2023, 1, 1, '66.249.66.33'),
(1357, 5, 1, 2023, 1, 1, '54.36.148.176'),
(1358, 5, 1, 2023, 1, 1, '54.36.148.73'),
(1359, 5, 1, 2023, 1, 1, '54.36.148.44'),
(1360, 5, 1, 2023, 1, 1, '54.36.148.69'),
(1361, 5, 1, 2023, 1, 1, '54.36.149.96'),
(1362, 5, 1, 2023, 1, 1, '54.36.148.66'),
(1363, 5, 1, 2023, 1, 1, '54.36.148.107'),
(1364, 5, 1, 2023, 1, 1, '54.36.148.216'),
(1365, 5, 1, 2023, 1, 1, '66.249.66.62'),
(1366, 5, 1, 2023, 1, 2, '17.241.219.116'),
(1367, 5, 1, 2023, 1, 1, '17.241.75.252'),
(1368, 6, 1, 2023, 1, 1, '54.36.148.90'),
(1369, 6, 1, 2023, 1, 1, '54.36.148.107'),
(1370, 6, 1, 2023, 1, 1, '17.241.75.61'),
(1371, 6, 1, 2023, 1, 2, '17.241.219.67'),
(1372, 6, 1, 2023, 1, 2, '17.241.219.214'),
(1373, 6, 1, 2023, 1, 1, '54.36.149.40'),
(1374, 6, 1, 2023, 1, 2, '17.241.75.79'),
(1375, 7, 1, 2023, 1, 1, '54.36.148.242'),
(1376, 7, 1, 2023, 1, 1, '54.36.149.34'),
(1377, 7, 1, 2023, 1, 1, '54.36.149.92'),
(1378, 7, 1, 2023, 1, 1, '54.36.148.41'),
(1379, 7, 1, 2023, 1, 1, '54.36.149.99'),
(1380, 7, 1, 2023, 1, 1, '54.36.148.46'),
(1381, 7, 1, 2023, 1, 1, '54.36.149.61'),
(1382, 7, 1, 2023, 1, 1, '54.36.148.82'),
(1383, 7, 1, 2023, 1, 1, '54.36.149.82'),
(1384, 7, 1, 2023, 1, 1, '54.36.149.3'),
(1385, 7, 1, 2023, 1, 1, '54.36.149.37'),
(1386, 7, 1, 2023, 1, 1, '54.36.148.3'),
(1387, 7, 1, 2023, 1, 1, '54.36.148.133'),
(1388, 8, 1, 2023, 1, 1, '17.241.219.164'),
(1389, 8, 1, 2023, 1, 1, '54.36.148.32'),
(1390, 8, 1, 2023, 1, 1, '17.241.75.216'),
(1391, 8, 1, 2023, 1, 1, '17.241.219.238'),
(1392, 8, 1, 2023, 1, 1, '54.36.148.3'),
(1393, 8, 1, 2023, 1, 1, '66.249.66.36'),
(1394, 8, 1, 2023, 1, 1, '54.36.148.0'),
(1395, 8, 1, 2023, 1, 1, '54.36.149.41'),
(1396, 8, 1, 2023, 1, 1, '54.36.148.124'),
(1397, 8, 1, 2023, 1, 1, '17.241.219.222'),
(1398, 8, 1, 2023, 1, 1, '54.36.148.30'),
(1399, 8, 1, 2023, 1, 1, '54.36.149.104'),
(1400, 8, 1, 2023, 1, 1, '54.36.148.107'),
(1401, 8, 1, 2023, 1, 1, '54.36.148.121'),
(1402, 8, 1, 2023, 1, 1, '54.36.148.233'),
(1403, 8, 1, 2023, 1, 1, '54.36.149.14'),
(1404, 8, 1, 2023, 1, 1, '17.241.219.248'),
(1405, 9, 1, 2023, 1, 1, '142.93.178.16'),
(1406, 9, 1, 2023, 1, 1, '159.65.250.78'),
(1407, 9, 1, 2023, 1, 1, '17.241.227.104'),
(1408, 9, 1, 2023, 1, 1, '54.36.148.222'),
(1409, 11, 1, 2023, 1, 2, '167.94.138.60'),
(1410, 12, 1, 2023, 1, 1, '54.36.148.87'),
(1411, 12, 1, 2023, 1, 1, '54.36.149.27'),
(1412, 12, 1, 2023, 1, 1, '54.36.148.124'),
(1413, 12, 1, 2023, 1, 1, '54.36.148.75'),
(1414, 12, 1, 2023, 1, 1, '54.36.148.78'),
(1415, 12, 1, 2023, 1, 1, '54.36.148.111'),
(1416, 12, 1, 2023, 1, 1, '3.249.86.115'),
(1417, 12, 1, 2023, 1, 1, '54.36.148.174'),
(1418, 12, 1, 2023, 1, 1, '54.36.149.51'),
(1419, 12, 1, 2023, 1, 2, '54.36.149.41'),
(1420, 12, 1, 2023, 1, 1, '54.36.148.234'),
(1421, 12, 1, 2023, 1, 1, '54.36.148.192'),
(1422, 12, 1, 2023, 1, 1, '54.36.149.63'),
(1423, 12, 1, 2023, 1, 1, '54.36.148.209'),
(1424, 12, 1, 2023, 1, 1, '54.36.148.98'),
(1425, 12, 1, 2023, 1, 1, '54.36.149.34'),
(1426, 12, 1, 2023, 1, 1, '54.36.148.92'),
(1427, 12, 1, 2023, 1, 1, '54.36.149.7'),
(1428, 12, 1, 2023, 1, 1, '54.36.148.149'),
(1429, 12, 1, 2023, 1, 1, '54.36.149.4'),
(1430, 12, 1, 2023, 1, 1, '54.36.149.40'),
(1431, 12, 1, 2023, 1, 1, '54.36.148.247'),
(1432, 12, 1, 2023, 1, 1, '54.36.148.21'),
(1433, 12, 1, 2023, 1, 1, '54.36.148.39'),
(1434, 12, 1, 2023, 1, 1, '195.211.77.140'),
(1435, 12, 1, 2023, 1, 1, '54.36.149.6'),
(1436, 12, 1, 2023, 1, 3, '39.110.218.101'),
(1437, 12, 1, 2023, 1, 3, '45.33.108.188'),
(1438, 12, 1, 2023, 1, 3, '159.223.62.150'),
(1439, 12, 1, 2023, 1, 3, '45.33.108.82'),
(1440, 12, 1, 2023, 1, 3, '137.184.12.9'),
(1441, 12, 1, 2023, 1, 1, '139.162.7.175'),
(1442, 12, 1, 2023, 1, 1, '195.74.76.198'),
(1443, 12, 1, 2023, 1, 1, '179.43.169.181'),
(1444, 12, 1, 2023, 1, 6, '87.115.231.188'),
(1445, 12, 1, 2023, 1, 2, '212.102.35.132'),
(1446, 12, 1, 2023, 1, 4, '87.249.139.227'),
(1447, 12, 1, 2023, 1, 4, '102.165.41.36'),
(1448, 12, 1, 2023, 1, 4, '82.135.80.165'),
(1449, 12, 1, 2023, 1, 2, '15.236.239.205'),
(1450, 12, 1, 2023, 1, 2, '216.131.88.4'),
(1451, 12, 1, 2023, 1, 2, '128.90.169.215'),
(1452, 12, 1, 2023, 1, 2, '216.131.84.8'),
(1453, 12, 1, 2023, 1, 1, '54.36.148.90'),
(1454, 12, 1, 2023, 1, 1, '54.36.148.195'),
(1455, 12, 1, 2023, 1, 2, '212.102.35.131'),
(1456, 12, 1, 2023, 1, 1, '93.119.227.91'),
(1457, 12, 1, 2023, 1, 1, '93.119.227.91'),
(1458, 12, 1, 2023, 1, 3, '133.242.174.119'),
(1459, 12, 1, 2023, 1, 3, '133.242.140.127'),
(1460, 12, 1, 2023, 1, 1, '54.36.148.187'),
(1461, 12, 1, 2023, 1, 1, '54.36.149.70'),
(1462, 12, 1, 2023, 1, 1, '54.36.148.185'),
(1463, 12, 1, 2023, 1, 1, '54.36.149.14'),
(1464, 12, 1, 2023, 1, 1, '54.36.148.236'),
(1465, 12, 1, 2023, 1, 1, '54.36.149.88'),
(1466, 12, 1, 2023, 1, 1, '54.36.148.222'),
(1467, 12, 1, 2023, 1, 1, '205.169.39.63'),
(1468, 13, 1, 2023, 1, 1, '54.36.148.182'),
(1469, 13, 1, 2023, 1, 1, '51.255.62.5'),
(1470, 13, 1, 2023, 1, 1, '51.255.62.3'),
(1471, 13, 1, 2023, 1, 1, '51.255.62.4'),
(1472, 13, 1, 2023, 1, 1, '51.255.62.10'),
(1473, 13, 1, 2023, 1, 1, '47.89.193.239'),
(1474, 13, 1, 2023, 1, 1, '47.88.86.63'),
(1475, 13, 1, 2023, 1, 1, '17.241.219.15'),
(1476, 14, 1, 2023, 1, 1, '17.241.219.25'),
(1477, 14, 1, 2023, 1, 1, '69.4.89.106'),
(1478, 14, 1, 2023, 1, 1, '69.4.89.106'),
(1479, 14, 1, 2023, 1, 1, '17.241.227.223'),
(1480, 14, 1, 2023, 1, 1, '17.241.227.123'),
(1481, 15, 1, 2023, 1, 1, '51.255.62.13'),
(1482, 15, 1, 2023, 1, 1, '51.254.49.111'),
(1483, 15, 1, 2023, 1, 1, '17.241.219.205'),
(1484, 15, 1, 2023, 1, 1, '17.241.219.178'),
(1485, 16, 1, 2023, 1, 1, '17.241.75.107'),
(1486, 16, 1, 2023, 1, 1, '54.36.149.36'),
(1487, 17, 1, 2023, 1, 1, '93.119.227.19'),
(1488, 17, 1, 2023, 1, 1, '93.119.227.19'),
(1489, 17, 1, 2023, 1, 1, '17.241.227.251'),
(1490, 17, 1, 2023, 1, 1, '17.241.227.202'),
(1491, 17, 1, 2023, 1, 1, '23.20.24.220'),
(1492, 17, 1, 2023, 1, 1, '17.241.219.240'),
(1493, 17, 1, 2023, 1, 1, '66.249.66.218'),
(1494, 17, 1, 2023, 1, 1, '66.249.66.138'),
(1495, 18, 1, 2023, 1, 1, '66.249.66.14'),
(1496, 18, 1, 2023, 1, 1, '66.249.66.88'),
(1497, 19, 1, 2023, 1, 1, '54.36.148.20'),
(1498, 19, 1, 2023, 1, 1, '44.202.130.191'),
(1499, 19, 1, 2023, 1, 1, '17.241.227.11'),
(1500, 19, 1, 2023, 1, 2, '167.94.138.120'),
(1501, 20, 1, 2023, 1, 1, '54.36.149.68'),
(1502, 20, 1, 2023, 1, 1, '54.36.148.73'),
(1503, 20, 1, 2023, 1, 1, '54.36.148.219'),
(1504, 20, 1, 2023, 1, 1, '54.36.148.221'),
(1505, 20, 1, 2023, 1, 1, '54.36.148.236'),
(1506, 20, 1, 2023, 1, 1, '54.36.148.170'),
(1507, 20, 1, 2023, 1, 1, '54.36.148.229'),
(1508, 20, 1, 2023, 1, 1, '54.36.148.34'),
(1509, 20, 1, 2023, 1, 1, '35.212.164.220'),
(1510, 20, 1, 2023, 1, 1, '54.36.148.74'),
(1511, 20, 1, 2023, 1, 1, '54.36.148.234'),
(1512, 20, 1, 2023, 1, 1, '54.36.148.171'),
(1513, 20, 1, 2023, 1, 1, '54.36.148.136'),
(1514, 20, 1, 2023, 1, 1, '54.36.148.96'),
(1515, 20, 1, 2023, 1, 1, '54.36.148.110'),
(1516, 20, 1, 2023, 1, 1, '54.36.148.201'),
(1517, 20, 1, 2023, 1, 1, '54.36.148.21'),
(1518, 20, 1, 2023, 1, 1, '54.36.148.134'),
(1519, 20, 1, 2023, 1, 1, '18.192.123.222'),
(1520, 20, 1, 2023, 1, 1, '34.238.43.24'),
(1521, 21, 1, 2023, 1, 2, '17.241.227.7'),
(1522, 21, 1, 2023, 1, 1, '17.241.75.166'),
(1523, 21, 1, 2023, 1, 1, '17.241.219.135'),
(1524, 21, 1, 2023, 1, 1, '17.241.75.113'),
(1525, 22, 1, 2023, 1, 2, '17.241.227.162'),
(1526, 22, 1, 2023, 1, 1, '216.244.66.230'),
(1527, 22, 1, 2023, 1, 1, '17.241.219.142'),
(1528, 22, 1, 2023, 1, 1, '17.241.75.44'),
(1529, 23, 1, 2023, 1, 1, '54.227.14.243'),
(1530, 23, 1, 2023, 1, 1, '216.244.66.230'),
(1531, 23, 1, 2023, 1, 1, '17.241.75.54'),
(1532, 23, 1, 2023, 1, 1, '17.241.227.10'),
(1533, 23, 1, 2023, 1, 1, '54.36.148.123'),
(1534, 24, 1, 2023, 1, 1, '216.244.66.230'),
(1535, 24, 1, 2023, 1, 1, '54.36.149.32'),
(1536, 24, 1, 2023, 1, 1, '17.241.75.119'),
(1537, 24, 1, 2023, 1, 1, '87.236.176.250'),
(1538, 25, 1, 2023, 1, 1, '216.244.66.230'),
(1539, 25, 1, 2023, 1, 1, '54.36.148.148'),
(1540, 25, 1, 2023, 1, 1, '17.241.75.116'),
(1541, 25, 1, 2023, 1, 1, '54.36.148.108'),
(1542, 25, 1, 2023, 1, 1, '17.241.75.77'),
(1543, 25, 1, 2023, 1, 1, '87.236.176.41'),
(1544, 26, 1, 2023, 1, 1, '216.244.66.230'),
(1545, 26, 1, 2023, 1, 1, '35.88.108.30'),
(1546, 26, 1, 2023, 1, 1, '54.36.148.222'),
(1547, 26, 1, 2023, 1, 1, '17.241.75.180'),
(1548, 26, 1, 2023, 1, 1, '54.36.148.232'),
(1549, 26, 1, 2023, 1, 1, '54.36.148.5'),
(1550, 26, 1, 2023, 1, 1, '54.36.149.46'),
(1551, 26, 1, 2023, 1, 1, '54.36.148.145'),
(1552, 26, 1, 2023, 1, 1, '54.36.148.115'),
(1553, 26, 1, 2023, 1, 1, '54.36.149.31'),
(1554, 26, 1, 2023, 1, 1, '54.36.148.209'),
(1555, 26, 1, 2023, 1, 1, '54.36.148.11'),
(1556, 27, 1, 2023, 1, 1, '216.244.66.230'),
(1557, 27, 1, 2023, 1, 1, '54.36.148.131'),
(1558, 27, 1, 2023, 1, 1, '54.36.149.100'),
(1559, 27, 1, 2023, 1, 1, '54.36.148.59'),
(1560, 27, 1, 2023, 1, 2, '54.36.148.244'),
(1561, 27, 1, 2023, 1, 1, '54.36.148.106'),
(1562, 27, 1, 2023, 1, 1, '54.36.149.7'),
(1563, 27, 1, 2023, 1, 1, '54.36.148.40'),
(1564, 27, 1, 2023, 1, 1, '54.36.149.71'),
(1565, 27, 1, 2023, 1, 1, '54.36.148.136'),
(1566, 27, 1, 2023, 1, 1, '54.36.148.49'),
(1567, 27, 1, 2023, 1, 1, '54.36.149.60'),
(1568, 27, 1, 2023, 1, 1, '54.36.148.143'),
(1569, 27, 1, 2023, 1, 1, '54.36.149.74'),
(1570, 27, 1, 2023, 1, 1, '54.36.148.0'),
(1571, 27, 1, 2023, 1, 1, '54.36.149.98'),
(1572, 27, 1, 2023, 1, 1, '54.36.148.6'),
(1573, 27, 1, 2023, 1, 1, '17.241.75.138'),
(1574, 27, 1, 2023, 1, 1, '54.36.148.100'),
(1575, 27, 1, 2023, 1, 2, '54.36.148.101'),
(1576, 27, 1, 2023, 1, 1, '54.36.148.198'),
(1577, 27, 1, 2023, 1, 1, '54.36.148.146'),
(1578, 27, 1, 2023, 1, 1, '54.36.148.178'),
(1579, 27, 1, 2023, 1, 1, '54.36.149.85'),
(1580, 27, 1, 2023, 1, 1, '54.36.148.15'),
(1581, 27, 1, 2023, 1, 1, '54.36.148.12'),
(1582, 27, 1, 2023, 1, 2, '54.36.148.176'),
(1583, 27, 1, 2023, 1, 1, '54.36.148.194'),
(1584, 27, 1, 2023, 1, 1, '54.36.148.221'),
(1585, 27, 1, 2023, 1, 1, '54.36.149.2'),
(1586, 27, 1, 2023, 1, 1, '54.36.148.209'),
(1587, 27, 1, 2023, 1, 1, '54.36.148.110'),
(1588, 27, 1, 2023, 1, 1, '54.36.149.64'),
(1589, 27, 1, 2023, 1, 1, '54.36.149.19'),
(1590, 27, 1, 2023, 1, 1, '54.36.148.24'),
(1591, 27, 1, 2023, 1, 1, '54.36.149.34'),
(1592, 27, 1, 2023, 1, 2, '17.241.75.64'),
(1593, 27, 1, 2023, 1, 1, '35.212.167.253'),
(1594, 28, 1, 2023, 1, 1, '54.36.148.107'),
(1595, 28, 1, 2023, 1, 1, '216.244.66.230'),
(1596, 28, 1, 2023, 1, 1, '17.241.219.60'),
(1597, 28, 1, 2023, 1, 1, '54.36.149.95'),
(1598, 28, 1, 2023, 1, 1, '17.241.219.189'),
(1599, 28, 1, 2023, 1, 1, '17.241.75.171'),
(1600, 28, 1, 2023, 1, 1, '87.236.176.22'),
(1601, 28, 1, 2023, 1, 1, '87.236.176.35'),
(1602, 29, 1, 2023, 1, 32, '216.244.66.230'),
(1603, 29, 1, 2023, 1, 1, '54.36.148.180'),
(1604, 29, 1, 2023, 1, 1, '54.36.148.116'),
(1605, 29, 1, 2023, 1, 1, '54.36.148.41'),
(1606, 29, 1, 2023, 1, 1, '54.36.148.44'),
(1607, 29, 1, 2023, 1, 1, '54.36.149.18'),
(1608, 29, 1, 2023, 1, 1, '54.36.149.43'),
(1609, 29, 1, 2023, 1, 1, '54.36.149.62'),
(1610, 29, 1, 2023, 1, 1, '54.36.149.55'),
(1611, 29, 1, 2023, 1, 1, '54.36.148.170'),
(1612, 29, 1, 2023, 1, 1, '54.36.149.94'),
(1613, 29, 1, 2023, 1, 1, '54.36.148.210'),
(1614, 29, 1, 2023, 1, 1, '51.158.108.77'),
(1615, 29, 1, 2023, 1, 1, '54.36.148.40'),
(1616, 30, 1, 2023, 1, 1, '54.36.148.53'),
(1617, 30, 1, 2023, 1, 1, '51.158.66.83'),
(1618, 30, 1, 2023, 1, 1, '17.241.219.171'),
(1619, 30, 1, 2023, 1, 1, '54.36.148.94'),
(1620, 30, 1, 2023, 1, 1, '54.36.149.62'),
(1621, 30, 1, 2023, 1, 1, '54.36.149.65'),
(1622, 30, 1, 2023, 1, 1, '54.36.148.33'),
(1623, 30, 1, 2023, 1, 1, '54.36.149.94'),
(1624, 30, 1, 2023, 1, 1, '17.241.219.54'),
(1625, 30, 1, 2023, 1, 1, '54.36.148.57'),
(1626, 30, 1, 2023, 1, 1, '54.36.148.209'),
(1627, 30, 1, 2023, 1, 1, '54.36.148.232'),
(1628, 30, 1, 2023, 1, 1, '216.244.66.230'),
(1629, 30, 1, 2023, 1, 1, '54.36.148.35'),
(1630, 30, 1, 2023, 1, 1, '54.36.149.16'),
(1631, 31, 1, 2023, 1, 1, '216.244.66.230'),
(1632, 31, 1, 2023, 1, 1, '54.36.148.75'),
(1633, 31, 1, 2023, 1, 2, '17.241.75.67'),
(1634, 31, 1, 2023, 1, 1, '17.241.75.92'),
(1635, 31, 1, 2023, 1, 1, '66.249.70.50'),
(1636, 31, 1, 2023, 1, 2, '66.249.70.46'),
(1637, 31, 1, 2023, 1, 1, '17.241.75.215'),
(1638, 31, 1, 2023, 1, 1, '66.249.70.48'),
(1639, 1, 2, 2023, 1, 1, '66.249.70.48'),
(1640, 1, 2, 2023, 1, 1, '216.244.66.230'),
(1641, 1, 2, 2023, 1, 1, '162.214.112.108'),
(1642, 2, 2, 2023, 1, 1, '216.244.66.230'),
(1643, 2, 2, 2023, 1, 1, '34.245.52.71'),
(1644, 2, 2, 2023, 1, 1, '17.241.227.231'),
(1645, 2, 2, 2023, 1, 2, '205.169.39.63'),
(1646, 2, 2, 2023, 1, 1, '54.36.148.139'),
(1647, 2, 2, 2023, 1, 1, '54.36.149.60'),
(1648, 3, 2, 2023, 1, 1, '42.236.10.93'),
(1649, 3, 2, 2023, 1, 1, '216.244.66.230'),
(1650, 3, 2, 2023, 1, 10, '18.130.112.150'),
(1651, 3, 2, 2023, 1, 1, '17.241.219.44'),
(1652, 4, 2, 2023, 1, 1, '216.244.66.230'),
(1653, 4, 2, 2023, 1, 1, '17.241.75.235'),
(1654, 4, 2, 2023, 1, 2, '167.94.138.119'),
(1655, 5, 2, 2023, 1, 1, '17.241.75.69'),
(1656, 5, 2, 2023, 1, 1, '216.244.66.230'),
(1657, 6, 2, 2023, 1, 1, '17.241.227.80'),
(1658, 6, 2, 2023, 1, 1, '17.241.75.248'),
(1659, 6, 2, 2023, 1, 1, '17.241.219.35'),
(1660, 6, 2, 2023, 1, 1, '54.36.149.102'),
(1661, 7, 2, 2023, 1, 1, '54.36.148.212'),
(1662, 7, 2, 2023, 1, 1, '54.36.148.88'),
(1663, 7, 2, 2023, 1, 1, '54.36.148.254'),
(1664, 7, 2, 2023, 1, 1, '54.36.148.152'),
(1665, 7, 2, 2023, 1, 1, '54.36.148.204'),
(1666, 7, 2, 2023, 1, 1, '54.36.149.59'),
(1667, 7, 2, 2023, 1, 1, '54.36.149.103'),
(1668, 7, 2, 2023, 1, 1, '54.36.148.251'),
(1669, 7, 2, 2023, 1, 1, '54.36.148.222'),
(1670, 7, 2, 2023, 1, 1, '54.36.149.25'),
(1671, 7, 2, 2023, 1, 1, '34.244.232.173'),
(1672, 7, 2, 2023, 1, 1, '3.249.166.70'),
(1673, 7, 2, 2023, 1, 1, '54.36.148.255'),
(1674, 7, 2, 2023, 1, 1, '54.36.148.75'),
(1675, 7, 2, 2023, 1, 1, '54.36.148.166'),
(1676, 7, 2, 2023, 1, 1, '54.36.148.78'),
(1677, 7, 2, 2023, 1, 1, '54.36.148.173'),
(1678, 8, 2, 2023, 1, 1, '54.36.148.131'),
(1679, 8, 2, 2023, 1, 1, '54.36.148.162'),
(1680, 8, 2, 2023, 1, 1, '17.241.75.221'),
(1681, 9, 2, 2023, 1, 1, '17.241.75.69'),
(1682, 9, 2, 2023, 1, 1, '17.241.75.85'),
(1683, 9, 2, 2023, 1, 1, '54.36.148.95'),
(1684, 10, 2, 2023, 1, 1, '54.36.148.98'),
(1685, 10, 2, 2023, 1, 2, '167.94.138.63'),
(1686, 11, 2, 2023, 1, 1, '54.36.148.208'),
(1687, 11, 2, 2023, 1, 1, '54.36.148.187'),
(1688, 11, 2, 2023, 1, 1, '54.36.148.151'),
(1689, 11, 2, 2023, 1, 1, '54.36.149.102'),
(1690, 11, 2, 2023, 1, 1, '54.36.148.84'),
(1691, 11, 2, 2023, 1, 1, '54.36.148.66'),
(1692, 11, 2, 2023, 1, 1, '54.36.148.214'),
(1693, 11, 2, 2023, 1, 1, '54.36.148.42'),
(1694, 11, 2, 2023, 1, 1, '54.36.149.54'),
(1695, 11, 2, 2023, 1, 1, '54.36.149.20'),
(1696, 11, 2, 2023, 1, 2, '54.36.148.143'),
(1697, 11, 2, 2023, 1, 1, '54.36.148.14'),
(1698, 11, 2, 2023, 1, 1, '54.36.148.40'),
(1699, 11, 2, 2023, 1, 1, '54.36.148.33'),
(1700, 11, 2, 2023, 1, 1, '54.36.149.63'),
(1701, 11, 2, 2023, 1, 1, '54.36.149.26'),
(1702, 11, 2, 2023, 1, 1, '54.36.148.226'),
(1703, 11, 2, 2023, 1, 1, '54.36.148.234'),
(1704, 11, 2, 2023, 1, 1, '54.36.148.101'),
(1705, 11, 2, 2023, 1, 1, '54.36.149.35'),
(1706, 12, 2, 2023, 1, 1, '54.36.148.189'),
(1707, 12, 2, 2023, 1, 1, '54.36.148.67'),
(1708, 12, 2, 2023, 1, 1, '54.36.149.16'),
(1709, 12, 2, 2023, 1, 1, '54.36.148.244'),
(1710, 12, 2, 2023, 1, 1, '54.36.148.160'),
(1711, 12, 2, 2023, 1, 1, '54.36.148.5'),
(1712, 12, 2, 2023, 1, 1, '54.36.149.18'),
(1713, 12, 2, 2023, 1, 1, '54.36.148.9'),
(1714, 12, 2, 2023, 1, 1, '54.36.148.169'),
(1715, 12, 2, 2023, 1, 1, '54.36.148.229'),
(1716, 12, 2, 2023, 1, 1, '54.36.149.13'),
(1717, 12, 2, 2023, 1, 1, '54.36.148.41'),
(1718, 12, 2, 2023, 1, 1, '54.36.149.7'),
(1719, 13, 2, 2023, 1, 1, '69.164.220.126'),
(1720, 14, 2, 2023, 1, 1, '54.36.149.33'),
(1721, 14, 2, 2023, 1, 1, '54.36.149.46'),
(1722, 14, 2, 2023, 1, 2, '66.249.66.45'),
(1723, 14, 2, 2023, 1, 1, '54.36.148.182'),
(1724, 15, 2, 2023, 1, 1, '54.36.148.13'),
(1725, 16, 2, 2023, 1, 1, '216.244.66.230'),
(1726, 16, 2, 2023, 1, 1, '17.241.227.184'),
(1727, 17, 2, 2023, 1, 1, '54.36.149.83'),
(1728, 17, 2, 2023, 1, 1, '54.36.148.56'),
(1729, 17, 2, 2023, 1, 1, '54.36.148.140'),
(1730, 17, 2, 2023, 1, 1, '54.36.149.21'),
(1731, 17, 2, 2023, 1, 1, '54.36.149.65'),
(1732, 17, 2, 2023, 1, 1, '54.36.148.137'),
(1733, 17, 2, 2023, 1, 1, '17.241.75.151'),
(1734, 17, 2, 2023, 1, 1, '54.36.149.43'),
(1735, 17, 2, 2023, 1, 1, '54.36.148.173'),
(1736, 18, 2, 2023, 1, 1, '163.172.180.25'),
(1737, 18, 2, 2023, 1, 1, '51.15.251.143'),
(1738, 20, 2, 2023, 1, 1, '54.36.148.83'),
(1739, 20, 2, 2023, 1, 1, '17.241.75.56'),
(1740, 20, 2, 2023, 1, 1, '54.36.148.138'),
(1741, 20, 2, 2023, 1, 1, '54.36.148.220'),
(1742, 20, 2, 2023, 1, 1, '54.36.148.190'),
(1743, 20, 2, 2023, 1, 1, '54.36.148.142'),
(1744, 20, 2, 2023, 1, 1, '54.36.148.49'),
(1745, 20, 2, 2023, 1, 1, '54.36.148.14'),
(1746, 20, 2, 2023, 1, 1, '54.36.148.118'),
(1747, 20, 2, 2023, 1, 1, '54.36.148.222'),
(1748, 20, 2, 2023, 1, 1, '17.241.75.136'),
(1749, 20, 2, 2023, 1, 1, '54.36.148.82'),
(1750, 20, 2, 2023, 1, 1, '54.36.149.106'),
(1751, 20, 2, 2023, 1, 1, '54.36.149.72'),
(1752, 20, 2, 2023, 1, 1, '54.36.148.68'),
(1753, 20, 2, 2023, 1, 1, '54.36.148.77'),
(1754, 21, 2, 2023, 1, 2, '54.36.148.76'),
(1755, 21, 2, 2023, 1, 1, '54.36.149.83'),
(1756, 21, 2, 2023, 1, 1, '54.36.148.183'),
(1757, 21, 2, 2023, 1, 1, '54.36.148.244'),
(1758, 21, 2, 2023, 1, 1, '54.36.148.221'),
(1759, 21, 2, 2023, 1, 1, '54.36.149.2'),
(1760, 21, 2, 2023, 1, 1, '54.36.149.27'),
(1761, 21, 2, 2023, 1, 1, '54.36.149.44'),
(1762, 21, 2, 2023, 1, 2, '54.36.149.84'),
(1763, 21, 2, 2023, 1, 1, '54.36.148.108'),
(1764, 22, 2, 2023, 1, 1, '54.36.148.39'),
(1765, 22, 2, 2023, 1, 1, '17.241.227.159'),
(1766, 22, 2, 2023, 1, 1, '66.249.64.208'),
(1767, 22, 2, 2023, 1, 1, '51.15.205.3'),
(1768, 24, 2, 2023, 1, 1, '87.236.176.24'),
(1769, 25, 2, 2023, 1, 1, '54.36.149.73'),
(1770, 25, 2, 2023, 1, 1, '54.36.148.179'),
(1771, 25, 2, 2023, 1, 1, '54.36.148.100'),
(1772, 25, 2, 2023, 1, 1, '54.36.148.133'),
(1773, 25, 2, 2023, 1, 2, '54.36.148.102'),
(1774, 25, 2, 2023, 1, 1, '89.46.223.134'),
(1775, 25, 2, 2023, 1, 1, '54.36.148.83'),
(1776, 25, 2, 2023, 1, 1, '54.36.149.8'),
(1777, 25, 2, 2023, 1, 1, '54.36.148.184'),
(1778, 26, 2, 2023, 1, 1, '54.36.149.20'),
(1779, 26, 2, 2023, 1, 1, '54.36.148.148'),
(1780, 26, 2, 2023, 1, 2, '54.36.149.1'),
(1781, 26, 2, 2023, 1, 1, '54.36.149.107'),
(1782, 26, 2, 2023, 1, 1, '54.36.149.39'),
(1783, 26, 2, 2023, 1, 1, '54.36.148.108'),
(1784, 26, 2, 2023, 1, 1, '54.36.148.109'),
(1785, 26, 2, 2023, 1, 1, '54.36.148.200'),
(1786, 26, 2, 2023, 1, 1, '54.36.149.10'),
(1787, 26, 2, 2023, 1, 1, '54.36.149.64'),
(1788, 26, 2, 2023, 1, 1, '54.36.148.122'),
(1789, 26, 2, 2023, 1, 1, '54.36.149.24'),
(1790, 26, 2, 2023, 1, 1, '54.36.148.86'),
(1791, 26, 2, 2023, 1, 1, '54.36.148.62'),
(1792, 26, 2, 2023, 1, 1, '54.36.148.104'),
(1793, 26, 2, 2023, 1, 1, '54.36.148.11'),
(1794, 27, 2, 2023, 1, 1, '54.36.148.225'),
(1795, 27, 2, 2023, 1, 1, '54.36.148.137'),
(1796, 27, 2, 2023, 1, 1, '54.36.148.127'),
(1797, 27, 2, 2023, 1, 1, '54.36.148.123'),
(1798, 27, 2, 2023, 1, 1, '54.36.149.89'),
(1799, 27, 2, 2023, 1, 1, '54.36.148.19'),
(1800, 27, 2, 2023, 1, 1, '54.36.149.3'),
(1801, 27, 2, 2023, 1, 2, '54.36.149.82'),
(1802, 27, 2, 2023, 1, 1, '54.36.148.140'),
(1803, 27, 2, 2023, 1, 1, '54.36.148.237'),
(1804, 27, 2, 2023, 1, 1, '54.36.148.139'),
(1805, 27, 2, 2023, 1, 1, '54.36.148.233'),
(1806, 27, 2, 2023, 1, 1, '54.36.148.101'),
(1807, 27, 2, 2023, 1, 1, '54.36.149.46'),
(1808, 27, 2, 2023, 1, 1, '54.36.149.62'),
(1809, 27, 2, 2023, 1, 1, '54.36.149.50'),
(1810, 27, 2, 2023, 1, 1, '54.36.148.75'),
(1811, 27, 2, 2023, 1, 1, '87.236.176.134'),
(1812, 27, 2, 2023, 1, 1, '54.36.149.33'),
(1813, 27, 2, 2023, 1, 1, '54.36.148.102'),
(1814, 27, 2, 2023, 1, 1, '54.36.149.104'),
(1815, 27, 2, 2023, 1, 1, '54.36.149.42'),
(1816, 27, 2, 2023, 1, 1, '54.36.148.34'),
(1817, 27, 2, 2023, 1, 1, '54.36.148.150'),
(1818, 27, 2, 2023, 1, 1, '87.236.176.191'),
(1819, 27, 2, 2023, 1, 1, '87.236.176.194'),
(1820, 28, 2, 2023, 1, 1, '54.36.149.47'),
(1821, 28, 2, 2023, 1, 1, '17.241.219.144'),
(1822, 28, 2, 2023, 1, 1, '66.249.66.81'),
(1823, 28, 2, 2023, 1, 1, '66.249.66.7'),
(1824, 1, 3, 2023, 1, 1, '167.94.138.120'),
(1825, 1, 3, 2023, 1, 1, '66.249.66.81'),
(1826, 1, 3, 2023, 1, 1, '54.36.149.93'),
(1827, 1, 3, 2023, 1, 1, '162.55.52.7'),
(1828, 2, 3, 2023, 1, 1, '66.249.66.7'),
(1829, 3, 3, 2023, 1, 1, '54.36.148.52'),
(1830, 4, 3, 2023, 1, 1, '54.36.149.76'),
(1831, 4, 3, 2023, 1, 1, '167.94.138.46'),
(1832, 4, 3, 2023, 1, 1, '17.241.75.215'),
(1833, 4, 3, 2023, 1, 1, '17.241.219.230'),
(1834, 6, 3, 2023, 1, 1, '17.241.75.197'),
(1835, 6, 3, 2023, 1, 1, '17.241.75.76'),
(1836, 7, 3, 2023, 1, 1, '17.241.75.56'),
(1837, 7, 3, 2023, 1, 1, '54.36.149.28'),
(1838, 7, 3, 2023, 1, 1, '54.36.149.57'),
(1839, 7, 3, 2023, 1, 1, '54.36.148.246'),
(1840, 7, 3, 2023, 1, 1, '3.252.37.129'),
(1841, 7, 3, 2023, 1, 1, '54.194.142.122'),
(1842, 8, 3, 2023, 1, 1, '54.36.149.98'),
(1843, 9, 3, 2023, 1, 1, '66.249.66.81'),
(1844, 10, 3, 2023, 1, 2, '160.20.110.11'),
(1845, 10, 3, 2023, 1, 1, '54.36.149.2'),
(1846, 10, 3, 2023, 1, 1, '54.36.148.234'),
(1847, 10, 3, 2023, 1, 1, '54.36.149.80'),
(1848, 10, 3, 2023, 1, 1, '54.36.148.180'),
(1849, 10, 3, 2023, 1, 1, '54.36.149.105'),
(1850, 10, 3, 2023, 1, 1, '54.36.148.198'),
(1851, 10, 3, 2023, 1, 1, '54.36.148.3'),
(1852, 11, 3, 2023, 1, 1, '54.36.148.245'),
(1853, 11, 3, 2023, 1, 1, '17.241.227.84'),
(1854, 12, 3, 2023, 1, 1, '195.211.77.140'),
(1855, 12, 3, 2023, 1, 1, '39.110.218.101'),
(1856, 12, 3, 2023, 1, 1, '195.74.76.198'),
(1857, 12, 3, 2023, 1, 1, '65.154.226.167'),
(1858, 12, 3, 2023, 1, 3, '143.42.118.5'),
(1859, 12, 3, 2023, 1, 3, '143.110.218.229'),
(1860, 12, 3, 2023, 1, 3, '45.79.116.95'),
(1861, 12, 3, 2023, 1, 3, '147.182.168.210'),
(1862, 12, 3, 2023, 1, 1, '207.241.235.249'),
(1863, 12, 3, 2023, 1, 1, '52.23.165.139'),
(1864, 12, 3, 2023, 1, 1, '104.165.199.124'),
(1865, 12, 3, 2023, 1, 1, '104.165.199.124'),
(1866, 12, 3, 2023, 1, 1, '93.119.227.91'),
(1867, 12, 3, 2023, 1, 1, '93.119.227.91'),
(1868, 12, 3, 2023, 1, 1, '167.250.111.108'),
(1869, 12, 3, 2023, 1, 1, '167.250.111.11'),
(1870, 12, 3, 2023, 1, 1, '93.119.227.34'),
(1871, 12, 3, 2023, 1, 1, '93.119.227.34'),
(1872, 12, 3, 2023, 1, 1, '133.242.140.127'),
(1873, 12, 3, 2023, 1, 1, '133.242.174.119'),
(1874, 12, 3, 2023, 1, 2, '205.169.39.136'),
(1875, 12, 3, 2023, 1, 1, '47.254.25.10'),
(1876, 12, 3, 2023, 1, 1, '47.251.13.32'),
(1877, 12, 3, 2023, 1, 1, '167.235.228.214'),
(1878, 12, 3, 2023, 1, 1, '167.235.228.214'),
(1879, 13, 3, 2023, 1, 1, '146.70.116.106'),
(1880, 13, 3, 2023, 1, 1, '146.70.116.106'),
(1881, 13, 3, 2023, 1, 1, '54.36.148.47'),
(1882, 13, 3, 2023, 1, 1, '54.36.148.162'),
(1883, 13, 3, 2023, 1, 1, '54.36.148.77'),
(1884, 13, 3, 2023, 1, 1, '54.36.149.20'),
(1885, 13, 3, 2023, 1, 1, '54.36.148.219'),
(1886, 13, 3, 2023, 1, 1, '54.36.148.147'),
(1887, 13, 3, 2023, 1, 1, '54.36.148.248'),
(1888, 13, 3, 2023, 1, 1, '54.36.148.205'),
(1889, 13, 3, 2023, 1, 1, '54.36.149.61'),
(1890, 13, 3, 2023, 1, 1, '54.36.149.47'),
(1891, 13, 3, 2023, 1, 1, '54.36.148.149'),
(1892, 14, 3, 2023, 1, 1, '54.36.148.67'),
(1893, 14, 3, 2023, 1, 1, '54.36.149.92'),
(1894, 14, 3, 2023, 1, 1, '54.36.149.2'),
(1895, 14, 3, 2023, 1, 1, '54.36.148.68'),
(1896, 14, 3, 2023, 1, 1, '17.241.227.58'),
(1897, 14, 3, 2023, 1, 1, '54.36.148.4'),
(1898, 14, 3, 2023, 1, 1, '66.249.66.81'),
(1899, 14, 3, 2023, 1, 1, '66.249.66.82'),
(1900, 14, 3, 2023, 1, 1, '54.36.148.146'),
(1901, 14, 3, 2023, 1, 1, '128.90.168.153'),
(1902, 14, 3, 2023, 1, 1, '54.36.148.13'),
(1903, 14, 3, 2023, 1, 1, '54.36.149.42'),
(1904, 15, 3, 2023, 1, 1, '54.36.149.85'),
(1905, 15, 3, 2023, 1, 1, '54.36.148.8'),
(1906, 15, 3, 2023, 1, 1, '54.36.149.5'),
(1907, 15, 3, 2023, 1, 1, '54.36.148.201'),
(1908, 15, 3, 2023, 1, 1, '54.36.148.124'),
(1909, 15, 3, 2023, 1, 1, '54.36.148.49'),
(1910, 15, 3, 2023, 1, 1, '54.36.148.45'),
(1911, 15, 3, 2023, 1, 1, '54.36.148.32'),
(1912, 15, 3, 2023, 1, 1, '54.36.148.214'),
(1913, 15, 3, 2023, 1, 1, '54.36.149.88'),
(1914, 15, 3, 2023, 1, 1, '54.36.148.162'),
(1915, 15, 3, 2023, 1, 1, '54.36.148.154'),
(1916, 15, 3, 2023, 1, 1, '54.36.149.2'),
(1917, 15, 3, 2023, 1, 1, '54.36.148.27'),
(1918, 15, 3, 2023, 1, 1, '54.36.148.108'),
(1919, 15, 3, 2023, 1, 1, '54.36.148.43'),
(1920, 15, 3, 2023, 1, 1, '54.36.149.104'),
(1921, 15, 3, 2023, 1, 1, '54.36.148.133'),
(1922, 15, 3, 2023, 1, 1, '54.36.148.103'),
(1923, 15, 3, 2023, 1, 1, '54.36.148.0'),
(1924, 15, 3, 2023, 1, 1, '54.36.148.33'),
(1925, 15, 3, 2023, 1, 1, '54.36.149.38'),
(1926, 15, 3, 2023, 1, 1, '54.36.148.36'),
(1927, 15, 3, 2023, 1, 1, '54.36.149.42'),
(1928, 15, 3, 2023, 1, 1, '54.36.149.58'),
(1929, 15, 3, 2023, 1, 1, '54.36.148.228'),
(1930, 15, 3, 2023, 1, 1, '54.36.148.5'),
(1931, 15, 3, 2023, 1, 1, '54.36.148.110'),
(1932, 15, 3, 2023, 1, 1, '54.36.149.23'),
(1933, 15, 3, 2023, 1, 1, '54.36.149.66'),
(1934, 15, 3, 2023, 1, 1, '54.36.148.197'),
(1935, 15, 3, 2023, 1, 1, '54.36.148.231'),
(1936, 15, 3, 2023, 1, 1, '54.36.148.167'),
(1937, 15, 3, 2023, 1, 1, '54.36.148.7'),
(1938, 15, 3, 2023, 1, 1, '54.36.149.44'),
(1939, 15, 3, 2023, 1, 1, '54.36.148.31'),
(1940, 15, 3, 2023, 1, 1, '54.36.148.144'),
(1941, 15, 3, 2023, 1, 1, '54.36.149.28'),
(1942, 16, 3, 2023, 1, 1, '54.36.149.4'),
(1943, 16, 3, 2023, 1, 1, '54.36.148.92'),
(1944, 16, 3, 2023, 1, 1, '54.36.148.205'),
(1945, 16, 3, 2023, 1, 1, '54.36.148.251'),
(1946, 16, 3, 2023, 1, 1, '54.36.148.159'),
(1947, 16, 3, 2023, 1, 1, '54.36.148.61'),
(1948, 16, 3, 2023, 1, 1, '54.36.149.106'),
(1949, 16, 3, 2023, 1, 1, '54.36.148.22'),
(1950, 16, 3, 2023, 1, 1, '54.36.148.25'),
(1951, 16, 3, 2023, 1, 1, '54.36.148.167'),
(1952, 16, 3, 2023, 1, 1, '54.36.148.81'),
(1953, 16, 3, 2023, 1, 1, '54.36.148.47'),
(1954, 16, 3, 2023, 1, 1, '54.36.149.8'),
(1955, 16, 3, 2023, 1, 1, '54.36.148.137'),
(1956, 16, 3, 2023, 1, 1, '54.36.148.108'),
(1957, 17, 3, 2023, 1, 1, '17.241.219.72'),
(1958, 18, 3, 2023, 1, 1, '66.249.64.178'),
(1959, 18, 3, 2023, 1, 1, '3.131.98.176'),
(1960, 18, 3, 2023, 1, 1, '35.217.88.92'),
(1961, 19, 3, 2023, 1, 1, '54.36.148.44'),
(1962, 20, 3, 2023, 1, 1, '85.99.238.121'),
(1963, 20, 3, 2023, 1, 1, '54.36.148.66'),
(1964, 21, 3, 2023, 1, 1, '49.12.217.56'),
(1965, 22, 3, 2023, 1, 1, '51.158.66.83'),
(1966, 22, 3, 2023, 1, 1, '18.208.159.83'),
(1967, 23, 3, 2023, 1, 1, '66.249.64.174'),
(1968, 23, 3, 2023, 1, 1, '199.249.230.103'),
(1969, 23, 3, 2023, 1, 1, '185.220.101.141'),
(1970, 24, 3, 2023, 1, 1, '35.211.248.167'),
(1971, 24, 3, 2023, 1, 1, '52.167.144.151'),
(1972, 24, 3, 2023, 1, 1, '54.36.148.188'),
(1973, 24, 3, 2023, 1, 1, '167.94.138.36'),
(1974, 25, 3, 2023, 1, 1, '51.15.205.3'),
(1975, 25, 3, 2023, 1, 1, '54.36.148.104'),
(1976, 26, 3, 2023, 1, 1, '69.4.87.74'),
(1977, 26, 3, 2023, 1, 1, '54.36.149.78'),
(1978, 28, 3, 2023, 1, 3, '66.249.66.9'),
(1979, 28, 3, 2023, 1, 1, '17.241.219.21'),
(1980, 28, 3, 2023, 1, 1, '54.36.148.88'),
(1981, 28, 3, 2023, 1, 1, '66.249.66.33'),
(1982, 28, 3, 2023, 1, 1, '66.249.66.8'),
(1983, 28, 3, 2023, 1, 1, '66.249.66.7'),
(1984, 29, 3, 2023, 1, 1, '54.36.148.111'),
(1985, 29, 3, 2023, 1, 1, '54.36.148.246'),
(1986, 29, 3, 2023, 1, 1, '54.36.149.77'),
(1987, 29, 3, 2023, 1, 1, '54.36.148.237'),
(1988, 29, 3, 2023, 1, 1, '54.36.149.41'),
(1989, 29, 3, 2023, 1, 1, '54.36.149.68'),
(1990, 29, 3, 2023, 1, 1, '54.36.149.16'),
(1991, 29, 3, 2023, 1, 1, '54.36.148.185'),
(1992, 29, 3, 2023, 1, 1, '54.36.148.180'),
(1993, 30, 3, 2023, 1, 1, '54.36.148.184'),
(1994, 30, 3, 2023, 1, 4, '15.206.128.154'),
(1995, 30, 3, 2023, 1, 1, '87.236.176.171'),
(1996, 30, 3, 2023, 1, 1, '87.236.176.251'),
(1997, 31, 3, 2023, 1, 1, '185.65.135.195'),
(1998, 31, 3, 2023, 1, 1, '87.236.176.146'),
(1999, 31, 3, 2023, 1, 1, '54.36.148.71'),
(2000, 31, 3, 2023, 1, 1, '54.36.148.80'),
(2001, 31, 3, 2023, 1, 1, '54.36.148.230'),
(2002, 31, 3, 2023, 1, 1, '54.36.148.153'),
(2003, 31, 3, 2023, 1, 1, '54.36.148.12'),
(2004, 31, 3, 2023, 1, 1, '54.36.149.103'),
(2005, 31, 3, 2023, 1, 1, '54.36.148.210'),
(2006, 31, 3, 2023, 1, 1, '54.36.149.106'),
(2007, 1, 4, 2023, 1, 1, '54.36.148.226'),
(2008, 1, 4, 2023, 1, 1, '54.36.148.143'),
(2009, 1, 4, 2023, 1, 1, '54.36.148.169'),
(2010, 1, 4, 2023, 1, 1, '54.36.148.78'),
(2011, 1, 4, 2023, 1, 1, '54.36.148.34'),
(2012, 1, 4, 2023, 1, 1, '54.36.149.42'),
(2013, 1, 4, 2023, 1, 1, '54.36.148.98'),
(2014, 1, 4, 2023, 1, 2, '54.36.148.64'),
(2015, 1, 4, 2023, 1, 1, '54.36.149.54'),
(2016, 1, 4, 2023, 1, 1, '54.36.149.104'),
(2017, 1, 4, 2023, 1, 1, '54.36.148.90'),
(2018, 1, 4, 2023, 1, 1, '54.36.148.183'),
(2019, 1, 4, 2023, 1, 1, '54.36.148.154'),
(2020, 1, 4, 2023, 1, 1, '54.36.148.38'),
(2021, 1, 4, 2023, 1, 1, '54.36.149.106'),
(2022, 1, 4, 2023, 1, 1, '54.36.149.105'),
(2023, 1, 4, 2023, 1, 1, '54.36.148.235'),
(2024, 1, 4, 2023, 1, 1, '54.36.149.29'),
(2025, 1, 4, 2023, 1, 1, '54.155.244.9'),
(2026, 1, 4, 2023, 1, 1, '54.36.148.185'),
(2027, 1, 4, 2023, 1, 1, '54.36.148.74'),
(2028, 1, 4, 2023, 1, 1, '54.36.148.107'),
(2029, 1, 4, 2023, 1, 1, '54.36.149.0'),
(2030, 2, 4, 2023, 1, 1, '54.36.148.169'),
(2031, 2, 4, 2023, 1, 1, '65.154.226.171'),
(2032, 2, 4, 2023, 1, 1, '65.154.226.167'),
(2033, 2, 4, 2023, 1, 1, '87.236.176.224'),
(2034, 3, 4, 2023, 1, 1, '54.36.148.145'),
(2035, 3, 4, 2023, 1, 1, '54.36.148.250'),
(2036, 4, 4, 2023, 1, 1, '54.36.148.246'),
(2037, 4, 4, 2023, 1, 1, '54.36.148.86'),
(2038, 4, 4, 2023, 1, 1, '54.36.148.157'),
(2039, 4, 4, 2023, 1, 1, '54.36.149.9'),
(2040, 4, 4, 2023, 1, 1, '54.36.148.105'),
(2041, 4, 4, 2023, 1, 1, '54.36.148.75'),
(2042, 4, 4, 2023, 1, 1, '54.36.148.239'),
(2043, 4, 4, 2023, 1, 1, '103.108.229.61'),
(2044, 4, 4, 2023, 1, 1, '54.36.148.204'),
(2045, 4, 4, 2023, 1, 1, '54.36.149.89'),
(2046, 4, 4, 2023, 1, 1, '54.36.148.162'),
(2047, 4, 4, 2023, 1, 1, '54.36.148.80'),
(2048, 4, 4, 2023, 1, 1, '54.36.148.138'),
(2049, 4, 4, 2023, 1, 1, '54.36.149.103'),
(2050, 4, 4, 2023, 1, 1, '54.36.148.102'),
(2051, 4, 4, 2023, 1, 1, '54.36.148.95'),
(2052, 4, 4, 2023, 1, 1, '54.36.148.63'),
(2053, 5, 4, 2023, 1, 1, '54.36.149.86'),
(2054, 5, 4, 2023, 1, 1, '54.36.148.100'),
(2055, 5, 4, 2023, 1, 1, '54.36.148.13'),
(2056, 5, 4, 2023, 1, 1, '54.36.149.104'),
(2057, 5, 4, 2023, 1, 1, '54.36.148.91'),
(2058, 5, 4, 2023, 1, 44, '207.241.231.45'),
(2059, 5, 4, 2023, 1, 1, '54.36.148.49'),
(2060, 5, 4, 2023, 1, 1, '54.36.148.93'),
(2061, 5, 4, 2023, 1, 1, '207.241.229.49'),
(2062, 6, 4, 2023, 1, 3, '207.241.229.49'),
(2063, 6, 4, 2023, 1, 1, '54.36.148.98'),
(2064, 6, 4, 2023, 1, 1, '54.36.149.5'),
(2065, 6, 4, 2023, 1, 1, '54.36.148.83'),
(2066, 6, 4, 2023, 1, 1, '54.36.148.66'),
(2067, 6, 4, 2023, 1, 1, '54.36.149.101'),
(2068, 6, 4, 2023, 1, 1, '54.36.149.58'),
(2069, 6, 4, 2023, 1, 1, '167.94.138.35'),
(2070, 6, 4, 2023, 1, 1, '54.36.148.178'),
(2071, 6, 4, 2023, 1, 1, '66.249.64.176'),
(2072, 6, 4, 2023, 1, 1, '54.36.148.110'),
(2073, 6, 4, 2023, 1, 1, '66.249.64.178'),
(2074, 6, 4, 2023, 1, 1, '66.249.64.174'),
(2075, 6, 4, 2023, 1, 1, '54.36.148.21'),
(2076, 6, 4, 2023, 1, 1, '54.36.148.207'),
(2077, 6, 4, 2023, 1, 1, '54.36.148.50'),
(2078, 7, 4, 2023, 1, 1, '207.241.229.49'),
(2079, 7, 4, 2023, 1, 1, '54.36.148.124'),
(2080, 7, 4, 2023, 1, 1, '54.36.148.116'),
(2081, 7, 4, 2023, 1, 1, '103.108.229.75'),
(2082, 7, 4, 2023, 1, 1, '167.94.138.35'),
(2083, 7, 4, 2023, 1, 1, '54.36.148.42'),
(2084, 7, 4, 2023, 1, 1, '54.36.148.31'),
(2085, 7, 4, 2023, 1, 1, '66.249.64.166'),
(2086, 7, 4, 2023, 1, 1, '66.249.64.168'),
(2087, 8, 4, 2023, 1, 1, '169.150.201.10'),
(2088, 8, 4, 2023, 1, 1, '17.241.75.53'),
(2089, 8, 4, 2023, 1, 1, '54.74.49.40'),
(2090, 8, 4, 2023, 1, 1, '34.245.10.169'),
(2091, 8, 4, 2023, 1, 1, '194.26.135.17'),
(2092, 8, 4, 2023, 1, 1, '66.249.66.68'),
(2093, 9, 4, 2023, 1, 1, '66.249.66.66'),
(2094, 9, 4, 2023, 1, 3, '172.245.33.154'),
(2095, 9, 4, 2023, 1, 1, '66.249.66.34'),
(2096, 9, 4, 2023, 1, 1, '17.241.219.60'),
(2097, 9, 4, 2023, 1, 1, '185.209.196.207'),
(2098, 9, 4, 2023, 1, 2, '146.70.166.232'),
(2099, 9, 4, 2023, 1, 1, '54.36.148.158'),
(2100, 10, 4, 2023, 1, 1, '66.249.66.68'),
(2101, 10, 4, 2023, 1, 1, '17.241.227.76'),
(2102, 10, 4, 2023, 1, 2, '124.221.186.82'),
(2103, 10, 4, 2023, 1, 2, '66.249.66.67'),
(2104, 10, 4, 2023, 1, 1, '66.249.66.66'),
(2105, 10, 4, 2023, 1, 1, '167.94.138.52'),
(2106, 10, 4, 2023, 1, 1, '54.36.148.147'),
(2107, 11, 4, 2023, 1, 1, '66.249.66.36'),
(2108, 11, 4, 2023, 1, 1, '66.249.66.66'),
(2109, 11, 4, 2023, 1, 1, '66.249.66.68'),
(2110, 11, 4, 2023, 1, 1, '66.249.66.12'),
(2111, 12, 4, 2023, 1, 2, '66.249.66.12'),
(2112, 12, 4, 2023, 1, 1, '66.249.66.13'),
(2113, 12, 4, 2023, 1, 1, '17.241.75.94'),
(2114, 12, 4, 2023, 1, 1, '167.94.138.52'),
(2115, 12, 4, 2023, 1, 1, '54.36.148.253'),
(2116, 13, 4, 2023, 1, 1, '66.249.66.34'),
(2117, 13, 4, 2023, 1, 1, '54.36.149.6'),
(2118, 13, 4, 2023, 1, 1, '54.36.149.18'),
(2119, 14, 4, 2023, 1, 1, '54.36.149.36'),
(2120, 14, 4, 2023, 1, 1, '54.36.148.210'),
(2121, 14, 4, 2023, 1, 1, '54.36.148.175'),
(2122, 14, 4, 2023, 1, 1, '66.249.74.124'),
(2123, 14, 4, 2023, 1, 1, '66.249.74.122'),
(2124, 14, 4, 2023, 1, 1, '54.36.148.88'),
(2125, 14, 4, 2023, 1, 1, '54.36.148.123'),
(2126, 14, 4, 2023, 1, 1, '54.36.148.244'),
(2127, 14, 4, 2023, 1, 1, '54.36.148.40'),
(2128, 14, 4, 2023, 1, 1, '54.36.148.38'),
(2129, 14, 4, 2023, 1, 4, '109.237.97.227'),
(2130, 15, 4, 2023, 1, 2, '137.184.201.114'),
(2131, 15, 4, 2023, 1, 1, '54.36.148.3'),
(2132, 15, 4, 2023, 1, 1, '17.241.227.175'),
(2133, 17, 4, 2023, 1, 1, '54.36.149.61'),
(2134, 17, 4, 2023, 1, 1, '52.66.6.115'),
(2135, 17, 4, 2023, 1, 1, '54.36.148.183'),
(2136, 17, 4, 2023, 1, 1, '54.36.148.208'),
(2137, 18, 4, 2023, 1, 1, '54.36.148.240'),
(2138, 18, 4, 2023, 1, 1, '54.36.148.23'),
(2139, 18, 4, 2023, 1, 1, '54.36.148.238'),
(2140, 18, 4, 2023, 1, 1, '54.36.148.43'),
(2141, 18, 4, 2023, 1, 1, '54.36.148.148'),
(2142, 18, 4, 2023, 1, 1, '54.36.149.67'),
(2143, 18, 4, 2023, 1, 1, '54.36.149.49'),
(2144, 18, 4, 2023, 1, 1, '54.36.148.29'),
(2145, 18, 4, 2023, 1, 1, '54.36.148.27'),
(2146, 18, 4, 2023, 1, 1, '54.36.149.28'),
(2147, 18, 4, 2023, 1, 1, '54.36.148.114'),
(2148, 18, 4, 2023, 1, 1, '54.36.148.210'),
(2149, 18, 4, 2023, 1, 1, '54.36.149.3'),
(2150, 18, 4, 2023, 1, 1, '54.36.148.222'),
(2151, 18, 4, 2023, 1, 1, '54.36.148.119'),
(2152, 18, 4, 2023, 1, 1, '54.36.148.125'),
(2153, 18, 4, 2023, 1, 1, '54.36.148.214'),
(2154, 18, 4, 2023, 1, 1, '54.36.149.75'),
(2155, 18, 4, 2023, 1, 1, '54.36.149.95'),
(2156, 18, 4, 2023, 1, 1, '54.36.148.53'),
(2157, 18, 4, 2023, 1, 1, '54.36.149.56'),
(2158, 18, 4, 2023, 1, 1, '54.36.148.32'),
(2159, 18, 4, 2023, 1, 1, '54.36.148.133'),
(2160, 18, 4, 2023, 1, 1, '54.36.148.45'),
(2161, 19, 4, 2023, 1, 1, '17.241.75.179'),
(2162, 19, 4, 2023, 1, 1, '212.47.251.118'),
(2163, 19, 4, 2023, 1, 1, '15.237.128.148'),
(2164, 20, 4, 2023, 1, 1, '54.36.149.69'),
(2165, 20, 4, 2023, 1, 1, '54.36.148.162'),
(2166, 20, 4, 2023, 1, 1, '54.36.148.168'),
(2167, 21, 4, 2023, 1, 1, '66.249.75.42'),
(2168, 22, 4, 2023, 1, 1, '66.249.75.44'),
(2169, 22, 4, 2023, 1, 1, '66.249.75.39'),
(2170, 22, 4, 2023, 1, 1, '54.36.149.18'),
(2171, 22, 4, 2023, 1, 1, '167.94.138.36'),
(2172, 22, 4, 2023, 1, 1, '40.77.167.222'),
(2173, 22, 4, 2023, 1, 1, '54.36.148.75'),
(2174, 23, 4, 2023, 1, 1, '66.249.76.249'),
(2175, 23, 4, 2023, 1, 1, '54.36.148.226'),
(2176, 23, 4, 2023, 1, 1, '66.249.76.247'),
(2177, 23, 4, 2023, 1, 1, '167.94.138.50'),
(2178, 23, 4, 2023, 1, 1, '54.36.148.2'),
(2179, 23, 4, 2023, 1, 1, '54.36.148.140'),
(2180, 23, 4, 2023, 1, 1, '54.36.148.20'),
(2181, 23, 4, 2023, 1, 1, '54.36.148.156'),
(2182, 23, 4, 2023, 1, 1, '54.36.149.7'),
(2183, 23, 4, 2023, 1, 1, '54.36.148.79'),
(2184, 23, 4, 2023, 1, 1, '54.36.149.50'),
(2185, 23, 4, 2023, 1, 1, '54.36.148.106'),
(2186, 23, 4, 2023, 1, 1, '54.36.148.42'),
(2187, 23, 4, 2023, 1, 1, '54.36.149.68'),
(2188, 23, 4, 2023, 1, 1, '54.36.149.49'),
(2189, 23, 4, 2023, 1, 1, '54.36.148.167'),
(2190, 23, 4, 2023, 1, 1, '54.36.148.32'),
(2191, 23, 4, 2023, 1, 1, '54.36.149.48'),
(2192, 23, 4, 2023, 1, 1, '54.36.148.98'),
(2193, 23, 4, 2023, 1, 1, '54.36.148.19'),
(2194, 23, 4, 2023, 1, 1, '54.36.149.34'),
(2195, 23, 4, 2023, 1, 1, '54.36.148.193'),
(2196, 23, 4, 2023, 1, 1, '54.36.148.0'),
(2197, 24, 4, 2023, 1, 1, '54.36.149.25'),
(2198, 24, 4, 2023, 1, 1, '54.36.149.82'),
(2199, 24, 4, 2023, 1, 1, '66.249.64.188'),
(2200, 24, 4, 2023, 1, 1, '66.249.64.186'),
(2201, 25, 4, 2023, 1, 2, '66.249.64.186'),
(2202, 25, 4, 2023, 1, 1, '17.241.75.88'),
(2203, 25, 4, 2023, 1, 1, '66.249.64.184'),
(2204, 25, 4, 2023, 1, 1, '87.236.176.240'),
(2205, 26, 4, 2023, 1, 2, '40.77.167.225'),
(2206, 26, 4, 2023, 1, 1, '216.244.66.230'),
(2207, 26, 4, 2023, 1, 1, '66.249.64.186'),
(2208, 26, 4, 2023, 1, 1, '54.36.149.82'),
(2209, 27, 4, 2023, 1, 1, '54.36.148.108'),
(2210, 27, 4, 2023, 1, 2, '40.77.167.225'),
(2211, 27, 4, 2023, 1, 2, '40.77.167.222'),
(2212, 27, 4, 2023, 1, 1, '216.244.66.230'),
(2213, 27, 4, 2023, 1, 1, '66.249.64.188'),
(2214, 27, 4, 2023, 1, 20, '46.1.12.141'),
(2215, 28, 4, 2023, 1, 1, '54.36.148.62'),
(2216, 28, 4, 2023, 1, 1, '54.36.148.155'),
(2217, 28, 4, 2023, 1, 1, '216.244.66.230'),
(2218, 28, 4, 2023, 1, 3, '40.77.167.197'),
(2219, 28, 4, 2023, 1, 1, '54.36.148.45'),
(2220, 28, 4, 2023, 1, 1, '54.36.148.43'),
(2221, 28, 4, 2023, 1, 1, '54.36.148.22'),
(2222, 28, 4, 2023, 1, 1, '54.36.148.115'),
(2223, 28, 4, 2023, 1, 1, '66.249.74.122'),
(2224, 28, 4, 2023, 1, 1, '54.36.148.234'),
(2225, 28, 4, 2023, 1, 1, '40.77.167.225'),
(2226, 28, 4, 2023, 1, 1, '54.36.149.67'),
(2227, 28, 4, 2023, 1, 1, '54.36.149.59'),
(2228, 28, 4, 2023, 1, 1, '167.94.138.126'),
(2229, 28, 4, 2023, 1, 1, '54.36.149.49'),
(2230, 28, 4, 2023, 1, 1, '54.36.148.246'),
(2231, 28, 4, 2023, 1, 1, '54.36.148.219'),
(2232, 28, 4, 2023, 1, 1, '35.211.149.156'),
(2233, 28, 4, 2023, 1, 1, '66.249.64.186'),
(2234, 28, 4, 2023, 1, 1, '54.36.148.46'),
(2235, 28, 4, 2023, 1, 1, '66.249.64.188'),
(2236, 29, 4, 2023, 1, 2, '66.249.64.186'),
(2237, 29, 4, 2023, 1, 1, '54.36.148.134'),
(2238, 29, 4, 2023, 1, 1, '54.36.148.151'),
(2239, 29, 4, 2023, 1, 1, '216.244.66.230'),
(2240, 29, 4, 2023, 1, 1, '54.36.148.168'),
(2241, 29, 4, 2023, 1, 1, '54.36.148.160'),
(2242, 29, 4, 2023, 1, 1, '54.36.149.98'),
(2243, 29, 4, 2023, 1, 1, '66.249.64.188'),
(2244, 29, 4, 2023, 1, 1, '54.36.148.44'),
(2245, 29, 4, 2023, 1, 1, '87.236.176.139'),
(2246, 29, 4, 2023, 1, 1, '54.36.148.150'),
(2247, 29, 4, 2023, 1, 2, '40.77.167.222'),
(2248, 29, 4, 2023, 1, 1, '54.36.149.86'),
(2249, 29, 4, 2023, 1, 1, '54.36.148.145'),
(2250, 29, 4, 2023, 1, 1, '54.36.148.61'),
(2251, 29, 4, 2023, 1, 1, '54.36.148.62'),
(2252, 30, 4, 2023, 1, 1, '54.36.148.227'),
(2253, 30, 4, 2023, 1, 1, '54.36.149.25'),
(2254, 30, 4, 2023, 1, 1, '216.244.66.230'),
(2255, 30, 4, 2023, 1, 1, '66.249.64.186'),
(2256, 30, 4, 2023, 1, 1, '54.36.148.252'),
(2257, 30, 4, 2023, 1, 1, '54.36.148.162'),
(2258, 30, 4, 2023, 1, 1, '54.36.148.103'),
(2259, 30, 4, 2023, 1, 2, '66.249.64.184'),
(2260, 30, 4, 2023, 1, 1, '54.36.148.96'),
(2261, 30, 4, 2023, 1, 1, '40.77.167.225'),
(2262, 30, 4, 2023, 1, 1, '54.36.148.246'),
(2263, 30, 4, 2023, 1, 5, '46.1.12.141'),
(2264, 30, 4, 2023, 1, 1, '66.249.64.188'),
(2265, 1, 5, 2023, 1, 1, '216.244.66.230'),
(2266, 1, 5, 2023, 1, 1, '17.241.227.74'),
(2267, 1, 5, 2023, 1, 1, '54.36.149.106'),
(2268, 1, 5, 2023, 1, 1, '207.46.13.217'),
(2269, 2, 5, 2023, 1, 3, '52.167.144.174'),
(2270, 2, 5, 2023, 1, 1, '216.244.66.230'),
(2271, 2, 5, 2023, 1, 1, '87.236.176.60'),
(2272, 2, 5, 2023, 1, 1, '54.36.149.21'),
(2273, 2, 5, 2023, 1, 1, '66.249.66.34'),
(2274, 3, 5, 2023, 1, 2, '52.167.144.174'),
(2275, 3, 5, 2023, 1, 1, '216.244.66.230'),
(2276, 3, 5, 2023, 1, 1, '52.51.17.237'),
(2277, 3, 5, 2023, 1, 1, '54.36.149.54'),
(2278, 4, 5, 2023, 1, 1, '216.244.66.230'),
(2279, 4, 5, 2023, 1, 1, '54.36.148.182'),
(2280, 4, 5, 2023, 1, 1, '54.36.148.60'),
(2281, 4, 5, 2023, 1, 1, '54.36.148.76'),
(2282, 4, 5, 2023, 1, 1, '54.36.148.36'),
(2283, 4, 5, 2023, 1, 2, '54.36.148.10'),
(2284, 4, 5, 2023, 1, 1, '54.36.149.62'),
(2285, 4, 5, 2023, 1, 1, '54.36.148.139'),
(2286, 4, 5, 2023, 1, 1, '54.36.148.200'),
(2287, 4, 5, 2023, 1, 1, '54.36.148.240'),
(2288, 4, 5, 2023, 1, 1, '54.36.148.140'),
(2289, 4, 5, 2023, 1, 1, '54.36.148.93'),
(2290, 4, 5, 2023, 1, 1, '54.36.148.232'),
(2291, 4, 5, 2023, 1, 1, '54.36.148.163'),
(2292, 4, 5, 2023, 1, 1, '54.36.148.28'),
(2293, 4, 5, 2023, 1, 1, '54.36.148.56'),
(2294, 4, 5, 2023, 1, 1, '54.36.148.217'),
(2295, 4, 5, 2023, 1, 1, '54.36.149.69'),
(2296, 4, 5, 2023, 1, 1, '54.36.148.42'),
(2297, 4, 5, 2023, 1, 1, '54.36.148.145'),
(2298, 4, 5, 2023, 1, 1, '54.36.149.0'),
(2299, 4, 5, 2023, 1, 1, '40.77.167.225'),
(2300, 4, 5, 2023, 1, 1, '54.36.149.93'),
(2301, 5, 5, 2023, 1, 1, '54.36.148.209'),
(2302, 5, 5, 2023, 1, 1, '216.244.66.230'),
(2303, 5, 5, 2023, 1, 1, '51.158.66.83'),
(2304, 5, 5, 2023, 1, 1, '51.158.108.61'),
(2305, 5, 5, 2023, 1, 1, '66.249.76.251'),
(2306, 5, 5, 2023, 1, 1, '87.236.176.84'),
(2307, 5, 5, 2023, 1, 2, '66.249.66.35'),
(2308, 6, 5, 2023, 1, 6, '216.244.66.230'),
(2309, 6, 5, 2023, 1, 1, '66.249.66.68'),
(2310, 6, 5, 2023, 1, 1, '66.249.66.35'),
(2311, 6, 5, 2023, 1, 1, '40.77.167.225'),
(2312, 7, 5, 2023, 1, 1, '66.249.66.13'),
(2313, 7, 5, 2023, 1, 1, '66.249.66.67'),
(2314, 7, 5, 2023, 1, 2, '66.249.66.68'),
(2315, 7, 5, 2023, 1, 2, '66.249.66.66'),
(2316, 7, 5, 2023, 1, 6, '216.244.66.230'),
(2317, 7, 5, 2023, 1, 1, '54.36.148.92'),
(2318, 8, 5, 2023, 1, 2, '66.249.64.186'),
(2319, 8, 5, 2023, 1, 1, '66.249.64.188'),
(2320, 8, 5, 2023, 1, 3, '66.249.64.184'),
(2321, 8, 5, 2023, 1, 15, '216.244.66.230'),
(2322, 9, 5, 2023, 1, 1, '52.167.144.174'),
(2323, 9, 5, 2023, 1, 1, '216.244.66.230'),
(2324, 9, 5, 2023, 1, 1, '54.36.148.197'),
(2325, 9, 5, 2023, 1, 3, '43.156.236.103'),
(2326, 9, 5, 2023, 1, 1, '66.249.66.66'),
(2327, 9, 5, 2023, 1, 1, '45.137.195.205'),
(2328, 9, 5, 2023, 1, 3, '172.104.176.248'),
(2329, 9, 5, 2023, 1, 3, '146.190.98.165'),
(2330, 9, 5, 2023, 1, 3, '139.59.230.191'),
(2331, 9, 5, 2023, 1, 3, '172.104.102.196'),
(2332, 9, 5, 2023, 1, 1, '65.109.163.80'),
(2333, 9, 5, 2023, 1, 1, '142.147.89.235'),
(2334, 9, 5, 2023, 1, 2, '94.46.220.96'),
(2335, 9, 5, 2023, 1, 2, '216.131.88.4'),
(2336, 9, 5, 2023, 1, 2, '87.249.139.227'),
(2337, 9, 5, 2023, 1, 2, '199.217.105.242'),
(2338, 9, 5, 2023, 1, 2, '212.102.35.143'),
(2339, 9, 5, 2023, 1, 2, '128.90.183.70'),
(2340, 9, 5, 2023, 1, 2, '45.88.97.247'),
(2341, 9, 5, 2023, 1, 2, '197.242.157.255'),
(2342, 9, 5, 2023, 1, 1, '195.211.77.140'),
(2343, 9, 5, 2023, 1, 1, '54.161.190.230'),
(2344, 9, 5, 2023, 1, 1, '170.64.190.167'),
(2345, 9, 5, 2023, 1, 1, '170.64.154.140'),
(2346, 9, 5, 2023, 1, 1, '51.81.167.146'),
(2347, 9, 5, 2023, 1, 1, '207.46.13.216'),
(2348, 9, 5, 2023, 1, 1, '133.242.140.127'),
(2349, 9, 5, 2023, 1, 1, '133.242.174.119'),
(2350, 10, 5, 2023, 1, 1, '47.242.105.176'),
(2351, 10, 5, 2023, 1, 1, '54.36.148.239'),
(2352, 10, 5, 2023, 1, 1, '39.110.218.101'),
(2353, 10, 5, 2023, 1, 1, '47.88.87.97'),
(2354, 10, 5, 2023, 1, 1, '47.254.85.182'),
(2355, 10, 5, 2023, 1, 1, '157.55.39.210'),
(2356, 10, 5, 2023, 1, 4, '216.244.66.230'),
(2357, 10, 5, 2023, 1, 1, '52.167.144.174'),
(2358, 11, 5, 2023, 1, 4, '34.142.222.114'),
(2359, 11, 5, 2023, 1, 1, '66.249.69.24'),
(2360, 11, 5, 2023, 1, 1, '34.245.50.162'),
(2361, 11, 5, 2023, 1, 1, '63.33.209.238'),
(2362, 11, 5, 2023, 1, 1, '159.89.224.88'),
(2363, 11, 5, 2023, 1, 1, '139.59.5.226'),
(2364, 12, 5, 2023, 1, 1, '18.135.101.111'),
(2365, 12, 5, 2023, 1, 1, '54.36.149.107'),
(2366, 12, 5, 2023, 1, 1, '52.167.144.174'),
(2367, 12, 5, 2023, 1, 1, '40.77.167.107'),
(2368, 12, 5, 2023, 1, 1, '66.249.66.67'),
(2369, 12, 5, 2023, 1, 1, '36.99.136.138'),
(2370, 12, 5, 2023, 1, 1, '54.36.148.64'),
(2371, 12, 5, 2023, 1, 1, '54.36.149.64'),
(2372, 12, 5, 2023, 1, 1, '66.249.66.66'),
(2373, 12, 5, 2023, 1, 1, '54.36.148.66'),
(2374, 12, 5, 2023, 1, 1, '157.230.214.136'),
(2375, 12, 5, 2023, 1, 1, '68.183.15.17'),
(2376, 12, 5, 2023, 1, 1, '143.198.152.250'),
(2377, 12, 5, 2023, 1, 1, '54.36.149.106'),
(2378, 12, 5, 2023, 1, 1, '54.36.148.2'),
(2379, 12, 5, 2023, 1, 1, '54.36.149.28'),
(2380, 12, 5, 2023, 1, 1, '54.36.148.77'),
(2381, 12, 5, 2023, 1, 1, '54.36.148.102'),
(2382, 12, 5, 2023, 1, 1, '54.36.148.143'),
(2383, 13, 5, 2023, 1, 1, '54.36.148.79'),
(2384, 13, 5, 2023, 1, 1, '17.241.219.154'),
(2385, 13, 5, 2023, 1, 1, '54.36.148.220'),
(2386, 13, 5, 2023, 1, 1, '54.36.148.45'),
(2387, 13, 5, 2023, 1, 1, '54.36.148.218'),
(2388, 13, 5, 2023, 1, 1, '54.36.149.78'),
(2389, 13, 5, 2023, 1, 1, '54.36.149.105'),
(2390, 13, 5, 2023, 1, 1, '54.36.148.15'),
(2391, 13, 5, 2023, 1, 1, '66.249.69.28'),
(2392, 13, 5, 2023, 1, 3, '66.249.69.24'),
(2393, 13, 5, 2023, 1, 3, '207.46.13.216'),
(2394, 13, 5, 2023, 1, 1, '51.83.238.159'),
(2395, 13, 5, 2023, 1, 1, '17.241.75.17'),
(2396, 13, 5, 2023, 1, 1, '170.64.171.0'),
(2397, 13, 5, 2023, 1, 1, '24.199.114.170'),
(2398, 13, 5, 2023, 1, 1, '139.59.14.93'),
(2399, 13, 5, 2023, 1, 1, '66.249.69.26'),
(2400, 14, 5, 2023, 1, 1, '66.249.69.26'),
(2401, 14, 5, 2023, 1, 3, '66.249.69.28'),
(2402, 14, 5, 2023, 1, 2, '207.46.13.216'),
(2403, 14, 5, 2023, 1, 1, '44.226.207.119'),
(2404, 14, 5, 2023, 1, 1, '54.36.148.246'),
(2405, 15, 5, 2023, 1, 1, '54.36.148.10'),
(2406, 15, 5, 2023, 1, 1, '54.36.149.104');
INSERT INTO `hit` (`id`, `gun`, `ay`, `yil`, `simdi`, `sayac`, `ip`) VALUES
(2407, 15, 5, 2023, 1, 1, '54.36.149.72'),
(2408, 15, 5, 2023, 1, 1, '54.36.148.200'),
(2409, 15, 5, 2023, 1, 1, '40.77.167.107'),
(2410, 15, 5, 2023, 1, 1, '54.36.148.121'),
(2411, 15, 5, 2023, 1, 1, '5.75.178.27'),
(2412, 15, 5, 2023, 1, 1, '146.190.120.92'),
(2413, 15, 5, 2023, 1, 1, '157.230.85.184'),
(2414, 15, 5, 2023, 1, 1, '64.227.148.61'),
(2415, 15, 5, 2023, 1, 1, '64.227.182.170'),
(2416, 15, 5, 2023, 1, 1, '3.70.172.57'),
(2417, 16, 5, 2023, 1, 1, '17.241.219.167'),
(2418, 16, 5, 2023, 1, 1, '40.77.167.107'),
(2419, 16, 5, 2023, 1, 1, '40.77.167.199'),
(2420, 16, 5, 2023, 1, 1, '54.36.148.97'),
(2421, 16, 5, 2023, 1, 1, '54.36.148.42'),
(2422, 16, 5, 2023, 1, 1, '54.36.148.173'),
(2423, 16, 5, 2023, 1, 1, '54.36.149.16'),
(2424, 16, 5, 2023, 1, 1, '54.36.148.108'),
(2425, 16, 5, 2023, 1, 1, '54.36.148.230'),
(2426, 16, 5, 2023, 1, 1, '54.36.148.240'),
(2427, 16, 5, 2023, 1, 1, '54.36.148.6'),
(2428, 16, 5, 2023, 1, 1, '54.36.148.155'),
(2429, 16, 5, 2023, 1, 1, '54.36.148.193'),
(2430, 17, 5, 2023, 1, 1, '54.36.148.21'),
(2431, 17, 5, 2023, 1, 1, '40.77.167.199'),
(2432, 17, 5, 2023, 1, 1, '17.241.75.58'),
(2433, 17, 5, 2023, 1, 1, '207.46.13.216'),
(2434, 18, 5, 2023, 1, 1, '40.77.167.199'),
(2435, 18, 5, 2023, 1, 1, '54.36.148.1'),
(2436, 18, 5, 2023, 1, 1, '66.249.79.251'),
(2437, 18, 5, 2023, 1, 1, '207.46.13.216'),
(2438, 19, 5, 2023, 1, 2, '207.46.13.216'),
(2439, 19, 5, 2023, 1, 1, '54.36.149.20'),
(2440, 19, 5, 2023, 1, 2, '40.77.167.177'),
(2441, 20, 5, 2023, 1, 2, '40.77.167.177'),
(2442, 20, 5, 2023, 1, 1, '54.36.148.241'),
(2443, 20, 5, 2023, 1, 1, '54.36.149.92'),
(2444, 20, 5, 2023, 1, 1, '54.36.148.37'),
(2445, 20, 5, 2023, 1, 1, '54.36.148.127'),
(2446, 20, 5, 2023, 1, 1, '54.36.148.125'),
(2447, 20, 5, 2023, 1, 1, '54.36.149.32'),
(2448, 20, 5, 2023, 1, 1, '85.103.106.59'),
(2449, 20, 5, 2023, 1, 1, '66.249.64.188'),
(2450, 21, 5, 2023, 1, 1, '66.249.64.186'),
(2451, 21, 5, 2023, 1, 1, '87.236.176.205'),
(2452, 21, 5, 2023, 1, 1, '66.249.64.188'),
(2453, 21, 5, 2023, 1, 1, '66.249.69.26'),
(2454, 21, 5, 2023, 1, 1, '66.249.69.24'),
(2455, 21, 5, 2023, 1, 1, '216.244.66.230'),
(2456, 21, 5, 2023, 1, 2, '54.36.148.203'),
(2457, 21, 5, 2023, 1, 1, '54.36.148.12'),
(2458, 21, 5, 2023, 1, 1, '54.36.149.46'),
(2459, 21, 5, 2023, 1, 1, '54.36.148.153'),
(2460, 21, 5, 2023, 1, 1, '54.36.148.32'),
(2461, 21, 5, 2023, 1, 1, '54.36.148.75'),
(2462, 21, 5, 2023, 1, 1, '54.36.148.68'),
(2463, 21, 5, 2023, 1, 1, '54.36.149.87'),
(2464, 21, 5, 2023, 1, 1, '54.36.148.206'),
(2465, 21, 5, 2023, 1, 1, '54.36.148.38'),
(2466, 21, 5, 2023, 1, 2, '54.36.148.217'),
(2467, 21, 5, 2023, 1, 1, '54.36.149.43'),
(2468, 21, 5, 2023, 1, 1, '54.36.148.61'),
(2469, 21, 5, 2023, 1, 1, '54.36.148.63'),
(2470, 21, 5, 2023, 1, 1, '54.36.148.163'),
(2471, 21, 5, 2023, 1, 1, '54.36.148.158'),
(2472, 21, 5, 2023, 1, 1, '54.36.148.28'),
(2473, 21, 5, 2023, 1, 1, '54.36.148.242'),
(2474, 21, 5, 2023, 1, 1, '54.36.149.17'),
(2475, 21, 5, 2023, 1, 1, '54.36.149.84'),
(2476, 21, 5, 2023, 1, 1, '54.36.148.119'),
(2477, 21, 5, 2023, 1, 1, '54.36.148.254'),
(2478, 21, 5, 2023, 1, 1, '54.36.149.56'),
(2479, 21, 5, 2023, 1, 1, '54.36.148.62'),
(2480, 21, 5, 2023, 1, 1, '54.36.148.125'),
(2481, 21, 5, 2023, 1, 1, '54.36.149.52'),
(2482, 21, 5, 2023, 1, 1, '54.36.148.139'),
(2483, 21, 5, 2023, 1, 1, '54.36.148.194'),
(2484, 21, 5, 2023, 1, 1, '54.36.148.80'),
(2485, 22, 5, 2023, 1, 1, '54.36.148.36'),
(2486, 22, 5, 2023, 1, 1, '54.36.148.108'),
(2487, 22, 5, 2023, 1, 1, '54.36.149.31'),
(2488, 22, 5, 2023, 1, 1, '66.249.69.26'),
(2489, 22, 5, 2023, 1, 1, '54.36.149.6'),
(2490, 22, 5, 2023, 1, 1, '54.36.148.164'),
(2491, 22, 5, 2023, 1, 1, '54.36.148.149'),
(2492, 22, 5, 2023, 1, 1, '17.241.227.234'),
(2493, 22, 5, 2023, 1, 1, '54.36.148.43'),
(2494, 22, 5, 2023, 1, 1, '66.249.66.66'),
(2495, 22, 5, 2023, 1, 1, '54.36.148.233'),
(2496, 23, 5, 2023, 1, 1, '54.36.149.11'),
(2497, 23, 5, 2023, 1, 2, '64.225.71.228'),
(2498, 23, 5, 2023, 1, 2, '66.249.66.66'),
(2499, 23, 5, 2023, 1, 1, '66.249.66.67'),
(2500, 23, 5, 2023, 1, 1, '17.241.227.10'),
(2501, 23, 5, 2023, 1, 1, '54.36.148.207'),
(2502, 23, 5, 2023, 1, 1, '159.203.3.0'),
(2503, 23, 5, 2023, 1, 1, '64.227.38.123'),
(2504, 24, 5, 2023, 1, 1, '34.207.112.129'),
(2505, 24, 5, 2023, 1, 1, '34.207.112.129'),
(2506, 24, 5, 2023, 1, 1, '207.46.13.208'),
(2507, 25, 5, 2023, 1, 1, '207.46.13.216'),
(2508, 25, 5, 2023, 1, 1, '18.232.179.134'),
(2509, 26, 5, 2023, 1, 1, '51.15.205.3'),
(2510, 26, 5, 2023, 1, 1, '184.174.44.176'),
(2511, 27, 5, 2023, 1, 1, '157.55.39.210'),
(2512, 27, 5, 2023, 1, 1, '54.237.222.12'),
(2513, 27, 5, 2023, 1, 1, '66.249.74.124'),
(2514, 28, 5, 2023, 1, 1, '40.77.167.251'),
(2515, 29, 5, 2023, 1, 2, '207.46.13.216'),
(2516, 29, 5, 2023, 1, 1, '66.249.74.122'),
(2517, 29, 5, 2023, 1, 1, '54.36.148.249'),
(2518, 31, 5, 2023, 1, 1, '40.77.167.251'),
(2519, 31, 5, 2023, 1, 1, '146.59.52.85'),
(2520, 31, 5, 2023, 1, 1, '54.36.148.189'),
(2521, 31, 5, 2023, 1, 1, '207.46.13.216'),
(2522, 31, 5, 2023, 1, 1, '40.77.167.224'),
(2523, 31, 5, 2023, 1, 1, '66.249.74.122'),
(2524, 1, 6, 2023, 1, 1, '51.222.253.3'),
(2525, 1, 6, 2023, 1, 2, '51.222.253.14'),
(2526, 1, 6, 2023, 1, 1, '40.77.167.251'),
(2527, 1, 6, 2023, 1, 2, '51.222.253.5'),
(2528, 1, 6, 2023, 1, 1, '51.222.253.19'),
(2529, 1, 6, 2023, 1, 1, '51.222.253.4'),
(2530, 1, 6, 2023, 1, 2, '51.222.253.8'),
(2531, 1, 6, 2023, 1, 1, '51.222.253.10'),
(2532, 1, 6, 2023, 1, 1, '51.222.253.16'),
(2533, 1, 6, 2023, 1, 1, '51.222.253.20'),
(2534, 2, 6, 2023, 1, 1, '54.36.149.34'),
(2535, 2, 6, 2023, 1, 1, '54.36.148.18'),
(2536, 2, 6, 2023, 1, 1, '54.36.149.97'),
(2537, 2, 6, 2023, 1, 1, '54.36.148.55'),
(2538, 2, 6, 2023, 1, 1, '54.36.148.164'),
(2539, 2, 6, 2023, 1, 1, '54.36.148.134'),
(2540, 2, 6, 2023, 1, 1, '87.236.176.250'),
(2541, 2, 6, 2023, 1, 1, '207.46.13.216'),
(2542, 2, 6, 2023, 1, 2, '66.249.64.184'),
(2543, 2, 6, 2023, 1, 2, '52.167.144.70'),
(2544, 2, 6, 2023, 1, 1, '66.249.64.188'),
(2545, 2, 6, 2023, 1, 1, '51.222.253.17'),
(2546, 2, 6, 2023, 1, 1, '51.222.253.9'),
(2547, 2, 6, 2023, 1, 1, '51.222.253.12'),
(2548, 2, 6, 2023, 1, 1, '66.249.72.13'),
(2549, 2, 6, 2023, 1, 1, '51.222.253.3'),
(2550, 2, 6, 2023, 1, 1, '51.222.253.16'),
(2551, 2, 6, 2023, 1, 1, '87.236.176.231'),
(2552, 2, 6, 2023, 1, 1, '51.222.253.18'),
(2553, 2, 6, 2023, 1, 1, '51.222.253.11'),
(2554, 3, 6, 2023, 1, 1, '207.46.13.216'),
(2555, 3, 6, 2023, 1, 1, '51.255.62.15'),
(2556, 3, 6, 2023, 1, 1, '51.255.62.5'),
(2557, 3, 6, 2023, 1, 1, '51.255.62.4'),
(2558, 3, 6, 2023, 1, 1, '51.255.62.7'),
(2559, 3, 6, 2023, 1, 1, '51.254.49.100'),
(2560, 3, 6, 2023, 1, 1, '51.254.49.99'),
(2561, 3, 6, 2023, 1, 1, '54.36.148.73'),
(2562, 4, 6, 2023, 1, 1, '207.46.13.216'),
(2563, 4, 6, 2023, 1, 1, '17.241.227.123'),
(2564, 4, 6, 2023, 1, 1, '87.236.176.139'),
(2565, 4, 6, 2023, 1, 1, '52.167.144.23'),
(2566, 4, 6, 2023, 1, 1, '34.240.74.116'),
(2567, 5, 6, 2023, 1, 1, '54.36.149.65'),
(2568, 5, 6, 2023, 1, 1, '52.167.144.25'),
(2569, 5, 6, 2023, 1, 1, '17.241.75.9'),
(2570, 5, 6, 2023, 1, 1, '66.249.64.186'),
(2571, 6, 6, 2023, 1, 1, '54.195.5.221'),
(2572, 6, 6, 2023, 1, 1, '35.212.72.131'),
(2573, 6, 6, 2023, 1, 1, '66.249.64.68'),
(2574, 6, 6, 2023, 1, 1, '3.252.25.58'),
(2575, 6, 6, 2023, 1, 1, '34.238.194.206'),
(2576, 6, 6, 2023, 1, 1, '54.36.149.71'),
(2577, 6, 6, 2023, 1, 1, '54.36.148.183'),
(2578, 6, 6, 2023, 1, 1, '54.36.148.38'),
(2579, 7, 6, 2023, 1, 1, '106.75.132.214'),
(2580, 7, 6, 2023, 1, 1, '157.55.39.239'),
(2581, 7, 6, 2023, 1, 3, '162.55.139.45'),
(2582, 7, 6, 2023, 1, 1, '17.241.227.232'),
(2583, 7, 6, 2023, 1, 1, '207.46.13.216'),
(2584, 7, 6, 2023, 1, 2, '106.75.134.172'),
(2585, 8, 6, 2023, 1, 3, '107.174.45.103'),
(2586, 8, 6, 2023, 1, 1, '54.36.148.166'),
(2587, 8, 6, 2023, 1, 1, '54.36.149.49'),
(2588, 8, 6, 2023, 1, 2, '54.36.148.155'),
(2589, 8, 6, 2023, 1, 1, '54.36.148.143'),
(2590, 8, 6, 2023, 1, 1, '54.36.149.16'),
(2591, 8, 6, 2023, 1, 1, '54.36.149.53'),
(2592, 8, 6, 2023, 1, 1, '54.36.148.0'),
(2593, 8, 6, 2023, 1, 1, '54.36.148.16'),
(2594, 8, 6, 2023, 1, 1, '54.36.149.85'),
(2595, 8, 6, 2023, 1, 1, '54.36.149.29'),
(2596, 8, 6, 2023, 1, 1, '54.36.148.15'),
(2597, 8, 6, 2023, 1, 1, '54.36.148.59'),
(2598, 8, 6, 2023, 1, 1, '54.36.148.124'),
(2599, 8, 6, 2023, 1, 1, '54.36.148.70'),
(2600, 8, 6, 2023, 1, 1, '54.36.148.235'),
(2601, 8, 6, 2023, 1, 1, '54.36.148.66'),
(2602, 8, 6, 2023, 1, 1, '54.36.149.65'),
(2603, 8, 6, 2023, 1, 1, '54.36.148.245'),
(2604, 8, 6, 2023, 1, 1, '54.36.149.107'),
(2605, 8, 6, 2023, 1, 1, '54.36.148.67'),
(2606, 8, 6, 2023, 1, 1, '54.36.148.208'),
(2607, 8, 6, 2023, 1, 1, '54.36.149.66'),
(2608, 8, 6, 2023, 1, 1, '54.36.148.213'),
(2609, 8, 6, 2023, 1, 1, '54.36.148.131'),
(2610, 8, 6, 2023, 1, 1, '54.36.148.92'),
(2611, 8, 6, 2023, 1, 1, '54.36.149.2'),
(2612, 8, 6, 2023, 1, 1, '54.36.148.179'),
(2613, 8, 6, 2023, 1, 1, '3.90.229.155'),
(2614, 9, 6, 2023, 1, 1, '20.15.133.160'),
(2615, 9, 6, 2023, 1, 1, '66.249.64.173'),
(2616, 9, 6, 2023, 1, 1, '40.77.167.254'),
(2617, 9, 6, 2023, 1, 1, '54.36.148.84'),
(2618, 10, 6, 2023, 1, 1, '66.249.66.67'),
(2619, 10, 6, 2023, 1, 1, '52.167.144.25'),
(2620, 10, 6, 2023, 1, 1, '54.36.149.107'),
(2621, 11, 6, 2023, 1, 1, '66.249.64.173'),
(2622, 11, 6, 2023, 1, 1, '17.241.219.172'),
(2623, 11, 6, 2023, 1, 1, '54.36.148.111'),
(2624, 11, 6, 2023, 1, 1, '54.36.148.39'),
(2625, 11, 6, 2023, 1, 1, '54.36.148.176'),
(2626, 11, 6, 2023, 1, 1, '54.36.148.232'),
(2627, 12, 6, 2023, 1, 1, '54.36.148.116'),
(2628, 12, 6, 2023, 1, 1, '54.36.149.41'),
(2629, 12, 6, 2023, 1, 1, '54.36.148.241'),
(2630, 12, 6, 2023, 1, 3, '207.46.13.216'),
(2631, 12, 6, 2023, 1, 1, '54.36.149.29'),
(2632, 12, 6, 2023, 1, 1, '146.59.69.71'),
(2633, 13, 6, 2023, 1, 1, '54.36.148.130'),
(2634, 13, 6, 2023, 1, 1, '54.36.148.214'),
(2635, 13, 6, 2023, 1, 1, '54.36.148.233'),
(2636, 13, 6, 2023, 1, 1, '54.36.148.161'),
(2637, 13, 6, 2023, 1, 1, '54.36.149.48'),
(2638, 13, 6, 2023, 1, 1, '54.36.148.90'),
(2639, 13, 6, 2023, 1, 1, '54.36.148.73'),
(2640, 13, 6, 2023, 1, 1, '54.36.148.1'),
(2641, 13, 6, 2023, 1, 1, '54.36.149.101'),
(2642, 13, 6, 2023, 1, 1, '54.36.149.58'),
(2643, 13, 6, 2023, 1, 1, '54.36.148.227'),
(2644, 13, 6, 2023, 1, 1, '54.36.149.39'),
(2645, 13, 6, 2023, 1, 1, '54.36.149.19'),
(2646, 14, 6, 2023, 1, 1, '54.36.148.188'),
(2647, 14, 6, 2023, 1, 1, '54.36.148.122'),
(2648, 14, 6, 2023, 1, 1, '46.1.12.97'),
(2649, 14, 6, 2023, 1, 1, '207.46.13.216'),
(2650, 14, 6, 2023, 1, 1, '54.36.149.87'),
(2651, 14, 6, 2023, 1, 1, '54.36.148.76'),
(2652, 15, 6, 2023, 1, 1, '207.46.13.216'),
(2653, 15, 6, 2023, 1, 2, '40.77.167.224'),
(2654, 16, 6, 2023, 1, 2, '40.77.167.234'),
(2655, 16, 6, 2023, 1, 1, '40.77.167.190'),
(2656, 16, 6, 2023, 1, 1, '205.210.31.243'),
(2657, 17, 6, 2023, 1, 1, '205.210.31.157'),
(2658, 17, 6, 2023, 1, 1, '198.235.24.144'),
(2659, 17, 6, 2023, 1, 1, '198.235.24.160'),
(2660, 17, 6, 2023, 1, 1, '205.210.31.149'),
(2661, 17, 6, 2023, 1, 2, '207.46.13.217'),
(2662, 18, 6, 2023, 1, 1, '205.210.31.160'),
(2663, 18, 6, 2023, 1, 1, '66.249.64.171'),
(2664, 18, 6, 2023, 1, 1, '205.210.31.4'),
(2665, 19, 6, 2023, 1, 2, '147.182.154.160'),
(2666, 19, 6, 2023, 1, 1, '205.210.31.160'),
(2667, 19, 6, 2023, 1, 1, '54.36.148.169'),
(2668, 19, 6, 2023, 1, 1, '66.249.66.66'),
(2669, 20, 6, 2023, 1, 1, '54.36.148.155'),
(2670, 20, 6, 2023, 1, 1, '54.36.149.2'),
(2671, 20, 6, 2023, 1, 1, '54.36.148.21'),
(2672, 20, 6, 2023, 1, 1, '66.249.66.36'),
(2673, 20, 6, 2023, 1, 1, '54.36.148.229'),
(2674, 20, 6, 2023, 1, 1, '54.36.148.80'),
(2675, 20, 6, 2023, 1, 1, '54.36.148.249'),
(2676, 20, 6, 2023, 1, 1, '54.36.149.59'),
(2677, 20, 6, 2023, 1, 1, '3.250.59.191'),
(2678, 20, 6, 2023, 1, 1, '54.36.148.61'),
(2679, 20, 6, 2023, 1, 1, '40.77.167.92'),
(2680, 20, 6, 2023, 1, 1, '66.249.66.66'),
(2681, 21, 6, 2023, 1, 1, '3.120.246.183'),
(2682, 21, 6, 2023, 1, 1, '54.36.148.190'),
(2683, 21, 6, 2023, 1, 1, '17.241.219.144'),
(2684, 21, 6, 2023, 1, 3, '40.77.167.157'),
(2685, 21, 6, 2023, 1, 1, '54.36.148.41'),
(2686, 21, 6, 2023, 1, 1, '54.36.148.145'),
(2687, 21, 6, 2023, 1, 1, '54.36.149.90'),
(2688, 21, 6, 2023, 1, 1, '54.36.148.222'),
(2689, 21, 6, 2023, 1, 1, '54.36.148.57'),
(2690, 21, 6, 2023, 1, 1, '205.210.31.4'),
(2691, 21, 6, 2023, 1, 1, '54.36.148.29'),
(2692, 21, 6, 2023, 1, 1, '54.36.148.38'),
(2693, 21, 6, 2023, 1, 1, '54.36.148.173'),
(2694, 21, 6, 2023, 1, 1, '54.36.148.155'),
(2695, 21, 6, 2023, 1, 1, '54.36.148.198'),
(2696, 22, 6, 2023, 1, 1, '54.36.149.17'),
(2697, 22, 6, 2023, 1, 1, '54.36.148.193'),
(2698, 22, 6, 2023, 1, 1, '54.36.148.122'),
(2699, 22, 6, 2023, 1, 1, '54.36.149.91'),
(2700, 22, 6, 2023, 1, 1, '54.36.149.45'),
(2701, 22, 6, 2023, 1, 1, '54.36.148.94'),
(2702, 22, 6, 2023, 1, 1, '17.241.219.212'),
(2703, 22, 6, 2023, 1, 1, '89.46.223.134'),
(2704, 22, 6, 2023, 1, 1, '54.36.148.114'),
(2705, 23, 6, 2023, 1, 1, '66.249.66.68'),
(2706, 23, 6, 2023, 1, 1, '66.249.66.67'),
(2707, 23, 6, 2023, 1, 1, '87.236.176.153'),
(2708, 24, 6, 2023, 1, 1, '17.241.219.176'),
(2709, 24, 6, 2023, 1, 1, '198.235.24.157'),
(2710, 24, 6, 2023, 1, 1, '198.235.24.156'),
(2711, 24, 6, 2023, 1, 1, '17.241.219.20'),
(2712, 25, 6, 2023, 1, 1, '54.36.148.202'),
(2713, 26, 6, 2023, 1, 2, '54.36.148.215'),
(2714, 26, 6, 2023, 1, 1, '54.36.148.176'),
(2715, 26, 6, 2023, 1, 1, '54.36.149.3'),
(2716, 26, 6, 2023, 1, 1, '54.36.148.142'),
(2717, 26, 6, 2023, 1, 1, '54.36.148.156'),
(2718, 26, 6, 2023, 1, 1, '54.36.149.7'),
(2719, 26, 6, 2023, 1, 1, '54.36.148.201'),
(2720, 26, 6, 2023, 1, 1, '54.36.148.247'),
(2721, 26, 6, 2023, 1, 1, '54.36.148.160'),
(2722, 26, 6, 2023, 1, 1, '54.36.149.29'),
(2723, 26, 6, 2023, 1, 1, '54.36.148.23'),
(2724, 26, 6, 2023, 1, 1, '54.36.149.47'),
(2725, 26, 6, 2023, 1, 1, '54.36.148.171'),
(2726, 26, 6, 2023, 1, 1, '54.36.149.50'),
(2727, 26, 6, 2023, 1, 1, '54.36.148.168'),
(2728, 26, 6, 2023, 1, 1, '54.36.148.143'),
(2729, 26, 6, 2023, 1, 1, '54.36.148.80'),
(2730, 26, 6, 2023, 1, 1, '54.36.148.37'),
(2731, 26, 6, 2023, 1, 1, '54.36.148.157'),
(2732, 26, 6, 2023, 1, 1, '40.77.167.92'),
(2733, 26, 6, 2023, 1, 1, '54.36.148.240'),
(2734, 26, 6, 2023, 1, 1, '54.36.148.178'),
(2735, 26, 6, 2023, 1, 1, '54.36.148.149'),
(2736, 27, 6, 2023, 1, 4, '66.249.66.66'),
(2737, 27, 6, 2023, 1, 1, '54.36.149.27'),
(2738, 27, 6, 2023, 1, 1, '87.236.176.38'),
(2739, 28, 6, 2023, 1, 1, '205.210.31.77'),
(2740, 28, 6, 2023, 1, 1, '205.210.31.160'),
(2741, 29, 6, 2023, 1, 1, '54.36.149.31'),
(2742, 29, 6, 2023, 1, 1, '54.36.148.188'),
(2743, 29, 6, 2023, 1, 1, '54.36.148.216'),
(2744, 29, 6, 2023, 1, 1, '205.210.31.160'),
(2745, 29, 6, 2023, 1, 1, '87.236.176.199'),
(2746, 30, 6, 2023, 1, 1, '17.241.75.15'),
(2747, 30, 6, 2023, 1, 4, '40.77.167.250'),
(2748, 30, 6, 2023, 1, 1, '17.241.75.51'),
(2749, 30, 6, 2023, 1, 1, '205.210.31.181'),
(2750, 30, 6, 2023, 1, 1, '54.36.148.195'),
(2751, 30, 6, 2023, 1, 1, '54.36.148.244'),
(2752, 30, 6, 2023, 1, 1, '54.36.148.77'),
(2753, 1, 7, 2023, 1, 1, '207.46.13.210'),
(2754, 1, 7, 2023, 1, 1, '157.55.39.207'),
(2755, 1, 7, 2023, 1, 1, '198.235.24.133'),
(2756, 1, 7, 2023, 1, 1, '198.235.24.53'),
(2757, 2, 7, 2023, 1, 1, '198.235.24.7'),
(2758, 2, 7, 2023, 1, 2, '165.232.90.223'),
(2759, 2, 7, 2023, 1, 1, '54.36.148.193'),
(2760, 2, 7, 2023, 1, 1, '3.252.44.204'),
(2761, 2, 7, 2023, 1, 1, '17.241.227.130'),
(2762, 3, 7, 2023, 1, 1, '207.46.13.221'),
(2763, 3, 7, 2023, 1, 1, '54.36.148.32'),
(2764, 3, 7, 2023, 1, 1, '157.55.39.210'),
(2765, 3, 7, 2023, 1, 1, '91.207.102.152'),
(2766, 3, 7, 2023, 1, 1, '18.202.31.95'),
(2767, 3, 7, 2023, 1, 1, '54.36.148.6'),
(2768, 4, 7, 2023, 1, 1, '205.210.31.221'),
(2769, 4, 7, 2023, 1, 1, '87.236.176.198'),
(2770, 4, 7, 2023, 1, 1, '54.36.148.148'),
(2771, 4, 7, 2023, 1, 1, '54.36.149.49'),
(2772, 4, 7, 2023, 1, 1, '54.36.149.104'),
(2773, 4, 7, 2023, 1, 1, '54.36.149.95'),
(2774, 4, 7, 2023, 1, 1, '54.36.148.191'),
(2775, 4, 7, 2023, 1, 1, '40.77.167.250'),
(2776, 4, 7, 2023, 1, 1, '54.36.148.81'),
(2777, 4, 7, 2023, 1, 1, '54.36.148.79'),
(2778, 4, 7, 2023, 1, 6, '92.44.147.54'),
(2779, 5, 7, 2023, 1, 1, '205.210.31.157'),
(2780, 5, 7, 2023, 1, 1, '163.172.148.199'),
(2781, 5, 7, 2023, 1, 1, '54.36.149.27'),
(2782, 5, 7, 2023, 1, 1, '54.36.148.184'),
(2783, 5, 7, 2023, 1, 1, '207.46.13.209'),
(2784, 5, 7, 2023, 1, 1, '54.36.149.73'),
(2785, 6, 7, 2023, 1, 1, '205.210.31.157'),
(2786, 6, 7, 2023, 1, 1, '54.36.149.6'),
(2787, 6, 7, 2023, 1, 1, '54.36.148.87'),
(2788, 6, 7, 2023, 1, 1, '54.36.148.33'),
(2789, 6, 7, 2023, 1, 1, '54.36.149.28'),
(2790, 6, 7, 2023, 1, 2, '40.77.167.210'),
(2791, 6, 7, 2023, 1, 1, '54.36.148.56'),
(2792, 6, 7, 2023, 1, 1, '54.36.148.71'),
(2793, 6, 7, 2023, 1, 1, '54.36.148.124'),
(2794, 6, 7, 2023, 1, 1, '54.36.148.219'),
(2795, 6, 7, 2023, 1, 1, '54.36.149.106'),
(2796, 6, 7, 2023, 1, 1, '54.36.148.133'),
(2797, 6, 7, 2023, 1, 1, '54.36.148.165'),
(2798, 7, 7, 2023, 1, 1, '54.36.149.40'),
(2799, 7, 7, 2023, 1, 1, '51.81.167.146'),
(2800, 7, 7, 2023, 1, 3, '162.243.184.251'),
(2801, 7, 7, 2023, 1, 3, '143.110.218.229'),
(2802, 7, 7, 2023, 1, 3, '142.93.158.96'),
(2803, 7, 7, 2023, 1, 3, '159.203.94.228'),
(2804, 7, 7, 2023, 1, 4, '89.175.184.250'),
(2805, 7, 7, 2023, 1, 2, '171.67.70.229'),
(2806, 7, 7, 2023, 1, 1, '146.70.126.185'),
(2807, 7, 7, 2023, 1, 1, '54.36.149.42'),
(2808, 7, 7, 2023, 1, 1, '205.210.31.212'),
(2809, 7, 7, 2023, 1, 2, '171.67.70.233'),
(2810, 7, 7, 2023, 1, 1, '159.223.68.191'),
(2811, 7, 7, 2023, 1, 1, '54.36.148.175'),
(2812, 7, 7, 2023, 1, 1, '54.36.149.29'),
(2813, 7, 7, 2023, 1, 1, '54.36.148.237'),
(2814, 7, 7, 2023, 1, 1, '54.36.148.235'),
(2815, 7, 7, 2023, 1, 1, '47.242.105.176'),
(2816, 7, 7, 2023, 1, 1, '54.36.148.194'),
(2817, 7, 7, 2023, 1, 1, '54.36.149.95'),
(2818, 7, 7, 2023, 1, 1, '54.36.148.136'),
(2819, 7, 7, 2023, 1, 1, '54.36.148.234'),
(2820, 7, 7, 2023, 1, 1, '54.36.148.164'),
(2821, 7, 7, 2023, 1, 1, '47.88.78.6'),
(2822, 7, 7, 2023, 1, 1, '47.88.94.159'),
(2823, 7, 7, 2023, 1, 1, '40.77.167.210'),
(2824, 7, 7, 2023, 1, 1, '205.210.31.144'),
(2825, 7, 7, 2023, 1, 1, '198.235.24.30'),
(2826, 7, 7, 2023, 1, 1, '54.36.148.73'),
(2827, 7, 7, 2023, 1, 2, '139.59.26.130'),
(2828, 8, 7, 2023, 1, 2, '40.77.167.232'),
(2829, 8, 7, 2023, 1, 1, '34.234.74.133'),
(2830, 9, 7, 2023, 1, 2, '134.122.56.81'),
(2831, 9, 7, 2023, 1, 1, '205.210.31.30'),
(2832, 9, 7, 2023, 1, 1, '40.77.167.232'),
(2833, 10, 7, 2023, 1, 1, '40.77.167.163'),
(2834, 11, 7, 2023, 1, 1, '66.249.66.66'),
(2835, 11, 7, 2023, 1, 1, '54.36.149.81'),
(2836, 11, 7, 2023, 1, 1, '54.36.148.84'),
(2837, 11, 7, 2023, 1, 1, '54.36.149.27'),
(2838, 11, 7, 2023, 1, 1, '54.36.148.28'),
(2839, 11, 7, 2023, 1, 1, '54.36.149.56'),
(2840, 11, 7, 2023, 1, 2, '54.36.148.127'),
(2841, 11, 7, 2023, 1, 1, '54.36.148.172'),
(2842, 11, 7, 2023, 1, 1, '54.36.148.48'),
(2843, 11, 7, 2023, 1, 1, '54.36.148.253'),
(2844, 11, 7, 2023, 1, 1, '54.36.148.115'),
(2845, 11, 7, 2023, 1, 1, '54.36.148.91'),
(2846, 11, 7, 2023, 1, 1, '54.36.148.30'),
(2847, 11, 7, 2023, 1, 1, '54.36.149.17'),
(2848, 12, 7, 2023, 1, 1, '54.36.148.113'),
(2849, 12, 7, 2023, 1, 1, '54.36.148.107'),
(2850, 12, 7, 2023, 1, 1, '40.77.167.232'),
(2851, 12, 7, 2023, 1, 1, '34.254.159.115'),
(2852, 12, 7, 2023, 1, 1, '3.249.20.212'),
(2853, 12, 7, 2023, 1, 1, '34.254.163.111'),
(2854, 12, 7, 2023, 1, 2, '40.77.167.163'),
(2855, 12, 7, 2023, 1, 1, '205.210.31.30'),
(2856, 12, 7, 2023, 1, 1, '40.77.167.210'),
(2857, 12, 7, 2023, 1, 1, '66.249.66.142'),
(2858, 13, 7, 2023, 1, 1, '183.136.225.45'),
(2859, 13, 7, 2023, 1, 1, '54.36.148.3'),
(2860, 13, 7, 2023, 1, 1, '54.36.148.142'),
(2861, 13, 7, 2023, 1, 1, '51.158.98.24'),
(2862, 13, 7, 2023, 1, 1, '54.36.149.93'),
(2863, 14, 7, 2023, 1, 3, '40.77.167.232'),
(2864, 14, 7, 2023, 1, 1, '54.36.149.16'),
(2865, 14, 7, 2023, 1, 1, '17.241.227.47'),
(2866, 14, 7, 2023, 1, 2, '54.36.148.5'),
(2867, 14, 7, 2023, 1, 1, '54.36.148.99'),
(2868, 14, 7, 2023, 1, 1, '52.167.144.25'),
(2869, 14, 7, 2023, 1, 1, '54.36.148.62'),
(2870, 14, 7, 2023, 1, 1, '54.36.149.70'),
(2871, 14, 7, 2023, 1, 1, '54.36.148.105'),
(2872, 14, 7, 2023, 1, 1, '54.36.148.158'),
(2873, 14, 7, 2023, 1, 1, '54.36.148.183'),
(2874, 14, 7, 2023, 1, 1, '54.36.148.95'),
(2875, 14, 7, 2023, 1, 1, '54.36.148.111'),
(2876, 14, 7, 2023, 1, 1, '54.36.149.56'),
(2877, 14, 7, 2023, 1, 1, '54.36.148.22'),
(2878, 14, 7, 2023, 1, 1, '54.36.148.230'),
(2879, 14, 7, 2023, 1, 1, '54.36.149.34'),
(2880, 14, 7, 2023, 1, 1, '54.36.149.80'),
(2881, 14, 7, 2023, 1, 1, '198.235.24.186'),
(2882, 14, 7, 2023, 1, 1, '54.36.148.9'),
(2883, 14, 7, 2023, 1, 1, '54.36.149.6'),
(2884, 14, 7, 2023, 1, 1, '54.36.149.50'),
(2885, 14, 7, 2023, 1, 1, '54.36.149.106'),
(2886, 14, 7, 2023, 1, 1, '54.36.149.22'),
(2887, 14, 7, 2023, 1, 1, '54.36.149.74'),
(2888, 15, 7, 2023, 1, 1, '54.36.148.237'),
(2889, 15, 7, 2023, 1, 1, '198.235.24.32'),
(2890, 15, 7, 2023, 1, 1, '54.36.148.130'),
(2891, 15, 7, 2023, 1, 1, '66.249.66.68'),
(2892, 15, 7, 2023, 1, 1, '205.210.31.23'),
(2893, 15, 7, 2023, 1, 2, '66.249.66.204'),
(2894, 15, 7, 2023, 1, 1, '17.241.75.52'),
(2895, 16, 7, 2023, 1, 1, '198.235.24.166'),
(2896, 16, 7, 2023, 1, 2, '34.222.81.81'),
(2897, 16, 7, 2023, 1, 1, '66.249.66.13'),
(2898, 16, 7, 2023, 1, 1, '66.249.66.204'),
(2899, 16, 7, 2023, 1, 1, '66.249.66.206'),
(2900, 16, 7, 2023, 1, 2, '52.167.144.107'),
(2901, 16, 7, 2023, 1, 1, '146.59.69.71'),
(2902, 17, 7, 2023, 1, 2, '207.46.13.208'),
(2903, 17, 7, 2023, 1, 1, '35.212.222.235'),
(2904, 17, 7, 2023, 1, 2, '183.136.225.46'),
(2905, 17, 7, 2023, 1, 1, '198.235.24.4'),
(2906, 17, 7, 2023, 1, 1, '66.249.66.143'),
(2907, 18, 7, 2023, 1, 1, '198.235.24.195'),
(2908, 18, 7, 2023, 1, 1, '54.36.148.42'),
(2909, 18, 7, 2023, 1, 1, '198.235.24.207'),
(2910, 18, 7, 2023, 1, 2, '52.167.144.107'),
(2911, 18, 7, 2023, 1, 1, '66.249.66.206'),
(2912, 18, 7, 2023, 1, 1, '205.210.31.77'),
(2913, 18, 7, 2023, 1, 1, '69.4.89.106'),
(2914, 18, 7, 2023, 1, 1, '69.4.89.106'),
(2915, 18, 7, 2023, 1, 1, '51.83.238.159'),
(2916, 18, 7, 2023, 1, 1, '205.210.31.160'),
(2917, 19, 7, 2023, 1, 1, '205.210.31.51'),
(2918, 19, 7, 2023, 1, 2, '40.77.167.171'),
(2919, 19, 7, 2023, 1, 1, '66.249.66.66'),
(2920, 19, 7, 2023, 1, 1, '51.83.238.159'),
(2921, 19, 7, 2023, 1, 1, '146.59.69.71'),
(2922, 19, 7, 2023, 1, 1, '54.36.149.43'),
(2923, 20, 7, 2023, 1, 1, '52.167.144.107'),
(2924, 20, 7, 2023, 1, 1, '66.249.66.142'),
(2925, 20, 7, 2023, 1, 1, '205.210.31.239'),
(2926, 21, 7, 2023, 1, 1, '87.236.176.119'),
(2927, 21, 7, 2023, 1, 1, '54.36.148.125'),
(2928, 21, 7, 2023, 1, 1, '54.36.148.107'),
(2929, 21, 7, 2023, 1, 1, '205.210.31.7'),
(2930, 21, 7, 2023, 1, 1, '54.36.149.55'),
(2931, 21, 7, 2023, 1, 1, '66.249.66.13'),
(2932, 22, 7, 2023, 1, 1, '198.235.24.193'),
(2933, 22, 7, 2023, 1, 1, '198.235.24.157'),
(2934, 22, 7, 2023, 1, 1, '93.119.227.19'),
(2935, 22, 7, 2023, 1, 1, '93.119.227.19'),
(2936, 22, 7, 2023, 1, 1, '198.235.24.20'),
(2937, 22, 7, 2023, 1, 1, '40.77.167.167'),
(2938, 22, 7, 2023, 1, 1, '17.241.75.207'),
(2939, 22, 7, 2023, 1, 1, '205.210.31.20'),
(2940, 23, 7, 2023, 1, 2, '164.90.174.41'),
(2941, 23, 7, 2023, 1, 1, '198.235.24.42'),
(2942, 23, 7, 2023, 1, 1, '40.77.167.167'),
(2943, 23, 7, 2023, 1, 1, '207.46.13.220'),
(2944, 23, 7, 2023, 1, 1, '52.167.144.107'),
(2945, 24, 7, 2023, 1, 2, '52.167.144.107'),
(2946, 24, 7, 2023, 1, 1, '54.36.149.30'),
(2947, 24, 7, 2023, 1, 1, '17.241.227.209'),
(2948, 24, 7, 2023, 1, 1, '54.36.148.112'),
(2949, 24, 7, 2023, 1, 1, '54.36.148.2'),
(2950, 24, 7, 2023, 1, 2, '146.190.129.5'),
(2951, 24, 7, 2023, 1, 1, '66.249.66.204'),
(2952, 24, 7, 2023, 1, 1, '54.36.149.34'),
(2953, 24, 7, 2023, 1, 1, '54.229.134.225'),
(2954, 25, 7, 2023, 1, 1, '54.36.149.54'),
(2955, 25, 7, 2023, 1, 1, '54.36.148.101'),
(2956, 25, 7, 2023, 1, 1, '54.36.149.86'),
(2957, 25, 7, 2023, 1, 1, '54.36.149.73'),
(2958, 25, 7, 2023, 1, 1, '54.36.148.91'),
(2959, 25, 7, 2023, 1, 1, '54.36.149.106'),
(2960, 25, 7, 2023, 1, 1, '54.36.148.196'),
(2961, 25, 7, 2023, 1, 1, '54.36.148.109'),
(2962, 25, 7, 2023, 1, 1, '198.235.24.7'),
(2963, 25, 7, 2023, 1, 1, '54.36.149.79'),
(2964, 25, 7, 2023, 1, 1, '198.235.24.4'),
(2965, 25, 7, 2023, 1, 1, '198.235.24.45'),
(2966, 25, 7, 2023, 1, 1, '17.241.227.203'),
(2967, 25, 7, 2023, 1, 1, '54.36.148.209'),
(2968, 25, 7, 2023, 1, 1, '198.235.24.214'),
(2969, 25, 7, 2023, 1, 1, '146.59.52.85'),
(2970, 25, 7, 2023, 1, 1, '205.210.31.4'),
(2971, 25, 7, 2023, 1, 1, '17.241.227.247'),
(2972, 26, 7, 2023, 1, 1, '40.77.167.221'),
(2973, 26, 7, 2023, 1, 1, '198.235.24.7'),
(2974, 26, 7, 2023, 1, 2, '183.136.225.44'),
(2975, 26, 7, 2023, 1, 1, '198.235.24.206'),
(2976, 26, 7, 2023, 1, 1, '54.36.148.106'),
(2977, 26, 7, 2023, 1, 1, '52.167.144.93'),
(2978, 26, 7, 2023, 1, 1, '17.241.219.38'),
(2979, 26, 7, 2023, 1, 1, '54.36.148.14'),
(2980, 27, 7, 2023, 1, 1, '54.36.149.45'),
(2981, 27, 7, 2023, 1, 1, '54.36.148.92'),
(2982, 27, 7, 2023, 1, 1, '40.77.167.221'),
(2983, 27, 7, 2023, 1, 1, '54.36.148.99'),
(2984, 27, 7, 2023, 1, 1, '54.36.149.22'),
(2985, 27, 7, 2023, 1, 1, '54.36.149.27'),
(2986, 27, 7, 2023, 1, 1, '205.210.31.160'),
(2987, 27, 7, 2023, 1, 1, '54.36.149.70'),
(2988, 27, 7, 2023, 1, 1, '198.235.24.231'),
(2989, 28, 7, 2023, 1, 1, '87.236.176.213'),
(2990, 28, 7, 2023, 1, 1, '52.167.144.93'),
(2991, 28, 7, 2023, 1, 1, '52.167.144.25'),
(2992, 28, 7, 2023, 1, 1, '87.236.176.59'),
(2993, 28, 7, 2023, 1, 1, '54.36.148.239'),
(2994, 28, 7, 2023, 1, 1, '205.210.31.4'),
(2995, 28, 7, 2023, 1, 1, '54.36.148.127'),
(2996, 28, 7, 2023, 1, 1, '54.36.148.26'),
(2997, 28, 7, 2023, 1, 1, '17.241.227.228'),
(2998, 28, 7, 2023, 1, 1, '54.36.148.95'),
(2999, 28, 7, 2023, 1, 1, '167.94.145.59'),
(3000, 28, 7, 2023, 1, 1, '54.36.149.21'),
(3001, 28, 7, 2023, 1, 1, '54.36.148.218'),
(3002, 28, 7, 2023, 1, 1, '123.6.49.10'),
(3003, 28, 7, 2023, 1, 1, '54.36.148.240'),
(3004, 29, 7, 2023, 1, 1, '66.249.66.68'),
(3005, 29, 7, 2023, 1, 1, '40.77.167.138'),
(3006, 29, 7, 2023, 1, 1, '198.235.24.160'),
(3007, 29, 7, 2023, 1, 1, '205.210.31.4'),
(3008, 29, 7, 2023, 1, 3, '31.143.166.176'),
(3009, 29, 7, 2023, 1, 1, '216.244.66.230'),
(3010, 29, 7, 2023, 1, 1, '54.36.149.52'),
(3011, 29, 7, 2023, 1, 1, '54.36.149.58'),
(3012, 29, 7, 2023, 1, 1, '54.36.149.5'),
(3013, 29, 7, 2023, 1, 1, '66.249.66.34'),
(3014, 29, 7, 2023, 1, 1, '54.36.149.70'),
(3015, 29, 7, 2023, 1, 1, '54.36.148.69'),
(3016, 29, 7, 2023, 1, 1, '54.36.149.66'),
(3017, 29, 7, 2023, 1, 1, '198.235.24.154'),
(3018, 29, 7, 2023, 1, 1, '66.249.66.168'),
(3019, 30, 7, 2023, 1, 1, '216.244.66.230'),
(3020, 30, 7, 2023, 1, 1, '66.249.66.35'),
(3021, 30, 7, 2023, 1, 1, '66.249.66.66'),
(3022, 30, 7, 2023, 1, 1, '54.36.148.240'),
(3023, 30, 7, 2023, 1, 1, '54.36.148.229'),
(3024, 30, 7, 2023, 1, 1, '40.77.167.224'),
(3025, 30, 7, 2023, 1, 2, '52.167.144.138'),
(3026, 30, 7, 2023, 1, 1, '205.210.31.173'),
(3027, 30, 7, 2023, 1, 1, '54.36.148.223'),
(3028, 30, 7, 2023, 1, 1, '54.36.148.14'),
(3029, 31, 7, 2023, 1, 1, '216.244.66.230'),
(3030, 31, 7, 2023, 1, 1, '66.249.66.205'),
(3031, 31, 7, 2023, 1, 1, '66.249.66.206'),
(3032, 31, 7, 2023, 1, 1, '45.81.39.227'),
(3033, 31, 7, 2023, 1, 1, '54.36.148.210'),
(3034, 31, 7, 2023, 1, 1, '54.36.148.182'),
(3035, 31, 7, 2023, 1, 1, '54.36.148.243'),
(3036, 31, 7, 2023, 1, 1, '54.36.149.100'),
(3037, 31, 7, 2023, 1, 1, '54.36.149.78'),
(3038, 1, 8, 2023, 1, 1, '54.36.148.201'),
(3039, 1, 8, 2023, 1, 1, '54.36.149.70'),
(3040, 1, 8, 2023, 1, 1, '54.36.149.16'),
(3041, 1, 8, 2023, 1, 1, '54.36.148.48'),
(3042, 1, 8, 2023, 1, 1, '54.36.148.149'),
(3043, 1, 8, 2023, 1, 1, '54.36.149.27'),
(3044, 1, 8, 2023, 1, 1, '54.36.148.79'),
(3045, 1, 8, 2023, 1, 1, '54.36.149.66'),
(3046, 1, 8, 2023, 1, 1, '54.36.148.207'),
(3047, 1, 8, 2023, 1, 1, '54.36.148.214'),
(3048, 1, 8, 2023, 1, 1, '198.235.24.45'),
(3049, 1, 8, 2023, 1, 1, '54.36.148.116'),
(3050, 1, 8, 2023, 1, 1, '216.244.66.230'),
(3051, 1, 8, 2023, 1, 1, '54.36.149.30'),
(3052, 1, 8, 2023, 1, 1, '167.94.138.51'),
(3053, 1, 8, 2023, 1, 1, '198.235.24.157'),
(3054, 1, 8, 2023, 1, 1, '205.210.31.18'),
(3055, 1, 8, 2023, 1, 1, '54.36.148.247'),
(3056, 1, 8, 2023, 1, 1, '54.36.149.45'),
(3057, 1, 8, 2023, 1, 1, '54.36.149.2'),
(3058, 1, 8, 2023, 1, 1, '54.36.148.107'),
(3059, 1, 8, 2023, 1, 1, '54.36.149.82'),
(3060, 1, 8, 2023, 1, 1, '54.36.148.21'),
(3061, 2, 8, 2023, 1, 1, '54.36.148.163'),
(3062, 2, 8, 2023, 1, 1, '54.36.149.53'),
(3063, 2, 8, 2023, 1, 2, '54.36.148.240'),
(3064, 2, 8, 2023, 1, 1, '54.36.148.72'),
(3065, 2, 8, 2023, 1, 1, '54.36.148.137'),
(3066, 2, 8, 2023, 1, 1, '216.244.66.230'),
(3067, 2, 8, 2023, 1, 1, '54.36.148.45'),
(3068, 2, 8, 2023, 1, 1, '54.36.149.101'),
(3069, 2, 8, 2023, 1, 1, '54.36.148.250'),
(3070, 2, 8, 2023, 1, 1, '54.36.148.98'),
(3071, 2, 8, 2023, 1, 1, '54.36.148.24'),
(3072, 2, 8, 2023, 1, 1, '54.36.149.81'),
(3073, 2, 8, 2023, 1, 1, '54.36.149.11'),
(3074, 2, 8, 2023, 1, 1, '54.36.148.8'),
(3075, 2, 8, 2023, 1, 1, '54.36.148.122'),
(3076, 2, 8, 2023, 1, 1, '54.36.149.62'),
(3077, 2, 8, 2023, 1, 2, '198.235.24.160'),
(3078, 2, 8, 2023, 1, 1, '198.235.24.157'),
(3079, 2, 8, 2023, 1, 1, '3.76.207.203'),
(3080, 2, 8, 2023, 1, 1, '205.210.31.160'),
(3081, 3, 8, 2023, 1, 1, '216.244.66.230'),
(3082, 3, 8, 2023, 1, 1, '205.210.31.157'),
(3083, 3, 8, 2023, 1, 2, '157.55.39.207'),
(3084, 3, 8, 2023, 1, 1, '183.136.225.46'),
(3085, 4, 8, 2023, 1, 1, '167.94.138.126'),
(3086, 4, 8, 2023, 1, 1, '216.244.66.230'),
(3087, 4, 8, 2023, 1, 1, '205.210.31.43'),
(3088, 4, 8, 2023, 1, 1, '46.196.29.43'),
(3089, 4, 8, 2023, 1, 1, '40.77.167.254'),
(3090, 4, 8, 2023, 1, 1, '167.94.138.34'),
(3091, 4, 8, 2023, 1, 1, '54.36.149.43'),
(3092, 4, 8, 2023, 1, 2, '78.183.210.26'),
(3093, 4, 8, 2023, 1, 2, '185.145.245.42'),
(3094, 5, 8, 2023, 1, 1, '78.183.210.26'),
(3095, 5, 8, 2023, 1, 1, '216.244.66.230'),
(3096, 5, 8, 2023, 1, 1, '35.156.204.141'),
(3097, 5, 8, 2023, 1, 1, '205.210.31.33'),
(3098, 5, 8, 2023, 1, 1, '205.210.31.7'),
(3099, 5, 8, 2023, 1, 1, '205.210.31.168'),
(3100, 5, 8, 2023, 1, 1, '142.93.3.235'),
(3101, 5, 8, 2023, 1, 1, '205.210.31.195'),
(3102, 6, 8, 2023, 1, 1, '45.76.178.217'),
(3103, 6, 8, 2023, 1, 1, '198.235.24.160'),
(3104, 6, 8, 2023, 1, 2, '104.236.193.38'),
(3105, 6, 8, 2023, 1, 1, '216.244.66.230'),
(3106, 6, 8, 2023, 1, 1, '40.77.167.122'),
(3107, 6, 8, 2023, 1, 1, '54.36.148.227'),
(3108, 6, 8, 2023, 1, 1, '3.252.57.121'),
(3109, 6, 8, 2023, 1, 1, '87.236.176.192'),
(3110, 7, 8, 2023, 1, 1, '63.32.65.208'),
(3111, 7, 8, 2023, 1, 2, '139.59.10.175'),
(3112, 7, 8, 2023, 1, 1, '198.235.24.160'),
(3113, 7, 8, 2023, 1, 1, '216.244.66.230'),
(3114, 7, 8, 2023, 1, 2, '40.77.167.122'),
(3115, 7, 8, 2023, 1, 1, '79.124.56.226'),
(3116, 8, 8, 2023, 1, 1, '216.244.66.230'),
(3117, 8, 8, 2023, 1, 1, '198.235.24.216'),
(3118, 8, 8, 2023, 1, 1, '40.77.167.146'),
(3119, 8, 8, 2023, 1, 1, '198.235.24.76'),
(3120, 8, 8, 2023, 1, 1, '52.167.144.17'),
(3121, 8, 8, 2023, 1, 2, '40.77.167.131'),
(3122, 8, 8, 2023, 1, 1, '205.210.31.4'),
(3123, 8, 8, 2023, 1, 1, '3.121.113.31'),
(3124, 9, 8, 2023, 1, 1, '52.167.144.16'),
(3125, 9, 8, 2023, 1, 1, '183.136.225.44'),
(3126, 9, 8, 2023, 1, 1, '216.244.66.230'),
(3127, 9, 8, 2023, 1, 1, '54.36.148.117'),
(3128, 9, 8, 2023, 1, 1, '3.144.120.167'),
(3129, 10, 8, 2023, 1, 3, '40.77.167.146'),
(3130, 10, 8, 2023, 1, 1, '216.244.66.230'),
(3131, 10, 8, 2023, 1, 1, '198.235.24.211'),
(3132, 11, 8, 2023, 1, 6, '216.244.66.230'),
(3133, 11, 8, 2023, 1, 1, '54.36.148.48'),
(3134, 11, 8, 2023, 1, 1, '198.235.24.169'),
(3135, 11, 8, 2023, 1, 1, '205.210.31.130'),
(3136, 11, 8, 2023, 1, 1, '205.210.31.140'),
(3137, 11, 8, 2023, 1, 1, '198.235.24.160'),
(3138, 11, 8, 2023, 1, 1, '52.167.144.116'),
(3139, 12, 8, 2023, 1, 1, '167.94.145.59'),
(3140, 12, 8, 2023, 1, 1, '54.36.148.95'),
(3141, 12, 8, 2023, 1, 1, '54.36.149.65'),
(3142, 12, 8, 2023, 1, 1, '205.210.31.168'),
(3143, 12, 8, 2023, 1, 1, '54.36.148.47'),
(3144, 12, 8, 2023, 1, 1, '54.36.148.96'),
(3145, 12, 8, 2023, 1, 1, '54.36.148.229'),
(3146, 12, 8, 2023, 1, 1, '54.36.148.5'),
(3147, 12, 8, 2023, 1, 1, '198.235.24.4'),
(3148, 12, 8, 2023, 1, 1, '54.36.148.73'),
(3149, 12, 8, 2023, 1, 1, '54.36.149.18'),
(3150, 12, 8, 2023, 1, 1, '54.36.149.97'),
(3151, 12, 8, 2023, 1, 1, '198.235.24.7'),
(3152, 13, 8, 2023, 1, 1, '198.235.24.7'),
(3153, 13, 8, 2023, 1, 1, '205.210.31.37'),
(3154, 13, 8, 2023, 1, 1, '54.36.148.96'),
(3155, 13, 8, 2023, 1, 1, '54.36.148.156'),
(3156, 13, 8, 2023, 1, 1, '54.36.148.39'),
(3157, 13, 8, 2023, 1, 1, '207.46.13.206'),
(3158, 13, 8, 2023, 1, 1, '52.167.144.86'),
(3159, 13, 8, 2023, 1, 1, '205.210.31.7'),
(3160, 13, 8, 2023, 1, 1, '205.210.31.160'),
(3161, 14, 8, 2023, 1, 1, '205.210.31.160'),
(3162, 14, 8, 2023, 1, 1, '54.36.148.44'),
(3163, 14, 8, 2023, 1, 1, '183.136.225.46'),
(3164, 14, 8, 2023, 1, 1, '216.244.66.230'),
(3165, 15, 8, 2023, 1, 1, '198.235.24.218'),
(3166, 15, 8, 2023, 1, 1, '40.77.167.80'),
(3167, 15, 8, 2023, 1, 1, '54.36.148.204'),
(3168, 15, 8, 2023, 1, 1, '54.36.148.226'),
(3169, 15, 8, 2023, 1, 1, '54.36.148.210'),
(3170, 15, 8, 2023, 1, 1, '205.210.31.218'),
(3171, 16, 8, 2023, 1, 1, '205.210.31.98'),
(3172, 16, 8, 2023, 1, 1, '52.167.144.86'),
(3173, 16, 8, 2023, 1, 1, '66.249.64.129'),
(3174, 16, 8, 2023, 1, 1, '198.235.24.157'),
(3175, 16, 8, 2023, 1, 1, '54.36.148.154'),
(3176, 17, 8, 2023, 1, 1, '52.167.144.86'),
(3177, 17, 8, 2023, 1, 1, '163.172.80.143'),
(3178, 17, 8, 2023, 1, 1, '198.235.24.47'),
(3179, 18, 8, 2023, 1, 1, '54.36.149.88'),
(3180, 18, 8, 2023, 1, 1, '54.36.148.221'),
(3181, 18, 8, 2023, 1, 1, '54.36.148.105'),
(3182, 18, 8, 2023, 1, 1, '54.36.149.84'),
(3183, 18, 8, 2023, 1, 1, '205.210.31.156'),
(3184, 18, 8, 2023, 1, 1, '54.36.148.27'),
(3185, 19, 8, 2023, 1, 1, '52.167.144.86'),
(3186, 19, 8, 2023, 1, 1, '54.36.148.179'),
(3187, 19, 8, 2023, 1, 1, '54.36.148.140'),
(3188, 19, 8, 2023, 1, 1, '205.210.31.166'),
(3189, 19, 8, 2023, 1, 1, '54.36.148.1'),
(3190, 19, 8, 2023, 1, 1, '54.36.148.9'),
(3191, 19, 8, 2023, 1, 1, '54.77.63.51'),
(3192, 19, 8, 2023, 1, 1, '17.241.219.132'),
(3193, 20, 8, 2023, 1, 1, '17.241.75.68'),
(3194, 20, 8, 2023, 1, 1, '54.36.148.107'),
(3195, 20, 8, 2023, 1, 1, '54.36.148.246'),
(3196, 20, 8, 2023, 1, 1, '87.236.176.157'),
(3197, 20, 8, 2023, 1, 1, '54.36.148.251'),
(3198, 20, 8, 2023, 1, 1, '40.77.167.165'),
(3199, 20, 8, 2023, 1, 2, '146.190.146.66'),
(3200, 20, 8, 2023, 1, 1, '54.36.148.26'),
(3201, 20, 8, 2023, 1, 1, '54.36.149.28'),
(3202, 20, 8, 2023, 1, 1, '54.36.149.38'),
(3203, 20, 8, 2023, 1, 1, '54.36.149.40'),
(3204, 20, 8, 2023, 1, 1, '54.36.148.21'),
(3205, 20, 8, 2023, 1, 1, '54.36.148.158'),
(3206, 20, 8, 2023, 1, 1, '54.36.149.33'),
(3207, 20, 8, 2023, 1, 1, '54.36.148.195'),
(3208, 20, 8, 2023, 1, 1, '54.36.148.173'),
(3209, 20, 8, 2023, 1, 1, '54.36.149.77'),
(3210, 20, 8, 2023, 1, 1, '54.36.149.76'),
(3211, 20, 8, 2023, 1, 1, '54.36.148.232'),
(3212, 20, 8, 2023, 1, 1, '54.36.148.225'),
(3213, 20, 8, 2023, 1, 1, '183.136.225.44'),
(3214, 20, 8, 2023, 1, 1, '54.36.148.87'),
(3215, 20, 8, 2023, 1, 1, '54.36.149.35'),
(3216, 20, 8, 2023, 1, 1, '54.36.149.29'),
(3217, 20, 8, 2023, 1, 1, '54.36.148.99'),
(3218, 20, 8, 2023, 1, 1, '54.36.148.48'),
(3219, 20, 8, 2023, 1, 1, '54.36.148.100'),
(3220, 21, 8, 2023, 1, 1, '54.36.148.117'),
(3221, 21, 8, 2023, 1, 1, '54.36.148.137'),
(3222, 21, 8, 2023, 1, 1, '54.36.149.61'),
(3223, 21, 8, 2023, 1, 1, '54.36.148.44'),
(3224, 21, 8, 2023, 1, 2, '54.36.148.84'),
(3225, 21, 8, 2023, 1, 1, '54.36.149.34'),
(3226, 21, 8, 2023, 1, 1, '54.36.148.26'),
(3227, 21, 8, 2023, 1, 1, '52.215.1.88'),
(3228, 21, 8, 2023, 1, 2, '54.36.148.147'),
(3229, 21, 8, 2023, 1, 1, '54.36.148.173'),
(3230, 21, 8, 2023, 1, 1, '54.36.148.0'),
(3231, 21, 8, 2023, 1, 1, '54.36.148.110'),
(3232, 21, 8, 2023, 1, 1, '54.36.148.168'),
(3233, 21, 8, 2023, 1, 1, '54.36.149.22'),
(3234, 21, 8, 2023, 1, 1, '54.36.148.141'),
(3235, 21, 8, 2023, 1, 1, '54.36.148.47'),
(3236, 21, 8, 2023, 1, 1, '54.36.149.44'),
(3237, 21, 8, 2023, 1, 1, '54.36.148.9'),
(3238, 21, 8, 2023, 1, 1, '54.36.148.217'),
(3239, 21, 8, 2023, 1, 1, '54.36.149.74'),
(3240, 21, 8, 2023, 1, 1, '54.36.148.239'),
(3241, 21, 8, 2023, 1, 1, '54.36.148.4'),
(3242, 21, 8, 2023, 1, 2, '159.223.237.196'),
(3243, 21, 8, 2023, 1, 2, '54.36.148.247'),
(3244, 21, 8, 2023, 1, 1, '54.36.148.5'),
(3245, 21, 8, 2023, 1, 1, '17.241.75.149'),
(3246, 21, 8, 2023, 1, 1, '54.36.148.39'),
(3247, 21, 8, 2023, 1, 1, '54.36.148.204'),
(3248, 21, 8, 2023, 1, 1, '54.36.149.7'),
(3249, 22, 8, 2023, 1, 1, '54.36.149.33'),
(3250, 22, 8, 2023, 1, 1, '54.36.148.234'),
(3251, 22, 8, 2023, 1, 1, '87.236.176.87'),
(3252, 22, 8, 2023, 1, 1, '54.36.148.222'),
(3253, 22, 8, 2023, 1, 1, '40.77.167.165'),
(3254, 22, 8, 2023, 1, 1, '198.235.24.133'),
(3255, 23, 8, 2023, 1, 1, '54.36.148.143'),
(3256, 23, 8, 2023, 1, 1, '40.77.167.255'),
(3257, 24, 8, 2023, 1, 1, '40.77.167.165'),
(3258, 24, 8, 2023, 1, 1, '216.244.66.230'),
(3259, 24, 8, 2023, 1, 1, '40.77.167.80'),
(3260, 24, 8, 2023, 1, 13, '20.15.240.66'),
(3261, 24, 8, 2023, 1, 1, '66.249.64.129'),
(3262, 24, 8, 2023, 1, 1, '167.94.145.59');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `hizmet`
--

CREATE TABLE `hizmet` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) NOT NULL,
  `spot` text NOT NULL,
  `icerik` text NOT NULL,
  `gorsel` text NOT NULL,
  `icon` varchar(222) NOT NULL,
  `tags` text NOT NULL,
  `meta_desc` text NOT NULL,
  `sira` int(11) NOT NULL,
  `anasayfa` varchar(2) NOT NULL,
  `durum` varchar(2) NOT NULL,
  `dil` varchar(22) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `hizmet`
--

INSERT INTO `hizmet` (`id`, `baslik`, `spot`, `icerik`, `gorsel`, `icon`, `tags`, `meta_desc`, `sira`, `anasayfa`, `durum`, `dil`) VALUES
(1, 'Danışmanlık', '', '<div id=\"Text_template4\" class=\"text \">\r\n<div>\r\n<p>Agena Business Ulusal ve uluslararası şirket ve bireylere sosyal g&uuml;venlik sağlık, iş,&nbsp; vergi, kişisel verilerin korunması, yatırım teşvikleri sunmak prove ve &uuml;r&uuml;n hizmetleri gibi bir &ccedil;ok alanda danışmanlık hizmeti vermektedir. Hizmet kalitesini y&uuml;ksek seviyeye taşımak ve m&uuml;şterilerin her birine aynı &ouml;zende davranmak &ouml;nceliğimizdir. Amacımız uzman ve yetkin ekibimizle sizlere yeni bakış a&ccedil;ıları getirmek ve &ccedil;&ouml;z&uuml;m odaklı danışmanlık hizmet sunmaktır.</p>\r\n</div>\r\n<div id=\"Text_template4\" class=\"text \">\r\n<p>Bireylerin işletmelerin ana faaliyet konuları, varlık sebepleri dışında kalan t&uuml;m iş s&uuml;re&ccedil;lerinde, teknolojiden faydalanarak geliştirdiğimiz yazılımlarla verimlilik esasıyla asiste hizmetler sunmaktayız.</p>\r\n<p>Danışmanlarımızın farklı alanlarda elde ettikleri tecr&uuml;beleri bu yapının i&ccedil;ine katarak verilen hizmetin en y&uuml;ksek kalitede olması hedeflenmektedir. Vizyonumuz, bilgi teknolojilerinin getirdiği t&uuml;m yeni teknoloji avantajlarını m&uuml;şterilerimize sunmaktır.</p>\r\n<p>Danışmanlık Servisi&rsquo;mizin verdiği profesyonel hizmetler ile m&uuml;şterilerimizin yeni bilgi teknolojilerini kullanarak, iş s&uuml;re&ccedil;lerinin hızlandırılması ve verimliliklerinin arttırılması hedeflenmektedir.</p>\r\n</div>\r\n<h3>&nbsp; ☆Danışmanlarımız</h3>\r\n</div>\r\n<div class=\"clr\">&nbsp;</div>\r\n<div>\r\n<div class=\"col-md-12 text \">\r\n<table class=\"default_table\">\r\n<tbody>\r\n<tr>\r\n<td><img src=\"https://www.artivearti.com/images/content/d-1.png\" /></td>\r\n<td><img src=\"https://www.artivearti.com/images/content/d-2.png\" /></td>\r\n<td><img src=\"https://www.artivearti.com/images/content/d-3.png\" /></td>\r\n</tr>\r\n<tr>\r\n<td><strong>Proje Y&ouml;netim Hizmetleri</strong><br />Agena Business Group &lsquo;Proje Y&ouml;netimi, değerlendirilmesi, kurulması ve geliştirilmesi konularında yetkin bir tecr&uuml;beye sahiptir.</td>\r\n<td><strong>Konsolidasyon</strong><br />Bilgi Y&ouml;netiminde En &Ouml;nemli Kavram Konsolidasyon\'dur. İhtiya&ccedil;lar doğrultusunda kaynakların verimli ve etkin kullanılması adına, sanalllaştırma ve konsolidasyon hizmetleri sunmaktayız.&nbsp;</td>\r\n<td><strong>İş S&uuml;rekliliği</strong><br />Kurumların ve bireylerin faaliyet alanımızdaki t&uuml;m ihtiya&ccedil;larına s&uuml;rekliliğinin sağlanması adına&nbsp; hızlı &ccedil;&ouml;z&uuml;mler sunuyoruz.</td>\r\n</tr>\r\n<tr>\r\n<td colspan=\"3\"><hr /></td>\r\n</tr>\r\n<tr>\r\n<td><img src=\"https://www.artivearti.com/images/content/d-4.png\" /></td>\r\n<td><img src=\"https://www.artivearti.com/images/content/d-5.png\" /></td>\r\n<td><img src=\"https://www.artivearti.com/images/content/d-6.png\" /></td>\r\n</tr>\r\n<tr>\r\n<td><strong>Ağ Teknolojileri</strong><br />M&uuml;şterilerimize geniş ağ teknolojilerimiz ile g&uuml;ncel servis kalitesi ve hızlı bir hizmet sunuyoruz.&nbsp;</td>\r\n<td><strong>Bilgi G&uuml;venliği</strong><br />G&uuml;n&uuml;m&uuml;z d&uuml;nyasında etkili işleyen bir bilgi g&uuml;venliği olmadan hi&ccedil;bir kurum veya kuruluş varlığını uzun s&uuml;re koruyamaz. Kurumların bilgi g&uuml;venliğinin arttırılması ve olası tehtidlerin en aza indirgenmesi adına uzman ekiplerimizde danışmanlık hizmeti vermekteyiz.</td>\r\n<td><strong>Microsoft İş teknolojileri</strong><br />Agena olarak deneyimli kadromuz ile, k&uuml;&ccedil;&uuml;k, orta ve b&uuml;y&uuml;k &ouml;l&ccedil;ekli firmalar i&ccedil;in en doğru Microsoft iş teknolojilerinden faydalanarak hizmet vermekteyiz.</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</div>\r\n</div>', '1160588282710-29-danismanlik2.jpg', 'fa-share-alt', 'hizmetler,viva,kurumsal,hizmet etiket', '1', 1, '1', '1', 'tr'),
(2, 'Proje Yönetimi', '', '<p>&Ccedil;&ouml;z&uuml;m ortaklarımızın ihtiya&ccedil; duyduğu projenin doğru şekilde organize edilmesi, kaynakların planlanması, planlanan hedef ve ama&ccedil;larına ulaşıp bitirilmesi, s&uuml;rekli ihtiya&ccedil;ların ve tedarik s&uuml;re&ccedil;lerinin y&ouml;netilmesi disiplinidir. Projeler belirli &ouml;zg&uuml;n hedef ve s&uuml;relerde &ouml;zel ama&ccedil;lara ulaşmak i&ccedil;in planlanmakta, genellikle faydalı bir değişim, gelişim ya da katma değer sağlamak i&ccedil;in uygulanmaktadır. Projelerin başarılı olması, onları kalıcı, s&uuml;rekli tekrarlanan, hizmet ve servis ama&ccedil;lı her zamanki işletme operasyonlarından farklı yapar. &Ccedil;&ouml;z&uuml;m sağladığımız iş ortaklarımızın zorlu başarı hedeflerine ulaşmak, projelerin ancak etkin y&ouml;ntemlerle y&ouml;netilmesine ve uygulanabilmesine bağlıdır.</p>\r\n<p><strong>Agena t&uuml;m m&uuml;şterilerinin t&uuml;m projelerinin iş s&uuml;re&ccedil;lerini planlar, uygulanması ve kontrol hizmetlerini sağlar, organizasyon yapılarını tasarlar, geliştirir, takip eder, raporlar ve hayata ge&ccedil;irir.</strong></p>', '332422405203-410-projeyonetimi.jpg', 'fa-share-alt', '', 'Proje Yönetimi', 2, '1', '1', 'tr'),
(3, 'Professional Hizmetler', '', '<p><img src=\"https://www.artivearti.com/images/content/pd1-1.png\" /><img src=\"https://www.artivearti.com/images/content/pd1-2.png\" /><img src=\"https://www.artivearti.com/images/content/pd1-3.png\" /><img src=\"https://www.artivearti.com/images/content/pd-6.jpg\" /><img src=\"https://www.artivearti.com/images/content/pd-7.png\" /></p>\r\n<p>&nbsp;</p>\r\n<p><strong>Y&Ouml;NETİLEN HİZMETLER</strong></p>\r\n<p>M&uuml;şterilerimize standart hizmetlerin yanı sıra, ihtiya&ccedil;larına y&ouml;nelik altyapılarına uygun bir modele dayanan y&ouml;netilen hizmet de sunuyoruz. Teknolojiden faydalanarak y&ouml;netim sorumluluğunu &uuml;zerimize alarak m&uuml;şterilerimizin kendi ana faaliyet alanlarına odaklanmasını sağlıyoruz</p>\r\n<p>&nbsp; &bull;&nbsp; &Uuml;r&uuml;n Y&ouml;netimi<br />&nbsp; &bull;&nbsp; Proje Y&ouml;netimi<br />&nbsp; &bull;&nbsp; Servis Y&ouml;netim Hizmetleri<br />&nbsp; &bull;&nbsp; Kaynak Y&ouml;netim Hizmetleri</p>\r\n<p><strong>SERVİS HİZMETLERİ&nbsp;</strong></p>\r\n<p>Agena Business Group danışmanlık , sağlık , proje ve &uuml;r&uuml;n geliştirme ve yatırım hizmetleri ile sizlere yatırım teşvikleri sunmak proje ,&uuml;r&uuml;n hizmetleri ile Hizmet kalitesini y&uuml;ksek seviyeye taşımak ve m&uuml;şterilerin her birine &ouml;zenle davranmak &ouml;nceliğimizdir. Amacımız uzman ve yetkin ekibimizle sizlere&nbsp; memnun kalacağınız bir asistanlık hizmeti sağlamaktır. Profesyonel Servis Hizmetleri ile m&uuml;şterilerimizin yeni bilgi teknolojilerini kullanarak, sizlere&nbsp; iş s&uuml;re&ccedil;lerinin hızlandırılması ve verimliliklerinin arttırılması hedeflenmektedir.</p>\r\n<p>&nbsp; &bull;&nbsp; Danışmanlık Hizmetleri<br />&nbsp; &bull;&nbsp; Sağlık&nbsp;<br />&nbsp; &bull;&nbsp; Yatırım Hizmetleri</p>\r\n<p><strong>YATIRIM HİZMETLERİ&nbsp;</strong></p>\r\n<p>Agena ile yatırım piyasalarında artık yalnız değilsiniz. Sizi, tecr&uuml;bemiz ve g&uuml;&ccedil;l&uuml; yerli sermaye yapımızın yer aldığı Yatırım Danışmanlığı hizmetimiz ve yatırım &ccedil;&ouml;z&uuml;mleri ile tanışmaya davet ediyoruz.</p>\r\n<p>Yatırım Danışmanlığı b&ouml;l&uuml;m&uuml;m&uuml;z, risk profiliniz ve getiri hedefleriniz doğrultusunda, para ve sermaye piyasası ara&ccedil;ları ile bunları ihra&ccedil; eden ortaklık ve kuruluşlar hakkında yorum ve tavsiyelerini sizinle paylaşıyor, yatırım kararlarınızı alırken size yalnız bırakmıyor.</p>\r\n<p>&nbsp; &bull; Getiri tercihlerinizin belirlenmesi,<br />&nbsp; &bull; Risk profilinize uygun varlık dağılımı ve tavsiyeleri hazırlanması,<br />&nbsp; &bull;&nbsp;Risk profilinize uygun varlık dağılımı ve tavsiyeleri hazırlanması.</p>', '4698212423774-457-Photo3.jpg', 'fa-share-alt', '', 'Professional Hizmetler', 3, '1', '1', 'tr'),
(4, 'Arama Motoru Optimizasyonu', 'Curabitur turpis. Proin viverra, ligula sit amet ultrices semper, ligula arcu tristique sapien, a accumsan nisi mauris ac eros.', '<p>İngilizce&rsquo;deki &ldquo;Search Engine Optimization&rdquo; kelimelerinin kısaltmasından oluşan SEO, dijital pazarlamanın en &ouml;nemli alanlarından biridir. T&uuml;rk&ccedil;e&rsquo;de &ldquo;Arama Motoru Optimizasyonu&rdquo; olarak ifade edilen SEO, sitenizin, internet &uuml;zerinden arama yapan kullanıcıların aradıkları i&ccedil;eriklere dair en alakalı ve doğru verileri bulmalarını sağlayan arama motorlarının sıralama kriterlerine uygun bir şekilde optimize edilmesi s&uuml;re&ccedil;lerinin tamamıdır. Sitenizin, diğer siteler arasından sıyrılarak kullanıcılara getirilmesi a&ccedil;ısından b&uuml;y&uuml;k &ouml;nem taşıyan SEO işlemi, sitenizi Google ve diğer arama motorlarının sıralama kriterlerine uyumlu hale getirir.</p>\r\n<h2>SEO Nasıl Yapılır?</h2>\r\n<p>SEO &ccedil;alışması yalnızca belirli kelimelerde sıralama y&uuml;kseltmenin &ouml;tesinde bir s&uuml;re&ccedil;tir. SEO&rsquo;nun amacı kullanıcıların yaptıkları sorgulara g&ouml;re en doğru bilgi ve hizmeti verebilmektir. VIVAKurumsal Medya olarak SEO hizmeti verdiğimiz firmalara en yararlı olacak i&ccedil;eriği, arama motorlarının teknik anlamda bu i&ccedil;eriğe daha kolay ulaşabilmesini ve i&ccedil;eriğin kalitesini arttırmak i&ccedil;in bağlantı iyileştirmeleri ger&ccedil;ekleştiriyoruz.</p>\r\n<p>Alanında uzman SEO ekibimiz, eğitimlere katılarak kendini her an daha da geliştirmekte ve SEO&rsquo;daki yenilikleri &ccedil;alışmalarına titizlikle yansıtmaktadır. Kesintisiz ekip koordinasyonumuz sayesinde de bilgilerimiz daima g&uuml;ncel kalmaktadır.</p>', '8806204725988-861-planning_hire_seo_expert.png', 'fa-share-alt', '', '', 4, '1', '0', 'tr');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `hizmet_ayar`
--

CREATE TABLE `hizmet_ayar` (
  `id` int(11) NOT NULL,
  `back_color` varchar(22) NOT NULL,
  `width` varchar(2) NOT NULL,
  `padding` varchar(10) NOT NULL,
  `tip` varchar(2) NOT NULL,
  `font_weight` varchar(22) NOT NULL,
  `icon_color` varchar(22) NOT NULL,
  `baslik_color` varchar(22) NOT NULL,
  `spot_color` varchar(22) NOT NULL,
  `hizmet_color` varchar(22) NOT NULL,
  `divider` varchar(22) NOT NULL,
  `detay_url` varchar(2) NOT NULL,
  `hizmet_limit` varchar(2) NOT NULL,
  `detay_button_bg` varchar(22) NOT NULL,
  `detay_button_color` varchar(22) NOT NULL,
  `tags` text NOT NULL,
  `meta_desc` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `hizmet_ayar`
--

INSERT INTO `hizmet_ayar` (`id`, `back_color`, `width`, `padding`, `tip`, `font_weight`, `icon_color`, `baslik_color`, `spot_color`, `hizmet_color`, `divider`, `detay_url`, `hizmet_limit`, `detay_button_bg`, `detay_button_color`, `tags`, `meta_desc`) VALUES
(1, 'F8F8F8', '0', '85', '0', 'bold', '0', '333333', '666666', '0', 'divider', '1', '6', '0', 'FFFFFF', 'etiket', 'aciklama');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `htmlsayfa`
--

CREATE TABLE `htmlsayfa` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) NOT NULL,
  `icerik` text NOT NULL,
  `seo_url` varchar(222) NOT NULL,
  `tags` text NOT NULL,
  `meta_desc` text NOT NULL,
  `dil` varchar(22) NOT NULL,
  `durum` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `htmlsayfa`
--

INSERT INTO `htmlsayfa` (`id`, `baslik`, `icerik`, `seo_url`, `tags`, `meta_desc`, `dil`, `durum`) VALUES
(1, 'Gizlilik Sözleşmesi', '<h2 class=\"heading-2\">Gizlilik ve Kişisel Verilerin Korunması Politikası</h2>\r\n<p class=\"mb30\">Kişisel verilerin korunması Agena Danışmanlık Tic A.Ş. (&ldquo;Agena Business Group&rdquo;) i&ccedil;in &ouml;nemli bir konudur. Agena Business Groupveri sorumlusu olarak, 6698 Sayılı Kişisel Verilerin Korunması Kanunu&rsquo;na (&ldquo;KVK Kanunu&rdquo;) uyum sağlanması i&ccedil;in KVK Kanunu&rsquo;nun &ouml;ng&ouml;rd&uuml;ğ&uuml; ilkeleri benimsemekte, kişisel verilerin işlenmesi, silinmesi, yok edilmesi, anonim hale getirilmesi, aktarılması, ilgili kişinin aydınlatılması ve veri g&uuml;venliğinin sağlanmasıyla ilgili y&uuml;k&uuml;ml&uuml;l&uuml;klerini yerine getirmektedir. Bu kapsamda d&uuml;zenlenen Gizlilik ve Kişisel Verilerin Korunması Politikası,Agena Business Group&rsquo;a ait [<a href=\"http://magazadestek.n11.com/\" target=\"_blank\" rel=\"noopener\">https://plus.agenabusinessgroup.com/</a>] alan adlı internet sitesinde &uuml;zerinden ger&ccedil;ekleşen kişisel veri işleme s&uuml;re&ccedil;lerinde verisi işlenen ger&ccedil;ek kişilerin (&ldquo;İlgili Kişi&rdquo;) erişimine sunulmaktadır.</p>\r\n<h3 class=\"heading-3\">1. Gizlilik ve Kişisel Verilerin Korunması Politikasının Kapsam ve Amacı</h3>\r\n<p class=\"mb20\">İşbu Gizlilik ve Kişisel Verilerin Korunması Politikası;</p>\r\n<ul>\r\n<li>a. Kişisel verileri toplama y&ouml;ntemlerini ve hukuki sebeplerini,</li>\r\n<li class=\"mb10\">b. Hangi kişi gruplarının kişisel verilerinin işlendiğini (Veri Konusu Kişi Grubu Kategorizasyonu),</li>\r\n<li class=\"mb10\">c. Bu kişi gruplarına ilişkin olarak hangi kategoride kişisel veri işlendiğini (Veri Kategorileri) ve &ouml;rnek veri t&uuml;rlerini,</li>\r\n<li class=\"mb10\">d. Bu kişisel verilerin hangi iş s&uuml;re&ccedil;lerinde ve hangi ama&ccedil;larla kullanıldığını,</li>\r\n<li class=\"mb10\">e. Kişisel verilerin g&uuml;venliğini sağlamak amacıyla alınan teknik ve idari tedbirleri,</li>\r\n<li class=\"mb10\">f. Kişisel verilerin kimlere ve hangi ama&ccedil;la aktarılabileceğini,</li>\r\n<li class=\"mb10\">g. Kişisel verileri saklama s&uuml;relerini,</li>\r\n<li class=\"mb10\">h. İlgili Kişiler&rsquo;in kişisel verileri &uuml;zerindeki haklarının neler olduğunu ve bu hakları nasıl kullanabileceklerini,</li>\r\n</ul>\r\n<p>a&ccedil;ıklamaktadır.</p>\r\n<h4 class=\"heading-4\">a. Kişisel Verileri Toplama Y&ouml;ntemleri ve Hukuki Sebepleri</h4>\r\n<p class=\"mb30\">Agena Business Group kişisel verileri sair iletişim kanalları aracılığıyla işitsel, elektronik veya yazılı olarak, KVK Kanunu&rsquo;nda belirtilen kişisel veri işleme şartlarına uygun olarak ve işbu Gizlilik/Kişisel Verilerin Korunması Politikası&rsquo;nda belirtilen hukuki sebepler doğrultusunda toplamaktadır.</p>\r\n<h4 class=\"heading-4\">b. Veri Konusu Kişi Grubu Kategorizasyonu</h4>\r\n<p class=\"mb30\">Agena Business Group kişisel veri işleme s&uuml;re&ccedil;lerinde ve bu s&uuml;re&ccedil;lere bağlı faaliyetlerde kişisel verileri işlenen veri konusu kişi gruplarını aşağıdaki şekilde kategorize etmektedir. Bununla beraber KVK Kanunu&rsquo;nun 5. ve 6. maddelerinde belirtilen kişisel veri işleme şartlarına uygun olarak ve işbu Gizlilik/Kişisel Verilerin Korunması Politikası&rsquo;nda belirtilen hukuki sebepler doğrultusunda aşağıda detaylı olarak yer alan kişi gruplarının kişisel verileri işlenebilmektedir.</p>\r\n<h4 class=\"heading-4\">c. Veri Sahibi Kategorileri ve &Ouml;rnek Veri T&uuml;rleri</h4>\r\n<p class=\"mb20\"><strong>&Uuml;ye İşyeri Yetkilisi, &Ccedil;alışanı, Hissedarları</strong></p>\r\n<ul>\r\n<li class=\"mb10\"><strong>Kimlik Bilgisi:</strong>&nbsp;Ad, soyadı, T.C. kimlik numarası</li>\r\n<li class=\"mb10\"><strong>İletişim Bilgisi:</strong>&nbsp;cep telefonu, e-posta adresi, adres, posta kodu, sabit telefon</li>\r\n<li class=\"mb10\"><strong>Finansal Bilgi:</strong>&nbsp;Vergi dairesi, fatura bilgileri</li>\r\n<li class=\"mb10\"><strong>Risk Y&ouml;netimi Bilgisi:</strong>&nbsp;IP adresi</li>\r\n<li class=\"mb10\"><strong>İşlem G&uuml;venliği Bilgisi:</strong>&nbsp;Şifre, parola bilgileri</li>\r\n<li class=\"mb10\"><strong>Hukuki İşlem ve Uyum Bilgisi:</strong>&nbsp;Verilen hizmetin başlama ve bitiş zamanı, yararlanılan hizmetin t&uuml;r&uuml;, aktarılan veri miktarı (trafik verisi), imza sirk&uuml;leri</li>\r\n</ul>\r\n<h4 class=\"heading-4\">d. Kişisel Verilerin Hangi İş S&uuml;re&ccedil;lerinde ve Hangi Ama&ccedil;larla Kullanıldığı</h4>\r\n<p class=\"mb20\"><strong>&Uuml;ye İşyeri Yetkilisi, &Ccedil;alışanı, Hissedarları</strong></p>\r\n<ul>\r\n<li class=\"mb10\">Duyuru ama&ccedil;lı mailing yapılması,</li>\r\n<li class=\"mb10\">Eğitim s&uuml;re&ccedil;lerinin y&uuml;r&uuml;t&uuml;lmesi,</li>\r\n<li class=\"mb10\">Hukuki s&uuml;re&ccedil;ler ve mevzuata uyum,</li>\r\n<li class=\"mb10\">İdari ve adli makamlardan gelen bilgi taleplerinin cevaplandırılması,</li>\r\n<li class=\"mb10\">Bilgi ve işlem g&uuml;venliği sağlanması ve k&ouml;t&uuml; ama&ccedil;lı kullanımın &ouml;nlenmesi,</li>\r\n<li class=\"mb10\">İşlenen verilerin g&uuml;ncel ve doğru olmasının sağlanması amacıyla gerekli d&uuml;zenlemelerin yapılması,</li>\r\n<li class=\"mb10\">Hukuki y&uuml;k&uuml;ml&uuml;l&uuml;klerin yerine getirilmesi ,</li>\r\n<li class=\"mb10\">&Uuml;ye İşyerinin sorularına &ccedil;&ouml;z&uuml;m bulmak,</li>\r\n<li class=\"mb10\">Eğitim ve etkinliklere davet etmek,</li>\r\n<li class=\"mb10\">Platform altyapısındaki değişiklikler/yenilikler hakkında bilgilendirmek,</li>\r\n<li class=\"mb10\">Platform &uuml;zerinden soru ve taleplere ilişkin mesajlaşma</li>\r\n</ul>\r\n<h4 class=\"heading-4\">e. Kişisel Verilerin G&uuml;venliğini Sağlamak Amacıyla Alınan Teknik ve İdari Tedbirler</h4>\r\n<p class=\"mb30\">Agena Business Group, kişisel verilerinizin gizliliği, b&uuml;t&uuml;nl&uuml;ğ&uuml; ve g&uuml;venliğinin sağlanması i&ccedil;in gerekli teknik ve idari her t&uuml;rl&uuml; tedbiri almayı ve gerekli &ouml;zeni g&ouml;stermeyi taahh&uuml;t etmektedir.</p>\r\n<p class=\"mb30\">Agena Business Group, kişisel verilere yetkisiz erişimi, hatalı kullanımı, kişisel verilerin hukuka aykırı olarak işlenmesini, ifşa edilmesini, değiştirilmesini veya imha edilmesini engellemek i&ccedil;in gerekli &ouml;nlemleri almaktadır. Agena Business Group kişisel verileri işlerken g&uuml;venlik duvarları ve G&uuml;venli Soket Katmanı (SSL) şifrelemesi gibi genel kabul g&ouml;rm&uuml;ş g&uuml;venlik teknolojisi standartlarını kullanmaktadır. Buna ek olarak, web sitesi, mobil uygulama ve mobil sitesi aracılığıyla Agena Business Group&rsquo;e kişisel verilerinizi g&ouml;nderirken, bu veriler SSL kullanılarak aktarılmaktadır.</p>\r\n<p class=\"mb30\">Agena Business Group işlediği kişisel verilere hukuka aykırı erişimin engellenmesi, bu verilerin hukuka aykırı işlenmesinin &ouml;nlenmesi ve kişisel verilerin muhafazasının sağlanmasına ilişkin olarak:</p>\r\n<ul>\r\n<li class=\"mb10\">Kişisel verilerin alındığı web sitesi veya mobil uygulamadaki t&uuml;m alanlar SSL ile korur,</li>\r\n<li class=\"mb10\">Web sitesi veya mobil uygulamadan toplanan kişisel verilerin hukuka aykırı olarak işlenmemesi i&ccedil;in, &ccedil;alışanlarına y&ouml;nelik erişim yetki ve kontrol matrisleri oluşturur ve uygulamaya alır,</li>\r\n<li class=\"mb10\">Kişisel verilere hukuka aykırı olarak erişilmemesini sağlamak &uuml;zere; periyodik olarak sızma testleri yaptırır, sistemin yetkisiz erişimlere dayanıklılığını test eder,</li>\r\n<li class=\"mb10\">Birincil işleme amacı dışında kalan t&uuml;m ikincil veri işlemeler bakımından, Pseudonymization (takma adlı veri) y&ouml;ntemini kullanır. Pseudonymous verinin ilgili kişinin tespit edilmesini olanaksız kılmasını sağlamak amacıyla da bu verinin yer aldığı sistemlerde şifreleme y&ouml;ntemleri kullanır ve bu verilere daha sıkı bir erişim yetki ve kontrol politikası uygular,</li>\r\n<li class=\"mb10\">Kağıt ortamdaki kişisel verilerin mutlaka kilitli dolaplarda muhafaza edilmesini ve sadece yetkili kişiler tarafından erişilmesini sağlar.</li>\r\n</ul>\r\n<p class=\"mb30\">Agena Business Group&rsquo;un gerekli bilgi g&uuml;venliği &ouml;nlemlerini almasına karşın, Agena Business Group tarafından işletilen platformlara veya Agena Business Group sistemine yapılan saldırılar sonucunda kişisel verilerin zarar g&ouml;rmesi veya yetkisiz &uuml;&ccedil;&uuml;nc&uuml; kişilerin eline ge&ccedil;mesi durumunda, Agena Business Group bu durumu derhal sizlere ve Kişisel Verileri Koruma Kurulu&rsquo;na bildirir ve gerekli &ouml;nlemleri alır.</p>\r\n<h4 class=\"heading-4\">f. Kişisel Verilerin Kimlere ve Hangi Ama&ccedil;la Aktarılabileceği</h4>\r\n<p class=\"mb30\">Agena Business Group kişisel verileri yalnızca işbu Gizlilik ve Kişisel Verilerin Korunması Politikası&rsquo;nda belirtilen ama&ccedil;lar doğrultusunda ve KVK Kanunu&rsquo;nun 8. ve 9. maddelerine uygun olarak &uuml;&ccedil;&uuml;nc&uuml; kişilere aktarmaktadır.</p>\r\n<h4 class=\"heading-4\">g. Kişisel Verileri Saklanma S&uuml;releri</h4>\r\n<p class=\"mb30\">Agena Business Group işlediği kişisel verileri ilgili mevzuatta &ouml;ng&ouml;r&uuml;len veya işleme amacının gerektirdiği s&uuml;reler boyunca KVK Kanunu ile uyumlu olarak muhafaza eder. Kişisel Veri Saklama ve İmha Politikamızda bu s&uuml;reler yaklaşık olarak aşağıdaki gibidir:</p>\r\n<table>\r\n<tbody>\r\n<tr>\r\n<td>&Uuml;ye İşyeri Yetkilisi, &Ccedil;alışanı, Hissedarlarına ilişkin kişisel veriler</td>\r\n<td>Hukuki ilişki sona erdikten sonra 10 yıl</td>\r\n<td>6098 Sayılı Kanun</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<h4 class=\"heading-4\">h. İlgili Kişiler&rsquo;in Kişisel Verileri &Uuml;zerindeki Haklarının Neler Olduğunu ve Bu Hakları Nasıl Kullanabilecekleri</h4>\r\n<p class=\"mb30\">Agena Business Group tarafından işlenen kişisel veriler &uuml;zerinde İlgili Kişi&rsquo;nin KVK Kanunu madde 11 uyarınca sahip olduğu haklar aşağıda sıralanmaktadır:</p>\r\n<ul>\r\n<li class=\"mb10\">Kişisel veri işlenip işlenmediğini &ouml;ğrenme,</li>\r\n<li class=\"mb10\">Kişisel verileri işlenmişse buna ilişkin bilgi talep etme,</li>\r\n<li class=\"mb10\">Kişisel verilerin işlenme amacını ve bunların amacına uygun kullanılıp kullanılmadığını &ouml;ğrenme,</li>\r\n<li class=\"mb10\">Yurt i&ccedil;inde veya yurt dışında kişisel verilerin aktarıldığı &uuml;&ccedil;&uuml;nc&uuml; kişileri bilme,</li>\r\n<li class=\"mb10\">Kişisel verilerin eksik veya yanlış işlenmiş olması h&acirc;linde bunların d&uuml;zeltilmesini isteme,</li>\r\n<li class=\"mb10\">KVK Kanunu 7. maddede &ouml;ng&ouml;r&uuml;len şartlar &ccedil;er&ccedil;evesinde kişisel verilerin silinmesini veya yok edilmesini isteme,</li>\r\n<li class=\"mb10\">(d) ve (e) bentleri uyarınca yapılan işlemlerin, kişisel verilerin aktarıldığı &uuml;&ccedil;&uuml;nc&uuml; kişilere bildirilmesini isteme,</li>\r\n<li class=\"mb10\">İşlenen verilerin m&uuml;nhasıran otomatik sistemler vasıtasıyla analiz edilmesi suretiyle kişinin kendisi aleyhine bir sonucun ortaya &ccedil;ıkmasına itiraz etme,</li>\r\n<li class=\"mb10\">Kişisel verilerin kanuna aykırı olarak işlenmesi sebebiyle zarara uğraması h&acirc;linde zararın giderilmesini talep etme.</li>\r\n</ul>\r\n<p class=\"mb30\">Kişisel verileriniz &uuml;zerindeki haklarınızı kullanmak amacıyla; Agena Business Group web sitesinde yer alan KVK Kanunu madde 13 uyarınca d&uuml;zenlenen &ldquo;Başvuru Formu&rdquo;&rsquo;nda belirtilen y&ouml;ntemlerle başvurunuzu yapabilir ve haklarınızı kullanabilirsiniz.</p>\r\n<h3 class=\"heading-3\">2. Kişisel Verilerin Silinmesi, Yok Edilmesi ve Anonimleştirilmesi Şartları</h3>\r\n<p class=\"mb30\">Agena Business Group, web sitesi, mobil uygulaması veya mobil sitesi aracılığıyla işlediği kişisel verileri, KVK Kanunu madde 7, 17 ve T&uuml;rk Ceza Kanunu madde 138 uyarınca ilgili kanunların &ouml;ng&ouml;rd&uuml;ğ&uuml; s&uuml;reler ve/veya işleme amacının gerekli kıldığı s&uuml;reler boyunca saklamaktadır. Bu s&uuml;relerin sona ermesi durumunda ise Kişisel Verilerin Silinmesi, Yok Edilmesi veya Anonim Hale Getirilmesi Hakkında Y&ouml;netmelik h&uuml;k&uuml;mleri uyarınca silecek, yok edecek veya anonim hale getirecektir.</p>\r\n<p class=\"mb30\">Agena Business Group tarafından kişisel verilerin silinmesi, kişisel verilerin ilgili kullanıcılar i&ccedil;in hi&ccedil;bir şekilde erişilemez ve tekrar kullanılamaz hale getirilmesi işlemini ifade etmektedir. Agena Business Group bunun i&ccedil;in kullanıcı seviyesinde erişim yetki ve kontrol matrisi oluşturur ve uygulamaya alır. Veri tabanında silme işleminin ger&ccedil;ekleştirilmesi i&ccedil;in gerekli tedbirleri alır.</p>\r\n<p class=\"mb30\">Agena Business Group tarafından kişisel verilerin yok edilmesi, kişisel verilerin hi&ccedil; kimse tarafından hi&ccedil;bir şekilde erişilemez, geri getirilemez ve tekrar kullanılamaz hale getirilmesi işlemini ifade etmektedir.</p>\r\n<p class=\"mb30\">Agena Business Group tarafından kişisel verilerin anonim hale getirilmesi, kişisel verilerin başka verilerle eşleştirilse dahi hi&ccedil;bir surette kimliği belirli veya belirlenebilir bir ger&ccedil;ek kişiyle ilişkilendirilemeyecek hale getirilmesini ifade etmektedir.</p>\r\n<p class=\"mb30\">Agena Business Group, Kişisel Verilerin Silinmesi, Yok Edilmesi veya Anonim Hale Getirilmesi Hakkında Y&ouml;netmelik uyarınca hazırladığı Kişisel Verilerin Saklanması ve İmhası Politikası kapsamında silme, yok etme ve anonim hale getirmeye ilişkin y&ouml;ntemleri ve aldığı teknik ve idari tedbirleri ayrıntılı olarak a&ccedil;ıklamaktadır. Bu Politika&rsquo;da ayrıca Y&ouml;netmeliğin &ouml;ng&ouml;rd&uuml;ğ&uuml; periyodik imhanın ger&ccedil;ekleştirileceği zaman aralığı 6 ay olarak belirlenmiştir.</p>\r\n<h3 class=\"heading-3\">3. Gizlilik/Kişisel Verilerin Korunması Politikası&rsquo;nda Yapılacak Değişiklikler</h3>\r\n<p class=\"mb30\">Agena Business Group, işbu Gizlilik/Kişisel Verilerin Korunması Politikası&rsquo;nda her zaman değişiklik yapabilir. Bu değişiklikler, değiştirilmiş yeni Gizlilik/Kişisel Verilerin Korunması Politikası&rsquo;nın yayınlanmasıyla birlikte derhal ge&ccedil;erlilik kazanır. İşbu Gizlilik/Kişisel Verilerin Korunması Politikası&rsquo;ndaki değişikliklerden haberdar olmanız i&ccedil;in gerekli bilgilendirme yapılacaktır.</p>', 'gizlilik-sozlesmesi', 'Gizlilik Sözleşmesi', 'Gizlilik Sözleşmesi', 'tr', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `insan_kaynaklari`
--

CREATE TABLE `insan_kaynaklari` (
  `id` int(11) NOT NULL,
  `isim` varchar(222) DEFAULT NULL,
  `d_tarih` varchar(22) DEFAULT NULL,
  `cinsiyet` varchar(22) DEFAULT NULL,
  `medeni` varchar(22) DEFAULT NULL,
  `kangrubu` varchar(22) DEFAULT NULL,
  `mailadresi` varchar(44) DEFAULT NULL,
  `telno` varchar(22) DEFAULT NULL,
  `askerlik` varchar(222) DEFAULT NULL,
  `ehliyet` varchar(222) DEFAULT NULL,
  `il` varchar(22) DEFAULT NULL,
  `ilce` varchar(222) DEFAULT NULL,
  `egitim` text DEFAULT NULL,
  `yabancidil` text DEFAULT NULL,
  `tecrube` text DEFAULT NULL,
  `kisabilgi` text DEFAULT NULL,
  `tarih` datetime DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kargo`
--

CREATE TABLE `kargo` (
  `id` int(11) NOT NULL,
  `kargo_adi` varchar(222) DEFAULT NULL,
  `takip_no` text DEFAULT NULL,
  `siparis_urun_id` varchar(22) DEFAULT NULL,
  `sms_mesaj` text DEFAULT NULL,
  `eposta_mesaj` text DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `kargo`
--

INSERT INTO `kargo` (`id`, `kargo_adi`, `takip_no`, `siparis_urun_id`, `sms_mesaj`, `eposta_mesaj`) VALUES
(1, 'Aras Kargo', '56456434313', '3', '', ''),
(2, 'qweqw', 'qweqw', '5', 'qweqw', 'weqweqw'),
(3, 'yurtiçi', '23142142', '6', '32423', '432432'),
(4, 'yurtiçi kargo', '065234', '8', '', '<b></b>');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `katalog`
--

CREATE TABLE `katalog` (
  `id` int(11) NOT NULL,
  `baslik` varchar(244) DEFAULT NULL,
  `gorsel` text DEFAULT NULL,
  `url` text DEFAULT NULL,
  `dil` varchar(22) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `katalog`
--

INSERT INTO `katalog` (`id`, `baslik`, `gorsel`, `url`, `dil`) VALUES
(1, '2019/Yaz Kreasyonu Fiyat Listesi', 'katalog.jpg', 'katalog.pdf', 'tr'),
(2, 'Erkek Takım Elbise Beden Kataloğu', 'katalog2.jpg', 'katalog.pdf', 'tr'),
(3, 'Elektronik Aletler Fiyat listesi', 'katalog3.jpg', 'katalog.pdf', 'tr');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `loader`
--

CREATE TABLE `loader` (
  `id` int(11) NOT NULL,
  `icon` text NOT NULL,
  `back_color` varchar(22) NOT NULL,
  `durum` varchar(2) NOT NULL,
  `delay` varchar(22) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `loader`
--

INSERT INTO `loader` (`id`, `icon`, `back_color`, `durum`, `delay`) VALUES
(1, '1547450032085-397-index.comet-spinner.svg', '252E2C', '0', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `marka`
--

CREATE TABLE `marka` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `gorsel` text DEFAULT NULL,
  `url` text NOT NULL,
  `sira` int(11) NOT NULL,
  `durum` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `marka`
--

INSERT INTO `marka` (`id`, `baslik`, `gorsel`, `url`, `sira`, `durum`) VALUES
(1, 'Referans 1', '9822079523759-687-marka1_rs.png', 'index.html', 1, '1'),
(2, 'Referans 2', '8418772533309-927-marka2.png', '', 2, '1'),
(3, 'Referans 3', '4124571666576-770-marka3.png', 'index.html', 3, '1'),
(4, 'Referans 4', '2953081899164-476-marka4.png', '', 4, '1'),
(5, 'Referans 5', '4097643368520-163-marka5.png', '', 5, '1'),
(6, 'Referans 6', '9118544758541-651-marka7.png', '', 6, '1'),
(9, 'Referans 7', '5929426518069-469-marka8.png', '', 7, '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `marka_ayar`
--

CREATE TABLE `marka_ayar` (
  `id` int(11) NOT NULL,
  `back_color` varchar(22) DEFAULT NULL,
  `width` varchar(22) DEFAULT NULL,
  `padding` varchar(22) DEFAULT NULL,
  `divider` varchar(22) DEFAULT NULL,
  `font_weight` varchar(22) NOT NULL,
  `baslik_color` varchar(22) DEFAULT NULL,
  `spot_color` varchar(22) DEFAULT NULL,
  `marka_limit` varchar(22) NOT NULL,
  `tags` text NOT NULL,
  `meta_desc` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `marka_ayar`
--

INSERT INTO `marka_ayar` (`id`, `back_color`, `width`, `padding`, `divider`, `font_weight`, `baslik_color`, `spot_color`, `marka_limit`, `tags`, `meta_desc`) VALUES
(1, 'FFFFFF', '1', '65', 'divider', 'bold', '0', '666666', '10', 'tagla', 'aciklamalar');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `mesaj`
--

CREATE TABLE `mesaj` (
  `id` int(11) NOT NULL,
  `isim` varchar(222) DEFAULT NULL,
  `eposta` varchar(222) DEFAULT NULL,
  `telno` varchar(22) DEFAULT NULL,
  `mesaj` text DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL,
  `tarih` datetime DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `moduller`
--

CREATE TABLE `moduller` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `kod` text DEFAULT NULL,
  `sira` int(11) DEFAULT NULL,
  `durum` varchar(2) NOT NULL DEFAULT '1'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `moduller`
--

INSERT INTO `moduller` (`id`, `baslik`, `kod`, `sira`, `durum`) VALUES
(1, 'Üst Tetikleyici', 'includes/template/_modules/trigger_top.php', 1, '1'),
(2, 'Hizmetler', 'includes/template/_modules/services.php', 2, '1'),
(3, 'Ürünler ve Ürün Grupları', 'includes/template/_modules/products.php', 3, '1'),
(4, 'Orta Slider', 'includes/template/_modules/slider_middle.php', 5, '0'),
(5, 'Sayaç', 'includes/template/_modules/counters.php', 7, '1'),
(6, 'Pricing Table', 'includes/template/_modules/pricing_table.php', 8, '0'),
(7, 'Blog', 'includes/template/_modules/blog.php', 9, '1'),
(8, 'Projeler', 'includes/template/_modules/projects.php', 6, '1'),
(9, 'Ekibimiz', 'includes/template/_modules/team.php', 10, '0'),
(10, 'Özellikler', 'includes/template/_modules/features.php', 11, '1'),
(11, 'Foto Galeri', 'includes/template/_modules/photo_gallery.php', 12, '0'),
(12, 'Müşteri Yorumları', 'includes/template/_modules/comments.php', 14, '1'),
(13, 'Video Galeri', 'includes/template/_modules/videos.php', 13, '0'),
(14, 'Belgeler', 'includes/template/_modules/certificate.php', 15, '0'),
(15, 'E-Bülten', 'includes/template/_modules/bulten.php', 18, '1'),
(16, 'Markalar', 'includes/template/_modules/clients.php', 19, '1'),
(18, 'Hakkımızda Alanı', 'includes/template/_modules/about.php', 4, '0'),
(19, 'Beceriler/Uzmanlıklar', 'includes/template/_modules/skills.php', 16, '0'),
(20, 'Sık Sorulan Sorular', 'includes/template/_modules/faq.php', 17, '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `odeme_ayar`
--

CREATE TABLE `odeme_ayar` (
  `id` int(11) NOT NULL,
  `pos_tur` varchar(2) DEFAULT NULL,
  `simge` varchar(22) DEFAULT NULL,
  `sepet_sistemi` varchar(2) DEFAULT NULL,
  `wp_siparis` varchar(2) DEFAULT NULL,
  `stok_durum` varchar(2) DEFAULT NULL,
  `stok_gorunum` varchar(2) DEFAULT NULL,
  `normal_siparis` varchar(2) DEFAULT NULL,
  `kredi_kart` varchar(2) NOT NULL,
  `eft` varchar(2) NOT NULL,
  `button_bg` varchar(22) DEFAULT NULL,
  `button_text_color` varchar(22) DEFAULT NULL,
  `kargo_sistemi` varchar(2) NOT NULL,
  `kargo_limit` varchar(30) DEFAULT NULL,
  `cart_icon` text DEFAULT NULL,
  `cart_color` varchar(22) NOT NULL,
  `cart_count_bg` varchar(22) NOT NULL,
  `cart_count_color` varchar(22) NOT NULL,
  `sepet_step` varchar(2) NOT NULL,
  `paytr_id` varchar(222) NOT NULL,
  `paytr_key` varchar(222) NOT NULL,
  `paytr_salt` varchar(222) NOT NULL,
  `shopier_key` text NOT NULL,
  `shopier_secret` text NOT NULL,
  `iyzico_key` text NOT NULL,
  `iyzico_secure` text NOT NULL,
  `payu_merchant` text NOT NULL,
  `payu_secret` text NOT NULL,
  `paywant_key` text NOT NULL,
  `paywant_secret` text NOT NULL,
  `paywant_odeme_tur` varchar(11) DEFAULT NULL,
  `kargolimit_product` varchar(2) NOT NULL,
  `kargolimit_header` varchar(2) NOT NULL,
  `kargolimit_bg_1` varchar(11) NOT NULL,
  `kargolimit_bg_2` varchar(11) NOT NULL,
  `kargolimit_font` varchar(22) NOT NULL,
  `kargolimit_width` varchar(2) NOT NULL,
  `kargolimit_text_color` varchar(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `odeme_ayar`
--

INSERT INTO `odeme_ayar` (`id`, `pos_tur`, `simge`, `sepet_sistemi`, `wp_siparis`, `stok_durum`, `stok_gorunum`, `normal_siparis`, `kredi_kart`, `eft`, `button_bg`, `button_text_color`, `kargo_sistemi`, `kargo_limit`, `cart_icon`, `cart_color`, `cart_count_bg`, `cart_count_color`, `sepet_step`, `paytr_id`, `paytr_key`, `paytr_salt`, `shopier_key`, `shopier_secret`, `iyzico_key`, `iyzico_secure`, `payu_merchant`, `payu_secret`, `paywant_key`, `paywant_secret`, `paywant_odeme_tur`, `kargolimit_product`, `kargolimit_header`, `kargolimit_bg_1`, `kargolimit_bg_2`, `kargolimit_font`, `kargolimit_width`, `kargolimit_text_color`) VALUES
(1, '0', '₺', '1', '1', '0', '0', '0', '1', '1', 'F63440', 'FFFFFF', '1', '0', 'fa fa-shopping-bag', 'E8234A', 'EDF62A', '000000', '1', '174837', 'rosBFj8gsth5e6U9', 'hcMm9YjbJ8Nqzat8', '356b244f607d3287d76b0eb5c9365524', 'bf8a46006da60aaec625faf5e7213d7b', '', '', '', '', '', '', '1,2,3', '1', '1', 'F63440', '243559', 'raleway', '0', 'FFFFFF');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `ozellik`
--

CREATE TABLE `ozellik` (
  `id` int(11) NOT NULL,
  `icon` varchar(222) DEFAULT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `spot` text DEFAULT NULL,
  `sira` int(11) NOT NULL,
  `anasayfa` varchar(2) DEFAULT NULL,
  `dil` varchar(22) NOT NULL,
  `durum` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `ozellik`
--

INSERT INTO `ozellik` (`id`, `icon`, `baslik`, `spot`, `sira`, `anasayfa`, `dil`, `durum`) VALUES
(1, 'fa-google', 'Google ile Tam Optimize', '                                                                                                                                                Sed cursus turpis vitae tortor. Sed in libero ut nibh placerat accumsan.                                                                                                                                ', 1, '1', 'tr', '1'),
(2, 'fa-twitter', 'Twitter Son Mentionlar', '                                    Aenean massa. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Vivamus laoreet.                                ', 2, '1', 'tr', '1'),
(3, 'fa-address-book', 'Özelleştirilebilir Maps', 'Phasellus leo dolor, tempus non, auctor et, hendrerit quis, nisi. Praesent ac sem eget est egestas volutpat. Nulla', 3, '1', 'tr', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `ozellik_ayar`
--

CREATE TABLE `ozellik_ayar` (
  `id` int(11) NOT NULL,
  `back_color` varchar(22) NOT NULL,
  `width` varchar(22) NOT NULL,
  `padding` varchar(22) NOT NULL,
  `baslik_color` varchar(22) NOT NULL,
  `spot_color` varchar(22) NOT NULL,
  `head_color` varchar(22) NOT NULL,
  `icon_color` varchar(22) NOT NULL,
  `icon_border_radius` varchar(22) NOT NULL,
  `icon_back_color` varchar(22) NOT NULL,
  `box_head_color` varchar(22) NOT NULL,
  `box_spot_color` varchar(22) NOT NULL,
  `ozellik_limit` varchar(11) NOT NULL,
  `ozellik_button` varchar(22) NOT NULL,
  `button_bg` varchar(22) NOT NULL,
  `tags` text NOT NULL,
  `meta_desc` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `ozellik_ayar`
--

INSERT INTO `ozellik_ayar` (`id`, `back_color`, `width`, `padding`, `baslik_color`, `spot_color`, `head_color`, `icon_color`, `icon_border_radius`, `icon_back_color`, `box_head_color`, `box_spot_color`, `ozellik_limit`, `ozellik_button`, `button_bg`, `tags`, `meta_desc`) VALUES
(1, 'FFFFFF', '1', '90', 'FFFFFF', '999999', '333333', 'FFFFFF', '60', '6BBDEF', 'FFFFFF', '666666', '6', '1', 'primary', 'asdsad', '2222222ss');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `page_header`
--

CREATE TABLE `page_header` (
  `id` int(11) NOT NULL,
  `tip` varchar(22) NOT NULL,
  `width` varchar(2) NOT NULL,
  `padding` varchar(11) NOT NULL,
  `bg_color` varchar(11) NOT NULL,
  `text_color` varchar(22) NOT NULL,
  `pasif_text_color` varchar(22) NOT NULL,
  `bg_image` text NOT NULL,
  `page_id` varchar(22) NOT NULL,
  `border_color` varchar(11) NOT NULL,
  `shadow` varchar(1) NOT NULL,
  `baslik` varchar(222) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `page_header`
--

INSERT INTO `page_header` (`id`, `tip`, `width`, `padding`, `bg_color`, `text_color`, `pasif_text_color`, `bg_image`, `page_id`, `border_color`, `shadow`, `baslik`) VALUES
(1, '0', '1', '30', 'F9F9F9', '141E32', '999999', '1.jpg', 'hakkimizda', 'EBEBEB', '1', 'Hakkımızda'),
(2, '0', '0', '30', 'F9F9F9', '131313', '999999', '', 'htmlsayfa', 'EBEBEB', '1', 'HTML Sayfalar'),
(3, '1', '1', '100', 'FFFFFF', 'FFFFFF', '999999', '1275688505-386-teams.jpg', 'ekip', 'EBEBEB', '1', 'Ekibimiz'),
(4, '0', '1', '30', 'F9F9F9', '0', '666', '', 'ozellik', 'EBEBEB', '1', 'Özellikler'),
(5, '0', '1', '30', 'F9F9F9', '0', '666', '', 'belge', 'EBEBEB', '1', 'Belgelerimiz'),
(6, '0', '1', '30', 'f9f9f9', '0', '666', '', 'marka', 'EBEBEB', '1', 'Markalar'),
(8, '0', '1', '30', 'F9F9F9', '0', '666', '', 'pricing', 'EBEBEB', '1', 'Pricing Table'),
(9, '0', '1', '30', 'F9F9F9', '0', '666666', '634369958-382-construction-wallpaper-7.jpg', 'proje', 'EBEBEB', '1', 'Projeler'),
(10, '0', '1', '30', 'f9f9f9', '0', '666', '', 'blog', 'ebebeb', '1', 'Blog'),
(11, '0', '1', '30', 'f9f9f9', '0', '666', '', 'service', 'ebebeb', '1', 'Hizmetler'),
(12, '0', '1', '30', 'F9F9F9', '0', '666', '', 'katalog', 'EBEBEB', '1', 'E-Katalog'),
(13, '0', '1', '30', 'F9F9F9', '0', '666', '', 'bank', 'EBEBEB', '1', 'Hesap Numaraları'),
(14, '0', '1', '20', '374768', 'FFFFFF', 'F8F8F8', '', 'foto', '374768', '1', 'Foto Galeri'),
(15, '0', '1', '30', 'F9F9F9', '0', '666', '', 'video', 'EBEBEB', '1', 'Video Galeri'),
(16, '0', '1', '30', 'f9f9f9', '0', '666', '', 'ik', 'ebebeb', '1', 'İnsan Kaynakları'),
(17, '0', '1', '30', 'F9F9F9', '0', '666', '', 'products', 'EBEBEB', '1', 'Ürünler'),
(18, '0', '1', '30', 'F9F9F9', '0', '666666', '879136992-185-demo-slider.jpg', 'products_detail', 'EBEBEB', '1', 'Ürün Detayları'),
(19, '0', '1', '30', 'f9f9f9', '0', '666', '', 'cart', 'EBEBEB', '1', 'Sepet'),
(20, '0', '1', '30', 'F9F9F9', '0', '666', '', 'alert', 'EBEBEB', '1', 'Başarılı Sipariş'),
(21, '0', '1', '30', 'F9F9F9', '0', '666', '', 'search', 'EBEBEB', '1', 'Arama Sayfası'),
(22, '0', '1', '30', 'F9F9F9', '0', '666', '', 'skills', 'EBEBEB', '1', 'Beceriler/Uzmanlıklar'),
(23, '0', '1', '30', 'F9F9F9', '0', '666', '', 'faq', 'EBEBEB', '1', 'Sık Sorulan Sorular'),
(24, '0', '1', '30', 'F9F9F9', '0', '666666', '', 'uyeler', 'EBEBEB', '1', 'Üyeler'),
(25, '0', '1', '30', 'F9F9F9', '0', '666', '', 'offer', 'EBEBEB', '1', 'Teklif Formu'),
(26, '0', '1', '30', 'F9F9F9', '0', '666666', '', 'tracing', 'EBEBEB', '1', 'Sipariş Takip');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `paywant_user`
--

CREATE TABLE `paywant_user` (
  `id` int(11) NOT NULL,
  `user_id` varchar(22) DEFAULT NULL,
  `user_email` varchar(222) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `popup`
--

CREATE TABLE `popup` (
  `id` int(11) NOT NULL,
  `durum` varchar(2) NOT NULL,
  `tur` varchar(2) NOT NULL,
  `gorsel` text NOT NULL,
  `embed` text NOT NULL,
  `ip_durum` varchar(22) NOT NULL,
  `delay` varchar(22) NOT NULL,
  `url` text NOT NULL,
  `url_target` varchar(2) NOT NULL,
  `padding` varchar(22) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `popup`
--

INSERT INTO `popup` (`id`, `durum`, `tur`, `gorsel`, `embed`, `ip_durum`, `delay`, `url`, `url_target`, `padding`) VALUES
(1, '1', '0', '7836132883094-766-pop.jpg', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/1KvA224PPdk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'yes', '0', '', '1', '0');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `pricing`
--

CREATE TABLE `pricing` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `url` text DEFAULT NULL,
  `fiyat` varchar(22) DEFAULT NULL,
  `odeme_date` varchar(22) DEFAULT NULL,
  `dil` varchar(22) DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL,
  `icon` varchar(222) DEFAULT NULL,
  `tavsiye` varchar(2) DEFAULT NULL,
  `sira` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `pricing`
--

INSERT INTO `pricing` (`id`, `baslik`, `url`, `fiyat`, `odeme_date`, `dil`, `durum`, `icon`, `tavsiye`, `sira`) VALUES
(1, 'FULL LİMİTSİZ - 50 MBPS', 'index.html', '149,90', 'AYLIK', 'tr', '0', 'fa-angle-double-up', '0', 1),
(2, 'FULL LİMİTSİZ - 35 MBPS', 'index.html', '99,90', 'AYLIK', 'tr', '0', 'fa-fighter-jet', '1', 2),
(6, 'FULL LİMİTSİZ - 24 MBPS', 'index.html', '79,90', 'AYLIK', 'tr', '0', 'fa-plane', '0', 3);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `pricing_ayar`
--

CREATE TABLE `pricing_ayar` (
  `id` int(11) NOT NULL,
  `back_color` varchar(22) NOT NULL,
  `width` varchar(2) NOT NULL,
  `padding` varchar(22) NOT NULL,
  `tavsiye_color` varchar(22) NOT NULL,
  `tavsiye_text_color` varchar(22) NOT NULL,
  `icon_color` varchar(22) NOT NULL,
  `ozellik_color` varchar(22) NOT NULL,
  `button_bg` varchar(22) NOT NULL,
  `button_text_color` varchar(22) NOT NULL,
  `text_color` varchar(22) NOT NULL,
  `text_size` varchar(22) NOT NULL,
  `text_weight` varchar(22) NOT NULL,
  `divider` varchar(22) NOT NULL,
  `baslik_color` varchar(22) NOT NULL,
  `spot_color` varchar(22) NOT NULL,
  `font_weight` varchar(22) NOT NULL,
  `tags` text NOT NULL,
  `meta_desc` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `pricing_ayar`
--

INSERT INTO `pricing_ayar` (`id`, `back_color`, `width`, `padding`, `tavsiye_color`, `tavsiye_text_color`, `icon_color`, `ozellik_color`, `button_bg`, `button_text_color`, `text_color`, `text_size`, `text_weight`, `divider`, `baslik_color`, `spot_color`, `font_weight`, `tags`, `meta_desc`) VALUES
(1, 'C4CDE1', '1', '65', '374768', 'FFFFFF', 'D6D6D6', '999999', '646D88', 'FFFFFF', '7FBD44', 'font-30', 'font-exlight', 'divider', 'FFFFFF', '666666', 'bold', '1', '2');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `pricing_ozellik`
--

CREATE TABLE `pricing_ozellik` (
  `id` int(11) NOT NULL,
  `baslik` text DEFAULT NULL,
  `pr_id` varchar(22) DEFAULT NULL,
  `sira` int(11) DEFAULT NULL,
  `dil` varchar(22) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `pricing_ozellik`
--

INSERT INTO `pricing_ozellik` (`id`, `baslik`, `pr_id`, `sira`, `dil`) VALUES
(16, 'AKN YOK !', '1', 1, 'tr'),
(17, '50 Mbps \'e Kadar Download', '1', 2, 'tr'),
(18, 'Sınır YOK !', '1', 3, 'tr'),
(19, 'Limit YOK !', '1', 4, 'tr'),
(20, 'Telefon Hattı YOK !', '1', 5, 'tr'),
(21, 'Sürpriz Fatura & Ek Ücret YOK !', '1', 6, 'tr'),
(23, 'AKN YOK !', '2', 1, 'tr'),
(24, '35 Mbps \'e kadar Download', '2', 2, 'tr'),
(25, 'Sınır YOK !', '2', 3, 'tr'),
(26, 'Limit YOK !', '2', 4, 'tr'),
(27, 'Telefon Hattı YOK !', '2', 5, 'tr'),
(28, 'Sürpriz Fatura & Ek Ücret YOK !', '2', 6, 'tr'),
(29, 'AKN YOK !', '6', 1, 'tr'),
(30, '24 Mbps \'e kadar Download', '6', 2, 'tr'),
(31, 'Sınır YOK !', '6', 3, 'tr'),
(32, 'Limit YOK !', '6', 4, 'tr'),
(33, 'Telefon Hattı YOK !', '6', 5, 'tr'),
(34, 'Sürpriz Fatura & Ek Ücret YOK !', '6', 6, 'tr');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `proje`
--

CREATE TABLE `proje` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `spot` text DEFAULT NULL,
  `icerik` text DEFAULT NULL,
  `gorsel` text DEFAULT NULL,
  `adres` text DEFAULT NULL,
  `kat_id` varchar(22) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `finish_date` date DEFAULT NULL,
  `url` text DEFAULT NULL,
  `maps` text DEFAULT NULL,
  `embed` text DEFAULT NULL,
  `tags` text DEFAULT NULL,
  `meta_desc` text DEFAULT NULL,
  `dil` varchar(22) DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `proje`
--

INSERT INTO `proje` (`id`, `baslik`, `spot`, `icerik`, `gorsel`, `adres`, `kat_id`, `start_date`, `finish_date`, `url`, `maps`, `embed`, `tags`, `meta_desc`, `dil`, `durum`) VALUES
(1, 'Maslak 1453', 'SMaecenas ullamcorper, dui et placerat feugiat, eros pede varius nisi, condimentum viverra felis nunc et lorem.', '<p>Maecenas ullamcorper, dui et placerat feugiat, eros pede varius nisi, condimentum viverra felis nunc et lorem.Maecenas ullamcorper, dui et placerat feugiat, eros pede varius nisi, condimentum viverra felis nunc et lorem.Maecenas ullamcorper, dui et placerat feugiat, eros pede varius nisi, condimentum viverra felis nunc et lorem.Maecenas ullamcorper, dui et placerat feugiat, eros pede varius nisi, condimentum viverra felis nunc et lorem.d</p>', '7154619251377-121-1056386240-36-proje.jpg', 'asdasd', '4', '1900-12-21', '1900-12-08', 'asd', 'd', 'asd', '1', 'asd', 'tr', '1'),
(2, 'NİDAKULE ATAŞEHİR GÜNEY', 'Amsterdam’ın özgürlüğünü, Paris’in ışıklarını ve Londra’nın yeşil parklarını bir arada İstanbul’da buluşturan Avangarden, İstanbul’un en Avrupai projesi...\r\n\r\n', '<p>Sed magna purus, fermentum eu, tincidunt eu, varius ut, felis. Nullam vel sem. Donec mollis hendrerit risus. Aliquam eu nunc. Etiam ultricies nisi vel augue. Curabitur vestibulum aliquam leo. Phasellus magna. In hac habitasse platea dictumst. Fusce vel dui. Pellentesque dapibus hendrerit tortor. <br /><br /> Sed aliquam ultrices mauris. Fusce ac felis sit amet ligula pharetra condimentum. Ut non enim eleifend felis pretium feugiat. Suspendisse pulvinar, augue ac venenatis condimentum, sem libero volutpat nibh, nec pellentesque velit pede quis nunc. Nullam tincidunt adipiscing enim.</p>', 'proje2.jpg', 'Mecidiyeköy - İstanbul/TÜRKİYE', '1', '2017-09-19', '2019-04-16', '#', '<iframe src=\"https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d195884.9608966264!2d32.622682510264205!3d39.90329227971212!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x14d347d520732db1%3A0xbdc57b0c0842b8d!2sAnkara!5e0!3m2!1str!2str!4v1512676910668\"  frameborder=\"0\" style=\"border:0\" allowfullscreen></iframe>', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/pbRTuOWQ8R4\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '1', 'tr', '1'),
(3, 'Brand Proje 2019', 'Amsterdam’ın özgürlüğünü, Paris’in ışıklarını ve Londra’nın yeşil parklarını bir arada İstanbul’da buluşturan Avangarden, İstanbul’un en Avrupai projesi...', '<p>Sed magna purus, fermentum eu, tincidunt eu, varius ut, felis. Nullam vel sem. Donec mollis hendrerit risus. Aliquam eu nunc. Etiam ultricies nisi vel augue. Curabitur vestibulum aliquam leo. Phasellus magna. In hac habitasse platea dictumst. Fusce vel dui. Pellentesque dapibus hendrerit tortor.<br /><br />Sed aliquam ultrices mauris. Fusce ac felis sit amet ligula pharetra condimentum. Ut non enim eleifend felis pretium feugiat. Suspendisse pulvinar, augue ac venenatis condimentum, sem libero volutpat nibh, nec pellentesque velit pede quis nunc. Nullam tincidunt adipiscing enim.Sed magna purus, fermentum eu, tincidunt eu, varius ut, felis. Nullam vel sem. Donec mollis hendrerit risus. Aliquam eu nunc. Etiam ultricies nisi vel augue. Curabitur vestibulum aliquam leo. Phasellus magna. In hac habitasse platea dictumst. Fusce vel dui. Pellentesque dapibus hendrerit tortor.<br /><br />Sed aliquam ultrices mauris. Fusce ac felis sit amet ligula pharetra condimentum. Ut non enim eleifend felis pretium feugiat. Suspendisse pulvinar, augue ac venenatis condimentum, sem libero volutpat nibh, nec pellentesque velit pede quis nunc. Nullam tincidunt adipiscing enim.Sed magna purus, fermentum eu, tincidunt eu, varius ut, felis. Nullam vel sem. Donec mollis hendrerit risus. Aliquam eu nunc. Etiam ultricies nisi vel augue. Curabitur vestibulum aliquam leo. Phasellus magna. In hac habitasse platea dictumst. Fusce vel dui. Pellentesque dapibus hendrerit tortor.<br /><br />Sed aliquam ultrices mauris. Fusce ac felis sit amet ligula pharetra condimentum. Ut non enim eleifend felis pretium feugiat. Suspendisse pulvinar, augue ac venenatis condimentum, sem libero volutpat nibh, nec pellentesque velit pede quis nunc. Nullam tincidunt adipiscing enim.</p>', '8440486630424-144-dark-branding-psd-mockup.jpg', 'Mecidiyeköy - İstanbul/TÜRKİYE', '3', '2019-08-29', '2019-09-04', 'http://google.com', '<iframe src=\"https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d195884.9608966264!2d32.622682510264205!3d39.90329227971212!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x14d347d520732db1%3A0xbdc57b0c0842b8d!2sAnkara!5e0!3m2!1str!2str!4v1512676910668\"  frameborder=\"0\" style=\"border:0\" allowfullscreen></iframe>', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/XULUBg_ZcAU\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '', '', 'tr', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `proje_ayar`
--

CREATE TABLE `proje_ayar` (
  `id` int(11) NOT NULL,
  `back_color` varchar(22) NOT NULL,
  `width` varchar(2) NOT NULL,
  `padding` varchar(22) NOT NULL,
  `divider` varchar(22) NOT NULL,
  `baslik_color` varchar(22) NOT NULL,
  `font_weight` varchar(22) NOT NULL,
  `spot_color` varchar(22) NOT NULL,
  `tab_color` varchar(22) NOT NULL,
  `tab_active_color` varchar(22) NOT NULL,
  `tab_text_color` varchar(22) NOT NULL,
  `tab_act_text_color` varchar(22) NOT NULL,
  `tab_font_size` varchar(22) NOT NULL,
  `tab_border_radius` varchar(22) NOT NULL,
  `pro_text_color` varchar(22) NOT NULL,
  `pro_text_bg` varchar(22) NOT NULL,
  `proje_limit` varchar(22) NOT NULL,
  `border_radius` varchar(2) NOT NULL,
  `tags` text NOT NULL,
  `meta_desc` text NOT NULL,
  `detay_url` varchar(2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `proje_ayar`
--

INSERT INTO `proje_ayar` (`id`, `back_color`, `width`, `padding`, `divider`, `baslik_color`, `font_weight`, `spot_color`, `tab_color`, `tab_active_color`, `tab_text_color`, `tab_act_text_color`, `tab_font_size`, `tab_border_radius`, `pro_text_color`, `pro_text_bg`, `proje_limit`, `border_radius`, `tags`, `meta_desc`, `detay_url`) VALUES
(1, '243559', '0', '61', 'divider', 'FFFFFF', 'bold', '666666', '243559', '7FBD44', 'FFFFFF', '243559', '15px', '0', 'FFFFFF', '7FBD44', '12', '5', 'Etiket', 'Proje Meta Açıklaması', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `proje_kat`
--

CREATE TABLE `proje_kat` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) NOT NULL,
  `anasayfa` varchar(2) NOT NULL,
  `sira` int(10) NOT NULL,
  `dil` varchar(22) NOT NULL,
  `durum` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `proje_kat`
--

INSERT INTO `proje_kat` (`id`, `baslik`, `anasayfa`, `sira`, `dil`, `durum`) VALUES
(1, 'DESIGN', '0', 1, 'tr', '1'),
(2, 'LOGO', '1', 2, 'tr', '1'),
(3, 'SEO', '1', 3, 'tr', '1'),
(4, 'BROŞÜR', '1', 4, 'tr', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `proje_resim`
--

CREATE TABLE `proje_resim` (
  `id` int(11) NOT NULL,
  `gorsel` text DEFAULT NULL,
  `proje_id` varchar(22) DEFAULT NULL,
  `sira` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `proje_resim`
--

INSERT INTO `proje_resim` (`id`, `gorsel`, `proje_id`, `sira`) VALUES
(2, 'proje2.jpg', '2', 3),
(4, '0487806961prop2.jpeg', '2', 1),
(5, '1836320835prop3.jpeg', '2', 2),
(6, '260047048prop4.jpeg', '2', 4),
(7, '3480858373prop5.jpg', '2', 5),
(8, '4839815212prop6.jpg', '2', 6),
(9, '5461498722prop7.jpg', '2', 7),
(10, '0439367669prop4.jpeg', '1', 3),
(12, '2279590305prop6.jpg', '1', 2),
(14, '0415911163prop5.jpg', '1', 1),
(15, '09397141267545dark-branding-psd-mockup.jpg', '3', 0),
(16, '18308023195713Envelope-Branding-Mockup-Free-PSD.jpg', '3', 1),
(17, '23452877048403featured_stationery-mockups.jpg', '3', 2),
(18, '35481486758217free-quad-fold-brochure-mockup-psd-1000x750.jpg', '3', 3),
(19, '42164544542320free-stationar-mockup-set-psd-1000x750.jpg', '3', 4),
(20, '55667023546993images.jfif', '3', 5);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sabit_header`
--

CREATE TABLE `sabit_header` (
  `id` int(11) NOT NULL,
  `durum` varchar(2) DEFAULT NULL,
  `padding` varchar(222) DEFAULT NULL,
  `shadow` varchar(22) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `sabit_header`
--

INSERT INTO `sabit_header` (`id`, `durum`, `padding`, `shadow`) VALUES
(1, '1', '20', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sayac`
--

CREATE TABLE `sayac` (
  `id` int(1) NOT NULL,
  `baslik` varchar(222) NOT NULL,
  `count` varchar(22) NOT NULL,
  `icon` varchar(222) NOT NULL,
  `plus` varchar(2) NOT NULL,
  `sira` int(11) NOT NULL,
  `dil` varchar(22) NOT NULL,
  `durum` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `sayac`
--

INSERT INTO `sayac` (`id`, `baslik`, `count`, `icon`, `plus`, `sira`, `dil`, `durum`) VALUES
(1, 'MUTLU MÜŞTERİ', '800', 'fa-handshake-o', '1', 1, 'tr', '1'),
(2, 'ÇALIŞAN SAYISI', '50', 'fa-hashtag', '0', 3, 'tr', '1'),
(3, 'YATIRIM', '350', 'fa-database', '1', 2, 'tr', '1'),
(4, 'OLUMLU GERİDÖNÜŞ', '16000', 'fa-heart-o', '1', 4, 'tr', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sayac_ayar`
--

CREATE TABLE `sayac_ayar` (
  `id` int(11) NOT NULL,
  `back_color` varchar(22) NOT NULL,
  `width` varchar(2) NOT NULL,
  `padding` varchar(22) NOT NULL,
  `box_bg_color` varchar(22) NOT NULL,
  `box_text_color` varchar(22) NOT NULL,
  `box_border_color` varchar(22) NOT NULL,
  `icon` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `sayac_ayar`
--

INSERT INTO `sayac_ayar` (`id`, `back_color`, `width`, `padding`, `box_bg_color`, `box_text_color`, `box_border_color`, `icon`) VALUES
(1, 'F8F8F8', '1', '50', 'F8F8F8', '0', 'F8F8F8', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `siparis`
--

CREATE TABLE `siparis` (
  `id` int(11) NOT NULL,
  `ara_tutar` varchar(222) DEFAULT NULL,
  `kdv_tutar` varchar(222) DEFAULT NULL,
  `kargo_tutar` varchar(222) DEFAULT NULL,
  `toplam_tutar` varchar(222) DEFAULT NULL,
  `isim` varchar(222) DEFAULT NULL,
  `tel` varchar(222) DEFAULT NULL,
  `eposta` varchar(222) DEFAULT NULL,
  `adres` text DEFAULT NULL,
  `adres_fatura` text DEFAULT NULL,
  `sehir` varchar(222) DEFAULT NULL,
  `postakodu` varchar(22) DEFAULT NULL,
  `notlar` text DEFAULT NULL,
  `odeme_tip` varchar(2) DEFAULT NULL,
  `siparis_id` varchar(22) DEFAULT NULL,
  `siparis_tarih` datetime DEFAULT NULL,
  `siparis_no` varchar(22) DEFAULT NULL,
  `siparis_durum` varchar(2) DEFAULT NULL,
  `user_id` varchar(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `siparis`
--

INSERT INTO `siparis` (`id`, `ara_tutar`, `kdv_tutar`, `kargo_tutar`, `toplam_tutar`, `isim`, `tel`, `eposta`, `adres`, `adres_fatura`, `sehir`, `postakodu`, `notlar`, `odeme_tip`, `siparis_id`, `siparis_tarih`, `siparis_no`, `siparis_durum`, `user_id`) VALUES
(2, '1', '0', '16', '17', 'Yakup Yazılım', '8508850059', 'cevikbilisim@gmail.com', 'Barbaros Test mh. 32 test', 'Kumbağ mh deneme sk. 66 /4', 'Süleymanpaşa / Tekirdağ', '59000', 'Ürün mavi olsun', '2', '', '2020-07-10 16:06:18', '47843137', '0', '1'),
(3, '230', '18.4', '0', '248.4', 'Yakup Yazılım', '8508850059', 'cevikbilisim@gmail.com', 'Barbaros Test mh. 32 test', 'Kumbağ mh deneme sk. 66 /4', 'Süleymanpaşa / Tekirdağ', '59000', '', '1', '', '2020-07-10 16:07:01', '31790878', '5', '1'),
(4, '50', '0', '0', '50', 'Yakup Deneme', '5555555555', 'demo@demositex.com', 'sdafasdfasdf', 'asdfasdfasdfasdfsadf', 'etetet / Tekirdağ', '343434', '', '1', '', '2020-07-11 13:08:06', '24442943', '0', '2'),
(5, '1', '0', '0', '1', 'asd cre', '55523423', 'emre@emre.com', 'ewrwer', 'ewrwe', 'werew / Adana', 'rewr', 'fsdadf', '2', NULL, '2022-09-12 03:16:05', '30586507', '5', '4'),
(6, '16998', '0', '0', '16998', 'özgür sevimli', '5443956512', 'rainboysterss@gmail.com', 'selçuklu mahg kaplan sok 21 21', 'selçuklu mahg kaplan sok 21 21', 'sincan / Ankara', '06930', NULL, '2', NULL, '2022-09-12 03:53:27', '77252931', '1', '5'),
(7, '7398', '0', '0', '7398', 'sema çiftçioğlu', '5554443232', 'semaemrem@gmail.com', 'etimesgut', 'etimesgut', 'etimesgut / Ankara', '06930', NULL, '2', NULL, '2022-09-12 09:30:05', '69613953', '5', '6');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `siparis_urunler`
--

CREATE TABLE `siparis_urunler` (
  `id` int(11) NOT NULL,
  `urun_id` varchar(22) DEFAULT NULL,
  `siparis_id` varchar(22) DEFAULT NULL,
  `urun_baslik` varchar(222) DEFAULT NULL,
  `adet` varchar(11) DEFAULT NULL,
  `tutar` varchar(33) DEFAULT NULL,
  `kdv_tutar` varchar(33) DEFAULT NULL,
  `kargo_tutar` varchar(33) DEFAULT NULL,
  `varyantlar` text DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `siparis_urunler`
--

INSERT INTO `siparis_urunler` (`id`, `urun_id`, `siparis_id`, `urun_baslik`, `adet`, `tutar`, `kdv_tutar`, `kargo_tutar`, `varyantlar`) VALUES
(2, '31', '47843137', 'IPHONE XS 64 GB AKILLI TELEFON', '1', '1.0000', '', '16', 'RENK SEÇİMİ: Gümüş'),
(3, '25', '31790878', 'Xiaomi Mi Band 4 Akıllı Bileklik', '1', '230.0000', '18.4', '0', 'RENK SEÇİMİ: Beyaz'),
(4, '27', '24442943', 'Pierre Cardin Erkek T-Shirt 50210220-Vr030', '1', '50.0000', '', '0', 'RENK SEÇİMİ: Mavi,BEDEN: S'),
(5, '31', '30586507', 'IPHONE XS 64 GB AKILLI TELEFON', '1', '1.0000', NULL, NULL, 'RENK SEÇİMİ: Gümüş'),
(6, '33', '77252931', 'Apple iMac Intel Core 27\" All In One Bilgisayar', '1', '9600.0000', NULL, '12', NULL),
(7, '30', '77252931', 'iPad Pro-64GB WIFI Space Grey-12.9\'\'', '1', '7398.0000', NULL, '0', NULL),
(8, '30', '69613953', 'iPad Pro-64GB WIFI Space Grey-12.9\'\'', '1', '7398.0000', NULL, '0', NULL);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `slider`
--

CREATE TABLE `slider` (
  `id` int(11) NOT NULL,
  `tur` varchar(2) NOT NULL,
  `baslik` varchar(222) NOT NULL,
  `spot` text NOT NULL,
  `url` text NOT NULL,
  `text_status` varchar(2) NOT NULL,
  `baslik_animation` varchar(22) NOT NULL,
  `spot_animation` varchar(22) NOT NULL,
  `button_animation` varchar(22) NOT NULL,
  `dark_bg` varchar(2) NOT NULL,
  `area` varchar(11) NOT NULL,
  `gorsel` text NOT NULL,
  `button_text` varchar(22) NOT NULL,
  `button_bg` varchar(22) NOT NULL,
  `text_bg` varchar(22) NOT NULL,
  `button_text_color` varchar(22) NOT NULL,
  `slider_2_bg` varchar(22) NOT NULL,
  `dil` varchar(22) NOT NULL,
  `sira` int(11) NOT NULL,
  `durum` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `slider`
--

INSERT INTO `slider` (`id`, `tur`, `baslik`, `spot`, `url`, `text_status`, `baslik_animation`, `spot_animation`, `button_animation`, `dark_bg`, `area`, `gorsel`, `button_text`, `button_bg`, `text_bg`, `button_text_color`, `slider_2_bg`, `dil`, `sira`, `durum`) VALUES
(1, '1', 'Uzman Kadro', 'Uzman kadromuz ile sizlere en iyi hizmeti sunabilmek için durmadan çalışıyoruz.', '/kurumsal/hakkimizda', '1', 'fade-up', 'fade-up', 'fade-up', '1', 'left', '9214393534941-56-Untitled-1.png', 'DETAYLAR', 'success', 'FFFFFF', 'FFFFFF', '', 'tr', 1, '1'),
(2, '2', 'Yeni Koleksiyonlar', 'Nulla facilisi. Aliquam eu nunc. Fusce vulputate eleifend sapien. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Pellentesque libero tortor, tincidunt et, tincidunt eget, semper nec.', 'index.php', '', 'fade-up', 'fade-up', 'fade-up', '', '', 'saat.png', 'Detaylı Bilgi', 'primary', 'FFFFFF', 'FFFFFF', '262626', 'tr', 2, '1'),
(3, '2', 'DOLU DOLU İÇERİKLER', 'Proin magna. Quisque id odio. Curabitur blandit mollis lacus. Curabitur ligula sapien, tincidunt non, euismod vitae, posuere imperdiet, leo. Integer ante arcu, accumsan a, consectetuer eget, posuere ut, mauris.', 'sad', '', 'fade-up', 'fade-up', 'fade-up', '', '', 'phone.png', 'İNCELEYiN', 'warning', 'FFFFFF', '0', 'C11632', 'tr', 3, '1'),
(7, '1', 'Geleceğe Adım', 'Geleceğe güvenle bakıyoruz ve ona sizi hazırlıyoruz; vizyonumuz onu birlikte inşa etmek!', '/projeler', '1', 'zoom-in', 'zoom-in-down', 'zoom-in-right', '1', 'right', '7489721475527-0-Untitled-2.png', 'PROJELERİ İNCELE', 'success', 'FFFFFF', 'FFFFFF', '', 'tr', 2, '1'),
(19, '2', 'Maximum Performans', 'Fusce convallis metus id felis luctus adipiscing. Etiam imperdiet imperdiet orci. Suspendisse non nisl sit amet velit hendrerit rutrum. Proin viverra, ligula sit amet ultrices semper, ligula arcu tristique sapien, a accumsan nisi mauris ac eros. Etiam rhoncus.', 'index.html', '', 'zoom-in-right', 'zoom-in-left', 'zoom-in', '', '', '8644639216363-479-197372038-191-32officeicons-31_89708.png', 'ÜRÜNLERİ GÖR', 'success', 'FFFFFF', 'FFFFFF', '9416CC', 'tr', 1, '1'),
(21, '1', 'En Uygun iPhone XS ve XS Max', 'Donec posuere vulputate arcu. Praesent blandit laoreet nibh. Maecenas ullamcorper, dui et placerat feugiat, eros pede varius nis.\r\n', 'index.html', '0', 'zoom-in', 'zoom-in-left', 'zoom-in-down', '0', 'center', '85435463115-127-Best-Live-Wallpaper-Apps-for-iPhone-Xs-and-Xs-Max.jpg', 'HEMEN SATIN AL', 'warning', 'FFFFFF', '0', '', 'tr', 1, '0'),
(22, '1', 'Üstün Hizmet Anlayışı', 'AGENA; üstün hizmet anlayışı ile değer oluşturuyor, müşterilerine farklı deneyim yaşatıyor!', '/hizmetler', '1', 'zoom-in-down', 'zoom-in', 'zoom-in-right', '1', 'center', '7691187209324-28-Untitled-3.png', 'HİZMETLERİMİZİ İNCELE', 'success', 'FFFFB4', 'FFFFFF', '', 'tr', 4, '1'),
(23, '1', 'Merak Ettikleriniz Burada!', 'In hac habitasse platea dictumst. Praesent vestibulum dapibus nibh. Fusce commodo aliquam arcu. In ut quam vitae odio lacinia tincidunt.', 'https://www.vivakurumsal.com/agency/sss', '1', 'fade-up', 'fade-up', 'fade-up', '1', 'left', '4445430580526-260-hero-bg6.jpg', 'SIK SORULAN SORULAR', 'success', 'FFFFFF', 'FFFFFF', '', 'tr', 5, '0');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `slider_ayar`
--

CREATE TABLE `slider_ayar` (
  `id` int(11) NOT NULL,
  `width` varchar(2) NOT NULL,
  `height` varchar(2) NOT NULL,
  `mobil_height` varchar(22) NOT NULL,
  `font` varchar(222) NOT NULL,
  `width_2` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `slider_ayar`
--

INSERT INTO `slider_ayar` (`id`, `width`, `height`, `mobil_height`, `font`, `width_2`) VALUES
(1, '0', '1', '230', 'Raleway', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sms`
--

CREATE TABLE `sms` (
  `id` int(11) NOT NULL,
  `durum` varchar(2) NOT NULL,
  `sms_firma` varchar(2) NOT NULL,
  `bildirim_numara` varchar(22) NOT NULL,
  `iletimerkezi_user` varchar(222) NOT NULL,
  `iletimerkezi_pass` varchar(222) NOT NULL,
  `iletimerkezi_baslik` varchar(222) NOT NULL,
  `netgsm_user` varchar(222) NOT NULL,
  `netgsm_pass` varchar(222) NOT NULL,
  `netgsm_baslik` varchar(222) NOT NULL,
  `ucuzsms_user` varchar(222) DEFAULT NULL,
  `ucuzsms_pass` varchar(222) DEFAULT NULL,
  `ucuzsms_baslik` varchar(222) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `sms`
--

INSERT INTO `sms` (`id`, `durum`, `sms_firma`, `bildirim_numara`, `iletimerkezi_user`, `iletimerkezi_pass`, `iletimerkezi_baslik`, `netgsm_user`, `netgsm_pass`, `netgsm_baslik`, `ucuzsms_user`, `ucuzsms_pass`, `ucuzsms_baslik`) VALUES
(1, '0', '2', '5300000000', '', '', '', '', '', '', '', '', '');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sms_numaralar`
--

CREATE TABLE `sms_numaralar` (
  `id` int(11) NOT NULL,
  `gsm` varchar(222) DEFAULT NULL,
  `isim` varchar(222) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `sms_numaralar`
--

INSERT INTO `sms_numaralar` (`id`, `gsm`, `isim`) VALUES
(1, '8508850059', 'Yakup Yazılım'),
(2, '5555555555', 'Yakup Deneme'),
(3, '5337123369', 'Engin Karabay'),
(4, '55523423', 'asd cre'),
(5, '5443956512', 'özgür sevimli'),
(6, '5554443232', 'sema çiftçioğlu');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sosyal`
--

CREATE TABLE `sosyal` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) NOT NULL,
  `url` text NOT NULL,
  `icon` varchar(222) NOT NULL,
  `bg_color` varchar(22) NOT NULL,
  `icon_color` varchar(22) NOT NULL,
  `sira` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `sosyal`
--

INSERT INTO `sosyal` (`id`, `baslik`, `url`, `icon`, `bg_color`, `icon_color`, `sira`) VALUES
(1, 'Facebook', '#', 'fa-facebook', '', '', 1),
(2, 'Twitter', '#', 'fa-twitter', '', '', 2),
(3, 'instagram', '#', 'fa-instagram', '0', '0', 3),
(4, 'Linkedin', '#', 'fa-linkedin', '0', '0', 4),
(5, 'youtube', '#', 'fa-youtube', '', '', 6),
(6, 'WhatsApps', '#', 'fa-whatsapp', '', '', 6);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sozlesme`
--

CREATE TABLE `sozlesme` (
  `id` int(11) NOT NULL,
  `icerik` text DEFAULT NULL,
  `dil` varchar(22) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `sozlesme`
--

INSERT INTO `sozlesme` (`id`, `icerik`, `dil`) VALUES
(9, '<p>EN- Lorem ipsum dolor sit amet, consectetur adipiscing elit. In malesuada, velit vitae sollicitudin malesuada, metus lacus ornare dui, et dignissim velit augue non justo. In hac habitasse platea dictumst. Integer imperdiet ante mauris, ut malesuada purus imperdiet quis. Nulla id purus ultrices, tempus nisl vitae, faucibus felis. Cras ullamcorper leo odio, bibendum condimentum nisi suscipit sed. Phasellus posuere augue vel mi consectetur, ac commodo arcu vestibulum. Sed ullamcorper tortor lacus, in lacinia ante sodales et. Duis sagittis dictum ligula, eu consectetur tortor iaculis eu. Ut consequat iaculis ligula, vehicula euismod arcu efficitur quis.</p>\r\n<p>Sed congue lobortis elit, a volutpat augue pellentesque nec. Pellentesque at dapibus lacus. Sed sit amet neque commodo, interdum elit a, fermentum risus. Fusce et vestibulum felis, at varius mi. Fusce quis rutrum tellus, ac tempor lacus. Ut egestas sem magna, ac egestas massa auctor a. Aliquam arcu purus, suscipit at tempor ac, commodo sit amet lorem. In eu mollis nunc.</p>\r\n<p>Mauris eu elit consectetur, finibus odio nec, tempor risus. Integer consequat auctor sem vehicula sagittis. Aenean mattis arcu nisl, sed ultrices erat varius vitae. Vestibulum tincidunt velit eget turpis suscipit bibendum. Aliquam id sollicitudin purus. Praesent vehicula, risus quis condimentum maximus, eros elit egestas eros, sed tempus mi dolor nec sapien. Suspendisse lobortis sodales quam ut elementum.</p>\r\n<p>Proin libero mauris, auctor ut vestibulum ut, fermentum eget ipsum. Proin maximus malesuada ante in cursus. Donec arcu tortor, placerat eget sollicitudin a, lacinia euismod mi. Pellentesque ut urna vitae orci finibus sodales. Integer porttitor dolor in libero ornare, in convallis est mattis. Vivamus at accumsan justo, eu tincidunt ex. Proin semper, massa ac malesuada eleifend, odio libero feugiat tellus, ut laoreet nisi leo aliquet lorem. Interdum et malesuada fames ac ante ipsum primis in faucibus. Duis eu dui sed magna bibendum tempus nec eget lorem. Morbi sit amet nunc eget est mollis fringilla. In at magna nisi. Duis a lectus et nunc feugiat gravida ac ut enim. Duis augue ligula, gravida vitae euismod in, semper in ipsum. Praesent nec ex at nisi mattis interdum. Nam venenatis hendrerit justo, quis dapibus ex molestie sit amet.</p>\r\n<p>Ut in diam fringilla, vestibulum mauris nec, congue nulla. Vivamus eu diam sagittis, pharetra nisl eget, eleifend nisl. Curabitur placerat, eros vel euismod eleifend, orci tellus sollicitudin purus, quis bibendum leo est eget magna. Aenean nisi sem, tincidunt quis finibus quis, ultrices a velit. Mauris consequat neque in ornare semper. Etiam vel tincidunt metus, sit amet iaculis turpis. Suspendisse venenatis ultrices lectus, vel bibendum mi bibendum at. Nam purus arcu, aliquet ac varius eu, congue interdum felis. Sed id aliquam elit, tincidunt placerat neque. Etiam volutpat felis at mauris iaculis porttitor. Morbi dapibus varius commodo. Nullam et magna non ante aliquet semper ut imperdiet sem. Nullam eu nisi nec mauris tincidunt gravida eu a enim.</p>', 'en');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sss`
--

CREATE TABLE `sss` (
  `id` int(11) NOT NULL,
  `soru` varchar(300) DEFAULT NULL,
  `cevap` text DEFAULT NULL,
  `sira` int(11) DEFAULT NULL,
  `anasayfa` varchar(2) NOT NULL,
  `dil` varchar(22) DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `sss`
--

INSERT INTO `sss` (`id`, `soru`, `cevap`, `sira`, `anasayfa`, `dil`, `durum`) VALUES
(1, 'Doğru Danışmanlık Firması Seçiminde Hangi Kriterlere Bakılmalıdır?', 'Nitelikli personel, referanslar, Organizasyon yapısı, Deneyim ve Yeterli teknik donanım kriterlerine bakılmalıdır.   \r\n', 1, '1', 'tr', '1'),
(2, 'Yatırım Danışmanı Kimdir?', 'Yatırım danışmanı; sermaye piyasası araçlarının kâr ve zarar analizini yapmak adına firma, şirket ya da şahıslara yatırım danışmanlığı hizmeti veren, yazılı ya da sözlü tavsiyelerde bulunan, yatırım analizi yapan kişidir. ', 2, '1', 'tr', '1'),
(3, 'Danışmanlık Nedir?', 'Özel bir alanda uzmanlaşmış kişi veya kişilerin sahip oldukları bilgi ve becerileri belirli bir zaman zarfında hizmet verdikleri kuruluşa yada bireye tanımlanmış iş tarifine uygun bir şekilde aktarması işine danışmanlık denir.  ', 3, '1', 'tr', '1'),
(4, 'Hangi yatırımlar Stratejik Yatırımdır?', 'Stratejik yatırımlar, cari açığın azaltılması amacıyla ithalat bağımlılığı yüksek ürünlerin üretimine yönelik, uluslararası rekabet gücümüzü artırma potansiyeline sahip stratejik önemi olan yatırımlardır. Stratejik yatırımlar, yasada belirlenen Kriterlerin tamamını sağlayan yatırım konuları stratejik yatırım olarak kabul edilmiştir.  ', 4, '1', 'tr', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sss_ayar`
--

CREATE TABLE `sss_ayar` (
  `id` int(11) NOT NULL,
  `back_color` varchar(22) NOT NULL,
  `width` varchar(2) NOT NULL,
  `padding` varchar(22) NOT NULL,
  `font_weight` varchar(22) NOT NULL,
  `baslik_color` varchar(22) NOT NULL,
  `spot_color` varchar(22) NOT NULL,
  `divider` varchar(222) NOT NULL,
  `sss_limit` varchar(22) NOT NULL,
  `tags` text NOT NULL,
  `meta_desc` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `sss_ayar`
--

INSERT INTO `sss_ayar` (`id`, `back_color`, `width`, `padding`, `font_weight`, `baslik_color`, `spot_color`, `divider`, `sss_limit`, `tags`, `meta_desc`) VALUES
(1, 'F7F7F7', '1', '65', 'bold', '0', '666666', 'divider', '5', 'tag', 'meta');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `teklif_form`
--

CREATE TABLE `teklif_form` (
  `id` int(11) NOT NULL,
  `ad_soyad` varchar(222) DEFAULT NULL,
  `eposta` varchar(222) DEFAULT NULL,
  `telefon` varchar(222) DEFAULT NULL,
  `firma_bilgileri` text DEFAULT NULL,
  `teklif_konu` varchar(222) DEFAULT NULL,
  `icerik` text DEFAULT NULL,
  `dosya` varchar(222) DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL,
  `tarih` datetime DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `teklif_form`
--

INSERT INTO `teklif_form` (`id`, `ad_soyad`, `eposta`, `telefon`, `firma_bilgileri`, `teklif_konu`, `icerik`, `dosya`, `durum`, `tarih`) VALUES
(1, 'sdafsa', 'emre@emre.com', '053241231213', 'sadas', 'sadsa', 'asdas', '4419359076737-336-acilis-resmi.jpg', '1', '2022-09-12 09:42:14');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tetikleyiciler`
--

CREATE TABLE `tetikleyiciler` (
  `id` int(11) NOT NULL,
  `text` text NOT NULL,
  `button_text` varchar(222) NOT NULL,
  `url` text NOT NULL,
  `bg_color` varchar(22) NOT NULL,
  `text_color` varchar(222) NOT NULL,
  `border_color` varchar(22) NOT NULL,
  `area` varchar(2) NOT NULL,
  `width` varchar(2) NOT NULL,
  `dil` varchar(22) NOT NULL,
  `durum` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `tetikleyiciler`
--

INSERT INTO `tetikleyiciler` (`id`, `text`, `button_text`, `url`, `bg_color`, `text_color`, `border_color`, `area`, `width`, `dil`, `durum`) VALUES
(6, 'Fırsatlardan Yararlanmak İçin Hemen Bize Ulaşın', 'BİZE ULAŞIN', '/iletisim', '243559', 'FFFFFF', 'FFFFFF', '0', '0', 'tr', '1'),
(8, 'Detaylı Bilgi İçin Bizi Arayın', '', '', '243559', 'FFFFFF', '', '1', '0', 'tr', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `ticaret_bilgi`
--

CREATE TABLE `ticaret_bilgi` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) NOT NULL,
  `icon` varchar(222) NOT NULL,
  `sira` int(11) NOT NULL,
  `dil` varchar(22) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `ticaret_bilgi`
--

INSERT INTO `ticaret_bilgi` (`id`, `baslik`, `icon`, `sira`, `dil`) VALUES
(1, 'AYNI GÜN KARGO İMKANI', 'fa-truck', 1, 'tr'),
(2, 'ÜCRETSİZ İADE GARANTİSİ', 'fa-recycle', 2, 'tr'),
(3, '256Bit GÜVENLİ ÖDEME', 'fa-umbrella', 3, 'tr'),
(4, '7/24 DESTEK HİZMETİ', 'fa-headphones', 4, 'tr'),
(6, '45', 'fa-500px', 1, 'en');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `total_visitors`
--

CREATE TABLE `total_visitors` (
  `id` int(11) NOT NULL,
  `session` text NOT NULL,
  `time` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `total_visitors`
--

INSERT INTO `total_visitors` (`id`, `session`, `time`) VALUES
(1, 'veu86jv70mh3r7fcjsausaqfm3', 1581442038),
(2, '0lal9ul3u4q9qg2iukspnk3rj4', 1581501151),
(3, 'hs8r2auil3rub35e1vihvpcu64', 1586511539),
(4, 'sdisi7safk2cej0ir7osme02v2', 1586512990),
(5, 'c5mi140dsdoqupr9mrd6ahf2u3', 1586527890),
(6, 'pti2jk8icvvh181l5no0g54df3', 1586532824),
(7, 'a2040hmmjtnruhguoc6v7sj4p4', 1586532691),
(8, '82pci7t8s4rpk2sf6rkaooa5r3', 1586534250),
(9, 'dc8qikcprpsfu050scgupfiui6', 1586605905),
(10, 'j923fmefvmr12g8ej4gs1l7ru7', 1586606744),
(11, 'aa713pe7nm9lp5dr7fon4v51e4', 1586629998),
(12, '7cmou3op9n08nspgqbj2phos66', 1586637773),
(13, '9rae994oipa4s4p8tgog5a9qc0', 1586782163),
(14, 'po6jb2pckf39do593svdtti337', 1586779028),
(15, 'c4d3ke8a1a2de5tu5qlhpgufv4', 1586812445),
(16, 'f1v4nmutidg806j2jkqfqaruk1', 1586861532),
(17, '0rt1bpjvbqq944toiij70mhho5', 1586869633),
(18, '8g80tmn8m6lu3t99b9rb7dofq2', 1586880860),
(19, 'tmsnrgrg2ttmbkf1murcap6ij3', 1586950151),
(20, '7mcrn6qvo972qhf414udcaor35', 1586970632),
(21, '92rcamqd388o2heu67gm8jc600', 1586961831),
(22, 'uhn1vc1h9nrr4rj0sbb8ipol44', 1586963817),
(23, 'vvmdjqn5a6jrncvr6iq9nvgd05', 1587038453),
(24, 'p5loei4197eodrovh3r4kn60f7', 1587041899),
(25, 'dheorpe9geetjqojs1hidvq4l7', 1587041937),
(26, 'marnrf9if076tm4acm1elol6j5', 1587042584),
(27, 'gqq701hvi2q7ll950jd79i15l0', 1587043051),
(28, 'ugm1jar0qhgsm672snsugg8055', 1587067888),
(29, '45fr9kd075iphu0uhfhmq8mha5', 1587118821),
(30, 'tgr7ue7soaohl90mr3vglqtsc5', 1587309794),
(31, 'f4fibiicfp02r1thq8khs721b6', 1587367140),
(32, 's12609r4i4a7okjjv15h20ejq5', 1587461500),
(33, 'gebkmjhf02kjrmsapv7lbrpqm2', 1587461908),
(34, '3994p1on58bmo0c9m3vrmb26c4', 1587480460),
(35, '7vp51kpg3c1b8ud1aprl3s2vo6', 1587498662),
(36, 'n5q62jia631068a22tvgr4evs5', 1587571221),
(37, '15mtvffrncmo3rpmdljntkgg02', 1587572050),
(38, 'jhunj0vlhjumqioavi8pdig8a0', 1587644840),
(39, 'gek6ajhkgunnopn2f74l371sp3', 1587662535),
(40, '7a8qfvn7qumigqu15vmo2nuf36', 1587718964),
(41, 'bqmappeh49s418rbsia7j8rff3', 1587822115),
(42, 'rv58eroojjc5h4ps4466gf8ci7', 1587853646),
(43, 'mpk9682ljsqefs8iued3k3j5q0', 1587888347),
(44, '3d89f83lciti39ncnfafji1526', 1587890655),
(45, '6ik26fcn8nsc6nbjjkkhb6lj55', 1587910634),
(46, 'clkcbgp39h0b1auoa52s9a0dc0', 1587918420),
(47, '755angvs4lm8i3b8ke2imgmpb4', 1587941992),
(48, '3aq8qe5b3scm6eg12odam9a030', 1587982186),
(49, 'r9mttfq6vid5l72eb2qbda25r4', 1588006475),
(50, '8luvrui3ma4c4vihf12qk74426', 1588066865),
(51, '31n33qt63fb9sbfu96l2ug7jh4', 1588158840),
(52, '76lrs8shc6fd6mkmb3mirlvi06', 1588161971),
(53, 's5gds3u8k5gvppmj3efa2v22k2', 1588162421),
(54, '83bdjl029b8jepctqo03t4v6b0', 1588199688),
(55, 'rmi4k5ilr7n0clhr78qir45791', 1588250620),
(56, 'uueejushcvdgr6l14602s68de0', 1588322497),
(57, 'l475jpt6b3hp3do2lj0neeft26', 1588331408),
(58, '8rveiuo9cmg8qog8s49olln965', 1588486516),
(59, 'hlqgb8e03cpmtn7tueq6mj6d15', 1588587763),
(60, 'enj5k431p3oinrmtje4he4nhs1', 1588588013),
(61, 'n3j3uf3l5emldh2a6oh2p87v70', 1588690634),
(62, '03k8ipcc3djb3cbjalq6bhjd63', 1588787896),
(63, 'nhm6ept9klor0v6c7jajr3r6s4', 1588801958),
(64, 'a4h9reeme99q898amr7e2u6051', 1588957480),
(65, 'nmqorj2roflvcktm4l88c748m5', 1588974335),
(66, 'o0eol8rlpt4ihcbvf2nd8so0i0', 1589382188),
(67, 'ljriavf7suqe93f6dk8r9f36a4', 1589039989),
(68, 'pnshl8he1foa50v9pdqd48k5s5', 1589109026),
(69, 'uggjsq1m82cbdn6e5arlg3hp53', 1589114065),
(70, 'hspr4l6lgm8vhm2gk40jn07ek3', 1589287824),
(71, 'di1q6in2giirnvdbjvhlk9o2i4', 1589379422),
(72, 'oneqf9roc2tpv0e0dm008d2544', 1589380184),
(73, '7pip0q2gjh64inatdr6kbl42j5', 1589381293),
(74, 'ghga3qucnakeskk6u2drme0972', 1589382401),
(75, 'a5aejgti295g1e6r6kn9ccu2v4', 1589388554),
(76, 'osr1j7mu89vtkrl50a96qig9p1', 1589390381),
(77, 'tg75fbsrlcrn5phrjtqspimn94', 1589391813),
(78, '3ssc7uep6isf8cmfp34212noe6', 1589464157),
(79, 'ovrf4ma83q9kdplp8hk5ite8r6', 1589480640),
(80, 'g4k23jg41trmd141f4a1h34621', 1589496367),
(81, 'b3adrp447mt8hjs665m15cpie3', 1589537482),
(82, 'k75mh7ugbld75h4p14ps446at1', 1589537920),
(83, 'bm9nrpsd5sgvr9743cbctmmrm5', 1589609627),
(84, '2upgegm4gek3b1qh624hu4hda7', 1589615545),
(85, 'gno09t5rhmt3v1hgvv4els8oe6', 1589642872),
(86, 'oi27nd2m4ufqko3mqrbabhrl66', 1589740088),
(87, 'flkll5hc6e8messlakpt5263h2', 1589884738),
(88, 'hqqn17255ieje8ngb72t52md06', 1589895922),
(89, 'r1fofe88vlmhssgg07ruf78jd1', 1589902013),
(90, '0hsjdincdkm3f70j9s2vl1ii56', 1589997757),
(91, '81864b51cgoe9u1bi1m9srki21', 1590071802),
(92, '4qp64hds2p9a8c5qj5liu5bms6', 1590148921),
(93, 'hignmthrgri15eomd88efj6nh3', 1590223642),
(94, 'emhg9mbgl6n006venaqjvcbgp2', 1590225735),
(95, 'cqj974a2rt27fn4n0ihfj2mla2', 1590226206),
(96, 'n2putf5cs4pg6fv46p707tog10', 1590231221),
(97, 'cj5nm35m0bn8nen9ckmfp6p040', 1590237791),
(98, 'irc2kjc03sm5s14d7ji4l4to52', 1590325400),
(99, 's1nvj08ka7nn0evdqienql10k2', 1590324487),
(100, 'vfuefq7ajtt2s3suj55h2ongv5', 1590487805),
(101, 'g3hlukbrqlr6715u72uoik7kp5', 1590488148),
(102, 'odh3f5lbb8n6vkdosvn8rof522', 1590666828),
(103, '2qr0oi4cgf6hmc6a08pj0m6o54', 1590695303),
(104, 'gvrpql2nnlt6g8rc4thkte7ds4', 1590775891),
(105, 'p533glgt5f66bdpm77b9tpr7v6', 1590776229),
(106, 'g21vc6prd86194mac514lbk712', 1591020109),
(107, 'ri8q7nf7bn82a1484v7nidi1v3', 1591029419),
(108, '2rmovpt7mhs8p9hddel9859gs0', 1591037166),
(109, 'm6m2tfpm4i86ciflbfbbfudv24', 1591039144),
(110, 'hdotg7jcc2l20a3d6n9p5nnca3', 1591084905),
(111, 'gie8riljc7l1mnfbqofclt94e3', 1591134011),
(112, 'rfkd46depk3rpr41434ph067h0', 1591134260),
(113, 'nk46qt1pki3o7rjdb7l1ot5g04', 1591186893),
(114, 'akg04t1pttjike263o4k2fp2a7', 1591274035),
(115, 't6bf54d6d5h985e5iu5791sgu4', 1591274555),
(116, 'lc708tq0ijoshea0m0kq0s0u66', 1591279822),
(117, '1ct5puv7ij94la1d23r1m8p3h6', 1591381867),
(118, 'g3lt53a73v0stb9crc7q2dg9c2', 1591382200),
(119, '0ml9ni87hc4pis1akhe4gt1pr5', 1591462814),
(120, 'l417pcsucc14fpj3jl56ddau85', 1591575784),
(121, 'f5a1oj497jj46qrvp4b1pmlnt5', 1591582733),
(122, '3hodkvm70tej2er6tit11bu3q3', 1591651406),
(123, '716nc9lke4kh99jp7em9ia4gr4', 1591682219),
(124, '2rhs1enk7j36t4plm0tcqms290', 1591719077),
(125, '8av84k760406gdsphcmsla7bl0', 1591685299),
(126, 'r90f2fcnbbhhcpmlmgq1e7oip6', 1591717838),
(127, 'epqdn7b8queee8v38mhjb7ofo1', 1591717849),
(128, 'sevm0c59bdo5ah1avqpc3act17', 1591719096),
(129, 'dqg0j1naufccpv7thejk4b4lq5', 1591719907),
(130, '8eu5efmqq2gsmo5ofr6bohlb20', 1591761127),
(131, 'tg34l7h6pbd0su0d6fvt93pai1', 1591761154),
(132, 'k0602e73va7v3502jdtb70qmb4', 1591761170),
(133, 'aod23j13t7nmt5imti9kq9qdc6', 1591761182),
(134, '221jt41fmfp4mgu81bn6hmbvo1', 1591761195),
(135, '01o6qsbe498fjtie63dlaonhf4', 1591761341),
(136, 'gfop4agakmi436hdt694pi5814', 1591761386),
(137, 's2os0hgs0u90epvmku6gbsav35', 1591761405),
(138, 'f5ujls1jam2b57jhmqtt2idfu6', 1591761413),
(139, '4rbhqd6rjk5uo5so3mgqp19464', 1591761420),
(140, '576m1u1321s17duf93tplsfga6', 1591843210),
(141, 'm4ur3uon7ks8pd3huc55n782d3', 1591843227),
(142, '7o4pa34lp4qlbu2u6kb8e5s8p2', 1591843367),
(143, 'j7o7cm8gg2jkccmar3p0mkd7m3', 1591843447),
(144, 'uk0j36uo85hi9h4398uq223rd6', 1591843470),
(145, 'jlg6u9m00400ekl0sjotadk955', 1591843488),
(146, '8ijcrbaq3mbj5375i9e8lig732', 1591843513),
(147, '9kkdkvgt6kntj09u8ntu47e7m7', 1591843541),
(148, '219h9933plimkh9c3fmalhqbm2', 1591868485),
(149, '5t4oij6v9n4mj6sn2akbfb8767', 1591868911),
(150, '51gu16o7lueh2e2njdmlohm5s4', 1591884007),
(151, 'spl3sgot7cbb1j4m02a795fjr0', 1591885943),
(152, '57tvo0hii27e52us1ul8iup676', 1591887707),
(153, '36jbr63sbieqatk3v75mq2v506', 1591973604),
(154, 'gbl0a1k0833lgsdcoaprtc4vh6', 1591973785),
(155, '9l3f5ul5ilumrcjabql2flul61', 1591974076),
(156, 'saf5n1heea531ujl54m4a5jjs0', 1591974139),
(157, 'he5e2hb9df0mu4ipejt00pqk52', 1591974159),
(158, 'punji2cu05jrootmr2k1ueibn4', 1591974224),
(159, 'cs434eag2ajnbstm1ttkk87h97', 1591974247),
(160, '8o14asgmm04vcb0nfp76lqu3t7', 1591974257),
(161, 'tp566bqls4ti8g4f29kfbd2cd2', 1591974291),
(162, '40hufpr109sjgbcom41mjaatm2', 1591975823),
(163, '9v6i0iuf30pf476pinjj8qsbe3', 1591984849),
(164, '6m31s1e7grf7omgi3ldf7bapi3', 1592036926),
(165, 'ch99lhseriavkhvk8aft8u05i7', 1592040367),
(166, 'a6s4223ge3b70ja8v6tf0s2fs6', 1592072475),
(167, 'f1ugpb1g8gm09nmoghhopeujl7', 1592072720),
(168, 'qj6e03bdtpq4nd6v7004kspop0', 1592072784),
(169, '8l1u01nsd69lin8hihugoe94c7', 1592072838),
(170, 'f1dht82oi7ja7l4ma4g5ssk4i4', 1592072908),
(171, 'u25et2p57q4fronrmpsr6onrt4', 1592073351),
(172, 'tjjdt9iogkvuvpsg2ukr5sdce0', 1592073382),
(173, '5hicuqe9vanmu23gf73enh92f5', 1592137833),
(174, '9i8clssor4s0762gke8dt9gj13', 1592138553),
(175, 'rs73450262hqktbs4ivncp3706', 1592139086),
(176, 'mgak5mi6mk38ldltb2iaqi4di2', 1592139152),
(177, 'm6u3c64r3lrfgs20ussiu8dv92', 1592178532),
(178, '3rr6g0ammeiflseb1rq5fhuvm2', 1592239150),
(179, 'lhb3aadrmko5kp4s3ck0kb3bg3', 1592247196),
(180, '1nj0g4ivgc5k037q8g0gabrco6', 1592247511),
(181, 'umbsv1arhntre86d03e1aipme1', 1592247538),
(182, 'nieldlbfmpdm328ac02jhtlv76', 1592256161),
(183, 'tfqgcgk858larg2a0fgof6rfh6', 1592314800),
(184, 'osd5cotcoch0c3mhecqj00kk13', 1592330053),
(185, 'cmp3tq30jtvm3amau3m39ubjr3', 1592374372),
(186, 'rlcfmo9fvlrq12ei5ielekooe1', 1592409480),
(187, '03kfgvcifl79ieoh0alsevssj7', 1592437080),
(188, 'qt1e9hcov6meiocpvghv4lsh74', 1592437121),
(189, '5s76m06oml9p2ggdj3i9v5vab4', 1592437130),
(190, 'vijvp96sk3begefo83r7pstru3', 1592437134),
(191, '2gs6nn6noe3fcl201uaam20ft3', 1592437138),
(192, '0mjv3ln4eqcd6gaatbojr1klp2', 1592437159),
(193, 'i3hnj1fbgeekl2n69ejffrffs1', 1592481084),
(194, '2p23l0h9q8ti6239buogmvca11', 1592499441),
(195, 'rspkc8fhd5ub4hmm62cui45vv2', 1592506028),
(196, 'g18cv9vo7kf1m2ln3lnk92h445', 1592671349),
(197, 'pi768ud7au3o60p4s5jfu72mb5', 1592671392),
(198, 'bvkvnbo2t7cgc12keek7b4jif1', 1592671403),
(199, 'vhvgsttdfa4m0j7kijikutbdj2', 1592671408),
(200, 'p5n750cf4q3hv6hf9ckp4gfrl2', 1592671413),
(201, '8q5itnn7hubsmbdp8gjjjrjef6', 1592671439),
(202, 'hvt9q0jeg805s2ufqcek95fg31', 1592671444),
(203, 'njouh1irdqgfek2a69eck14rh2', 1592671450),
(204, 'lcobt758h8rl2c2r4nerlrj9n6', 1592671455),
(205, 'gbobd8jed4racf857kp45d1sg4', 1592671460),
(206, 'mjanssar05pdfam4hepdtpm3u1', 1592811612),
(207, 'hdqcvjm3i6qhf8758v1vfj2146', 1592980721),
(208, '8d6qtmma0kfve4qdbhm1dl3uf2', 1592980773),
(209, 'v9f2f305k4t5d2kmkrgjsrotm5', 1592980784),
(210, '0ttr6je6n7uniqe4sahiqvdlq4', 1592980789),
(211, 'vots3lpafgh88mqq1dbklbe3o3', 1592980794),
(212, '64d006q3tauj12qnj8sc5759n0', 1592980828),
(213, 'b58bcf5p5gb8mifim998371rs3', 1592980833),
(214, '58f13srs8dda0gnm8d28kglv34', 1592980839),
(215, '7cp5b022p37g88oa2urf2bl2n6', 1592980844),
(216, 'd074843krg01ng8r9hp8kal3f2', 1592980849),
(217, '5515rg2ea12q4t82hfhtr9pl92', 1593112623),
(218, 'dr8mv725duavrpv1i8787bc326', 1593172381),
(219, '2gpdr2mbgk3tgick7iptk179r5', 1593172435),
(220, '12ecn44r3jqs348m0jm60nc9k1', 1593180366),
(221, '0q0tt5mp0adumr3qu36n1g6fc6', 1593242996),
(222, '5ktlc7dvs8ip99milu9eknl9v0', 1593250643),
(223, 'k2rtajtq9vpulfiu1b717tjbf2', 1593292652),
(224, '8jp5g4e24o7n124rvjd4dtnfe5', 1593292733),
(225, '4t6sln2shf9hklrc9ffb9qk084', 1593294846),
(226, 'b8bqgi6k60f4q3iv5bdq8nreu5', 1593338630),
(227, '1pvg25u8pm20a52fgpi8qifqn7', 1593464126),
(228, 'ecg1hrlvigflln293d40dki430', 1593510518),
(229, '1a0q2sdson8kl6455p8el0e6c2', 1593510230),
(230, 'dqbsrs4g91j45mlp7kekfdoa52', 1593510440),
(231, '0rje30lg5v80sch7fs2kp139a0', 1593515622),
(232, 'jq90jh0mjr2lltrvbjnii8oe97', 1593516117),
(233, 'mlou5g23uuln2s9ud6f104q7j1', 1593517448),
(234, 'ssotjjfrm1935oqlviatoo6097', 1593807920),
(235, 'irigjklfgb8qf9edibeb2nh3i6', 1593878359),
(236, '85s82vb15httgrsqbirtutu1e7', 1593931196),
(237, 'bcvnkps845p70ue5nspguus2r5', 1593931266),
(238, 'tuiq1u4nt711vrk0hggm3cdi30', 1593954768),
(239, '3nqu1kmskgb42nrrdiaoddnub0', 1593963464),
(240, 'lmimrn868q749dpgeas755nud0', 1593959136),
(241, '1ve9qleuul9h40b1k0vbjgc511', 1593961324),
(242, 'enle2et5601ll3b9g7mhv3b614', 1593976379),
(243, '4578cus5r1aduo1711jsqqmis6', 1593976280),
(244, 'pomat5fqovkoehai9ob5hpehf1', 1593979019),
(245, 'k9f2a90gidj3v1v9vpgvp4qrc0', 1593978087),
(246, '2tpj39ej4k1b5uu6v79ftm3b74', 1594035306),
(247, 'b85qigl3g3m3ffor23jk9s9i07', 1594030636),
(248, 'vimk36ovrrati511k4in8s5ie4', 1594032351),
(249, 'gvgkso6oismjqprp35b37fi420', 1594057701),
(250, 'pkmr2bikcnbou3onkvql6br7l5', 1594072085),
(251, '4v54k3stq31ar6tdukbjj61pp7', 1594115765),
(252, '42u6qe7roqavqu0agcf94a5tv2', 1594115854),
(253, '5vop9ueui4bcce2b1q1mfhjtn3', 1594126696),
(254, 'q8kdegsbg0j5qpdvh6gijsres6', 1594119262),
(255, 'fmu54n1lmugmu5gsn0ahhggbv3', 1594121912),
(256, '3e1scrtngd384fv0c3e3qllma0', 1594134986),
(257, '96lur17a4sjpj86kig3r4dbi45', 1594164555),
(258, 'sqblrgiuf2steg27ablktmods0', 1594197584),
(259, 'q56lhdvtmjtp2298fufnu0n645', 1594198355),
(260, 't9iu343hrv98je6k26c53cces1', 1594210051),
(261, 'nmdctn7pq1ifvtae5diu5hfns5', 1594214787),
(262, '6vo9rna2k0oi3qt02s1p3gqru0', 1594224864),
(263, 'sq6f7qp26o9rknpifoift5eku5', 1594234529),
(264, 'ks2gknvhioai5rkvvmh5r47im4', 1594276767),
(265, 'h7fp4pshp6ka7cum16mn004po2', 1594276787),
(266, '67h8lh1mqd1b8md8cj3hv8tuv4', 1594276808),
(267, 'fk1ts8va1e4rkfjkfafnv9ilh1', 1594276877),
(268, 'fhvrbg01s0m2hmggp4v4af7eh7', 1594276885),
(269, 'qjhrp011u48dc92q25ctf1dub6', 1594276893),
(270, 'todqf3j15u2m04b193je2kk7s5', 1594276903),
(271, 'r483svim3kckg0koo33hdv2dj2', 1594276912),
(272, 'tleqbiusi8q8ph08ro13trre42', 1594276929),
(273, 'ar0sb5es8vh9fad08da5dkmqk2', 1594276937),
(274, '5ae4aqe5gdss2elkdkvejdua51', 1594276945),
(275, 'rmualgt0gngp3qijmo4lpcaqv7', 1594277014),
(276, 'o5nfrqn550cg11berrri0i4o41', 1594292589),
(277, 'kim1hntlr1pu39hf52tsphs1n5', 1594295436),
(278, 'f2u18gvvgq2lj7055u8oh4k6m2', 1594313287),
(279, 'oskmieega15u8mpee772hk84r1', 1594315755),
(280, 'rbjknuq5e79mmq2fl9a41nus51', 1594347011),
(281, 'rfttr9e9ucbd8ck8ol7l0ivpp7', 1594354320),
(282, '1mg1b1jjjqgf07177905etnk71', 1594360723),
(283, '4jlrk261jk7phkvqqvnihdmmp1', 1594362282),
(284, 'd427e615d8nbijensee0765h87', 1594369531),
(285, 'ag6ur26bsuo4pkofs5igciofk7', 1594376518),
(286, 'iu7dflj8btebhhi0p2lvefq521', 1594377657),
(287, 'idd9e0bmuf71n83ujjtkel37o6', 1594385579),
(288, '4a1t369v91bk0mvl0bjbg62613', 1594385651),
(289, '8kd0mvb596s914sktmjpc28753', 1594386486),
(290, '7dfmvkqvh90md7710qp7169944', 1594387273),
(291, '3qsqrj3ie9re8hmqjip148g2f6', 1594387278),
(292, 'ifa5lgs9s4hj9ebdm9svdg1fu1', 1594388168),
(293, '8ln5se1mdj7fnrc1a6hs1k3oh2', 1594388652),
(294, 'vmid796tgb7hu95jq3hhbn84p5', 1594388858),
(295, '63n5shuf18dv99q6duesqj6op0', 1594392530),
(296, 'e691tsndf0k3gk2gqav8girto3', 1594398823),
(297, '8tjr0hnnlu9ovpaies85i55o06', 1594412933),
(298, 'e7ak80jmj4djlrduvo5acvlie1', 1594405206),
(299, 'a8l989nam6ruja99vqtn7avpo1', 1594462842),
(300, 'g7dj5r8m72mnd1lcr2fg3jcj43', 1594487714),
(301, 'goh4cg9b17es8seo3jcn1q0lt6', 1594488525),
(302, '1ub2cel8j76adk5jns0f49s937', 1594497598),
(303, 'jep9sge3uh1dqo8hmt5r1ctts7', 1594522181),
(304, '7r0l3oesfeutm4qqqjbkf4r1p7', 1594533576),
(305, 'kup2t8faqhfdghlru2ecmffih7', 1594533660),
(306, '87ji8pgagla5re966d3no6ako7', 1594533666),
(307, 'mo5imm72e68pplvit6j61cue82', 1594533698),
(308, 'qbq170329933drvoiq45en9875', 1594533704),
(309, '7ovp8lc06hl191t6t8k2grg284', 1594533708),
(310, 'smjjfduqjjan6cco5mepc7gkb0', 1594533743),
(311, 'sm05acl47emeg0o76ej5l90v40', 1594533753),
(312, 'al6ase0i72sleqfbh5im60omk3', 1594581286),
(313, '5a6msuvqi8kqch9uoe5bn8fad6', 1594638345),
(314, 'q7g8msljmhlq1aoj4svk0o0cu0', 1594638655),
(315, 'nqkj1fer312044lormn95hciv7', 1594638662),
(316, 'uhohqbinael0k25uu4qkglnho2', 1594638669),
(317, '58k79r83qlsqlv9k701jl80qk3', 1594638922),
(318, 'kqsv8dgs7h9j853tv8c55nolt2', 1594644579),
(319, '1ilbl2qoe8s5vgsrq30ho08130', 1594648309),
(320, 'l9bv0lq7i4vhqpa11fj7bpvpc1', 1594649937),
(321, 'ued68ih0ac8mscd47i6nftfch2', 1594670788),
(322, 'iv2is233h4i5equji59cm0jrq4', 1594671016),
(323, 'jgolr96khrljbd3koda1cl4cb1', 1594707586),
(324, 'f4ma06klj4hh229i24c8pi9543', 1594707678),
(325, '7f65ok5mtvn27c08fl1kjh0d54', 1594707697),
(326, '1sbng08ue93o123e6hf2hlcdo4', 1594724988),
(327, 'u0vciea6du8ln0pfv42q24lck6', 1594743327),
(328, '2ppjqemm7jps6ju8uvfgpchng4', 1594748717),
(329, 'i56j8h83gvu615bf455uvthc47', 1594767596),
(330, 'ep41kn8u4ld4oc4btpsos546g3', 1594795033),
(331, 'tbnmfa7pmu1vllnb0r8uc47vn3', 1594795151),
(332, '0r0k48t49i8v0ckmg60ej3f6t6', 1594795197),
(333, 'oaof63e26bllooks9p5c0ljd44', 1594795216),
(334, 'ni84u44oeu79tfirdrhbpqk5f4', 1594795242),
(335, 'l19rbtl8s5mk651t7j7hp75tf7', 1594795247),
(336, '5t21ts46gk10bu5o6lsnposou0', 1594795253),
(337, '5pts0mn4q009mvi6emiaggbd47', 1594795261),
(338, '3kb4rhcjql2b5ccm4g10bljoh6', 1594795266),
(339, '0796gu43s1uut6g93csm7qbfm1', 1594796413),
(340, '77curj91bo293mnh1fj2fatub0', 1594814892),
(341, '1u4me8t8ctpi0e1po6krldhbc1', 1594824300),
(342, '5bn21k43m00mrqth8uqpdueqi6', 1594827054),
(343, '7js9g9vc0jftp0d1t8qvhilmt3', 1594846943),
(344, '78f6nutmj9qnahcqg4d8ss3ol6', 1594848804),
(345, 'b2bt2pn5m171hsttouqa7psmk6', 1594855833),
(346, 'rskn6gptvdetauiuu07aur8b73', 1594861069),
(347, 'a79ou2i1uul4bk7g18q59bond2', 1594862240),
(348, '5udu37gpqqlhs224gkgm4jugo1', 1594876498),
(349, 's9tp18r3k9slggg6kos5h7lne1', 1594876826),
(350, '38m1lauhshr1l65q21dpv12191', 1594877287),
(351, '1uhiuaojk4iqk7ad8h06p1ajp1', 1594877819),
(352, '86cs59vgogkrlahj592ingch50', 1594877966),
(353, 'isvoo9ugppkt7d1t1kct79pf27', 1594878099),
(354, '9cc9p9eaem0425rc08865k97d4', 1594878644),
(355, '27dsdhjb4da3jvelpeub5n5i27', 1594878769),
(356, '5dl7n7basgs3kk0sc6d4m4qam2', 1594879002),
(357, '7slc8vjupb7ovns50e757teqr2', 1594879050),
(358, 'f6feqnhvgaolh3o23fb2piuo65', 1594879097),
(359, 'tj8dg5s71l20sqb1nntg3vmmv3', 1594879141),
(360, 'i2fuj1avg29dmog0id91t01bb0', 1594881636),
(361, 'jqlj3h1ljd2es4e132imr69b70', 1594899711),
(362, 'p8629grnt61i8flbsfij8gr184', 1594909164),
(363, '305bmhtse4anio2guvul0ds7m5', 1594917060),
(364, '63ks7kip1r6lbb5g470tbi6fn5', 1594919015),
(365, '3pa149hecgmkgaqtgjs42087j1', 1594958152),
(366, 'frhkaikehs07r25pj1nu66g4a4', 1594988851),
(367, '9sqidbgkc5vn1pcsnvpqi8geg6', 1594988886),
(368, 'n9d155sb72md83b0b31t9dc2f6', 1594995807),
(369, 'jb3d6fk4rp9kq0103hee0e3st5', 1595038469),
(370, 'mor79nkkon4dshqipoh89m8hd3', 1595044630),
(371, '08p5d079o1ph7emkk07vm741u4', 1595045274),
(372, 'uf3eojf0qbiso1nj746n7d5ge7', 1595099251),
(373, 'sfhr4s1t8v9g6g502h9i0fsvo2', 1595100206),
(374, 'l2q25e0fun2bf8faa6hid7sh57', 1595106483),
(375, 'vvinvolko2t6c11g3mq7hu7oe5', 1595109335),
(376, 'e7ljn5nd87r0c4060dgcl9f5g7', 1595165855),
(377, '9gts6qijbjgi8v2es1s6cfe6e5', 1595187580),
(378, 'nmo0tt1sho7350d4m3o08d1bl2', 1595233404),
(379, 'sm5ma8ipc07e96ifluh8j41kn0', 1595236511),
(380, 'p2i4mg62ev10c7g963tfmd39u7', 1595235000),
(381, '46v69v50vvvngql7ng68ngr4g0', 1595235006),
(382, 'jd77cjntaj92jlkare2iifde46', 1595244584),
(383, '5v6hc951sqsgcmtimq4gsoqj76', 1595251342),
(384, 'rpmkn3i128t345mhjhohpivp95', 1595252187),
(385, '1shjcn3eamob627n2hi2lidab4', 1595254962),
(386, 'bif3n8errb9seb77h3fdr6c874', 1595255040),
(387, 'ht0vqeagakn289tkjfcht7eb15', 1595255047),
(388, 'o9cu9qsfmk0gt0lrvof6dls134', 1595255055),
(389, '0lb5js7as7nnb85grkel1lhqu6', 1595255103),
(390, '0esnuuj8rr53d1mqbn0g0gibu7', 1595255112),
(391, 'pkkr31n8tojhq23ghonctd3vl3', 1595255119),
(392, '87ffvcl3b2levdvq8veuinmaq4', 1595273863),
(393, 'mdjad3a0407c9ogob5sr0ebup3', 1595290257),
(394, 'j8oeais6es2qsrvttp34ko6go0', 1595304676),
(395, 'tui7u4tgjo4j8jboogo037igt6', 1595318162),
(396, '91ei135vpvv9c788k1ek4fdj76', 1595318188),
(397, 'sscefnat53cdgku6uv2s4vjt50', 1595318247),
(398, 'vpt2qhb3nnd7hfcf5s3b3u6cl0', 1595318267),
(399, '11ucj5ikcs0rumimua1mssdvr6', 1595318283),
(400, '8idrdp20abjtai7ie369mocod1', 1595318359),
(401, '420f0lrb3f8s0c80mjd3imepb1', 1595318368),
(402, 'p38ktc5in1v59q93f3jvi6a970', 1595318375),
(403, 'mpo55g873k7ds75bmhq66i0ih2', 1595318397),
(404, 'dadegt5uk26v8skm23l5rikir1', 1595318421),
(405, '1pr21nh3kubq3uh0ko6p70sv47', 1595318429),
(406, 'dhv01l8a04rkllktctdhciuja4', 1595326901),
(407, '9vhh2rnkk925sd9to8vdpd23k4', 1595377610),
(408, 'f0haqbg96a7c0vph0561m8voo1', 1595395999),
(409, 'shrdd1p7ain3fea2dq05j6rhm3', 1595401966),
(410, 'b48aq8lm48kul0fpqm3hhprpt1', 1595410769),
(411, '2bb2pjc6hddbignc36l6vbcr90', 1595413027),
(412, 'o26q88g3e0i4mvh18696jvidn0', 1595417834),
(413, 'g5q64rplkfsh7jtskpcv1o6iv0', 1595418563),
(414, 'ilnkgr144qgjmbef8mgm0ibkn7', 1595422246),
(415, 'fij1bumgkbfg3l38a7rsf11id5', 1595423343),
(416, '3rs9906a9i3t6hkvrlu0136lj5', 1595445560),
(417, '4kuv5rp9j07vu2s8ailev3j0b1', 1595448792),
(418, '0hmvkiqbhiuv21leoajc5meme0', 1595449842),
(419, 'ue8s6t50qoap1br5pvsfpba9q2', 1595491216),
(420, '2hogvodekreii7ihnefk1hqq44', 1595491654),
(421, 'at2k5l6jgdtembj1f3pr2v6s22', 1595583339),
(422, 'i7ne3a3u6qhtrmat3g7l6ebq62', 1595767294),
(423, 'j0q1duhanf5qkurmullhic7sp1', 1595858776),
(424, 't0k3ic2gvqufj9r8jclt3gqcl3', 1596014977),
(425, 'kgrak7t9cd7hli6rlhd1rqcac0', 1596314365),
(426, 'ugedn5afdg12ieloibh8d9t0g6', 1596314373),
(427, 'o23hiljn54gehn7ln8qlc048h6', 1596621815),
(428, 'ue8cgl3n7assdns4bu29aa7rk3', 1596657628),
(429, 'b5vm5rdh46gkunqufmkk3nel76', 1596891771),
(430, 'qjodgs3ciggpnsuv70t731l027', 1596971806),
(431, '5fbpvhtc05rcblldsrnueqd153', 1596977697),
(432, 'vnfbb238hkq3a7t49125hnqr34', 1597046912),
(433, 'eq0quq11ve5ke5etfphtsp3k70', 1597066920),
(434, 'h6pmuqs3dgste05pej1m19f2r4', 1597068610),
(435, '9h6ulr32umu2e4bdb01ve7asd2', 1597071409),
(436, 't1slt49urkp92tamtaimt8pcj3', 1597078130),
(437, '5lek7a5k5h7r5fl8paml7rbfs1', 1597128407),
(438, 'illrs53b32oihgprsss24kded3', 1597136996),
(439, '6115ltr922csnmu3vb60kocmo5', 1597162130),
(440, 'kf4dm59j8neg3q7bpofdteh126', 1597366201),
(441, 'q1785n7lqn2kbv5n0pdlur0646', 1597366218),
(442, 'sousa4qc4otblil6i2id6k0i70', 1597377807),
(443, 'r0dn27pg3can1eiaou3nk9pm94', 1597497665),
(444, 'b2ur4avnu4d94fseqo6jiqb6t3', 1597564582),
(445, 'qv4j9ehd9cb848pdg0a0dmjfq5', 1597586170),
(446, '8s09dkd4g27s1ll0fh3qtro9j2', 1597758497),
(447, 'j5pn5f3kd8qjqtup6oispqmvi2', 1597800257),
(448, 'gsrfjb8fh1e34a9h5uugoji3h2', 1597831799),
(449, 'jjgcatjite0p38pignd91egm95', 1598120957),
(450, 'uittlgph0m2ajnadvsnhnoefo4', 1598120962),
(451, 'mg4lrs1m75iddbop0mirvpstj2', 1598193807),
(452, 'u173q2t3bljjlpvse67i1fhfr2', 1598287351),
(453, 'b4j70cb63mp0p9gotbmfpd3rl3', 1598289119),
(454, '1u5279kge8udq0si254fq7eo46', 1598288804),
(455, 'tf9c3sarhfaims7dmq39b31kn7', 1598288905),
(456, '0qb41oiigd8apmel0gfio5lk04', 1598296886),
(457, 'g8cvm9qljd062180vhabdsf574', 1598303442),
(458, 'lqf0mkemjo6vseq4svd1ockqu0', 1598373337),
(459, '9o0fhf0dcjdundsp96keqa5b54', 1598450138),
(460, 'jav1nbqk9amco9ok6gqr83lj14', 1598463040),
(461, 'lameolm2hll00fe15848pnnkj0', 1598833563),
(462, 'padupueievkj5clrms3bp99l66', 1598879808),
(463, 'v1o5gheflmh0aai28jqj8vjs36', 1598884216),
(464, 'if9nh1fvg9tic1iqdqf627lf41', 1598899090),
(465, 'eq4rn7dl88u7ts43gdsdflgni7', 1598900147),
(466, 'ctkuf62o37tm482vc1repk4pr4', 1598900508),
(467, '9a479pfetb2987sohdn81e6p16', 1598985367),
(468, 'temfma1gfdjvnfen5r2s62u4n7', 1598985413),
(469, '802qkan7479b043jnq6ir4j0a3', 1599066467),
(470, 'b2q4319md51bidkeqk9b673i17', 1599126788),
(471, 'n1l7re1351dmtsgbpeli3c9p97', 1599126864),
(472, 'jin4jq677d508mee6gkgvkn716', 1599139632),
(473, '4cd1m0p9959ii25655b463u192', 1599139848),
(474, '9p0u2pjbur5nhhpi6390sl5f35', 1599155943),
(475, 'iav9v3j57gd7ql893laev1e923', 1599302296),
(476, 'fjjsqqrdrt3f6cufibg8pkhmm3', 1599316917),
(477, '3ojv52m7sag29repb64bucugv1', 1599376236),
(478, '2aaoi2uqscquf8dcnfbve0ve40', 1599391002),
(479, 'ap1qp4iig9p3b1bf27014eigb5', 1599393546),
(480, '0o7pr0l4ldouqod9m0llp0q5q4', 1599506871),
(481, 'ifrlfpo5k2pika2s922u2c3qm7', 1599506909),
(482, 'nu7cuf3n2tu1hj38m5il84d5d5', 1599506920),
(483, 'u1tqbm8sfmljm53t5p1vve7e47', 1599506925),
(484, '9t2c8rqhecm9ubf6tju1041k63', 1599506931),
(485, 'fcp598b6psqk39o2mg27fe3uu1', 1599506957),
(486, 'q4vg4bpmrsf9kj0rd7g5m8o400', 1599506963),
(487, 'm1g7uqio4h7icd7lkfshqhu0d0', 1599553878),
(488, 'gcikm2a07n5mh5bgc6fmkl8nt6', 1599584164),
(489, 'n07fvcsq3nfem4fb3gjd2uibv7', 1599640894),
(490, '9ha7lpb823mctful7oba0jo6f2', 1599659096),
(491, 'hhcb9perf5jl3rvkadh412kaa2', 1599714239),
(492, 'h8sraccs9k37q51ubojp7cq4q0', 1599730218),
(493, 'ia3pgbj6spa533mhuup6qm2f74', 1599735730),
(494, '29qh13u5edp9t2l2bqetd7nd72', 1599765552),
(495, 'k2l1pmgqa514ekcrmqkvtr4pe6', 1599806400),
(496, 'ccmn9gacn1gqr72b49k6dl6c45', 1599804844),
(497, '63a278ea444dfb8c3a030f073953d4a9', 1662945039),
(498, '94e7f150a2f959bb13b16b35f784dc36', 1662942499),
(499, '1a270db842edcf4bd062900004993e17', 1663005454),
(500, 'f9a5cbe46b7ea0ecdf453817fe2158dc', 1662960505),
(501, 'a17dfbd55ac96d6edc06a3e1da844745', 1662946009),
(502, '889dfc0d7f98a7daed82a381824e3187', 1662946057),
(503, '6e06a6ac14c37d47f6897ce562ae9045', 1662946210),
(504, '34a93cca74b74fb49278507031d98dc9', 1662946252),
(505, '276e312dcb509153b5c66a3a9cfa9abc', 1662946945),
(506, '0ef849a1d4222e92f88d125a21bd5ae9', 1662958647),
(507, '29e7abfe6f9bdaa103c8ac887c2d8ae8', 1662949585),
(508, '8a35810f82e9ed90a75418ca61335230', 1662949787),
(509, 'c4e449a5ccd7da5a56f6024ea9e5836a', 1662951138),
(510, 'c5f59c124c8393c8c8505fb4d6001aa0', 1662952502),
(511, '4108c9d2438c9c18bdf1e56ece2ee867', 1662954143),
(512, '394a0ffcb8119b93c366a4bc6da70b98', 1662956265),
(513, '806d776639daa7bd5db56a3b1cf28c87', 1662956820),
(514, 'cabd9caf32381f880270875375cfca46', 1662959190),
(515, '560aa24bd83838d9dbf94a97eae80084', 1662964959),
(516, '2b387aaa3ac193f243546202e1c4975b', 1662964670),
(517, 'f802ddec3c7dce9e6a6d7187d90221d4', 1663009259),
(518, '36378e26e96bc6b3f4eba38d43a0c742', 1662985550),
(519, '592e8e32ca5c74df8bcdc207286299c4', 1662986560),
(520, '4d80259a2a5baef89b647d0193bf1366', 1662987925),
(521, '4c1c8a88d03c87105acc251a50a9f41a', 1663008402),
(522, 'c2b9eef5551c02ad824675e24d3ae0db', 1663004658),
(523, '3298fb64a28e77a96868e789660a7e05', 1663004968),
(524, 'fbf7ec7959956e4a6eecf0e7b564fe73', 1663005058),
(525, 'b8b31190a91a5ca049e5ef5055c9f193', 1663005166),
(526, 'c00aab5dad4bc4ecb1255bc4b27fcafd', 1663005168),
(527, '3b24c96dc1740ec49cc86ca2d1759f16', 1663042404),
(528, '7ed549667eb25bde9136ed0ea54950fa', 1663077426),
(529, '78c4a9226c687e0534c84d85ea8c0614', 1663103846),
(530, '703c277062485d83716b535f273e5cb8', 1663104221),
(531, '4fb7d12edbfb30fc52e5b8688e1adfa8', 1663122388),
(532, '9701fc36c7d4ee75ecbb687f9b0817e4', 1663126460),
(533, '23580efff126a4eda0601ad7969ef734', 1663157428),
(534, '0462a4386f1b9d69f5cfa955fcb46c4c', 1663157429),
(535, 'd674e7b87097c82bce729415c070d0e2', 1663157958),
(536, 'c7fb9465b5a345eaaa47638d0aa7b31a', 1663157959),
(537, '8b98a36c889712f3ce3125c683a70135', 1663157963),
(538, 'f7f3e68d482492e2176e29a1c512675d', 1663157986),
(539, '854898c1ed36e0e318395221c9c3f926', 1663157988),
(540, '3361f51d4b67b3b422c609001c6efb06', 1663157991),
(541, '4635874b660b05b1f6950cc34ee3eb7f', 1663157992),
(542, 'c72fbb1b811c9392637c5d4481f747fe', 1663157994),
(543, '1c1a441d786e41c20602598089396b88', 1663157995),
(544, '0dde0bfa86b3d93e4009652773288e7b', 1663157996),
(545, 'bbb677888dde78dc0b4e205cd147e931', 1663157997),
(546, 'f7299d1d979cb852918b258d786dba7c', 1663174901),
(547, 'a2c9ca859ba723fc540ffdaf290625c0', 1663165907),
(548, '47992faf01e67c682641638a3c3b1a8a', 1663168700),
(549, 'f5043e14f1f891f7a5794f9326ff3f75', 1663172316),
(550, 'cb486d02f9a14b35962279f625f5004b', 1663178758),
(551, 'bc4e54b81acf1045d9e01f5b2bda6d82', 1663179189),
(552, '29380ce423e54d620cf25165cfdfc0ee', 1663179236),
(553, 'ce357e882fa6c31732d19231b09c805d', 1663180004),
(554, '667692258cc38c2008ff0e5f47dbe416', 1663180288),
(555, '0b5965f188ffaffe135118817f3d99cb', 1663193665),
(556, 'e3fc27e289c177425afc531ce47fa969', 1663194072),
(557, '937775f97ced28ebd27a40ac8314d4d6', 1663194684),
(558, '13587047fc8f9400351f66ff324f7cac', 1663215100),
(559, '35e6b90ee9d3098b023cc29ea9e2163c', 1663226322),
(560, 'e9d46af6d967e1e0b18ae7d66200879a', 1663226322),
(561, '92cc9e20984b304b4889cad64197a6fc', 1663227395),
(562, '5b52808889de43feeee974a81928c7e2', 1663230905),
(563, '1ca4f809a57aa51f0aa7f099ae4f1179', 1663269144),
(564, '32e24187ee35aab17f7f0d9172e41bfe', 1663269185),
(565, '5738563ba06f8d1ef850a7a0eb86fde4', 1663276352),
(566, '7f38c3f5019e3bbf098b199387f07afb', 1663276357),
(567, 'da5ea1c98be6a8ed49aac50142114066', 1663444810),
(568, '701957d7e03bda0ed08176bfc64d8e41', 1663441879),
(569, '6ab1be6d20bc736ff94dca3738c9ff8a', 1663441889),
(570, '438366c83ccd9414051efc89dd0ad1f1', 1663441894),
(571, 'e53e8a6df363aa13a8e637ba3f2fa41e', 1663441897),
(572, '1144f65b93958637b210217ce4d2708c', 1663441906),
(573, 'f4656486a34fedcaa38f266231f9cba5', 1663441930),
(574, '2377552618cc524737e3a06756084f5d', 1663441932),
(575, 'a0913d571659d72d79b145390db4e78f', 1663441932),
(576, '184b5730ddc5fb66dd2f420617d4d1c2', 1663441934),
(577, '8a6b632ab92f9aed0b2eb20a510bbe22', 1663441959),
(578, 'ec4d00656b312599d2d73c75f5e35ab4', 1663441959),
(579, '5ac1ea6285ccb7d24223351f1716d9d6', 1663441959),
(580, '30463ed86d725c457db0ac7a05e4f0c5', 1663441959),
(581, 'e927b2f82fde81797bf8f1c9525564c8', 1663441960),
(582, '324d47527a898b7a8ba1f3889553159f', 1663441960),
(583, '3b07e8dc2f581473536dd30b564edb0d', 1663441960),
(584, '423ad62f500a9eeb54b12c24a760a2c2', 1663441960),
(585, 'fc1f72e1be177197587004956fbb3c90', 1663441961),
(586, '586c6850602cb2dc3da90fb8471e7ddf', 1663441961),
(587, '4c5bf429c86c3abe37d4ba8b4e3c1180', 1663441961),
(588, '1f63c0e402593a7bb80988d9339ababc', 1663441961),
(589, 'e06832f599ce57ff9274f66c33b5554b', 1663441965),
(590, '4322ba03f15249ebb7686debe394aaf3', 1663441965),
(591, 'dd847059cdbda85ddc4149ba949f37dc', 1663441965),
(592, '3860fcf1c2464a7ba157c7c9a8bf091e', 1663441965),
(593, '7af766970421c232a9ef2ffa67699cd6', 1663441965),
(594, '2d4db7ed7cb625e99a98840f188b0da6', 1663441965),
(595, 'af2486db8c990808d401a63800a8171f', 1663441965),
(596, 'cb1e41aec511f2397303ac81e0680b34', 1663441965),
(597, '489334b77e3a4cb2c7aa92c1de96d632', 1663441965),
(598, 'fc98c251ff64263154f09425d693bfe8', 1663441966),
(599, '3e0ba5c1b9d8d686adfc1accb38f7da8', 1663441972),
(600, 'da4234048e16eab3f55d20d292df63bb', 1663441972),
(601, '06827fee359dfd5522f9b5b21c286489', 1663441972),
(602, '9e3eb4d21e2fc7790db4f55da5f743a7', 1663441972),
(603, '4f06d39f8bae864baf7690b0186aba8e', 1663441972),
(604, '92914ef856be695757f37020b9abd48f', 1663441972),
(605, '7753326cc5798619fc7a128b1185553b', 1663441973),
(606, '3e2de97209402924c6f3306513fceac2', 1663441973),
(607, 'b650186fc787b5f7f8c2bdc2358ba8b3', 1663441973),
(608, 'e16671ab65fd7c0611490eb6da4dc963', 1663441974),
(609, '716412cf03e3a0658dec203f787c99e1', 1663442005),
(610, '7d7adb6ce9d67865a13d2d36adab25dd', 1663442171),
(611, '1075831a1ee4abf4c357a36056b306c0', 1663442438),
(612, '0d0bffde376edf899e08d9659b768e5a', 1663442438),
(613, 'aac8d6bee6870fff7b361ffafe02842b', 1663442439),
(614, '3935e0973837d78780c41fd762dcef23', 1663442439),
(615, 'd4b52be9a873088044393590d157dddb', 1663442439),
(616, '2d9fb77881f3166faca93fc7ba9e2719', 1663442439),
(617, 'e43cdc9b8e8017e951f4f5b3c8d29205', 1663442636),
(618, '784207866ad92c067d87dff898a089f4', 1663443293),
(619, '757c1aab55a9a744abab2f3e1f947a2c', 1663443267),
(620, '23b876140cb41b6ff93bfd431707ba96', 1663443480),
(621, '36548d3e5645a8e0b20c43735678657d', 1663443480),
(622, 'b0fc2d69275f357e02e351fd90d88f92', 1663443482),
(623, 'b55d0a1c428a96758e3bf0c477ace823', 1663443485),
(624, 'd3625dde8ce27e52b93610954dc420dd', 1663444732),
(625, 'b41481c70db4e779c683a2a3d1028337', 1663444745),
(626, 'f8a273a6729be5399a01b9fc617f1ea7', 1663444741),
(627, '92a9df8771fbbfa798b411376493f2c5', 1663445866),
(628, '66a1114c190449a0bb458728667e1d65', 1663445866),
(629, '9dfe005cd422285048e39f513c4851b3', 1663446357),
(630, '5071ec033ae082514fb543319a1dfe8e', 1663449059),
(631, '33d32144e14ccc70b99794f2f98d37be', 1663449059),
(632, '49c5b5b6b497994ee4a77fe489eb9f9e', 1663449059),
(633, '4cd649457289e22feb7e53d2fd7dedcd', 1663449060),
(634, '7598d818969ab2083a0037ca0a3ebecc', 1663454035),
(635, '4ea4bd93762fe34114ff571ea5ab00f7', 1663454035),
(636, '520f374ee0b067d50673fc23578cbf38', 1663465115),
(637, '9870fb920aa412594d2e1283b033226e', 1663480411),
(638, 'b9a1242ce23ab15de324ded69dacfa25', 1663484714),
(639, '00358ecae21025c68ecd2d5941036a6d', 1663484714),
(640, '9af206bcf704b10db37308ec0956930e', 1663484714),
(641, '0f6ee85800ac5aed834492ed9ac319b5', 1663484714),
(642, '7795f2fc9642e8493090fbc388995334', 1663484714),
(643, '5e40f78b492b71cf3a475fe7a27ecd23', 1663484714),
(644, 'b4cd78b3a170f2efb8114e0bcbd81fda', 1663484714),
(645, '5b855e9ae4b39854ec6d606bcf8d8307', 1663484715),
(646, '2c9ef0e838b72c0d1ce3fdf6d73d064b', 1663484720),
(647, '373b0ba49d07bbd94807833bf1c197a1', 1663484722),
(648, '9bd04b12bd438dfef7dca325f1ca176a', 1663484722),
(649, '306ff760d2e51822c916b2bb92e1a3a4', 1663484722),
(650, '36ecae12624c5faeb980446f94b9be24', 1663484722),
(651, '0592c8e4dac44161c423a116b6436c83', 1663484722),
(652, '1fe40e3495943353bb8ffb474257f0cf', 1663484722),
(653, '91f666b5a8f2b83f9cfce362229b4fa3', 1663484723),
(654, '02b27462a38659ef09fe8da0b216f129', 1663484723),
(655, 'a766621795aa8c092ce892d6c8f99be3', 1663484723),
(656, 'ef312cf1713ad0f0c52ab78d4da85436', 1663484723),
(657, '4fee07f7d4319af4b99c5365affc2d4a', 1663485158),
(658, '2cb23ed59bf65331e8752cdb914bf787', 1663485158),
(659, '453721654057e5b9bbcc8cb4b9ff99be', 1663485158),
(660, '068690eee28536abda8ff00790f1697d', 1663485158),
(661, 'd2d9a0abb9ebf01dddfda8cfc27fd0d6', 1663485159),
(662, '3d4a9296ad977cc5b0b1a9c4c4f5d6a8', 1663485159),
(663, '399ac5e228f82f4ef7417f8bfae268ed', 1663485159),
(664, '10239f62acc2e2cd720a87ad008be815', 1663485159),
(665, '6f196c914257a369b0dba152705281bf', 1663485159),
(666, '835afb25cb54669ba905bbe65ab7f326', 1663485160),
(667, '9aa2fa90b686406150f9e9a2e89ee866', 1663485163),
(668, 'd92338c6da025cc13443fd1f4702c6ae', 1663485163),
(669, 'fda6cb80d77732e4c935b237adc36c98', 1663485163),
(670, 'f108d7e3032a17a6f449269a1da9bb72', 1663485163),
(671, '596e9300f1a2087d1b7fdfdc2440addc', 1663485163),
(672, '3f8ab6755389f0eb94236a616cea3677', 1663485164),
(673, 'a619f25c7df9a253891c8615d08f3d11', 1663490012),
(674, 'c506a6ccd752818380b5b9896c9b1b80', 1663490013),
(675, '8a869ffc6c0a9c5b36df6d56758ca90b', 1663490014),
(676, '283165af08002ea447b3905b24a6c247', 1663490021),
(677, '4fbcdbe9acb4ab079d594b8c8e288adb', 1663531425),
(678, '3d18554caa82f522138f4f5887e47632', 1663533459),
(679, '15f15c73d8d56252bd9a8f9e9caa50a9', 1663533460),
(680, '9ef938564f01fec47eb7ad5e1302534e', 1663542763),
(681, '1bab14623c36f3dae944c968579137c6', 1663542763),
(682, '5437b3c8191cce59dd86c4bdd9ab45b9', 1663542763),
(683, '47a7fc1151d2e0c0134ddb9c5d05e053', 1663542763),
(684, '04c65e966bc899f2bb022cc00ba66c2b', 1663542763),
(685, '73c011cdcf90d70bbd2b7356540dd232', 1663542772),
(686, '45e3f25943dc05cf48fc05d5f3599e06', 1663542772),
(687, '87eed9ae24d0c7963a15b4727d11bf8e', 1663542772),
(688, '23f3b9bc8fb9fe861013eb4984b93dd2', 1663542772),
(689, '07366b29cb1e45bbb2f785c161ba3a31', 1663542772),
(690, '33456f82b9fcf9d5180851a53ac73b8a', 1663542772),
(691, '81d11f413db57b3c17743e921dd95f14', 1663542772),
(692, '4aac764ca36622863ced79e1d53628f9', 1663553775),
(693, '0aadb3b8ae28b3c47483a26441f13ca1', 1663554292),
(694, '081791184134c928d1a72bef90465510', 1663620061),
(695, 'cc488706cf898ba64496b6e5deaa967c', 1663620062),
(696, 'c52983edadee3a9de230fd91a0079ef8', 1663624904),
(697, '883b4a9f7a90693fe71454cd1b694d6c', 1663651117),
(698, 'b57d864d688b4952be8b886cf7d51b7c', 1663709024),
(699, 'bfc4f4178eb62b05cdf98d7ce098b457', 1663708872),
(700, '82d564ef7d953afd25c56fc1722ee0c2', 1663736169),
(701, '40b798e1ea264ec85b4771634c0762df', 1663752136),
(702, '69823b3d8f7304a74ba28a097730db75', 1663759083),
(703, 'e5f8c36b2f462d7100a52bcab9a45baa', 1663767029),
(704, '6d1642120dc59ff2bf26c7725499aeaa', 1663776958),
(705, 'ff80152bf11e0569ab943a1c76dd4f8d', 1663781581),
(706, '38cb1516e50ddc9a4b637ff767e0febd', 1663781853),
(707, 'bceddb0dbe5a857af208ae9ee84063ae', 1663782431),
(708, 'b35cfea9f04de95a217d020bb4625f64', 1663782438),
(709, '37790c96394f6e94718fd8627966c50e', 1663782671),
(710, 'ef544397bdd032fc8b5a4dc7f4a485b8', 1663787259),
(711, '146375bfdc855391e57cb978b04cd04f', 1663793240),
(712, '7bc5c2031f77eb3e47e75da6d0b17bce', 1663793539),
(713, '406bd8ab27d2c0ae8bfeb7c1b6c345c4', 1663794079),
(714, 'da7772371a3eeb79fac618bc4f66d061', 1663794450),
(715, '0e5f80af5ec84cd6e26efe7eaec1b762', 1663794798),
(716, 'cef0857042e842ec42971e2f6698e717', 1663795153),
(717, '320b0bdcf8b256d2f6f98a2fedf1f4e7', 1663795554),
(718, '57929be3ed186e67d03b264cffb4259b', 1663795912),
(719, '42252f5cc8f9b2f313f1c20ba7605327', 1663796309),
(720, '1a1a1cb695172d82af92e05e5ac7511d', 1663797092),
(721, '3ced850dcf5d0e11484294ede1b6f00c', 1663797841),
(722, '06d9a3e37d2a70914e0f0ed6aa50bf6d', 1663798253),
(723, 'c8c7248e3bbf1e6adbd99a6ae2fac6b4', 1663798705),
(724, '7f6f84c6007a3c7eb5301b5ef73bb709', 1663799722),
(725, 'b34b9b01fa02b92c91bfe8e110f83978', 1663800022),
(726, '1e6cb75eb45ec55596087af42cfc472a', 1663800928),
(727, '821b82cae66ed5047d78568a04eaa3ce', 1663805825),
(728, 'b29df13355060dd3dd281e9d509e6ee3', 1663806041),
(729, '2b87fab5ba009ae237a42ec44eeaec4f', 1663806260),
(730, 'a7dbfea430e2bb180c176e6e8f047ac2', 1663806466),
(731, '4a06d8391295c42aa29bf83226505c05', 1663806696),
(732, 'd886f3cba822a4aca0c13cdb1fccb625', 1663806911),
(733, 'b13eb310f08749a1f57be118ce5626f5', 1663807148),
(734, 'ece4692b230f1f72d30457a7a77a0caa', 1663807389),
(735, 'b81e2ff35dd30d614009496885da7158', 1663807667),
(736, 'f0513f650a72c27e32430075b49d60ad', 1663807936),
(737, '8c04653bea6707a8cb665a66096e988d', 1663808240),
(738, '843c3090a55ea27c1047138fb2fe2f7b', 1663809936),
(739, '1bef165ab659701a16d40fc04b9e7e50', 1663810154),
(740, '4277c8aba9f7d82394be24c995b5fd81', 1663810406),
(741, '69161603d1c06760a8d23e6e42f28825', 1663810630),
(742, '91b958d3335e1e70fa2be1f5f9d75b6b', 1663810885),
(743, '9d91000d5bd64ad50361a9978dd5cfda', 1663811143),
(744, '5e30ef2f86a06231ed555e26a7592691', 1663811405),
(745, '4b3c28a3c5a31c67747367e5107535a3', 1663811664),
(746, '02e408a53e917d5db8894226376f3051', 1663811927),
(747, '53919b5344c144fd7125a703360cafe2', 1663812199),
(748, '98363abad742142139c07503b8eece8b', 1663812460),
(749, 'c080630860a2bd9efe46177921892dac', 1663812719),
(750, '9db07ee3d50f22b16211873235749a68', 1663813000),
(751, 'd7d84f64e8fef1dbc7f4d8b4af261508', 1663813282),
(752, '8ef4882e2a089b213df7b134614790bc', 1663813538),
(753, '0efd104f8797b2e1548544b8bdfb56fd', 1663813824),
(754, '68022c51cdc45b70a210e71cb6a13a61', 1663816216),
(755, '7ce62029ea537b2c3b5467b27efb9810', 1663816465),
(756, '3e8880885566d082fb55f9e24641d0dd', 1663816673),
(757, '66675fadb93d5db64039a3221635ba92', 1663817391),
(758, '786daf5d0cdb31dfd7bbb5bbfa0c6d2b', 1663817656),
(759, 'c1ace6de1c036349c42775512452b6de', 1663819889),
(760, 'a86808743baf183c2e5fcbab41b26fb8', 1663820118),
(761, 'cf6645266ecdf5734156687e23d9aeea', 1663820888),
(762, '83a012c3fb37739f6d4c8034204774cd', 1663821116),
(763, '0fc4cdedb26135e841e8c03eba15f894', 1663822437),
(764, 'e0d97282e35d578d7b3bbf0cacd65cfa', 1663857168),
(765, '8cdbb4431ad2f9c92932afc3ef3bd44b', 1664008727),
(766, 'd64b9085adb88c40ef942435b53e9b55', 1664013012),
(767, '484539e279ef03930d97d7216f1490ab', 1664018027),
(768, '9467853a6e3ecd4df79fa2f953290570', 1664021513),
(769, '8885b33d92c2540218e7624dea074a70', 1664098862),
(770, 'fc88f03c90b5ee479f0615d431ddbd39', 1664110560),
(771, '964bde5514de87ad42fc70d633b39699', 1664110560),
(772, '4221ddab8a60185793fa1d5d3b0651e4', 1664225024),
(773, 'c1279789705484c393e61851ac8d08dc', 1664264344),
(774, '8be2b93d6e284d3042ae8dbbf89b1f46', 1664271191),
(775, 'f0be4915187ad87298a9e133c1b813fa', 1664314132),
(776, 'c17bf8961095656ff336808c5dc23ebd', 1664319533),
(777, '37cd72232691b892477b7155bdd51eb5', 1664330604),
(778, 'f3a327de2e24ac6666ac583f76e5f5dc', 1664331836),
(779, '22acfa7c01cd99b3053809d7778ab27f', 1664371439),
(780, 'ebab6f9bc8b2fa5db0329054931fdf10', 1664474353),
(781, '11c2b46875a7777b734dffe57598f465', 1664474913),
(782, '536ee692174325a4f8cc2e7b4466b76d', 1664475492),
(783, '19d18d539af2480f52f557a81d2b474e', 1664476100),
(784, '3fc7c739bd9d8194ebd5b87c8e2c40fd', 1664477531),
(785, 'bfec7b4e5e999f9969eddc916480b39e', 1664490811),
(786, 'fc8679e7be75ce1f44656ec6f2bcf52f', 1664532034),
(787, '068163db9c52e459339212cba4b3440e', 1664545139),
(788, '18bef74c35d9bb0e0b93b18b2e3d27b5', 1664560682),
(789, '076a8f4748c1f4ff909447b27389b2e2', 1664555048),
(790, '12cc496cb257f0e3dd48ad5947225f55', 1664628482),
(791, 'f867c1f0bc0ca383d3b329b30c8c2fb6', 1664628482),
(792, '200a08713535dc98cc807b382aa1bef4', 1664628484),
(793, 'ca1b521ead765372a0a14ae983ecb1a5', 1664628485),
(794, '1e6ce9dfd9b850111c8baa9491eee91b', 1664628485),
(795, '3363032b6bee8bcabe096fea8abcf3db', 1664628485),
(796, '3a43b7b7844491efa572c2e844aa68d2', 1664628486),
(797, 'af5b5e2ebeb7777e27a373ca6b6aa6d0', 1664628486),
(798, 'f124e755cb843e6cee027993d90f0313', 1664628486),
(799, 'd2f11fa49162566ea27305420df26408', 1664628487),
(800, '1c61e9c304a1edcc329b379e9b73870c', 1664628487),
(801, '4ffe806ac99ecb7d740e8d6ce33fb7ab', 1664628488),
(802, '2f225c809a1dba04d25205128f971cc6', 1664634542),
(803, '7bc63e75f42caadcae680cdb3d19dd93', 1664647424),
(804, '6ab18f3c295668887efd477ed1a1f9ba', 1664666799),
(805, 'b1ee43dce6a5a6d9ff91e9397d3c6971', 1664666800),
(806, 'd9b8b724a09c9ce48deed508437bbd0b', 1664729647),
(807, 'c5c03fa2123dc9272ce8525e4cec1c9c', 1664764004),
(808, '446efcfd59e835aac2819f1659863c0d', 1664800492),
(809, '2ecb4c1f3cbc081f8410a5214ca0eca8', 1664802499),
(810, '5740595ce1fac51484aa88fe5e307495', 1664812403),
(811, '1e27a841e4671f938b4ec80c03ec3cc6', 1664812404),
(812, '5843dcde91313903c38409877daee725', 1664867361),
(813, 'df97a2c2ca347873d3d93061ec321805', 1664867998),
(814, '6f99a6ea2a06ad654a9da0ab6eddf861', 1664872812),
(815, '75ef070e5964c8eea36e2b24f7cbb829', 1664917761),
(816, 'ce2e36824a6dbe5d36c9d50943259e40', 1664934951),
(817, '3fffdbcf82663faba9451d4ce119a050', 1665019138),
(818, 'd6807940852e3fffe2759ee3b348cf75', 1665128095),
(819, 'e3204a1f012e6863ae3048f339756e8d', 1665131451),
(820, '0b39e2b758969f1c853db03daaee244a', 1665206254),
(821, '2a69c2098579f5d6c92b901082850577', 1665235444),
(822, '4ed939004a2fbacc3c49060ca5598ff2', 1665241876),
(823, 'ff28d892a264901c5279ea6abedbf1ed', 1665256105),
(824, '8e016ce99810fbadeb8b4aba0485c1ee', 1665258259),
(825, 'f040a5185de1dd03a8b067e11d8078e0', 1665277091),
(826, 'fcb5367c3c7529a4e69086b5d1fc5230', 1665318561),
(827, '12cc6c588e7ce83bceb7bd0193652485', 1665353386),
(828, '6d7902e20b2f1e750d10316810f74d00', 1665377478),
(829, '3ebdee59e11fb4b12319af20fc4fd31c', 1665378330),
(830, 'c76e46b3382428f3d39563877eeb8e15', 1665380982),
(831, '8929b10b54e04019e6f1fde7a6876ec9', 1665381873),
(832, '7d6917e7d314390931c43f03a5c04137', 1665382301),
(833, 'b60f8f8694e85fa230d8e278e8c5a9f9', 1665382431),
(834, 'c7b6b15c56652722589943216df3bc87', 1665382537),
(835, 'adbd5b380acf861cf675f7f99ff13b8e', 1665384033),
(836, '1b947a9652819f91f30f26de26c232d9', 1665384562),
(837, '6750d0621ed5f64e1aaf739803d38d7d', 1665384850),
(838, '50f12172518412b7779c7f81a0b410fd', 1665385102),
(839, 'deb2cb6338ac68977bb69fe2f7a3e0f9', 1665402000),
(840, 'b5561d9e4081defadd470f68d3cedeab', 1665402363),
(841, '0f324c0396344a3c894caa288ac1580e', 1665402741),
(842, '15d9215945e82f65af609503c3f9a4e7', 1665403112),
(843, 'c7064c4bd4630d2b0a9798a5cdaf4f2c', 1665403496),
(844, 'fe7dfb6f3ca94fce26c29c40abeeee32', 1665403866),
(845, 'bd6cebc4180bd76d230df3e640d12d3b', 1665404260),
(846, '9210f557b2f14c89bf2a8524e7f69962', 1665404616),
(847, 'c1762a899c87a1bbe84bcd9329d3db21', 1665404993),
(848, 'f102563bd3d001ee1787b6936f626200', 1665405343),
(849, '167ecf5b29e844cceaa971797cbd8643', 1665405705),
(850, '261e2aa19bf58d9bf048cb5b589a0cee', 1665406101),
(851, 'de032aca7dabb510af92830e1621422b', 1665406487),
(852, '1b2f9bda24775fe8e9a42b528bfb9d4d', 1665406825),
(853, '369c5de7faf557dc5d915e08b0fdd598', 1665408601),
(854, '965ecd44503d48715653f2555516767e', 1665410535),
(855, 'a8e9c14983a7fe5d63cf59a41994df30', 1665430420),
(856, '2ccc56e4782b31525c8cc656a1762609', 1665430758),
(857, '3cbba73d95a21fd244dfef3c6c98b710', 1665431101),
(858, '2dd81b55d35d9f43d7fa748749a4f846', 1665431447),
(859, 'dc1524e789beddceaa8bd44de23e275e', 1665431764),
(860, '5df1040046237c33d7f260cb2faa4a39', 1665432108),
(861, 'a91ef55025261b5c57e0314a4b7ae156', 1665432523),
(862, 'c8796a3787cf84942f43b5ec064f6434', 1665433211),
(863, 'c9c9fc27194bc0fb321659522a368285', 1665434520),
(864, '5ee3bbdebef51a9d2cc695fba109f9a2', 1665442315),
(865, 'c6b1293625a21dbc9419ae354b0e1ff0', 1665442577),
(866, '6e43228ddbc18cef0e7a5b6180b08332', 1665446494),
(867, '51b44d216f92cc5ab4610d057ecaa551', 1665447343),
(868, '681b069900f21b21114fe1f750f40550', 1665448260),
(869, 'c032e23b887f68a880f961bd95a9abd7', 1665449173),
(870, 'bc6cb8867b5d751db57ff7ca8bbca12e', 1665450142),
(871, 'd5f819a3310a797abe8171f28ccdc2f7', 1665451156),
(872, '186ebb5cab2843b78eb50b56c4e68831', 1665452122),
(873, '5bfbc9b7e5dbe5d8c52c295eb54c53ca', 1665455173),
(874, 'ca8d09dec5ba1f5dd155845191e642e3', 1665456378),
(875, '72c0935b072273513eb1637960f29542', 1665457624),
(876, 'f4fcd1e4eb8aca0676ddbd05e15fa20a', 1665458903),
(877, '4d3c86f1341006985458cfc077d412f7', 1665460191),
(878, 'a93f39d037c77a1197609a72d709cbcd', 1665463175),
(879, 'd0840849c465e9dd83505b5aa76c16ca', 1665490480),
(880, 'c6bfb91714b759da22a3ed4b098e4256', 1665500522),
(881, '64fe7a65c0d4fac94b798eb62df8a86b', 1665511098),
(882, '861e6d19de10270c064b6bd5103f70f0', 1665512101),
(883, 'baa2720ec68ecaf92187ae125a93aa69', 1665522187),
(884, '4c92fc9d5e5c97a7986924cda1b4ee21', 1665532591),
(885, '906e64ed0330407990ef9b404af937d4', 1665537866),
(886, 'd6898bfc97d4a348af963b729e738602', 1665544078),
(887, 'e5b4a8aa341a3d32a2ddd0abd5a71f21', 1665544593),
(888, '5dba1b8f4c4483ef561ba13755069d74', 1665546094),
(889, '189f7251a9e399556c3310b6cf0af02e', 1665547650),
(890, '577e7002bbaab66262a7f177fb8cf8ff', 1665548175),
(891, '15a8792cef3d4b36bd8395715a7f637d', 1665548689),
(892, 'a1e17f9e1d1af350af124c874b8b905f', 1665549229),
(893, '042666a9eed4eb5e8d13056755504e71', 1665550313),
(894, 'a39f1067720df106c9bd2f3ea34dd2a9', 1665550815),
(895, 'e239ec25b1884722a88bf6ab2100b967', 1665551366),
(896, 'a143297282dd896d4220fc56ce2c3a71', 1665552217),
(897, 'ab50f71c54cc73f44392a23db25ec8de', 1665552676),
(898, 'b531ecf00b1879c90c6db265f2cc2f12', 1665553130),
(899, '7849f7b41d8806428fc1353b3a0c09c3', 1665553615),
(900, '5647dc14ec081d7aef5a9b607e09ef58', 1665554109),
(901, 'f36b5f4680e56a3a30d0ff57b449eb4b', 1665555059),
(902, '7f5e74170f9e53ece1b6a994c6d31d07', 1665556256),
(903, '5294834887f3ac88ddc45d7eb88edc7c', 1665561234),
(904, 'a7d3edb73e1c2706f2232c1546080b69', 1665561452),
(905, 'c721c21f0016d1919a1507e6628f498b', 1665563802),
(906, '1f4a98ca3351ae7db8e607f41c48430b', 1665601571),
(907, '192d34a0be28e656a2f7356972aac34b', 1665603556),
(908, '6179b5fe54446eea23c9f61d7db99078', 1665605689),
(909, '486b46c4d4f3a0daf3629b7ae0735691', 1665607762),
(910, '76bf46cbbe921345568ed7359fe4a103', 1665608862),
(911, 'c28f4ed51e8dca520fb218212ed65706', 1665610031),
(912, '0180b060342ea72ecde32a12eab35125', 1665613143),
(913, '1a1422a320ddf60508b47283244960d8', 1665615670),
(914, '1597c03dd733f2bb9954d305dadd3097', 1665617361),
(915, '8a887425c83e05291f2760afedcb600e', 1665619118),
(916, 'b10b978f6c3cac1580abb8dd6488a655', 1665621010),
(917, '6ba7d959746f17d0d036d0cfe491a9bd', 1665624392),
(918, '423b0c751f8128bc9e8c44905d8494ce', 1665626672),
(919, 'b01cf39b8efd032ff4e1985983b26fd3', 1665635290),
(920, '9450deb8286b0c58a5746dbff4c7118d', 1665675403),
(921, '5f0fb4499ab41409718f29cdaedf5458', 1665676624),
(922, '7de44fca1e1a543765e4712fb87e258a', 1665677056),
(923, '0f9387d7417c4aeb8c305dd813f1b260', 1665679871),
(924, '9f8a7b5801ee3a65fd886c73b581642a', 1665680283),
(925, '76b28321a46ae5ce2e718d43fe8d16ea', 1665680670),
(926, '6eee9f26dace2c978115f457d7ddebea', 1665682370),
(927, 'd6b895390394df3a707e250dd6bfa8cb', 1665683144),
(928, 'a0e59602576d8dcd5474b85e94cf1789', 1665695798),
(929, '4f320eed9bc765e95b18f11143c42ce8', 1665704246),
(930, '4892cf241fae951c4cf3615f005c958d', 1665680968),
(931, '955837413545898122dfb6db6d281594', 1665684715),
(932, '5dbd1a80deba68603e7dc337519e71cf', 1665685880),
(933, '71ceeb9b8eb74760a2f1ef49df188c0a', 1665691171),
(934, '2cc9f2080ed75c7d95bfeae3b10d6fbc', 1665691364),
(935, '6471118b2f01433209cac15f4e1b1891', 1665731579),
(936, '933d1ce6ef0cae2bc7dc248b1e1b912f', 1665734722),
(937, 'a40436c6fd57986882f036e9df57612f', 1665738833),
(938, 'fe582de9ad41fc4c49a67ed90becf929', 1665747073),
(939, '3e1880e046c51c626b27c39952ac86cc', 1665770597),
(940, '4eb2e9f5e5e641b577f26d26fef030ed', 1665819043),
(941, 'daa88a7dfc69c7f28a99fa2e38267fba', 1665822623),
(942, 'd4354a458ec2a1a7cd45de76d2a1ae78', 1665849247),
(943, 'd7d4423ce871a0f4ec7d9faecbb45bfc', 1665907575),
(944, '4df75f10bc7ea9e700fec39f470a1ee7', 1665911843),
(945, '324228a4b60cc5fe327d471b367ec92d', 1665933081),
(946, 'ab2a1c9d786f5b7812efd834dfd129d1', 1665934696),
(947, 'f5aa81602797529b22e22464d423c4b9', 1665938606),
(948, '2a1b658b0acf3f5b2584adbb1cfaa8b3', 1665938735),
(949, '233925a32052ec97a711a9aca33e61d2', 1665940518),
(950, 'c503cd21f59851efcc0388b3081d8a75', 1665946446),
(951, '53c649ec087a2ca84c6c6b9ea6b6dad3', 1666017458),
(952, '068b5c37c167769211831cbee3fcae56', 1666050744),
(953, '63e646fc85089391dedc7b12e8185f33', 1666050779),
(954, '63bcc26cd9b923bc4973eaf92959f6fd', 1666079848),
(955, '066dbdf2090afd43887658026ff8d308', 1666082316),
(956, '33c476812912761b4ec0569a8ffc4a82', 1666083346),
(957, 'b722e9b3148ff8e69b3edce36f9c73fa', 1666083971),
(958, '465633867ad3d91209b9998e70a5db6c', 1666088197),
(959, '8c77b3429513035d68351f5360a0f151', 1666090513),
(960, 'd349041892d21fcb56f611345e65862e', 1666090687),
(961, '09dd97239360e0f1ef9420edf21e1438', 1666093783),
(962, '57ce64bf8bd3d4d9d923eff76ac86dce', 1666095933),
(963, '12368a8224526e37a7305f0906ed7450', 1666098950),
(964, '2489f81d0465e7ed5949e5135aa78f19', 1666110526),
(965, 'da9a3a38e6fbdc008b3df38c86b8e814', 1666140124),
(966, '794e3d781dae3477dd93316c7bdd3800', 1666155308),
(967, '565d84767cbcf417227be1dc2ae59679', 1666160706),
(968, '13f8eecf0d57fcb0d23fbc102c7daebf', 1666164835),
(969, '3706d0ce485cc0388c3ab9323957daee', 1666174544),
(970, '6181d044bca34e4d7b6c640ba811a8a9', 1666175365),
(971, 'f7c50e51036d151fc8a3365fa23cb186', 1666178063),
(972, 'c2f80a2f233c5ce639c890a9dc3f9302', 1666190957),
(973, 'a54be3137a35d92465fa62bfd9970127', 1666193433),
(974, '5da2742be5509117ada3a5a2faa05c84', 1666198971),
(975, 'c4d6e2d531b7f6d82bf0cd9dadc6d82f', 1666256567),
(976, '2b740a19a0fcdc985b58b911f4996500', 1666299104),
(977, 'afa07256688ce74813df4937a72f5237', 1666299516),
(978, '8cdd11a97f9e889991f68ba027dd20ae', 1666311192),
(979, '0e5061b8d6beb433e2d5cd660547fd34', 1666312222),
(980, 'bf65b13783f5b406a1b18222b85c8b29', 1666317840),
(981, 'a633827c4610e13be10571db6983c1d4', 1666320971),
(982, 'daacd32e2bf78507520b669ac77e28a3', 1666326782),
(983, 'c06d6266e763e1b6d6893ae5e6317371', 1666328602),
(984, '9aa1600ae5cef6223c25f669868c2b06', 1666335431),
(985, 'a497306cd2b68bea4515bbbd132304d3', 1666335972),
(986, '9cad7a291bb25b81b8d74fd1efd01e41', 1666337394),
(987, 'b8802a04dd8d99291e58385c0c823613', 1666339019),
(988, '798641c3f19b42d40b922b38ed3e9a6b', 1666373122),
(989, '227ec7f1180a82c84e325a9b34604bc0', 1666378083),
(990, '225488f94db2c88a4016647218f618e2', 1666379679),
(991, '4848150d26c04da6c1c03280a809085d', 1666391641),
(992, 'd41fa2cdb2cbe2f40421d07c23fba2c6', 1666394458),
(993, '48c335f09d2ce2b0f156060ebb607ec8', 1666397709),
(994, 'd49a57293cfd2d16f0d5fc666f95d5ea', 1666404249),
(995, '9f16696ff2d71ce8aa8ddfac509fcf1c', 1666404254),
(996, '22cde73e8146adc09c2f115d7489c2a0', 1666410519),
(997, 'ee2203be0815aedeebb6c6d54836bdd3', 1666416390),
(998, '0481b074de3482eb2a5dec77e8ac5bde', 1666420434),
(999, '79c256f78daad76a703f7525c020d2b7', 1666420463),
(1000, '209b965d5f44d28e7b11aaff81c45c65', 1666421085);
INSERT INTO `total_visitors` (`id`, `session`, `time`) VALUES
(1001, 'cc8d6593eb35b514b1ba3a9510221d5d', 1666422554),
(1002, 'b75a185777dfb65e3dee2ae2d4a2b844', 1666423002),
(1003, 'b100a67b0c68539192c664c37609beb3', 1666424842),
(1004, 'd1607a18176a5da26688729c4b47643b', 1666426929),
(1005, '2870caa6eaba6ef9e353c4d634667bd4', 1666432512),
(1006, '9a770a1048d8120c7e587df6bcb46501', 1666432518),
(1007, '64615608bca97e239dcbb80df7d4eb31', 1666433414),
(1008, '17268390677944557a8622a3b1500e7a', 1666435039),
(1009, '092641cd562f49b40bb058db74be90a7', 1666436015),
(1010, '36e7bacceb7ae6b07cc3ce1d18eb08ef', 1666436620),
(1011, '8cbaad5227abd16194a2635f34e0648b', 1666439874),
(1012, 'e271617d16824fedb986a002de2940dd', 1666442751),
(1013, '078f071def279f9374e84e9cd2ec071c', 1666443325),
(1014, 'b22ccb8c96d422badd89b0271d4f1026', 1666456183),
(1015, '4a26a020378e4c6efd315f2c232f929b', 1666460264),
(1016, '14b9d695a2f7afeb12c93d82e1356e66', 1666462521),
(1017, 'dc9e9c6904101be215ce93e1380d3197', 1666468743),
(1018, '63cb9769b2a87b2748be2e53ead3b581', 1666475199),
(1019, '31f515acad5174efc455a9bf01306d64', 1666476905),
(1020, '9786d22efa8cc6f05fd1a18156ea85b1', 1666481473),
(1021, '1d04f8f918b94eda2d32cdfe5b8e6da6', 1666484664),
(1022, '2a7b126be03a5543b7227f69460f0b45', 1666494690),
(1023, '19589600b176991d33a9a9d486cab639', 1666500371),
(1024, '3e57a5ee9bf186fe413debdfdada7323', 1666512737),
(1025, '88ab46bcbd6ac64d8f7c6aff72a098b0', 1666518581),
(1026, 'dd9ce26c23c878b9aeb937d43d9e2430', 1666518897),
(1027, 'bcdfa39bd643ebe22764c78e22bf5c23', 1666518903),
(1028, 'c3742fa8c81f6f448663524ddb2b87e1', 1666520473),
(1029, '31c892cfefceadda29d2e559b1de790e', 1666524669),
(1030, '8d1602bf750ec8ff109171b746145264', 1666525071),
(1031, 'd35fa33439a4e8b1312f0bf8dfe78ba0', 1666525463),
(1032, '689219967603111d9abf9d3cfbc84cee', 1666529926),
(1033, '3d27ab5f54435168998506b036b11308', 1666531686),
(1034, '00b86a99d8196e3821925017d8cb286e', 1666531766),
(1035, '2532a9fa19448063401e6b0bcd4a361f', 1666540440),
(1036, '373f903365e453cfb06f73e6b08813ad', 1666547906),
(1037, 'a1984ae0bb0e41660dc7f81f85e3b7fe', 1666558745),
(1038, 'b2ea2654d362c0ee07b62cb242a42e22', 1666558750),
(1039, '40db669446b48d23e24ac115d2b17ef8', 1666561782),
(1040, '20f2fb01f548ff5779c729105a14670a', 1666564171),
(1041, '1d85ff7a7274ee63db1021db69302618', 1666564242),
(1042, '324f84e245fe68958edaef34ee1ef901', 1666564488),
(1043, 'd157a730320559f33cf15345586b7c82', 1666564730),
(1044, '2746c8e2754ea61b7f3273f16ebccf77', 1666570979),
(1045, '76679fc190f9b2be2a8d7db4caac89b5', 1666591510),
(1046, '034fb80a092c9ce00f0bc697f1d4b98f', 1666591826),
(1047, 'c7741d4ea52fa6e643c404d42e5a850b', 1666598417),
(1048, 'b73490f7caa30a99be6ab3af0229f7ef', 1666602337),
(1049, '165891b86da4ca4794abe2fcdde1710a', 1666610595),
(1050, '810b2cb0a2d1a13e23cc9e8da2159f43', 1666616874),
(1051, 'a97f294b8179911e91c94bf3310c2500', 1666619929),
(1052, '65ff828694158b0df7fbb1e956ea9cd7', 1666622063),
(1053, '01e706d20527a9d9ddd1deee11c5dc17', 1666622850),
(1054, '03dc51b2db59ce1cca8fc031178cd976', 1666633009),
(1055, '4917ccff646624d6561a11f6c36aeaaf', 1666635798),
(1056, 'bab5dab8a1776b74f6aa320b63369bf8', 1666645428),
(1057, '436cb5ff643abbda843139619375c663', 1666648620),
(1058, 'f7fda70bb24c11a9887cb81d8d776eb3', 1666655081),
(1059, 'f64656c6def8d0607f0c1fdf34bb4111', 1666655087),
(1060, 'c62250e24dfc8195dd1ed6c68c7aa710', 1666660388),
(1061, '4f0de588d28f567908955286f22df0c2', 1666666525),
(1062, '9017bae26961d5d0af32b1c75be9ef58', 1666667741),
(1063, '3d42f781ec58c62f5528439e31f94dbd', 1666674370),
(1064, '6e1c8ecb285ad3316af42e84f966bec0', 1666687370),
(1065, '3d8a8be55b959a8f67cb82281c60e2ba', 1666690528),
(1066, '3ca725a49e26e0b04cac3eaab62a519a', 1666693813),
(1067, '04f10e12edb9cbb78530e1ed5af79808', 1666693831),
(1068, '464de6d0e7da56132225bcb246e4b076', 1666716209),
(1069, 'cb5cb6cca4d296dc8f8c77ae0352084b', 1666722262),
(1070, 'd155f8b280e4a78ec497506a57f95dbc', 1666725773),
(1071, 'c9c4abf585c9bcc053f7d68df27f4ab8', 1666732879),
(1072, '46226b54cba9687adba1237bce4c7e95', 1666736258),
(1073, '82baa8db39a6487daf1873fbb12619eb', 1666737401),
(1074, 'b9a106ce0bc341dfae3a22685a353c4a', 1666738011),
(1075, '458e8c2c514df8ac02de8aea9777867b', 1666738135),
(1076, 'e857421478f2a8ab0686e5f34295df42', 1666738899),
(1077, '3d68f6adfe2cd7dc9ecc7bb20fea80b6', 1666741255),
(1078, 'a6b75f6bfef43102053ed718b7f53bce', 1666741274),
(1079, '61f2853f721ff7feb5e7aec8caf5bbff', 1666747396),
(1080, 'f17a3b8138185477a56b05fc95d8f48a', 1666756886),
(1081, '0629ebe7a0a7dbf94ba07d75ad095718', 1666756951),
(1082, 'd4c157a5038f7e20c4d06e263b4454e7', 1666760090),
(1083, 'ece8ed44136e4a8b41072a5823a4fcf9', 1666766676),
(1084, '73737980796d8148bc6a24f0485ddbac', 1666767250),
(1085, '1e7fa0b0f58f32bf2213a35c24f8199d', 1666767313),
(1086, '005cfa7c412a32ea9c55dd29c80bf89f', 1666767571),
(1087, '0784e402fa31d5f91783131fc742dee3', 1666767846),
(1088, 'f25eb647952ab0cee47cb9e4b5ec3000', 1666768154),
(1089, '02c14ee0f3e96456d4075d4a580b42f1', 1666768452),
(1090, 'c8bd5dfefaee9ab4c7fd9f0f1ee5f11c', 1666768744),
(1091, '82843c41c27e0376dbec44913743b451', 1666769352),
(1092, 'c7a1c6b67304ce17e0c2092b2f93efe5', 1666771605),
(1093, '32ace89b0432bd0ab51f1d19ca0de909', 1666771680),
(1094, 'cf02d2b8e024f8c5621b111a229afac3', 1666771823),
(1095, '48002fd1c5054f75ba003b376d9e8864', 1666772048),
(1096, '079154164ae2fff715557ef381d7b8fe', 1666772264),
(1097, 'ee37ace7d61be647606d14bb881629c1', 1666772398),
(1098, 'eda3671286155f0577d903d668509706', 1666772599),
(1099, 'e746ea1f6ff358fe8b7b285b236a3554', 1666772805),
(1100, 'ae73e933be44992166a029a8db725484', 1666772959),
(1101, 'f67435314e568a4fc1b07da3801ffdc0', 1666773182),
(1102, 'aa65488ede36e1484878c4d32b3d1fea', 1666773408),
(1103, '48feaa3293854c68680ec924e66f2687', 1666773641),
(1104, '1374b9c1ef6211e7b1d802b4e4c451c6', 1666774393),
(1105, '076b3c8e5805403f05198ecf3151d11c', 1666774867),
(1106, '90f240339588d767a4f27c593262e602', 1666775913),
(1107, '6c92efc907965d3baabea7a50ae5b501', 1666777575),
(1108, '39e63ec696367d8e68c6470b781d6aa0', 1666778820),
(1109, '905b2d6be21b40ad271048a3ba7989bd', 1666779001),
(1110, 'a6044c21056b42784680316d9952664a', 1666779034),
(1111, 'fe34d69b03ad37b4f7e3f5c0dad9b766', 1666780105),
(1112, '299f1d064144a8672860acee60b81ef8', 1666781393),
(1113, '38cc16d4772526befdfad59e9a551ef5', 1666782634),
(1114, 'f23623c25b904a7cf7a3e998ccb3b92f', 1666784041),
(1115, '84f94f2890eb043c94067702dd492014', 1666785483),
(1116, '2c4371e224f450fe7cb42e1cd5709b6f', 1666785789),
(1117, 'e465eea9daa2d719fd474fb7b0aa9fc0', 1666786200),
(1118, '4a7a8602c8c13d4531a408626dd698f3', 1666786475),
(1119, '184ed30846f57eef218de9984c8a8c27', 1666786760),
(1120, '0e9928d3d40bed47050216341b492d19', 1666787776),
(1121, '9ea8eb79cf78f36ed139f9015c266a22', 1666788485),
(1122, 'ff937024aa5cd034d03ebc95a701c22f', 1666789192),
(1123, '818164831a2c832a7b3c5fe998aaa079', 1666789193),
(1124, 'ec135c79c1b41ab819d6d5e7a6ee7bfb', 1666789727),
(1125, '98e223c5e19b81736d589f9574b32ce3', 1666790385),
(1126, '9b7dcdce4d6b35bf23893e43ef5909e4', 1666790729),
(1127, '594f8fd6e96c8d1184643dbc191b1bb5', 1666790967),
(1128, '6b0468ae2b3964237c56c185d08e2677', 1666791569),
(1129, '947eae41ad066440949f01c974449be6', 1666791617),
(1130, '8b7c3f1ce62cc7b35fe7c9787a38ba7f', 1666793417),
(1131, '2afc10fccdaf15f0e9995b11fa958d3e', 1666797825),
(1132, 'ff930ab36839077810973b957b30154b', 1666798121),
(1133, '4f83c4fb20ace3d9735b8a4159088532', 1666798696),
(1134, '5ac43e0c1bd4e162b310b909fd626e12', 1666798697),
(1135, 'fe39a6babdb3f5b734bf597e29438a24', 1666800286),
(1136, 'c4f6e1bf7cc13fd4b590704c5c5f2135', 1666801040),
(1137, '15a4675cae9db892280ee6e99a91f8f3', 1666801046),
(1138, 'a0d1160cc2203696ecde96cad22e3089', 1666801103),
(1139, '3c3400900366798ac018e6a86252dc05', 1666806194),
(1140, '60cfb65c04b9a75d3cc478558d1cdd27', 1666806616),
(1141, 'bff1b91fcc3c62ed9d42bf3a27feb385', 1666809413),
(1142, '0935898d1a90c542b17f96cca1d70fff', 1666816563),
(1143, '9af8f612327ed541f40a22af5442f4ab', 1666819657),
(1144, '7e4a4ce1c381ab7b2d0067151eb9b4ef', 1666819660),
(1145, '319a68c7e3ce9a4a395b90b79766415c', 1666819862),
(1146, '13370ab05aa05474733d05b1b79702fe', 1666826014),
(1147, 'e8128ca4adc6885e0c0f3f6790563f9b', 1666828917),
(1148, '4a1ed1262ab5fe3968c5a8bfee442cfe', 1666828947),
(1149, '500f9c9bfd7b506664c56b81419e3c46', 1666828979),
(1150, '99bb525bc976321c6bd20b69f679cf16', 1666829094),
(1151, '5419dc002ac32e32ddeeb274cdf5d46c', 1666831807),
(1152, '531e2d481725632f5d3b4faf9fad63e8', 1666841259),
(1153, '7e619d7d2138b03dc4f438dbb7fab47f', 1666847366),
(1154, 'bcd03b4db5cc786df7cab64dea553c0a', 1666850042),
(1155, 'd4b5fb1d0f9b538574c936152912ba67', 1666850755),
(1156, 'f87199f48735da1f370ef099a3255d57', 1666855725),
(1157, 'c33f86ecaf19f6ec241c0e7c18d85247', 1666856640),
(1158, 'e8d40c14777639bcd0dacebf5076df5a', 1666857794),
(1159, 'ab95bce93d50c51c4b93b6aaf8f110b6', 1666858784),
(1160, '1665f0a373020e7c11240680aa58a687', 1666859415),
(1161, 'fc244a58bd5e0f257d6e433f49e84f64', 1666862815),
(1162, 'bc5c86edf9cdde55c216e3e3541a7e6f', 1666867228),
(1163, '7e9ba8b085f96884f44ef89964824699', 1666868366),
(1164, '003e47a0115f7fd396929956edd2ed25', 1666869565),
(1165, 'fba0a043f5406628b4f908aa3c437e5c', 1666870775),
(1166, 'd1669d47844fb8e3c53407daac9be5cc', 1666872083),
(1167, '7a813f8504f7d58d37c893384f4677d7', 1666872356),
(1168, '6490b7009d2d4ee86f77a59d0c3d6804', 1666875507),
(1169, '107f7e1d4986fcdf37d83cb329dc72a4', 1666885120),
(1170, '96f51904bf56e7cf7491d2f5694b9a3b', 1666885991),
(1171, '4c0481b7cad121af84deacff8ab7a019', 1666888421),
(1172, '1f16e5a4e2ce023a51dc052f054ee4bf', 1666891812),
(1173, 'c5829c75db7aedd97f8dd51158ab81b2', 1666902362),
(1174, '2f2f6335785d094a71c8ec05e2f68ec9', 1666904745),
(1175, 'c7a9bfcd97b4382a4e45ffda95c5021b', 1666907520),
(1176, 'cd6428b926f6e45a8ff4bcdda1cfb8ef', 1666908610),
(1177, 'ed95c3a660b6c98d53d0d92aaf0a63a1', 1666909010),
(1178, '5ec180f814bf8d53127974d0d7b73252', 1666915340),
(1179, 'c47494b3db9d16e822588b048cdaeb25', 1666915362),
(1180, 'f0c05fefa9c40f545e24f85c1c27fc7e', 1666918716),
(1181, '4358761fa3d0f5b6ae26badd46ec5b6b', 1666918733),
(1182, 'd50f9fae28148ebc1b1428cfb7fdaf4b', 1666925277),
(1183, 'da01735b2f862e875b7af72b4e9ee1c0', 1666928619),
(1184, '05dfae34c3f9641e8ef225942c26f775', 1666935143),
(1185, '44604c32a4d6271208cc222adedfc9f9', 1666945166),
(1186, '175c453cbf4f469510b70c0e68fc0586', 1666946823),
(1187, 'e29ea5cf5892cd9984da569b0c6e3337', 1666946887),
(1188, '3eaaf4289950f269b1606ed1e6598178', 1666951734),
(1189, '7d699e69267c99fad294d4994b9fcd0b', 1666961143),
(1190, 'e224ef440237e3ab384519300a3debf2', 1666961143),
(1191, '097fe660450238995f4d7091045fe180', 1666968560),
(1192, '028aec9767420307734bac6858753320', 1666970083),
(1193, '035b1b5c3ed8d78ace6bd49ffe5f72eb', 1666971871),
(1194, '69825d6f264e190d041a2f0184ebca43', 1666972788),
(1195, '041a9879c09f35136fc7d9ab9a686b2f', 1666973729),
(1196, '8a3b0f7a70e02c15db4716ba23740472', 1666975879),
(1197, '75a5c93af0c7f424c8cafb2b73838320', 1666975924),
(1198, '7404a692e90660685d1ca372099543c8', 1666977639),
(1199, '92292d355e10b75857af9042923de4ee', 1666979485),
(1200, '8bbd7afd9f349c6b8a1e690ed394b317', 1666979700),
(1201, 'b9efe0f90ba5f06af8a9fa85d805d426', 1666982028),
(1202, '4d079ec0bff240a42f0b334bd3c05591', 1666986311),
(1203, '26627a321a45b051e4418d9c3ad4d91b', 1667002641),
(1204, '702c379dc66320a3bc896c6776f839c5', 1667004846),
(1205, '0cfa3eeb6f8d69639add93d56b7ef8a9', 1667005992),
(1206, 'bf0122951f668ce567c4a9441c4671c4', 1667007125),
(1207, 'f11ff25227831cbd15e89907deebee55', 1667008022),
(1208, 'bf4f33064150fb60ce078541227cbfd9', 1667008149),
(1209, '188e7f9ebeaab1f6ff0768a58319a9b4', 1667009711),
(1210, '6b85659143ab3f339db9b16d4455eb93', 1667011264),
(1211, '4c01f8dc84445ff9354e8b1b716ea46e', 1667012499),
(1212, '49349591f2ec095afcd1f87061df5323', 1667014061),
(1213, '94d91ebab30cc90771094a8826a86199', 1667015160),
(1214, 'a8226e21c9e62dae24f98f2fe29796e7', 1667016309),
(1215, '6198e383defffdccb68c4350188b3463', 1667017342),
(1216, '917b0ae5bfe08bbccaf9ebb1533a0420', 1667027759),
(1217, '4e570ea44482b93527d733a238fc75ea', 1667039892),
(1218, '0b6551e31c325b0180fd1f742d6ef494', 1667040077),
(1219, '8eccc17654d9ff0aa31ec5a77d3ac355', 1667040413),
(1220, '84bb1a166fb3cbf377963c1ece8770e7', 1667048121),
(1221, '8462210e7329a062b7c66adfc3500944', 1667054370),
(1222, '9287ddcfe5667a7e7655739d9bfa85ec', 1667057439),
(1223, '2ebdea7155f5b8c130986d9b08b5e376', 1667066603),
(1224, '2c5d822fd58a5aa61867a18b1814cdb7', 1667076572),
(1225, '09a02df764f61b0a7387f3705ee84a0a', 1667082361),
(1226, 'd6d3e89f68eea77b00ed1c70f27a708e', 1667082740),
(1227, 'dca7edade106c49e30f4aef9f3c34d25', 1667083648),
(1228, '2d871968d3e666702aa2900fa0bb2728', 1667085324),
(1229, '15ac42d3fff8120d8bc2b3f1441517fe', 1667091575),
(1230, 'c889c87ad6cfaea962dd4158294bf060', 1667117946),
(1231, 'b36d22f44a6b555969a6304e84a8e349', 1667124681),
(1232, '2abb74803b596c90e79e65c310f92087', 1667128850),
(1233, 'e7b1c091be72d88c63b76fecf2814e29', 1667129558),
(1234, 'bd633f2795e379c15aa4f41d2bc68a73', 1667131167),
(1235, '0a5d89c6e38966c8d44e5000e2e32d81', 1667137053),
(1236, 'cd945414f328b23942b3625213afe1f2', 1667143857),
(1237, '53fca9982c8dcbce9a60bfe7f24378e1', 1667146166),
(1238, 'a452280d8a729f7412630b48dff803c8', 1667149706),
(1239, '11b01cbd3e90aaef8704af422913fccf', 1667151263),
(1240, '8661f736bfd126ec946b210e99889559', 1667151591),
(1241, 'd311cbde033d3114c8aa9e468c5473af', 1667153286),
(1242, '09057d874c99a339ec4e8f83d03dcffb', 1667154193),
(1243, 'a835e6fc59d218066a7f8862a63ea988', 1667154225),
(1244, '7c5ff05db285667ed724ee110ccd9cf1', 1667154367),
(1245, '6bb2ced297cb4191446afb000055a185', 1667156166),
(1246, 'e8e2a05100d16e80ae844b12d0261bc3', 1667156345),
(1247, 'd812304fdf99b50bb8acf04d704a5516', 1667159192),
(1248, '89213ea0a26f7a1e181885121055659b', 1667162110),
(1249, 'fc410b7e23c1301b99cb72b0e1dc886d', 1667165925),
(1250, '4308a0e2f053599cf98e203cc5e03bac', 1667167670),
(1251, 'a2937f38f69ae4c70cef897691bd5d46', 1667171298),
(1252, 'd11212fbe720e2438aaf3bda01f0375e', 1667171596),
(1253, '9dbf9cb81987bc6dbb69c35006f7b2de', 1667171694),
(1254, '4b101ddf60f4ebcca16e7908881cc069', 1667180866),
(1255, '53fee80209ba42b74e4cbd12ba4a7b68', 1667182301),
(1256, 'e7b99898512b42591d3538b4d4faf7dd', 1667182459),
(1257, '156c964215a6847e991f8d110eb593c6', 1667187909),
(1258, 'b4d4b25d0d184c6cf81b509f4fa3fac7', 1667197768),
(1259, 'a9a208504f3e3b49e23091023b6f7db0', 1667209193),
(1260, 'afb453cf22bf6ec47da8cedf5a2e8043', 1667211110),
(1261, 'da8e220dcaf21b59921681d9f2d89d87', 1667212509),
(1262, '16a26cc6b6bc5164a92ac51b0c16a4ab', 1667217014),
(1263, 'f0930eef7ae1229c5ffe16d67d7f20f6', 1667217449),
(1264, 'e46ba36a2b4e1dca5fc95e875bc67715', 1667218604),
(1265, '8040d666e480ea2bf8579507d4fadb2b', 1667223131),
(1266, 'd25632deefdccab726b77e0081d9863c', 1667223221),
(1267, '7c4c25115f91fd595f5bd2dbb511b8c8', 1667226000),
(1268, 'f0c0558f68ae02856251540e9af4a231', 1667227701),
(1269, '13977190e6f2949542f0bb5d0c7f9450', 1667229431),
(1270, '2c0798a39c78c6d57442f5ea792fa85d', 1667230186),
(1271, 'e379847ee8f2c79d4493ca4a085f1e03', 1667241449),
(1272, 'd7455006d30c28fb7907300d3190c456', 1667252773),
(1273, '28a632a10cf0cfc2eaf85f4ea95048ac', 1667257941),
(1274, 'ea21328ea911cf77a019082b0ca95d20', 1667261166),
(1275, '8322a37ca0fa4bc49106ca0f90d1b96e', 1667261346),
(1276, '92a75ba7202d5a8f906cb2635066350b', 1667261347),
(1277, '440840e0f3203a60a0b575a88174d099', 1667263641),
(1278, 'e7cc5cbbda85fefd1162096b162b3d57', 1667264359),
(1279, 'f3687d37db9872c83e7c04a0b7e516c9', 1667264363),
(1280, '5fc17de6b452a55ad83bfed476961594', 1667268193),
(1281, 'c56c022bbcc629771ae6d8bbee543540', 1667286746),
(1282, '0019dfef812d751172ce00ece62e06fc', 1667292336),
(1283, 'fa9faa1598fb6b33416496dca7c69a25', 1667298336),
(1284, 'b4e988ad5c189a17fa764130cf217951', 1667299849),
(1285, '52516cec384e92e9444b00f354065479', 1667306981),
(1286, '3e3a99ad54d61115fdebd11ae4dd3d28', 1667308769),
(1287, '5ff1d800d78e24ad47abb620e59901bd', 1667309449),
(1288, '86afc2a85483d8c0f62df1b1d655d7bc', 1667322501),
(1289, '810db2831acedcff426b1c646c728677', 1667323647),
(1290, 'b09dc89a626d3ce2c3eb28bedae04e03', 1667324869),
(1291, 'c9720dcee348db5b3cc745fa1562b86a', 1667325048),
(1292, 'aabee763e366d4a3ccfec8324bd3f204', 1667325770),
(1293, '8ea3e1036b9007eeb4ddc9b55b006505', 1667338395),
(1294, '67cb6aeee66f43ca018fb14cfddfc9c3', 1667344082),
(1295, 'b3f92c254a5d6797ed3cb5ab4ce3ae1b', 1667346783),
(1296, 'eff00662dfbc3fa4bf351ae0dffdbe45', 1667372471),
(1297, '0bcd60407b2b76266b7c518cd78f3bf8', 1667372479),
(1298, 'd0e8c8056807eb1f106c869d8aaf1596', 1667376921),
(1299, '114cd89f9885c6f704ecbef41c491f3d', 1667377044),
(1300, 'db3347c924a69b6635fbdeb663aa69cd', 1667377089),
(1301, '4289e7f7242e4a54119ebeedcc7450cf', 1667377188),
(1302, '861b5160fb04cd27a348ed32a95479bb', 1667377191),
(1303, '8d2f617a4c6174571cd76ee29e4b08a9', 1667377203),
(1304, '4af81ce4b445659a45056b62c44aa293', 1667377833),
(1305, 'fe413d0f5b7ffa563000d19fe4ebaf54', 1667378365),
(1306, 'e6b28336bc0e1e5e5a52107b0e989baa', 1667378920),
(1307, '5db49b9936dca793e14061f8ea13d967', 1667379560),
(1308, 'df4009d3338552d136a99aa69e2847e2', 1667381289),
(1309, '174cbbba98aeefde7d52cd74c60a2b57', 1667381842),
(1310, '2aaf87b1ce599c6ccbe8568fc31f9b6a', 1667382973),
(1311, '9dddd0aff582ef8c37cc7e64018d4c16', 1667384161),
(1312, 'f2c4ba551684f9cfd1e0b5c5d0151f38', 1667385988),
(1313, '597dd8f1bf1e87a719aef1448971d3d9', 1667386894),
(1314, 'b472f3c27de5639cfc1447eed05207fd', 1667387306),
(1315, '402732c4ca0db68a8e3223f29ea66673', 1667387618),
(1316, 'bec6f9e60e2e65221ead5b4c68c56351', 1667387934),
(1317, 'bd6adfd347d51104cae9284cdac41f44', 1667391414),
(1318, 'fc5a93b8b0370764ec821e8d91d3a6e8', 1667391561),
(1319, '2cdc2bb90bc185addc5cce51695ac55e', 1667392818),
(1320, 'bf1fcbcbeb8d68ca961fe3942b7b2676', 1667392819),
(1321, 'cf02ef2f41b5ed6b24d492eaa4051866', 1667402085),
(1322, '230a48b82aaa6e8252789f09c23ce85c', 1667406576),
(1323, '94478f955319790a3b57172e5f01fec8', 1667411257),
(1324, '4b09c8173ff8931288151de00bf4f4d6', 1667419027),
(1325, '0d654732336bc10c83137266f386531b', 1667421074),
(1326, '258747d71ab2080ee33042402ffaec7c', 1667423880),
(1327, '4433995ae4f903f741955399e99a345d', 1667444522),
(1328, '1beb57c9b46e31491a8548f1583e20ec', 1667450933),
(1329, 'cbf4a8895699a3b1b6f6b5cde999b84d', 1667453429),
(1330, 'f2126fd272066ee2427c8817399567a6', 1667456379),
(1331, 'a1900fcb511b606d69319ac387ed6929', 1667495156),
(1332, 'f3883bf27c88cb4ebd7ef5c4f25a7b41', 1667495929),
(1333, 'e3842f06a13d7126761d8a1399eddd11', 1667496614),
(1334, 'cc819a97f9f055a7ba481aa80e1a4fe3', 1667499622),
(1335, 'ecbd8f337db976787b42050e714e512f', 1667500341),
(1336, '6aa11a05361694cebddae448ebd793b0', 1667502703),
(1337, '3fcec53d519e99c236d1ab5d99c0dae2', 1667506916),
(1338, '725b5348e593de6c9ec2669d7f555c2d', 1667508005),
(1339, 'd285da3ad26cc3796cf5b9002d392ed5', 1667532935),
(1340, '2420ba5dc8fd6fa2f0d0437e72907bd7', 1667560812),
(1341, '975e3b7c33621d507446030e247ed95d', 1667564845),
(1342, '681752ca18cfc8d2b0d48dc65fc061b2', 1667569122),
(1343, '5a07a384c43eaec677c5f1b9b0940f8a', 1667592233),
(1344, '4e556b8ad49a2288d8779a4844b05c25', 1667596149),
(1345, '40e8739e8009e00e9143dd1bd752ceb0', 1667626698),
(1346, '16c38a47d2c88566edc29d3e0763757e', 1667646010),
(1347, '9b3446c35041e47be9d63814ef921259', 1667657479),
(1348, '7445e61e5c13383067b28cc404208e20', 1667667821),
(1349, '8053e7709af4578375f2305265380cf0', 1667676613),
(1350, '2898e7f0e29a3b9f1e644e8b78acff5d', 1667676745),
(1351, '2c4adc805e5793cc31d2f16f8512e356', 1667687780),
(1352, '9878d399ea646bcb434cef30250bfbdc', 1667687809),
(1353, '8e74459dcc6ca6f249a0bc38708e48d3', 1667693803),
(1354, '51a8f2245688a86338f4b33cf78bee9b', 1667712439),
(1355, '0192e6829a239bce359d9a93fc2d2978', 1667712464),
(1356, 'b6e3be2712bacfc6d6868f30194bb4df', 1667718429),
(1357, '3f29df40d9c91115605fa3f0cdc2219f', 1667742202),
(1358, '4c8cdd95d5eb3de3834800f4ce07c0ec', 1667750363),
(1359, '8057422250e89fa2b2425dcfa54d2fb9', 1667758688),
(1360, 'e77a7bf368f793b2f520ca33f391f91f', 1667762854),
(1361, 'aed091bb581b116b134cf5eb4cc4d7c8', 1667769633),
(1362, '0a925d96a629fd65a92cae71acf9bd58', 1667793800),
(1363, 'f9880ef065cd18fb00b11993107873f6', 1667818071),
(1364, 'd1c6a57899a2d097305f860cf32b8428', 1667825464),
(1365, 'ecf470de5e005da33ed708f8375d3dda', 1667825466),
(1366, 'b82deaccc0280a1380f49d17145eb704', 1667827070),
(1367, '0c7222cb3ad3337fde6292cec2a7a4da', 1667842792),
(1368, '0414f9d0404b0eeaf3bba0703fa3db28', 1667858231),
(1369, '8b19cb11be1aa6edf2343cdc8288d27f', 1667860012),
(1370, 'f4bfcb1a9b7676c9853b09c37d3cfa94', 1667980004),
(1371, 'dfcd728d00a5192fb3868293c228a12c', 1667986605),
(1372, '448806e620cd5ddd99baaef7c4e64051', 1667990480),
(1373, '35839424f32c37b9ca2c9d4e8128ad8e', 1667990975),
(1374, '3c5327f5465ac3cbb3a88bc62e94133f', 1667991423),
(1375, '16d85752b443c1ec7a8693dc220420ba', 1667991646),
(1376, '52be8baa289e32fc4c7708f87b5f9156', 1667991854),
(1377, '3ca0446d53e7224be3844b8bee53e173', 1667992647),
(1378, '4ecd6be37eec967f4e6a45c9d31f619a', 1667995415),
(1379, '43ec5cff6924b2205cd993e7735d0d61', 1667995693),
(1380, '586e4f66f4a3a2377ce1277d65ee445a', 1667995895),
(1381, '08f8ddeaa12a70be89f5c96490d9f665', 1667996269),
(1382, 'cccdea9e394103d62d496e965253e178', 1667996455),
(1383, 'deb2671f4049eea03bda159e4c2ab46f', 1667996635),
(1384, 'bfd8d9bfa07ddd4a7385503d6720f270', 1667996870),
(1385, 'e7ec33658d2c3718ad5d73aa71bcfa30', 1667997088),
(1386, '771e25eb745c31bd24367d084597dba5', 1667997259),
(1387, '117a626a6e5cf0ff682449508a862fca', 1667997439),
(1388, '834c6e2aa0e04f7f86887ec37876cf4c', 1667997648),
(1389, '0a397d444391551bcec06234ae404676', 1667997894),
(1390, '00ff470f8e92347670cbfd0279215aa1', 1667998112),
(1391, 'eff30566d3f4a2923fdf6a9335f2db53', 1667998354),
(1392, 'd91fbf377fc9466b88880495db2c347e', 1667999930),
(1393, 'fdc643716db8a3234649f9f096fd2bcf', 1668000433),
(1394, '65938b53ac02b2efe42bbba53a2fc2bb', 1668000842),
(1395, 'c62a16be348070690d4d3a3d6b1b20ae', 1668001300),
(1396, '7566d359ba749231e2823458f418e12b', 1668001719),
(1397, 'aedc6f2cad23e45e1a7873bb197d5dcd', 1668002270),
(1398, 'a7cf81b373239a5a2c2d96609933f38f', 1668002879),
(1399, '882b193d445d716b0c93aafe2db3e1cc', 1668003246),
(1400, '57323a0f23c93f0521c63e8b35ca0cd6', 1668003591),
(1401, '531df11181d8414559cca2dcdb5f3806', 1668003914),
(1402, 'ab6d74931b81fa07dc2368ede9291844', 1668004224),
(1403, 'b31f8bc8a2fadc2612962d04e7ad3709', 1668004511),
(1404, '7c8e6df2b5ae6c1d7819d3204f5c7051', 1668004807),
(1405, '3eb0eacf89c6c7dd93fc4227962a3362', 1668005085),
(1406, 'e951d0ef355800f9de1c3d5e3e916e32', 1668092768),
(1407, '600986a3604a3ebe2d093a32fadacf65', 1668146393),
(1408, '68f498f3b7757efe7bc161c1ab842c21', 1668209065),
(1409, '41c305b39a79d4a4b1510967e81d4e6b', 1668209067),
(1410, '55e5fcd95133fccbdeb8c42bb7b45446', 1668216074),
(1411, '93115575705825c9a41c3c7d09e813ad', 1668216694),
(1412, 'e2cf060d8f0edd38a447515b0d98630e', 1668220404),
(1413, '4077496433758d81b1e6e7dd209b9ee7', 1668223234),
(1414, 'd0db3ec443029af47e07a76eb4fc5c07', 1668276464),
(1415, '533e846b1af260a33beed75c8041b7ad', 1668283463),
(1416, 'f3118a9239d736b823c379bb838b3580', 1668283465),
(1417, '1dff5a2b3f4e52f3f48599700e074ac1', 1668283638),
(1418, 'e90089a0710403d8033d9153f8553b5f', 1668283659),
(1419, '9e65e46403d95377b8b0984b8321b5d3', 1668284178),
(1420, '6f66df241c2cab352e31463984655e22', 1668311203),
(1421, 'pirri30o29kvsve9dov8ece7n2', 1668324611),
(1422, '0q0mk6i739k3nvfhitkrval274', 1668336162),
(1423, 'jsf9hvvhbnbj476aiuhjde9kd6', 1668489564),
(1424, 'jlfrv43vkbgmibvh9orado3jp0', 1668506074),
(1425, '9hftp7g3aaafrqrf4ciirv6484', 1668506074),
(1426, '77528t5d3pu5au0o6t92gn72d0', 1668506148),
(1427, 'brsiqfl8ekl3m8dri61hvmuph4', 1668506148),
(1428, 'mct835nlpbpgkm5i17kqp6f1b5', 1668506148),
(1429, 'qu7lspupn7uktjop58jhvqf2f1', 1668506148),
(1430, 'b2ftc9s7vva0sehfca1c4jkkh3', 1668506149),
(1431, '5lbbqrmqqh5g3vj3bk13lgvl83', 1668506149),
(1432, '89io64hfstvseu6n3pe5c4nlj7', 1668506149),
(1433, 'fab1pqi946fl88rg0131g8rda3', 1668506150),
(1434, '736nq4b5vl24evu6trb3paoak2', 1668506150),
(1435, '3kvuhgp73jf22aivnf7rnmt437', 1668506150),
(1436, 'khrdkd7hlrtdgkr8uhno683ph7', 1668506154),
(1437, '9qsm40ls67eufskld4vofb7fs7', 1668506154),
(1438, '9tnobbejjvmbr8v5t7cdo8poj7', 1668506162),
(1439, 'm1a2lb49am60sgnlgtdmlknlf5', 1668506172),
(1440, 'oaof6kbo71bvmcqd33iq37f5l6', 1668506189),
(1441, 's2lqesr7lk2ib4v9sp71a9q0p3', 1668506276),
(1442, 'b1p1i0tp4vlkr0vlpncdgfotj3', 1668508294),
(1443, 'p6jba3uhs1r11jieite4uakfv1', 1668508294),
(1444, '5aq7kq6dusj8lfa3e0549dap31', 1668508294),
(1445, 'pi1423ej54obdu1ur3ih0cd8h6', 1668508294),
(1446, 'vn6f1qlbq55bnab3n6uteud562', 1668508294),
(1447, 'vrmppnf32mnbbg7ibsrgo678t5', 1668508294),
(1448, 'fhu60nk3bk7807f1smntkgrgp1', 1668508294),
(1449, 'o36dj48p0jk01kjiqo8qf8ihb4', 1668508294),
(1450, 'ik1l5p1u7267cl3qbcc1ic36l1', 1668508294),
(1451, 'lt9ovdvu4go1fdi7sra54nfeg4', 1668508294),
(1452, 'rr9varr6j86mvu7311u29m6gt5', 1668508294),
(1453, 'rdo72ogdknf72h2upbb5j6g6t0', 1668508294),
(1454, '35aebuq43trfj5kc6mrkj62v65', 1668508294),
(1455, '33mqi5lm731vr0pjicfetojlp4', 1668508294),
(1456, 'gllpdogrmim048csoe64jvura4', 1668508295),
(1457, 'kujrll13sb02gnojnf5upceu32', 1668508295),
(1458, 'b7hfoc9g99hn8hqpl2tp3781b1', 1668508295),
(1459, '8jp6e9lsq1p956simd61qiefg2', 1668508295),
(1460, '01eaq26f11kvgo7d76ld4ccvm7', 1668508296),
(1461, 'n99nol47ak2i6vl02fonjkfn64', 1668508296),
(1462, 'sgj9iit6la5aoug27tpb463l65', 1668508650),
(1463, '08agj2tq5jkea5fe28f8tc1fd6', 1668508660),
(1464, 'amq9beiid3numpuee5n9heunl3', 1668508843),
(1465, 'cr31uhldesks801hfh54hifqj3', 1668508843),
(1466, '05bdqd8msh25b08rfa4a3tluj6', 1668513319),
(1467, 'ph4tqc6ipigtp2t8a7at7ig4e5', 1668513325),
(1468, 'jd5ekps8tknjd4an563qo77e32', 1668519787),
(1469, '21q427l9hbc5246n3ngolnl3t4', 1668525589),
(1470, 'stoqrhcj39ps8encqih72h9p71', 1668529252),
(1471, 'm4tigsvht5i0a41qdontmm4vb7', 1668532504),
(1472, '0s4tg45lps3ofpvujgn9rp7kf1', 1668540817),
(1473, 'vipmq8c09ss6jo4kq6f3mfdu24', 1668542721),
(1474, '6tc5k1n1g8cp8q5u1sagqf0bl6', 1668623085),
(1475, '2vuciq2eh5k1hbk781n7v85v93', 1668623085),
(1476, '8qil4bd3dd6a6qkdqo8ksd9hd5', 1668623086),
(1477, '3ubr2bjhtrbjbuv17e7h74u2e2', 1668623087),
(1478, 'j3848c6jve1q5rkj6d4idield5', 1668631158),
(1479, 'q3056mfqa3lnlhjekk1k7fbfs1', 1668631178),
(1480, '108b8cbb91ee9b2e17e1b911b8560faa', 1668794969),
(1481, 'd03c0d1399369d255dcf5907cf7c1bde', 1668810366),
(1482, '0df426645ee3efdaf330c50d758d4071', 1668815805),
(1483, '5c14698c7314aa1ea33bb41d61602b9e', 1668835044),
(1484, '04ddf52b9c92b3144431acd56d319864', 1668838730),
(1485, 'e3112f8503f5949f0072e5ad3ee5e64d', 1668855946),
(1486, '378d704ab7db3e979ef6d395df7c4e8d', 1668856822),
(1487, '25be6009d25736eedd9050e2ebf11db9', 1668856822),
(1488, '8f7e628d6a512ebe857897b0fa4bee31', 1668851429),
(1489, '6f21be4e91a57f3c068400cc589451ae', 1668851429),
(1490, '97288d94bc6cf6a7ca9031632a891972', 1668936727),
(1491, '804d0061bef484701c21a38a95211aa4', 1669113061),
(1492, 'dbbfc8d3e93d281dae281bce43839a06', 1669113065),
(1493, 'dcefd1775f945bfac3b639bd890e3fbd', 1669113077),
(1494, 'cde5b16e0f887a7806f0e1038b07a0a9', 1669121306),
(1495, '2ed329e894972b131c8e9b4f3aa8fb10', 1669121308),
(1496, 'a85544fe28ac0a614d578d985aa85fbf', 1669158753),
(1497, '68625c449d90ecf05ee3fab7062a4e87', 1669163105),
(1498, '00658e040bfdc75fd3cb215aeaae89de', 1669174071),
(1499, '78e9f762c4a73c78acad77f4b79d8231', 1669274001),
(1500, 'd0a7614004c2575772c26260d643eeac', 1669308866),
(1501, 'b5320f24ba12d8873387c754ae7f0050', 1669310271),
(1502, 'ee8ddf31f18243351ad9998fcd9df519', 1669310271),
(1503, '4992c16211df99fc4d4df1937a9e68ae', 1669310272),
(1504, 'bd58a583bbef77af1fc915b0c2cb805c', 1669311419),
(1505, '811ffd2601ee4fe00a60504509dfba1b', 1669311684),
(1506, '791cd115ec36ab898b288481c76c8b8c', 1669311812),
(1507, '4d31a1e20c66f2d1e4709cfe5896f33c', 1669311936),
(1508, '66ffa0fb7cb59699c1bd9b9223db8870', 1669312459),
(1509, 'a56b3e6a96c91681b89fda33dfc1b2cc', 1669312720),
(1510, '6599e1a1ad7f63f4fcf9d1ecf0b7f2fb', 1669312980),
(1511, 'baa4c60f79d6a7fea56c45e347cab8d2', 1669313115),
(1512, '0dae8e310a687ca705590e0a0fc1a028', 1669313282),
(1513, '4a066afb5f9dbd5ee81d600549959720', 1669313425),
(1514, '6d5123906138394b9825d835091ca827', 1669313567),
(1515, '3b345ec68f8b9bfa53a56b2c550db290', 1669313703),
(1516, '82e1ba0d0c16657baa7817ad48796c3e', 1669313812),
(1517, '61cfa8f0c90b7d265eb363f0a5e5e66a', 1669313902),
(1518, 'fc467da5b2b10feb38a89dac4a50a935', 1669314004),
(1519, '163f6d042ccb27f5578c36ba8c2ade46', 1669314173),
(1520, '619d0536eaa6265472b5dfb14849bf49', 1669314500),
(1521, 'abd6947daeed279846abc6567ec4514e', 1669316212),
(1522, '6c9e1d73a190e97a330e9b4f38e6502b', 1669316462),
(1523, 'e4c4b5e15b9a3ffb3014a156bb81dc94', 1669316723),
(1524, '8cc737b86c25bc49c81985424cee15ce', 1669317841),
(1525, 'c3ac7cbafeddd19a4068be138933a2a9', 1669318321),
(1526, '55503962c6c8b96767a13707d3aab08f', 1669318820),
(1527, '317271be512330be83114e7255567d1e', 1669322570),
(1528, '6c64d9ad81afbc5a20e5657613433f3d', 1669324044),
(1529, '2dd6bf66f2fb749602f192950628cbab', 1669326881),
(1530, '9bf36164ff7adb4c1011bcc84928f53c', 1669350116),
(1531, '43155ad6959ca561bc4ef9fbb4e51b4a', 1669350794),
(1532, '627e074298cf48992f6f0a7e4c7dbf88', 1669351135),
(1533, 'b562cc1d34b49cea35eb69469696249b', 1669351695),
(1534, '2e3b67d73ff22f2c87e061d34c0286ab', 1669351957),
(1535, 'cb94c389328ea3861cb97b8d19d14f0e', 1669352247),
(1536, 'f80a686f5b33c95b972cc24342a0571c', 1669352536),
(1537, '045c21d3864d7c08c2ec1565d7bfcc91', 1669353439),
(1538, 'f8f7bf4ac57e7d729db4336fbaddb16a', 1669353737),
(1539, 'a998a4879628682ebf778344a89aacb0', 1669354308),
(1540, '8c359652544e7b16d28af50adb16bc31', 1669354898),
(1541, 'da405f46b063c633185dc39d8097e196', 1669355195),
(1542, 'b7c7535e8752af50e0b70c74ce44c8c7', 1669355798),
(1543, 'aa080ae179a8193bc7fe755a0c182766', 1669357058),
(1544, '86de15545dc52eddea52bfd14333bcf9', 1669357299),
(1545, '433a5bc2859dd82a353545cbe89dc4a3', 1669357575),
(1546, 'b8d712903604cba75b2e9e3f75b90297', 1669357827),
(1547, '92dd451d93b45ced2c42836917d015fe', 1669358439),
(1548, 'f02496970f21a9875c1148432bce3c16', 1669358987),
(1549, 'bf65eaebc0a63781c51b476c5cd39d26', 1669359514),
(1550, 'c786c9d71b091e877c0eb51b9b1e5bbc', 1669360681),
(1551, '98cc43c4f9a84b361781ed7748c6686b', 1669361150),
(1552, '313e55a8d891c3b742930b314f3423d9', 1669361654),
(1553, '818517a9abf8fee5b533b497e9d0baf4', 1669378952),
(1554, '68b7e0ef819eb06bf8540aab699a8fbb', 1669378962),
(1555, 'a8f755d5444c80f71ab1653f3633b978', 1669381826),
(1556, '97c442280d16a714a5e2064e951878f6', 1669387097),
(1557, '15b4cf95892496853b8ee265fa7c5d6f', 1669387698),
(1558, 'ce7dbfe1ef969df8d35ac660d5d9f8b5', 1669388514),
(1559, '14a787e3d672cbf98180d14c696ecebb', 1669389867),
(1560, '0435ecada91b12a26fbc93b14661e19e', 1669390019),
(1561, 'd4014e61d7a9d20b09aab9f040e92e46', 1669390193),
(1562, '7334abbf1e5f4e8a36cbcff5a2b2346d', 1669390386),
(1563, '19c1da86ddf88f0c26c450dce97703f7', 1669390991),
(1564, '90ae0f56153e8c48d0a918c8ef07cebe', 1669391151),
(1565, 'fa6e6331dfc97b1027f43e1869eddf14', 1669391819),
(1566, '707be6c03daa0d5889e903dd557e8294', 1669391999),
(1567, '0f8eb279e8e55751b459827a6602a7c8', 1669392273),
(1568, '92866fb2ede2dedea12184f35782ab70', 1669392863),
(1569, '1cc8d2060e20babe260c6b2e88965db8', 1669393031),
(1570, 'a5972383058d3badd014f2d9ec2e7e26', 1669393180),
(1571, 'f424a3e6a030b9f4a2d80707fb13d71a', 1669393325),
(1572, '5b900fe25cb23ebbf468e0709ffdc4df', 1669393454),
(1573, 'd80b3611d28ba1a1b518fd42472cd4e2', 1669393585),
(1574, '3f0031fc801496c07bee388205ae3c23', 1669393718),
(1575, 'ed28906b7b420510eba598e9d2f40092', 1669393853),
(1576, '6508123f3ab4a4d8bef232fbeac4839f', 1669393990),
(1577, '863b42f44e594356a4dfb7d0c84efde7', 1669394137),
(1578, 'a0a25055a7294ed6831b867913a5dc4c', 1669394266),
(1579, '1cea9ce53e385f96ff2c987667fb2cd3', 1669394386),
(1580, '7c09a524dd2ed88f836f312d5aa0dfc2', 1669394549),
(1581, 'fd1b32ac0362c75a5b76165da72d6b45', 1669394676),
(1582, '22167673e3277c95e416073cfcf837a4', 1669395232),
(1583, 'cfb08f6dfc333b09e6bf1abc829f2a70', 1669395376),
(1584, 'c421a486dad913c2b9085102732fbba6', 1669395503),
(1585, 'f2a0f699b4330c4b7d4547dabae959c2', 1669395648),
(1586, '2b090adf8402d666989d38f8d21b2dbf', 1669395794),
(1587, '904f6e813c920d313b39598b6a27a964', 1669396406),
(1588, 'cfeaae057c41b1f562af386d928b5dde', 1669398648),
(1589, '57cef534fa50be132aa6eee7993d6758', 1669400304),
(1590, '8e9e49f5ecd9848fa57e16c65b35d4cb', 1669400724),
(1591, '6214d304ddc791280267c770d43c21e3', 1669400911),
(1592, '22aced4e0f0424d0e7e9b5a409691c9f', 1669401098),
(1593, '5b74dce566e8ef7dd755928938e6b97a', 1669402165),
(1594, '0fd63f962d3a52442f5ab93538704dd0', 1669404824),
(1595, '24c79103cc92455eb40429cd75442db7', 1669406333),
(1596, 'fbd9ef890fd75a1ba0f1e4befa1a64e4', 1669407105),
(1597, 'b98f4b3422f57c2dddf6063bb2a81480', 1669464251),
(1598, '076945b19261d742c3554add5aaad3f9', 1669468105),
(1599, '746656af9b0332cf9efbeca55f6e6f56', 1669469053),
(1600, 'f04e17851814d359211e3cfe85ed1d48', 1669469323),
(1601, '90f4bc531b97d466f6a4cad0c7ab8846', 1669543581),
(1602, '8818d359aed56030bdbfb2899f3066dd', 1669543647),
(1603, '59df8ffd520ecf1bb13997de9042acbe', 1669543651),
(1604, '4c8d503ee5f4fab737f3a6048083f5a3', 1669543655),
(1605, 'd57c8240da31a1e407dd48806dc1a322', 1669543668),
(1606, '0d8aedc462822a6992daeae7174c9ac5', 1669543671),
(1607, '65d36e7e4c2ab5f7213fe17671d34324', 1669543673),
(1608, 'c936a4d22012dd07326d9c97a57cf319', 1669543675),
(1609, 'd886131cdbc24457cdfc7b7f015c9348', 1669543677),
(1610, '42681fb1f6b26102413a829ff09dff84', 1669543690),
(1611, '082096309bc3a035ee156f82ef76be20', 1669543696),
(1612, '7189fc0efe246821a793babe5a1c99e2', 1669543711),
(1613, '5413a081dd241da2ac7e33d90eb5fa64', 1669543713),
(1614, '1847852f96cabc48244beeec712aacf0', 1669543729),
(1615, '20d47576a36157d4673d509134e526d4', 1669543738),
(1616, '1530f337e1503ac2bbcb5a8f4f035c22', 1669543748),
(1617, 'ecfae1c18fa2900031a2e56c474a5369', 1669543749),
(1618, '5aa4aee9878259fdb3148b4bc71ead52', 1669543752),
(1619, '6db590ec75d9520eb1bc67d7dbb12a80', 1669543756),
(1620, '56a151f10cdb02d1ee4476564460ffbb', 1669543759),
(1621, '03ae2b4b92d0c50722022b797bc62c57', 1669543768),
(1622, 'eb3a205989482bd95cf839343daddc50', 1669543780),
(1623, '00d9fbe4606571555c5aa0aa2524fb07', 1669543796),
(1624, 'c738f36d23d6ab08d43d79ab7439d71b', 1669543818),
(1625, 'b6a63e10aa3f8580af09c4901c3e16a3', 1669543841),
(1626, '43ef2c86fd0987ef62099e20a77f5c20', 1669543843),
(1627, '4cbf56e58b77efb67362bfe828f73f7d', 1669543862),
(1628, '187418fc1d2eec3b626ef598c5b6c2ea', 1669543870),
(1629, '60af3aaf77e74f91748285189aa380bc', 1669543875),
(1630, 'ddbfa6b89e758572a6ac87cca1e575a0', 1669543884),
(1631, '9b0828877ea57f2fc227628b5597d2aa', 1669543899),
(1632, '9ad1eebc3c9ccbffea8aa0c9b53557ca', 1669543901),
(1633, '301723f82e570db9a7915b3125982e44', 1669543905),
(1634, '08b20d31424334fb221a40350146f7ee', 1669543917),
(1635, '8e1b34a43a6ee99fde8d9f36f99f6a6b', 1669543927),
(1636, '5c3edb00de55e970edf7ebf4f3508152', 1669543929),
(1637, '545eb1c571a4cfbf47e00a60077c4668', 1669543932),
(1638, '7d70e2cf17eecebcc4afdfad39147a09', 1669543933),
(1639, '749f668827f3f426ccc03b60b89ec3db', 1669543944),
(1640, '2dabc664d4f80c0b8f6e8992232956f9', 1669543956),
(1641, 'f99008c1503cf8193d509c449a6b0bd2', 1669543958),
(1642, 'f97963bf634bfc8201d8f38d385bd7ac', 1669543962),
(1643, 'df8b2eb973df4a37a32291e39daad579', 1669543970),
(1644, '364465555d45428f5a045e24115bd713', 1669543971),
(1645, 'c5af14c636890893f1f6541700adc2d7', 1669543981),
(1646, '5383944364e7b3e685949c493d66767d', 1669543998),
(1647, 'fe15f35032cb7bb814fc63e158587ec7', 1669544000),
(1648, '5f9a7d9b562b773bd8e164a720543627', 1669544009),
(1649, '12d2eca024a58ddac028d648d9022d1d', 1669544011),
(1650, '07b87e72cc4065df10044339a4243380', 1669544012),
(1651, '77280517c676e3557435be9b4a8d52e4', 1669544018),
(1652, 'e940812d323da2fcf291e4365bd1ab48', 1669544027),
(1653, '6228c12895c07ee9c5a11e90b73c2897', 1669544029),
(1654, '026c2f6569875dbe3eb397eaecebf639', 1669544039),
(1655, '534a6c8c8ffa2858c9fbdfdebfe2f157', 1669547349),
(1656, '1f3dbed6ab20016543c84cda120d8dc6', 1669637670),
(1657, '6d5422832d140d6abd6dcdc8dd918995', 1669757279),
(1658, 'f7e6c8acfc1e72c27e4aec534d925025', 1669772074),
(1659, 'e29f03299d65844453e842fad1b76e56', 1669777545),
(1660, '53b4f46505ab35605cc7a708c9e56579', 1669812448),
(1661, '303d0ece427f6a5e26d03cbe0a3dd1bb', 1669812449),
(1662, '49cae0f41add8a37e1ade48c6bd53f13', 1669980690),
(1663, '577c48a3bd0fd3128bd7f3ff8c360574', 1670043156),
(1664, 'b1d55af5dce179ef16d35f13f3933297', 1670045953),
(1665, 'dfd61b162fc748d2b9046d7ca9e4f9d0', 1670062997),
(1666, 'bc5a7c8059e7da7153c04579515aaf19', 1670066258),
(1667, '947b1e41de94807559cdb9688b72bfbd', 1670072238),
(1668, '33b929080d28fd6bb69f8590a9113274', 1670157162),
(1669, 'f4088d802e014db8d6222dcb893a270c', 1670209539),
(1670, 'af0c612d436cf62a9ab5495d663393f6', 1670218580),
(1671, 'e9f6d6543ede7e0464229848580e41fd', 1670244713),
(1672, 'fee42e47083ee280f4467d0880b227fb', 1670244715),
(1673, '8c99719732f6c5090957929b617122fd', 1670317892),
(1674, '3dcdbecae2837a51a315c4cc5f123edf', 1670317909),
(1675, 'd49c8a9a1e3ccaa6542de02d23fee033', 1670318227),
(1676, 'd225f446209c75f3b913721a5b90d6df', 1670321195),
(1677, '217349da7e96f4024e35b1d97c80acbd', 1670321255),
(1678, 'acf63878dc218dd7d606957233ddc5d5', 1670336060),
(1679, '9592b9faddbbe4e65dc64412ca994dc8', 1670357809),
(1680, '8a6620376dffa4731c9aafef6a47c901', 1670387979),
(1681, 'b8ec3776c88c95fe715c430e85d01635', 1670401688),
(1682, 'c682591ff83a3c55e3e9f5509877ab38', 1670445029),
(1683, '34d0cecfb0b89f990b00e0b4a0a9dfc1', 1670563646),
(1684, '9643beada3d2b1e377e4f27539efc75b', 1670571684),
(1685, '950b4dea74691abe40fd67d983f871aa', 1670614404),
(1686, '91ced8f0d7dd0c14f122e99267891f56', 1670643968),
(1687, '6dae6cc0f729d57d02a57d5aaf2d0273', 1670654466),
(1688, '444bab4b702a84cd0464cd9ad5599821', 1670661841),
(1689, 'e020cb1749af7b71ab0d86ba2a2c32d3', 1670688398),
(1690, '3359e485bfa6b43500496131f7ab24d3', 1670697144),
(1691, '275ddeb11e533101313b893da4315fdc', 1670720982),
(1692, '9ba4abbfd4e0c814bcbf303515cbca55', 1670730397),
(1693, 'e1e83d1f7033a1a5c24c518b973c61c6', 1670730398),
(1694, '97a2d1e7a096b8e6baeccc5984d09ac1', 1670769705),
(1695, '790a66adb8f25193519a45f6625a31b5', 1670771633),
(1696, '5551189f37ab3522e3a3698763c98e0b', 1670773013),
(1697, 'b905b934cef820ee398ff3f3dd4a5a59', 1670774749),
(1698, 'c24bd04310afb22c2d6c8b072e11d124', 1670775296),
(1699, '58c324625b6240075055d4261bfa65d7', 1670777333),
(1700, '1ee7cd4a512d942a6a3748d2e00e1970', 1670778145),
(1701, '763c5443fea1c71abe6c4acd9c95e3fb', 1670778783),
(1702, '6c8b94cd31caa010abfbbb9b726bdbb3', 1670780118),
(1703, 'f38039a1d600733dbc8efd6f6e275052', 1670783067),
(1704, 'b29c687c78ac37b0a881068eb6cbaaa1', 1670788289),
(1705, '01241d6e01987e4f59f604a054863ed7', 1670789159),
(1706, 'f08d000eabba71e41fddaf3b293fa2ce', 1670790579),
(1707, 'ff0dcb1df9f2d921d95343745ca16624', 1670791139),
(1708, '05fa241c5c3ae1b15a231d2156115e6d', 1670791604),
(1709, '0dfe818b5b92eba515319a1b8be37e23', 1670792173),
(1710, '374de0af14d26ae41d2fe3269cd9be2d', 1670792586),
(1711, 'f15d8a19f0f81cb1863abe8c3ddbeb09', 1670792956),
(1712, '7673801718a1fbf880290b6a21ddeee3', 1670793333),
(1713, 'ca64824f7738047457cbcb7242312bf5', 1670793785),
(1714, '55659593d38ee9f6c2e458787b80b15f', 1670794199),
(1715, '6c44f540d248f3903a22fe00724d0f16', 1670794651),
(1716, 'bcffaf3e9bf5aaa4588147431be3da31', 1670797844),
(1717, '9d806436d4ce30e6cf96c001c8a10c68', 1670798297),
(1718, '996b16604c78c919102e6b482e4720b7', 1670798630),
(1719, '7f4d479190b19719f024925089682806', 1670798967),
(1720, 'da899264dd9646614fa2d3b30592d9a6', 1670799296),
(1721, '01fc4a784622eaf98ae2438e71d9bbef', 1670799614),
(1722, '022b13e624635cd336c38ff0a0ff748d', 1670799952),
(1723, '113016e18407e3110c6ac1952ae4ca7b', 1670800288),
(1724, '0437f2b381cf15f0a67058f1c2a48dd8', 1670800609),
(1725, '46af278b6bfe4e6832b1f460cb4324fa', 1670800873),
(1726, '9feee5ee82c0d3f670a036e6b9c49be7', 1670801142),
(1727, '2f8917abac819b00ff551fb64ba44b4c', 1670801418),
(1728, '3f8be8a8cc4bbbca6545b2bcf2692421', 1670801698),
(1729, '04743e0a233e7f92c85854f2031bc561', 1670802032),
(1730, 'be0155061d746d92d3cf953c56893a87', 1670802316),
(1731, 'e0b74b05cf33c056de9ce46dd8a43280', 1670815151),
(1732, '56ebdc73cde472559731c7a6bfc74108', 1670878891),
(1733, '02a380d85a0807d1a608d4abd4e22bc7', 1670933416),
(1734, 'ccdba9719e6a695179003a3613272236', 1670939781),
(1735, '3345ab037e5e5424adba9a9fbd299995', 1670941087),
(1736, 'b3ee90d8819d7b2e3cfdaccd0eefbff7', 1670942583),
(1737, '65dd26c049cea99b4068a51d638981c3', 1670943995),
(1738, '71b895eb3284a4b3951f333f7ead4659', 1670945490),
(1739, 'ba83baf99c68fe02c3ff116cbc0e9d4e', 1670947002),
(1740, '864711e2b78da1df4d0697d8079c79f6', 1670948407),
(1741, '6bac54e6bc287d5a57700254d8d0929f', 1670949699),
(1742, '9492d4d77108adaf6fc0404df07770e2', 1670951032),
(1743, '654290efe9f443543c29fec700174791', 1670952345),
(1744, 'cac59eb6c9563bb344edd898e524de9a', 1670953604),
(1745, '40175121c6d4eac429dbce74b2db83d7', 1670954910),
(1746, 'a3bb65c3395e51ce1ee62b3b0980d93e', 1670963841),
(1747, '7fc21a914f1009e51d7673965e9eecb9', 1670964456),
(1748, 'f1d78149f104eae52c56b00386ce4dba', 1670965712),
(1749, 'cc84b1b6b42c07f3665c6644e58421da', 1670966261),
(1750, '42342cb363e66fb0eda633c186c9b62d', 1670970783),
(1751, '290b7157593ad083bca690cc36f692e7', 1670981589),
(1752, '5b466c8b2d2158195a1536f88af62581', 1670981931),
(1753, '23eb37a105363eac8f4a6a21ed812087', 1671005154),
(1754, '77e210dfc0ebfc7f1aa03680ebc4f58c', 1671005155),
(1755, '3e9a8b8b80fad7c2d7db57b9c98fc7a6', 1671019865),
(1756, '87810530cbbdcc7b424b4419df1fb0c0', 1671074054),
(1757, '2faedeeb1d6b7c9b53f44b6b58e36469', 1671077143),
(1758, '4f9d252a09d18378013dcaeb2812e7c6', 1671079772),
(1759, '4111c9b0d5b648029cc5cb0139accd3c', 1671102640),
(1760, 'd94ddb8294f3f95350a9b70e984caede', 1671104625),
(1761, 'f4c49d47d3c29a678b62852a5a490bb0', 1671108770),
(1762, 'a192225c2c51dcae4ecf21ceff3732c1', 1671110562),
(1763, '2315a9daf457415065a8fff34826a408', 1671113083),
(1764, 'f944b43e1fb70ec86808dbfe4de39d9f', 1671115284),
(1765, 'bab33577f7ef826d60e1672f4480ea22', 1671117393),
(1766, '13d37a688dc97bb05490ea3dbd10c75e', 1671119778),
(1767, '9ff5502457ce7baee59dac162f6b1862', 1671123012),
(1768, 'b3021271a7684756264eeb061de08b5a', 1671161060),
(1769, '78f6a815b11ada5eeca2d8ceb3cb3f87', 1671170630),
(1770, '34b597c183f8e974013e1e16c4320565', 1671175817),
(1771, 'f60890e2b1b3ba1c46de7b6ade508384', 1671179904),
(1772, 'b56bb9b8f93c67d0023ba80c9a793505', 1671180070),
(1773, '2848028d13131b9fa2ae49c553af10f9', 1671185579),
(1774, 'd097b8f891dc354914e3f136a60247b8', 1671185580),
(1775, '1827c3a8aa6ff61cf94341e0bdc5bb8b', 1671185627),
(1776, '3ffa0c8e31e80768c72c71985f65a9fd', 1671213782),
(1777, 'abd0c2e261406be5392aa2c63749f87f', 1671216263),
(1778, '9264fdc4dba82f0f14b786fa9843a2ad', 1671216890),
(1779, '2047fffe4f32d61a218ab4cebf03765b', 1671217504),
(1780, 'd5793d64e0912140c76839e2933f6e3b', 1671218567),
(1781, '454b2898839bb4c9dfbcea0d751924a2', 1671219751),
(1782, 'e63b6cc0a8025e15f4250d3585f9863b', 1671221615),
(1783, '2ba44c60b77b5b56c628019759f2152d', 1671222095),
(1784, 'ffbee9c330689d56df318c46a446dd26', 1671222805),
(1785, '818390535810e256c24e47ff130b5f2c', 1671223768),
(1786, 'f2fe18c67730a15e8f7bdab7ba92b741', 1671224564),
(1787, 'd4081884913fecaadce3c0125ee874c8', 1671227981),
(1788, '7376794a36f36b9b314a34f122a9fc34', 1671230225),
(1789, 'e621e750772c3573beb1702fb2f0f72d', 1671235678),
(1790, 'e2e79935e15ccf696a2f3ab079fed8d2', 1671256773),
(1791, '5e66ed35a1fa0672c37fe52e295d910e', 1671258445),
(1792, '21660e06b8fe3fad751abfe82898d7e0', 1671259293),
(1793, '134304bdfba548d3d562f5df7e66aa3d', 1671259470),
(1794, 'b520f6f1fd3647b7715e777cf6c82194', 1671260047),
(1795, 'c28678b31298ecc8e5306eb3dd1738f7', 1671265755),
(1796, '3abff64c1a7a4cc9d50d231df2f22e01', 1671267055),
(1797, '5f0d6e30e3dfcbee4052b0386a7f1188', 1671268420),
(1798, 'dc2fd735a9f160eefd19a6b82293f91e', 1671272435),
(1799, '4708dc7d0349b9896b9e41825f77cc1d', 1671274627),
(1800, 'a38e9c468efa34d91336d20836233243', 1671274629),
(1801, '993339a37dd299919a9d9bf20dcdd3f3', 1671275354),
(1802, '03978c870eaf13009d48ab30ab3669f4', 1671276288),
(1803, '47fcf79b68fa58392ffd18057e83465a', 1671279235),
(1804, '23dd75314414250e69a7d89dd7355e61', 1671279898),
(1805, '20a4d741592f9ac66618f7103709b908', 1671281172),
(1806, '6c1e2d84cfa0195808fefbf4ad0125d8', 1671285597),
(1807, '6fe5dc83185b2059f9c70e678d7fa086', 1671288957),
(1808, '995478b2d412fc94fcb3d12fcf742879', 1671327750),
(1809, 'a45457f752cf5478099459eb11323002', 1671333785),
(1810, '296a915a3e283556c6756c462dc62a76', 1671348545),
(1811, '02f7da774d9cdd08a99c0563361d83c4', 1671392143),
(1812, 'f96ffca317053b910d5d932169d8a9dd', 1671712383),
(1813, 'c6a0758df3570e05913085085680e826', 1671723655),
(1814, '63cecc9cfb98365718c42885688b9897', 1671725414),
(1815, '919ba8d33c85dacbfdbe57e652e2c206', 1671756761),
(1816, '4a1ee23c4ea876ac0e869a42ce5dfb6b', 1671770471),
(1817, '5ddb5c04985fa73fa7ca97b12ef3de5e', 1671770471),
(1818, 'ccdd4fd9306a6565b2ee9bb2aad0ceb3', 1671825578),
(1819, '5862d6af1b3bc92095ac179c31000756', 1671838174),
(1820, '62862841bd71c5d327889af6c05cf274', 1671890726),
(1821, 'b2190c5e853603da4d9c0d807d7a1caf', 1672029273),
(1822, '221312a24f20cf02ba65d18c5b5d5412', 1672057217),
(1823, '7beae35da212f41c0d716735d8fe1463', 1672063303),
(1824, '5018e125af496921f92b4f5907bd5994', 1672127186),
(1825, 'c675f1deef689a35d44d8d7ed712078c', 1672183172),
(1826, 'd8be7a3c377048b8a6bc317794fc98a4', 1672191252),
(1827, 'ccba005ce95395c551002edeb0ec75f5', 1672192836),
(1828, '2db0d951eacdb4d75b0c4c7aa43979e6', 1672195951),
(1829, 'b446540e1e7531b3173f465ba1326591', 1672200648),
(1830, '576cc490b19e2781dc61b4128e027b28', 1672201147),
(1831, '8539bf13e4319c0e1327cb27ddf8b9ec', 1672202778),
(1832, '176bac7c0b7f1d25b3637ef2b7e32e58', 1672203481),
(1833, '3e6f9720979956527b666a83524a8dc3', 1672203607),
(1834, '1fa086d437906775ffbe6c11f75d9c6f', 1672204368),
(1835, 'ad7951a71698cb98aaa960b1735b3812', 1672204868),
(1836, 'e393595b40238599fbb420aaa5000e48', 1672205324),
(1837, '92beb7f1b090f0d0ab9d17fc9d3c72e5', 1672205794),
(1838, '2e498122631a25bfc04cb1e421614e09', 1672206272),
(1839, 'ca29359c9f9d19c91e53e6a6ddb754c3', 1672206750),
(1840, '27ad266e6fe7850e2dcfb84e6b3a70ff', 1672207239),
(1841, 'ebb0b53ae87e73ff945684de53614226', 1672207724),
(1842, 'bf9576304c43c264ae72d8a9dafb9473', 1672208205),
(1843, '7b031649a612564f3a0a14000a395daf', 1672208686),
(1844, '680c18dd209fbfaf3141daef6f0fd61d', 1672211823),
(1845, 'e182721add71b29d68b47c14f339ff32', 1672212238),
(1846, '1e955f56bce8e3f82d2e007377d97a99', 1672212642),
(1847, '4321f8b9c4f6963e974718093d07fadf', 1672213038),
(1848, '41d7b012a92da7a51ed8b7386a176e1b', 1672213854),
(1849, 'baa4cb3621ce22093595efd19a4ffcf0', 1672214219),
(1850, '4c2e4cbe5d042dc26b3484c665f430ea', 1672214563),
(1851, 'fa6ce05f7ab3874d3964779ca81f7410', 1672214890),
(1852, 'c7d68666443c1475d01aed3b668beb66', 1672215233),
(1853, 'f87d7a97422e4ebda987ec6c475cb694', 1672215577),
(1854, '7f9f7b3976bbe44c844d7c3293f9da59', 1672215906),
(1855, 'fe71cccc2dfb9bcd13cf1ec71a24d9e9', 1672216235),
(1856, '6df26b177ef27f1744f3813faff3c80f', 1672216588),
(1857, '8f6e52c79bb1ac40764d73103b8f78a4', 1672216946),
(1858, 'f5ee1df75a6c8d0041067e99f639dd25', 1672217315),
(1859, '1bef95d2bf961643b10adb2619ac0c17', 1672230888),
(1860, '661411c218ff611d30dfecad2b928522', 1672354554),
(1861, 'bec125a4217448735c6623906bc7b373', 1672402572),
(1862, '0317e1cb9145f8ffb6be9e30ccedc822', 1672402585),
(1863, '7bd827677f741661aacad71cad5bd63f', 1672404226),
(1864, 'e2599021338bf44b284693fe48f3f641', 1672489349),
(1865, '5f85c5e5f356f938fb3060b051f6ca2b', 1672492458),
(1866, 'f02ea780f14592d462659c03d339ef93', 1672502271),
(1867, '324624ab1247dbf37cecbde4e8cb86c0', 1672534422),
(1868, '9c88f362298297de50e979da52c149fd', 1672554140),
(1869, '312b72858bc52ef2c1fa31fd55229c33', 1672555551),
(1870, 'f7c602b02257580eec33bc21102c62e5', 1672558584),
(1871, '241bfe768a22151245e918a692ed2c02', 1672561703),
(1872, 'b6d5751a95935c477510b2faf7c91eb2', 1672565982),
(1873, 'ba8a2b35c598d205c5f6031a9a1bac1a', 1672567189),
(1874, 'a8feb4c3fda2f5d2f187d6dbccda11d6', 1672569705),
(1875, '65b252b219a42d5515709f213989e432', 1672571652),
(1876, '4d4b4cb4d88006fe22b55e57c369befa', 1672573551),
(1877, '1f6938d82c997a6abffad95d9dc92524', 1672574617),
(1878, 'ef58f70383b060031f6bb5ef8e628c57', 1672577921),
(1879, 'ce926dd6da6b23b6b0741c480bb622a8', 1672579712),
(1880, '7147d6d6e31fcc4ea40829ea1e306d1f', 1672592945),
(1881, '3454917fcebf60b9616d2c5f19edf2b1', 1672616241),
(1882, 'd90defc6be7c003f7157d8df87fa1d80', 1672616242),
(1883, 'cfea2b0cc8f2db5f258d568071e95239', 1672624720),
(1884, 'dbb286ec6c4259afa2b4282b9cd4f288', 1672627086),
(1885, 'd56396b59f50785235d400b6bc6a719b', 1672629609),
(1886, 'e984be143f5d7451215d03d2dcbf788c', 1672632033),
(1887, '85502fab6a285697538ce45ee68a31e3', 1672722650),
(1888, 'b04dd14607600f9ae8c3741ee5688a31', 1672722651),
(1889, '9611f090a9ec66cdab1bdabc831eb9cb', 1672730532),
(1890, '056826d23f7f662f5b86c569da81f493', 1672741840),
(1891, 'bd00d9bdc929081377f52b1d0be1a159', 1672750276),
(1892, 'd5c6a66bf84c9614759d720ccfd59caf', 1672799754),
(1893, '1140bf020992087b5da42af46ad1995e', 1672802449),
(1894, '0371ebf4d3bacb02eeecfa089c2a1745', 1672802537),
(1895, '221044809ff0f22af0b1b0d7c6b10ce3', 1672806305),
(1896, 'a901cf03de3f45e315f271c8d8aa8ab3', 1672825484),
(1897, '596d8095ac6b2abe60f4714c9c2ec23e', 1672852943),
(1898, '08a6fd61807714153e3d19b5885ccab1', 1672864059),
(1899, '124c5e473cda8f2e73ba2bfaab29de30', 1672875727),
(1900, '80975a15fd5d800e352e47c255504604', 1672875727),
(1901, '226c61d5d19691f7fdaf9fe73505dfea', 1672878329),
(1902, 'b6f1b294e1f6f6f6fb6726458f7c7ef2', 1672882385),
(1903, '58cdeb75026be7d8dfc2575e2a5b1896', 1672895735),
(1904, '5142482b482bc4a662ff1bd4e8d7bbaa', 1672903557),
(1905, 'ec61548f5475df937646ad28fcd3ae4d', 1672909513),
(1906, '9903eb87f2c277fc012f443a1e12d45f', 1672911568),
(1907, '54721dd1b20f4e2b0852824b50f7bde5', 1672913075),
(1908, '9f41480f738bc9803acce4ecad0e957f', 1672918158),
(1909, '92b1efc5f4b2d0518011a7b386e130aa', 1672921515),
(1910, '86b88c6a0e36d3bd61fb75b1fef62a41', 1672924481),
(1911, '78a691887a7c60b756887afe23aeaf30', 1672928504),
(1912, '1ad720e5a246b05067ed7e0cbaa623ee', 1672931654),
(1913, '11ce426e9b14d38a63dbb0d7f4ec1e44', 1672931654),
(1914, 'e38e9e75d914cd6aa96c0ea86434e7fa', 1672934722),
(1915, '02c96dbfef4fdcddff58e9bb89605fb5', 1672956766),
(1916, '6ff590d1390dab1581de2d2b474c1733', 1672994172),
(1917, '9d04f1fda382a99cef6f823e7809db04', 1672997908),
(1918, '1ba9e305417574ba565dccadf01f9ed5', 1673007731),
(1919, '02dacd21e78dfe42a8145fb38da4eebe', 1673007732),
(1920, '940cb675c97ddb7554c6161785ea6f93', 1673018306),
(1921, '9556477c241b868b1d76732b280e2f51', 1673018306),
(1922, '66d641e32d93314602ebd1ddf3355974', 1673029184),
(1923, 'db1155adb8b3fbfb9c26d74ff918681c', 1673032397),
(1924, '557a8ade35fc9c01f6e9b9d3427723b9', 1673032397),
(1925, 'aad715c71e7907f60d528870be1d49b3', 1673045270),
(1926, '846a1abc22c8cb73c79217bc359aceab', 1673096335),
(1927, 'a20de05104c1075cfe97f076459e8d8e', 1673099393),
(1928, '5185994c28fa975e6ade61d03ea6f67e', 1673099873),
(1929, '3383ba6c29e54276cfa4a1f62bf81ee4', 1673101397),
(1930, '0b828370dca485c415a204a587c4bdd1', 1673101890),
(1931, '20a711dd23c6bf5ac3d21b40b04e864f', 1673103286);
INSERT INTO `total_visitors` (`id`, `session`, `time`) VALUES
(1932, 'e3ac316d9585c8f9dd924da420cb9b7a', 1673103738),
(1933, 'cc1c075a12ba0810b6c5fe9f4a5b78d3', 1673104706),
(1934, 'aa7d7fa9aeb392aca4bf3f2c02dcc34f', 1673106889),
(1935, '45b3385336b75ba84181fa4af20630ce', 1673111997),
(1936, '05a07cc1957b2dad5a8d5a80f1b16820', 1673112913),
(1937, 'dfb07674a7edbc7895bb605f8f3bbeeb', 1673116353),
(1938, '9ed6fceef43189ebca353f5bfc5d1cd4', 1673133544),
(1939, '67a4059cca267a8bf0c72765eb0ee824', 1673140986),
(1940, 'bd8849bd41b9c823bb03fd65d0989b71', 1673142047),
(1941, 'e60db53b9d6b559bd7a07f3e6e3a2f7e', 1673142405),
(1942, 'c440f8ab1ff10578b526d710e814ac80', 1673143412),
(1943, 'eaac8eecafef50c329c0521e8da5735f', 1673146109),
(1944, '16c6775c0ae6ee2b46ec98731fb368e6', 1673147664),
(1945, '38d60222b3cee2b180b06e9a4fc64d5b', 1673156070),
(1946, '11db6336c8bb985e43e5df9d2f951a9d', 1673158503),
(1947, '7bd258b238211d46436568014efbe758', 1673159267),
(1948, '341c648fe47e1ff5c2050cf51e97f253', 1673162726),
(1949, '0086e5c20630c3a557564c740078bb05', 1673168922),
(1950, '2ea7f7b0ebf488df1157cf504a38e2c7', 1673169980),
(1951, 'a2c38a7b52559ea32a691f179e2c3394', 1673171117),
(1952, '16bd815372cc89ef1aef1da94c630cce', 1673182319),
(1953, 'fb17be5b20160074e2ef2572a1580119', 1673186552),
(1954, 'e7a35df3dfce239c8a723b873f1eb981', 1673195170),
(1955, 'cf444f720bb10e71d6f1c5d9fd82291f', 1673225254),
(1956, '503411c2432e61ad1b483e1720562694', 1673227895),
(1957, 'aa636f1d16066ff865b74a35196e1006', 1673240515),
(1958, '8dde28a761e03ec50900dcf4ba77b67a', 1673246119),
(1959, '7c06eb37bb3c02480007be9c84fa15e6', 1673441359),
(1960, 'ab0e8ac062595d7a6a670db77862e0d6', 1673441360),
(1961, '95a09a6783cf9625e0675ddf3226dfd3', 1673494408),
(1962, '97ea0604bdd4e8e3c287aa118947f3c0', 1673498547),
(1963, '75d834287d32f118184a10ce7e3fdde5', 1673507672),
(1964, '31b747b405a71bfae5ab596e89486f36', 1673510132),
(1965, '50614aa75b06b8e6f7dd952848ac0e33', 1673512120),
(1966, '78243db0c8434bbb73eb75fad069f59f', 1673513523),
(1967, 'ce3cf0a489723db11dda3d3a744f7ec4', 1673520099),
(1968, '102669af93a401ae315d1ecf2e790632', 1673530941),
(1969, 'e7da0762729a08bcc348107e4d44c383', 1673531294),
(1970, 'd3119db6a5cc3580b13aa7b62ee544df', 1673531708),
(1971, 'c280e704a886092d2fda47f73c5443a5', 1673532139),
(1972, '7bb061efe49aa700f9d1012547439511', 1673532932),
(1973, '5fe4e369f6807f4e7818ca56574af4bf', 1673533257),
(1974, '9595c15db9469cd5ba1cd9b47bf26f20', 1673533911),
(1975, '1d884bfa35672436c93d8250a74b72aa', 1673534258),
(1976, '026b8c61dada3fc16ba1c97c84dd9961', 1673534604),
(1977, '823d8a2c277c8c5c6bb94f5b748e5e39', 1673534945),
(1978, '244432d5f206d122d308c0aa5f0697c7', 1673535294),
(1979, 'f57f50d76436d6b534a129a2e9c7314b', 1673536001),
(1980, 'e8d4c5f7c0da6ba9c3c67159ce030560', 1673537045),
(1981, '438ad3237fe869238a72814647ab3e81', 1673537380),
(1982, '401e26fad3c05903bf744d21176acc82', 1673537735),
(1983, '73e90d8056d184bfd48c694946eca6ef', 1673539325),
(1984, 'bf933c6e28ba7455590a11ece177bc5b', 1673539674),
(1985, 'da3b0cb4a13225fb01d94bbeace4df49', 1673540570),
(1986, 'b2a718e4db7944b38a876eb102c8f56e', 1673540585),
(1987, '860413d8059e2c9dc572f09614b6ed90', 1673540587),
(1988, 'e4deb49b89bbbe7c598e34b22662a63e', 1673540598),
(1989, '62fdfb5a5509cca3807cadf0a7e3ade8', 1673540603),
(1990, '49b20ad82aca372f6fa14b3b66cb5278', 1673540603),
(1991, '4b3d6e1306faddbb8740761f0a1324a1', 1673540603),
(1992, '9bf0bcc27f2c819dee43e3c225d2b69f', 1673540604),
(1993, '4afa815deb8e3fc853456b40fed6937a', 1673540604),
(1994, '99aa986ebb5b77d154469abf6fdba485', 1673540605),
(1995, 'e0a2b07acd2431b126bd82fecc815435', 1673540605),
(1996, 'a6f5328bfaeec487a38d566bfa0a8e5e', 1673540605),
(1997, 'bf4d0343841e1ad094b77682093dc040', 1673540605),
(1998, '16c8e3261c1d29e529a936c007131df1', 1673540608),
(1999, '95f62d1f2d4cae5051c2e44eba3113db', 1673540608),
(2000, 'd69e3d683932172bcc8fbb9efaee7638', 1673540608),
(2001, '63f57cac120253af645b2d4ffd250c49', 1673540609),
(2002, 'c23ec4ef6821481466b41f9d1ebcff5b', 1673540660),
(2003, 'c6d1117fa448ad6b6d3bc5f05d250388', 1673540803),
(2004, '98c964b033ed88207fbd09bf4caa75a2', 1673540839),
(2005, '93c851fea04e3cfb607e7f43957f3b81', 1673540841),
(2006, 'b1109d77ce1affd738fbdd561a4cc275', 1673540841),
(2007, 'ba16d23213b1ac70b131024408cdadf7', 1673540841),
(2008, '44bd8a4a17276934e9c6d3916d9a43cc', 1673540841),
(2009, '4b928fbf2f0c71d6b0d6e134e0c12ffb', 1673540841),
(2010, '408416b19318788ce8d3de8abe1c2718', 1673540842),
(2011, 'd0191188a3580e3d8c46ab8df7a2b29a', 1673540842),
(2012, '578ab3adfeb949e4d862efa6e29cac03', 1673540842),
(2013, '963c4ed17c9e43bfa3660d46533c3919', 1673540842),
(2014, '8927cfbb4f765a7e823ba18eb0a5bcaf', 1673540842),
(2015, '83a4756c63c674f79ef2a5c81b4e7539', 1673540842),
(2016, '4966e3026fea89178c401475e274ab98', 1673540843),
(2017, '1562c7890a50d1076ba6a9a095c3f83c', 1673540843),
(2018, '5b65f5fb33e302bbc15ee966266f62a8', 1673540843),
(2019, '769045fffb94c13d016a7217dfb73ce9', 1673540844),
(2020, 'f3f0a7f1e0aa3094b403d5f70f32cb62', 1673540844),
(2021, 'c8d0d277858dcd30b1fb057ea165c485', 1673540844),
(2022, '57f22c8c89ceb263c74d446735fea11b', 1673540844),
(2023, '4f97b479c89f8cdcfe400d72b6830276', 1673540845),
(2024, '45863d4df8d32f396b88ff401a4e54ad', 1673540871),
(2025, '780c94be5c8d48c8a9291bff06be7980', 1673541164),
(2026, 'ff15da1f605c10fef556c2a20c3ad92e', 1673541308),
(2027, 'cf7e43d0139bf4b866b8799b02c7bfd1', 1673541308),
(2028, '43e16731bd321f6366865cfedf8dfa26', 1673541308),
(2029, 'a0d9cd06adbe90ef9909c0d04a767457', 1673541308),
(2030, '758fa4c6c8efb045f03bcab035e7f9ed', 1673541308),
(2031, '3b2b7a6e11e9142456fed1e18127da34', 1673541309),
(2032, '440628cba72cfe9f9ff24e3f208306aa', 1673541309),
(2033, '4d4f5cd490da8b851808918cebf3f4be', 1673541309),
(2034, '51c93b1b45e5952194b60bc2a35067c5', 1673541309),
(2035, '8cbe9dc78f14e8ec2e92e5ad39946c11', 1673541310),
(2036, '1ef97d520185948c77d8c45e59212649', 1673543549),
(2037, 'd10857e2efe605a6dfbd400445942e13', 1673543549),
(2038, '68b054992626411de48bd0e4c8526acf', 1673547721),
(2039, '56a6ce74bf30cbaac123712d90a445e9', 1673547721),
(2040, '9db30cd1474b32c0080322f8558e5629', 1673547729),
(2041, 'b09a05fa4706b968e1b0df2b170bf0e7', 1673547731),
(2042, '737cc0d0ca83bd0603bae3085d4275ec', 1673548785),
(2043, '0300cc870377f1c0390f8e465ee81c3f', 1673549658),
(2044, 'c1eafb4d5a142d7a6f270073e1328ce2', 1673550532),
(2045, '2fc8a24c1f50dc1a3f3e7b19c1105a60', 1673551354),
(2046, 'a1a629654b56ef7f87d051d7ef596c62', 1673552174),
(2047, 'c4b8228e8cbec10b8f978cf4109fccc5', 1673553019),
(2048, '6e900d47b52bf4d70a09d1ad3f3d126b', 1673553850),
(2049, '69ad5960087634eccc12087ea98d05a5', 1673554596),
(2050, '09e9d83a81d498ae63daf3684e92da9e', 1673555805),
(2051, 'c841ee083d78293ef3f9d6b5c81f4f81', 1673558555),
(2052, 'cd4635863c8dd294078314cbf52fdb4a', 1673613184),
(2053, '3d8bcb10be4f2561c198bf6c217c8372', 1673613184),
(2054, '568424ee7956420959dbfc2bcae6c61a', 1673613184),
(2055, 'f747bf4f82edb31f4f60376791c81f02', 1673613184),
(2056, '323e6086c0bcd18e82ee91b72190d882', 1673637331),
(2057, '4a666ef1a6535b80d511bf543ae2480b', 1673641661),
(2058, '131bac8bf4e9385911553347ff222563', 1673642748),
(2059, 'e16cd9780d1f912b772e7785d9f74950', 1673670630),
(2060, '2713a0434ec3799da15a368a49e0f1b4', 1673684073),
(2061, 'f9e5410d72696d7bef3256c988c9a12a', 1673684073),
(2062, '1b87fdf8075f0fe9627b5f5671e85d35', 1673705546),
(2063, '36c9aacb9e1a5c1880a3fab3e9fed28c', 1673729590),
(2064, 'dc7c50601d713c7a6a54369a35249942', 1673761137),
(2065, 'a6a4a787f8163eda4abc327129cd83dc', 1673765937),
(2066, '9dd2584170c5a7c70715e3c505f46111', 1673806026),
(2067, 'a33d9030967b4d72384367d638ce0016', 1673814994),
(2068, '9430c4bca94ea0c70178408992940f8f', 1673883021),
(2069, '034aa4794fd41183c5c03f92771e4d76', 1673884061),
(2070, '10d0b297fd8a1e13af1e8b89cd8125a7', 1673953363),
(2071, 'a8130a0152355c1fde346ac49e3fca11', 1673953363),
(2072, '91be885b54360c455b604ed52cccec33', 1673953800),
(2073, '065be650da836a44e7473df2808c8ba2', 1673965311),
(2074, '341c3882594e05de41cbfab69f941eaa', 1673965679),
(2075, '9945f57d2c97d365f400f9675d457a4c', 1673968042),
(2076, '7930330e262eb824aa797986224df14c', 1673972418),
(2077, '178961955763e8511369a4ce76cac359', 1673972418),
(2078, '32867e1b3f8f486d761b7efcd91ccc0d', 1674001257),
(2079, 'c3f2ae112eb1691faa08b57b7534b1a0', 1674017219),
(2080, 'a13deb79508e1a2a18f0067c88989727', 1674091057),
(2081, 'fe57fee4511891f8321aa5a8841eb059', 1674112551),
(2082, '84b7ea871913ee8aa8de658e2872dd07', 1674124435),
(2083, '2b25972a74b1fc4365408a6dd93ea4f7', 1674135177),
(2084, 'd0b99668c969ca80c2caa24c1c483272', 1674135178),
(2085, 'bffaaf4dcf1baef11a9a657a35c7fa56', 1674162858),
(2086, 'aa6f8918867d1bd3b19f0dc2cce5c826', 1674165355),
(2087, 'b78f4936833fce41d3efbaa982edcf82', 1674168158),
(2088, '4232ac17eaf58408f1ad9a8c63fa4e24', 1674169577),
(2089, '2ed84109347f5b95eacc36a5e76e2a53', 1674172292),
(2090, 'b5098be36dc55293012a0ab2678f4928', 1674173628),
(2091, '85d21524aeca9714304ecf9e21b1400d', 1674174986),
(2092, '0fa6f964b854b2dcd4c94c534884e305', 1674180739),
(2093, 'c0310248862c73a295d4e1f049a94485', 1674188758),
(2094, '71e711a1c29483207d20608c24eadce3', 1674188768),
(2095, '3cf997a2b8d8cb43d2874e6550bb1550', 1674192999),
(2096, '101472b32fa9fba3b152fa71ac2683e5', 1674194461),
(2097, '0f649f6ca94f73c5c59d9559b767da26', 1674195945),
(2098, 'dab3fb1978d076c15416422309bd585a', 1674199157),
(2099, '33da15a38aabd8a8ea0c9307a5668f68', 1674200104),
(2100, '8bc1910a7a5adf6e95ffbc177861fc3b', 1674201030),
(2101, '44427dd074fd5b7ada091fb424f79dce', 1674201988),
(2102, '24c26fac279563a0e8813c89c119aebd', 1674218237),
(2103, '56947127dea4c538e8dabe6c00f470b5', 1674222259),
(2104, 'a420791c3253a3e81d6dcff30a157779', 1674223188),
(2105, '53058690b78ce74fca5ee1ec7fcb7474', 1674252715),
(2106, '5d57a02e5f14f43e19b78cc3f9c43f85', 1674252716),
(2107, '55b231ea55a0c984b3ece666bb853170', 1674285938),
(2108, '19f69ec76b688c4f7676d254de2094cd', 1674322203),
(2109, '3c2eb90141a9d083c7c4b01397443baf', 1674334744),
(2110, 'f09fa0cb39d36004221282a0308adbbc', 1674346045),
(2111, '60ab5110b3e0c5d40c66ad2619a88d98', 1674346046),
(2112, 'e95b4f9a7b9c72211bb22d422bb15ed5', 1674346304),
(2113, '0e4b8246aed8b72e1ebc32ffb364c83d', 1674349470),
(2114, 'fda2f48e319f538a6377745e7cda9e91', 1674366426),
(2115, 'cb61da2a2ad33ef104dd9c2b3966b005', 1674402395),
(2116, '04ce91c4faed2605a13f0502d54b7d95', 1674420046),
(2117, 'e1fc06c41ce9f91d26f4f3d4c9173324', 1674421611),
(2118, '621daf912c817c7e068956a2cc517694', 1674426628),
(2119, '3d41ab6b23ab36bb5d14fb78bf5ba1f2', 1674433130),
(2120, '99cc8b86ae05a72128ee189d1624efe3', 1674449318),
(2121, '822c0ba21bf59375e42fa26d17adc481', 1674452793),
(2122, 'bd9657dfb402a60e2400d856c23ee380', 1674465857),
(2123, 'e98aa0934aaebd7b8a57b4537618d1da', 1674469085),
(2124, 'b758673fb6686ae861935776b097d23b', 1674472419),
(2125, 'f61f1bfb87a6c0d290d589e7788d649f', 1674472429),
(2126, 'b228dfebe93bacc106a0d4dea57bf646', 1674479074),
(2127, '6f2bccd3964112939bd2a785210fe6cf', 1674497983),
(2128, 'd02054b831c8c84ae8d5b003f44d9f24', 1674499689),
(2129, 'ad97624573774c633fbf774393c3c252', 1674514829),
(2130, '477e75356aa292464b0ded06785ba742', 1674514837),
(2131, '2e4a509f029a215fc094c5fa0238fdd3', 1674517997),
(2132, 'e13b2ba6d585f522c7e29631c21573af', 1674540294),
(2133, '7ed7fc9e5d959419850d6fbe92639153', 1674559968),
(2134, '071e09f4b505298cca2ab4d799e82d1f', 1674578104),
(2135, 'e00636c66d20919cc3af7e4f52a1033e', 1674586828),
(2136, '5bba4db79e812556f4ba5f18498af654', 1674594028),
(2137, '850b9a60a3f8fc839442cd36dc41b82f', 1674603622),
(2138, 'f1ce9dc4908770772459a123a3e614dd', 1674605198),
(2139, 'b5b135a230bb30ac3475292216180ff0', 1674606852),
(2140, '637ce6d7c2a39318c32c843fdc6897eb', 1674608892),
(2141, 'b2f0354dfaa5436c2de775fb18daddcf', 1674613247),
(2142, 'db934b1db9d73b35efa86631b93b6f46', 1674613253),
(2143, '1fc33acb131bf7be1d5e1dc1a67d88ca', 1674617213),
(2144, '10ecb88879f1e40859e9298ae21c3d33', 1674644615),
(2145, 'bfdc474e2c90ff1166789039d8b344d8', 1674657143),
(2146, '1bb6cd73e5142ef7e165a9c315c8cf0f', 1674667588),
(2147, 'e38d114540547665f8e1c91a3ab9b389', 1674670800),
(2148, 'c54de4d56125231a2480c9e32ea1613f', 1674677347),
(2149, 'ccabf3d2e9dbd3513cf45eef1ba33951', 1674677351),
(2150, 'da6eb7955fbf284082077c087a81e64f', 1674680850),
(2151, 'e456b995d6a2a75bac79583f2bcd506c', 1674682237),
(2152, '3c7f6c303f91a50a5f6d597668e07cf8', 1674694246),
(2153, '4347202e1ef5e7b29d172dbc49447057', 1674694256),
(2154, '996fb9a5d28db52bf5b825a666b7de5d', 1674695821),
(2155, 'c8bda7023e801dab09cb89695ac601b0', 1674697708),
(2156, 'edc2140ef49d0489a3378e3f5860d5d8', 1674700972),
(2157, '9fe57c7cceb12caba4784646f877cc2d', 1674701477),
(2158, '215602755274be38f8c4fab6314b0cab', 1674701509),
(2159, '543966796bd33cf0a783d094d5ee2a51', 1674707608),
(2160, '3f90bffbaf2ffec3d322fbd9e84b8663', 1674707871),
(2161, 'a9b9c3c07ac41b97ee2137213d89ebbc', 1674709107),
(2162, '7f12e03cca92fd27e1bb17f98235a133', 1674709671),
(2163, 'ef1b55fbbb2345ec4bd03e441147db53', 1674710956),
(2164, '83bd6c0811b8fdb7d536b715faeab55d', 1674714241),
(2165, 'd7378cbcb4d78812261f69dea62acbf2', 1674714932),
(2166, '2bf18c48c94358236af199f566c1986d', 1674714940),
(2167, '102a4f8dff467719d03c037da27fcccd', 1674716963),
(2168, 'a2aa9927def532d06ee6f0b18ab77a12', 1674721341),
(2169, '066f3437bbfc63782000bf664f7d67d7', 1674726756),
(2170, 'e79d4dce22166fe1aef80d2ca4c272d1', 1674728849),
(2171, 'baef1337f566ec493b0397df9b43de3e', 1674730985),
(2172, '0d9fc75ec0bc026ca690562f9a00b0ba', 1674731137),
(2173, '09c4e092934da94ce0da4e1b88a8ca7f', 1674737833),
(2174, 'dba852d67feff9b27d0f3b879ab98337', 1674737915),
(2175, '1243491b5276332bb40c99104604b57f', 1674741357),
(2176, 'de4ced19699aade98afea56fa6fb2230', 1674741465),
(2177, '0c1e2aedb4bb2b17888301fc12ade697', 1674742515),
(2178, 'd9048e98aa86210b6d1dbca85d9ff08f', 1674754265),
(2179, 'c4255275af961685447f468cc4bff9bc', 1674754384),
(2180, '62530e08c198427ecd96481aa682bc98', 1674764051),
(2181, '49dc617e18c9717e5d81a459bfe895f1', 1674764061),
(2182, '1b9683b3a2b6bb2759ade684bbacd825', 1674764125),
(2183, '355b4acbab75763b5751b5f1aed7fd84', 1674780403),
(2184, '9dbfca4d2df3c993cb65d7af80b1ddc6', 1674780739),
(2185, '070214ee11a6673f5658f5f15af323fc', 1674784093),
(2186, '743cf02129022ad9731a858563ee41ba', 1674789312),
(2187, '50af54717c9d25bcdc3892b1e80e8de9', 1674790713),
(2188, '9154799f9b736c50ac45c1a88965d72d', 1674793932),
(2189, 'e4d5ab0dbe0e026e356b72ecbf37467f', 1674796911),
(2190, 'a9542d92fbe76ec7f1a4c00ffcd38b9d', 1674802436),
(2191, '9b47153fd7ec24ac2df602deb54b5b5c', 1674804891),
(2192, 'bddbbf8df5a6ad8d3a99524553b986f0', 1674806471),
(2193, '59b6749967fb51d60a2782b6bd88ec97', 1674810181),
(2194, '14a0ded4720aaf66e6070a7c0f884f70', 1674812944),
(2195, 'cfd378c588e823a3de185e0355f10b71', 1674813631),
(2196, 'f1c2ac1f87758561e23ec4007ca91d3b', 1674817048),
(2197, 'dd8dceaa47e3f94fdf071779fc919124', 1674818039),
(2198, 'b30aa3b2975635a714c79186c688d00a', 1674818992),
(2199, '5102aaa826f80d61b857df6814c0b104', 1674819911),
(2200, '2be008ce8b757756b8083992b8a44438', 1674821695),
(2201, '6c471c7b1230011b84d0b4a45d96621d', 1674822430),
(2202, '549a38f37c9e19c4d406c6ef153060f9', 1674824022),
(2203, 'cf3bbff528c9edab7ab7ae0741cc7a25', 1674824809),
(2204, '0e0dd1a04e2b04762ad0329ac754d6ac', 1674825670),
(2205, '4f7402cf39eec8d6fd4b69b71aba8595', 1674826547),
(2206, 'bc19e49e5d0fa57ed9655e10321acf8c', 1674826929),
(2207, '819998e730ffc6acb72f84f64c0ca219', 1674827303),
(2208, '3d44d99cc8ea661dedcceebb8c7d9593', 1674828000),
(2209, 'a22c2481f5223398da54e1e0561ecb37', 1674828653),
(2210, '4d63a2425e79a500d9a5df3d8e654b38', 1674829328),
(2211, '0bb0963dab4856e98669335447413ff6', 1674829929),
(2212, '54866417d084caa3920e2d11f882ba51', 1674830565),
(2213, 'd3bff383dbfd102758ef51952f7a9b47', 1674831620),
(2214, '323c30dea31e9e79c1aab99d29d97fe1', 1674832242),
(2215, 'b6bf9f0b9397c75efe63e1753bd0550b', 1674832889),
(2216, '98df3d63b2bbb0f4f516aaafcfa15c3f', 1674833519),
(2217, '067cf27c5d9fd2651e127ba10d79ccf6', 1674834071),
(2218, 'be365386b02082a1204a09a707a4a314', 1674834551),
(2219, '55f77146a0fbcc84666383fc25499674', 1674835055),
(2220, '16cf78672ea5d30704cec249ebb1ea86', 1674835571),
(2221, 'a59db07e0d7101308f620d26d9a21a85', 1674836102),
(2222, 'ed588ec50e5f9c0abec85bb81aaa30f2', 1674836622),
(2223, '43015078ce2b73d46a204eedea0e6831', 1674837146),
(2224, '30c5cdafd88c36e866719c651d08cd81', 1674837681),
(2225, '89d325ebf1f2be9871adbaeb6878557a', 1674838213),
(2226, '5291137b640a3d27164c7b8b9e47161d', 1674844904),
(2227, '3a9fcf86545c59fa552b6067bf271745', 1674844905),
(2228, '3e66cbb392511362f3643b2e23381d43', 1674851377),
(2229, '48badf3a664153f20a8a671d873eb28c', 1674851403),
(2230, '94c7d79177aac101748826979fac196d', 1674857147),
(2231, '831d5cd6927d11c0622a94a108dfb0fc', 1674857807),
(2232, '6ff522f21670fceadcdd94c32e9ff241', 1674873417),
(2233, 'dc32dc1df89f1548aeba208d72cc9769', 1674873904),
(2234, '4d16e9115556c2f71e133c9b9b716427', 1674880456),
(2235, 'ecafeca64e7f1b226c4d2043bdd82546', 1674880549),
(2236, '6a435799508ecc694ca1da90b67e5364', 1674882979),
(2237, '89c123495c498c84c7d037b74d9ee8a9', 1674900984),
(2238, '2db65fe8c84e0c87b7340b1d140f6059', 1674928918),
(2239, '2607095fa6fbd1c9d33b693e51f2117a', 1674930526),
(2240, '5ba943d6492d55bde58c59d32630fa8d', 1674932381),
(2241, '17ae592a52d7012b74947ac598c3590e', 1674936729),
(2242, '6c428ac7ef935a6593d5be4725348150', 1674938627),
(2243, 'a2795aab0fd1cf17befebd4f14898c9a', 1674939264),
(2244, 'faeb15aecf37b21d858dc6961cfac8dd', 1674939358),
(2245, '8debf9e82e8f5be6f4f7133d139f41bc', 1674949865),
(2246, 'f0a7f85663de25b63ebf01f317fbb8f0', 1674952909),
(2247, 'c2a0fab230362e7f2f5b1dc290a8d474', 1674960712),
(2248, '280646b13bcc0aa3f0799ca17e3c9e8d', 1674974907),
(2249, 'a4513eaa1f7f7bf0db3d6f15ed8d759a', 1674977233),
(2250, 'a10b0c2d58caa5cb03673da6278837e1', 1674979931),
(2251, 'bfc09455e57810209f73f02e75b059b1', 1674980642),
(2252, '7991f26e652a83b8ed7e0ea4daa870ba', 1674981218),
(2253, '62436bbdb0aedb742f4e3a0fa6f6850f', 1674981495),
(2254, '35be3e2895740b17a54f475fc2bd4c5a', 1674983031),
(2255, '7b761426448322c168ecd3084eac1263', 1674987403),
(2256, '17590433385ea81a1eb39fde7823f5aa', 1674989225),
(2257, 'e06a4eac2f2b23061add4003b1139b07', 1674990140),
(2258, 'ee55cf6787a5a13cc184e9daddbf9159', 1674991777),
(2259, '165944bfa3546a3c64a7193555872558', 1674992522),
(2260, 'c06959ca2b12adad06f803405bfc4729', 1674998560),
(2261, '778eb54c4f3fe9dc5f243f70a6a148c1', 1674999769),
(2262, '396501c4f607a070f664b982d2d566ef', 1675004316),
(2263, 'd2c7ae78ffc9056246bd53783802bb45', 1675005569),
(2264, 'cf7d969daec757d7d52c36a36b47b4da', 1675014560),
(2265, '22002c8df93de084e1fc9f827a75206d', 1675019626),
(2266, 'b4b7567d28a69bff4b85eaf3d828c6f2', 1675027061),
(2267, 'baa6041b51aa20ad509014a7db3fd46f', 1675028902),
(2268, 'dc50e113826e598c1df69ef0b42537a4', 1675032414),
(2269, '34f2157b1a1316bdcab16fc0d8d4fcf6', 1675034163),
(2270, 'e64f0a9ba940457e7061e55d3f4a7ad7', 1675038686),
(2271, '4d154cb975d86381837fd29930c082b8', 1675055229),
(2272, '381aa66eae7abe911d7319a69d997cff', 1675056707),
(2273, '333acf959ae139ce0c2c43f1bd9b525a', 1675058225),
(2274, '2d0e4a018f8a1bea1e7d1312c72f7c28', 1675070476),
(2275, '094fb929e63013c0124f63f34075d591', 1675071249),
(2276, '48dccd591cc07505df3f01bd851c44ac', 1675072612),
(2277, 'fb80822df1b6537f218ecda85819e52c', 1675073943),
(2278, '85836d193ab21599537d402b93427470', 1675090502),
(2279, '8cbaffb86f083fcb4c8b0f6a7fa86240', 1675092659),
(2280, '73067bd6f44d8d16a0827dc98c4cd9fe', 1675100065),
(2281, '0b32954df5c593de201fcbdc505636f4', 1675115346),
(2282, '9ae907d1865f401c081418ee9ad4ed8d', 1675115665),
(2283, '1f351e97628fd96f6aaa9159da39e288', 1675115834),
(2284, '7094745475c579d84c4111ea74fbabb0', 1675116794),
(2285, 'bb85c47f20bb00a1b3e89421bd5cc4e8', 1675119931),
(2286, '7e7862acc53a4287f2ed68ef5bdd69e9', 1675119932),
(2287, '7c7bed0988ca4f8dbeacf3b21e86280c', 1675131796),
(2288, '4b398e44f6b9e9c216a3ae8e00c7640f', 1675131806),
(2289, '1bef5499949e0e47c68ee0bcb81dde47', 1675158311),
(2290, '936ea155607cd2dba449e813f9d28a5a', 1675159531),
(2291, '9fe1220edae680d2d227fc24fbafd128', 1675159542),
(2292, 'd2f116204c83d4e4ae38d87c74efc9aa', 1675162133),
(2293, '08a0193bba6b1fe12adc75cb87193d3c', 1675162443),
(2294, 'dbba37113756089b9c691cea263dd70d', 1675162635),
(2295, '0ea4e9f0fb2274fdc4eb77b8dadf98c3', 1675187216),
(2296, '8cfa8f7f06bfeaafe800a38f2d960e9b', 1675193107),
(2297, 'd039a6a82ff963fd26dca92446eaf707', 1675199729),
(2298, '023f5c37825ad9e068136325727b182c', 1675201964),
(2299, 'f7273aebc2cf0deca525293b743bcb32', 1675202002),
(2300, '376473193b3b097b4f3aaeb79341a922', 1675208045),
(2301, '4f486b0d818a04c11a036245cec2456e', 1675210744),
(2302, '149c94149072815921c2c999f7ca3d8a', 1675211298),
(2303, 'f7ab2f1417b1f2b314c2cfd9340a9e55', 1675216882),
(2304, '29bc2764f8d123c58f99aff744364448', 1675217786),
(2305, '46f2cdbd0caa52a7c2c278ccdb392941', 1675226907),
(2306, '76461e0ed5a74b0bb98629737cfaf609', 1675231406),
(2307, '48f59e713b65ade94391fe74cf23c01c', 1675243729),
(2308, 'cb3844696f766bebe93344e9eb20de7a', 1675249497),
(2309, 'a5c50e5fad75fce2e510eccd0f0875ed', 1675250318),
(2310, 'f29e5d1d697a5fd64e2f7ae71870aa09', 1675295794),
(2311, 'd186cdb1589f20d92a47234e9846b057', 1675302164),
(2312, '1e2461123a67f519099c3ad0f877afb7', 1675350920),
(2313, 'bc66dc1b110b9118c5c38ce999be364c', 1675358528),
(2314, 'fd608eff39067c0df5e003b0e571aa9d', 1675358705),
(2315, '6f899329473683b0117ad18484baedf0', 1675360245),
(2316, '40b7f1387b1658b532a343d94a99892d', 1675360749),
(2317, '1e11942b40de876ec935ee7796a3a630', 1675367550),
(2318, '7e0a20a97d570ae2293414276fc84217', 1675369447),
(2319, '7ef17c3b3e640b36f72be87496718e52', 1675426966),
(2320, '9a95d9a3e740158015fabd85e48755ae', 1675444406),
(2321, 'd59ef351db3f6b051f3cccb2887b4fcb', 1675444451),
(2322, '63764c2b742290a5beb4c9a98e915280', 1675447562),
(2323, '6fc15e54ad5a9ef68a70c46d559c9250', 1675447581),
(2324, 'cb57416247b7b949b53e2b137bb8ed83', 1675447601),
(2325, '6cbcdefb78c06b378e684f09ce43dd8b', 1675447607),
(2326, '9956e8fb5d174ecd897ed29182fabf0c', 1675447614),
(2327, 'c0c56d70bf683d735f77b786ecc86f2e', 1675447620),
(2328, 'a5f4e34c0e75d159b28d3dd707178094', 1675447797),
(2329, 'f2c46dbfe959f714f68a5cc848431e65', 1675447806),
(2330, 'b06e6c56c3ab3727d0b007547400dad2', 1675447830),
(2331, 'e44ca029bca1d1494c60be4a648893f5', 1675447857),
(2332, '1774385ddea2a855f28ad56a7a67b709', 1675450829),
(2333, 'bf110a675413c8d78cabb801a769bbba', 1675461275),
(2334, '82432e3599dca349180d9c2e6062ade9', 1675464774),
(2335, '4913aa9af8645c830344c4a8d5b877d0', 1675489998),
(2336, '58e613e042e29695fa513bceb809a9ff', 1675492313),
(2337, '933f8dfcb98884d343ce9d5e9eb4d160', 1675498138),
(2338, 'fd766243d865f53a432799935a19b80c', 1675498400),
(2339, '35778e937144e731e42c6208a213cdfe', 1675500222),
(2340, '1e79fcc92b87ff7fdb22af1330dbbaef', 1675518229),
(2341, 'bcc537cb259d40a27982c4f0f45b6e6f', 1675518230),
(2342, '3b3f9052fccdd7203a98e828e167ee47', 1675526267),
(2343, '9d4ff7acfe2b98e66afc0ab549f25e48', 1675575290),
(2344, '9fe0c4e2b1e10b6326dd9cf7a522e33d', 1675627969),
(2345, 'e189ff6f610ec7bae938e268afcb8f43', 1675671268),
(2346, '08b7d6c296eb94293634c5fd1c499c1f', 1675697347),
(2347, 'c87c3e5639b1ced032f7f83c431a8e67', 1675706309),
(2348, '4859123f988bd3783a6fd93491eb1c38', 1675712700),
(2349, '93189693027e4da45d877467d5324583', 1675723029),
(2350, 'ea5d29da7738d0c05adb94fdf138cb08', 1675732019),
(2351, 'de702052907e8b96ee9433199abfd415', 1675732927),
(2352, 'f9dfc290b51cf8b555e365182a9d92bb', 1675758815),
(2353, '85efb233101ee3fade591f3ea7a1caf1', 1675760243),
(2354, 'd8c23c081dd25eb928ee38d944887295', 1675764258),
(2355, '3536fbaa58dc8794e1a2878f35cede3e', 1675767155),
(2356, 'cbd9be34854cc4ac7675fd3f55b9a692', 1675770161),
(2357, 'a5dcfcb62f1a40d5cec50e9c69f5278b', 1675773274),
(2358, 'c138d3ef9068c29486c0eda9aba8df77', 1675777079),
(2359, 'a6cefde5d85db7954c595e4a34aae3f5', 1675778260),
(2360, '94c36662634b9199b38b0c0cac876d46', 1675778365),
(2361, '688117c8be2fef7b526cf96d45e53107', 1675788361),
(2362, '7180a969e84618c83007e5519810c8dc', 1675794789),
(2363, '908709acb365a39863771f3bdf936ef3', 1675797380),
(2364, 'f381f0676e7374f85356da40b56847c6', 1675801366),
(2365, '1bd897e5520c513242b4bb54736eddb9', 1675803264),
(2366, '5ad03d6fba7e7a74fe467e2d268285d0', 1675804971),
(2367, '3cc986159f332fb80ccb11a4560772c0', 1675807602),
(2368, '7b18ed91be0d090ba271b5868a7c3d00', 1675889742),
(2369, '3a35c42e717a2d4bfecc7eae2758a6b3', 1675895550),
(2370, 'ba89cd4a42f9f52f8fab95545f79ca11', 1675916149),
(2371, '462ac0e1a119b7591add486fb1af74e9', 1675939178),
(2372, 'a29eb6174187c401534cbba480717c3b', 1676022628),
(2373, '61de07f847d463c1e54cadac496582e0', 1676036395),
(2374, 'c3bac7afe147a448aa1bad1e6595e9e4', 1676036395),
(2375, '59a214c0577ba74449593f296463a4a9', 1676088005),
(2376, '4303ef89194626e684e29d5e56025e7c', 1676099114),
(2377, 'a23049470e3a06abde89c1229f10e454', 1676101935),
(2378, '09b87327c18f7d32afbf0cf6a5411854', 1676104686),
(2379, 'b82ac610e7b71ae664ce1702b024b37b', 1676114375),
(2380, 'f0bc310f3c90cffa1adc7f1d3ba76628', 1676116191),
(2381, '41af50a6d53587226b562dbec1a41844', 1676119220),
(2382, 'a0a82608767467c54da92087ebdec603', 1676120443),
(2383, '11418bb2c5ec1186f5a8bc6fed524677', 1676121632),
(2384, 'b522cdf76b922d978cc60d1b64661bdc', 1676122814),
(2385, '1b19d1f06c494b2757bcbc9e9ff1935f', 1676131334),
(2386, 'c5ad3e9319517fbdb8cff453f743442c', 1676134452),
(2387, 'c2d193256105ee0f863f50dbc9b2f3a4', 1676139193),
(2388, '3e1deb90cc931d8f53ef2adb9041ef2c', 1676141295),
(2389, '26a16b65c8b5f47d3f9952dd3d84de99', 1676142907),
(2390, '4b0133073eaafc52bb52128fefbbe7eb', 1676143805),
(2391, 'abede22a928fe34dd7c168e38be39bb6', 1676144783),
(2392, '8034467bb7c7418464280400ee87b96b', 1676145692),
(2393, '04cd25a824e1f900391cc2bfe4f62dbf', 1676146599),
(2394, 'ee31cf8d38f4ce29a9dbe20924630e79', 1676147556),
(2395, '19154bf1369f877ca68d8e3394ec1176', 1676148622),
(2396, '915d74ceb02eb7673282ef843be6248a', 1676149648),
(2397, '899a3e66f26af618c197efbb926dea2f', 1676150106),
(2398, 'c71b9b6d6ecda377486d318c91b77959', 1676150347),
(2399, '18c8e1b69eff3aa59a442933ffbca796', 1676150492),
(2400, 'dce2f5e8af093fc54056bea637ac1f71', 1676150644),
(2401, '8ab72bb668cac64894c2503529763d76', 1676150778),
(2402, '5e5886ee73f6be061966e9462b93f7a1', 1676150904),
(2403, 'efcb0cc3e58a06e5886b62c2f86ddf7d', 1676151129),
(2404, '59cd9f1e29739b5228b3bd500470f12c', 1676151250),
(2405, 'e8ff0d97fa49dbb3beb1e0e32decee9b', 1676151368),
(2406, '1472b8c1d7ada2db4e132ca1615faa94', 1676151521),
(2407, '1beb3144aaa01730c5007bd239298179', 1676151973),
(2408, '89eb9e24081a02a8625e14357fe260dc', 1676152945),
(2409, '5cfeb728b9d2db506d2b42ee23c34ecc', 1676254458),
(2410, '3e3ac1cf3a3b7ebf839504838e63e44e', 1676322044),
(2411, '5b885d6a0b63a3ab4de726d9e2c5f7b9', 1676354161),
(2412, 'f8fc9c6ee5651d74727e355778d4a628', 1676374375),
(2413, '628963899e8b52eede08ce7540ce91c4', 1676374376),
(2414, '5bd529038c13bd4b170e0e5afad62382', 1676406412),
(2415, '86415bb27905cd253925b44dfed37081', 1676488784),
(2416, '3210e89eab6fc8f2ee5438b3ea86aff7', 1676559937),
(2417, 'a7a6114586730cc028aa070e52773cd0', 1676578580),
(2418, '24aa9184e88319635f8399616579307b', 1676600807),
(2419, 'd9bca8da44f6cd85feac7e5dd3c48ff1', 1676601849),
(2420, '8569aed07720994e5bd06da306179c53', 1676603976),
(2421, 'bc18a8a665c18975a91213338a05fa79', 1676608333),
(2422, 'a3c9b7e67dde5255ffd48c0412986308', 1676610426),
(2423, '54e78cd5493b96c44226a85fd2c720a6', 1676612638),
(2424, 'cdb88b7f57c3d830bf160c3efa39fb28', 1676616940),
(2425, 'a0fa177b98401d1009e1dd99ca728998', 1676617378),
(2426, '8deb0e4222380765c9cdfa37b00cbc48', 1676642566),
(2427, '8d8a12aba82c7d023b02ea1f73d54d83', 1676729840),
(2428, '89e163a0553f0df3e71fed1259a4169f', 1676730456),
(2429, '96491335d8b3d86dc3f7cbebc44386b4', 1676851879),
(2430, '55c7e52c7b10f2dd4bb2c2c5548e9209', 1676871347),
(2431, '18cdfad24789ea0bb52a3b3774fad26b', 1676871954),
(2432, '13cda467aaea6c88f3bbcb5684de394c', 1676876111),
(2433, 'fbd9bbea1fffb152360125c4dd132393', 1676878162),
(2434, '0eeeab54cc3432f5063585429d98bb34', 1676879607),
(2435, '7f151718c18949de2235497a72c7aab2', 1676886172),
(2436, '23775b0d2e9b1a6e3f0a444b98291450', 1676888669),
(2437, 'f366bf50bd0912255a9fb1215bffdcff', 1676892619),
(2438, 'f86bf46768dd8ed5c0675e68e56c407b', 1676896613),
(2439, 'e6b5a35b96ab6192752f509ba9153c08', 1676899280),
(2440, '7d6afa4f98dadd5a041f9e7c44c03ad8', 1676899754),
(2441, 'c10e2aa9f3afa800b4777858251cf40e', 1676900486),
(2442, '61338ef637217593c07d326a482929d2', 1676902130),
(2443, '84384ccd4dac3c802c9734974ad459ce', 1676909667),
(2444, '98bbd873124a244357056e10c3a60185', 1676924240),
(2445, '63225a6793c62347cfea33bd4b3b741d', 1676934852),
(2446, 'e18e43c09b3d1f20f7e0f8efe0a45f9c', 1676936484),
(2447, '0721b4575002d395c0d56843f9729be1', 1676939458),
(2448, '4152df0d5f3a172f9a742409b9b9aafe', 1676941174),
(2449, 'b0422508759e6ad19a836765aadd0710', 1676961958),
(2450, 'de2facc32c84609ae9999a793a086a18', 1676963601),
(2451, 'e7bd87c7d663411b56b1b24799a40def', 1676965187),
(2452, 'f4dea1b9a3293cbe6e03eea3f6e2ba0a', 1676979932),
(2453, 'a5367a6153878f4f61ee2494f8e7ed38', 1676982950),
(2454, 'd5ec1d7df2c56a915f093ff927b03491', 1676986006),
(2455, 'a84b69e78426f955a8876861d458365d', 1677011099),
(2456, '8c60db4b2aca49bcc2ff3bee575ce9a5', 1677032259),
(2457, 'a0294eada7dd6030c7e7a7b1e38fb30b', 1677033449),
(2458, '1638ebc9af220d85a8fd6757868c67b1', 1677043121),
(2459, '853ced2023cdd733980777d8573d7f6e', 1677081787),
(2460, 'd8209c850f89283c320db996a815d1b5', 1677201655),
(2461, '057a4d36130aea8a61f525072834442d', 1677305840),
(2462, 'b1c7888bbaa881e7d2630f67bf7b728e', 1677312927),
(2463, '647c95759b7a8896d1984498db2821b0', 1677328527),
(2464, '49726be3a3d716f6fe901b323d4413a5', 1677332564),
(2465, '046b80cfa1115e95db2819dd51a2e3f7', 1677335320),
(2466, '20fd9b1c833a431fa9d062381a447653', 1677336593),
(2467, '017e458e5aedc329f9f0e428fc1d42ef', 1677338051),
(2468, '0be22fb342cc1307b2551768cb90ef05', 1677343531),
(2469, '1ef101411051ff04c8732704fe6e9d01', 1677345858),
(2470, '0a01ae13527107826e61b3273e9b878e', 1677348087),
(2471, 'c4884763192f8b7ad433295dec62d99b', 1677364184),
(2472, '95baabbc3859aa2ad3081a7239ea5a6c', 1677369735),
(2473, 'e1ecba63d24a3aa15b76c216cf0aa682', 1677374027),
(2474, '31eef4ae4ee0e4559c3ffc12cbffdd93', 1677375728),
(2475, '763b8cc7b0dabdca9d666e9c683e4606', 1677376989),
(2476, '5829e4e0688329dddc857ff9facdcf90', 1677379595),
(2477, '3e0f14eacfc03ef867f6c6a4307a16d9', 1677380989),
(2478, '733d98e6b51c191e6b99774ae5ead620', 1677383490),
(2479, '41567f4fd9dcfa6fa947525b6c32d611', 1677385360),
(2480, 'fc7b9e497c0900955cc31abc2659fd09', 1677387215),
(2481, 'b0c8421fc95438ef5014fc23823529bf', 1677389054),
(2482, 'b6ae2a46aa96a4e089e3fed6e75deba1', 1677392647),
(2483, '9b013b154124e6424e0bb4a5c98fce56', 1677395240),
(2484, 'a7ed4d693c869e214a76703a9df3c308', 1677397669),
(2485, 'e500c218066ec9730b9cc985aa35f276', 1677398897),
(2486, '3556fa49dabc6fcfa5b35d61bd28b64f', 1677402472),
(2487, '69f81a77e889573b90634ac9d6aed141', 1677438138),
(2488, '8610849c0f1739baa036ad39157348b2', 1677449817),
(2489, '764b19821ab3aa45a5d6e3c77c06b6cb', 1677451660),
(2490, 'c13808d4ba5d5504891f26aa6f1c0b33', 1677452144),
(2491, '6ff5ca307ecfcfee21bb31e2005b608d', 1677453244),
(2492, '9193e05a6cd25396c6ea0b4fb77ff4d1', 1677454467),
(2493, '739b44761bfc7fd13de74e048b4c6a04', 1677455765),
(2494, 'a96523a9086b9f4e287b8ef318ec9105', 1677456438),
(2495, '9f4bc6644a91f34e5e94fe73dd385eae', 1677457096),
(2496, '4ef88ebf5193b4bc19d47d5d05b27536', 1677458321),
(2497, '97ce9d32c381d6dc2650f4d175329bdb', 1677458956),
(2498, '4bd54b34e8c258c71927ca93eab05417', 1677462420),
(2499, '1386795b5979b7517ad44fcb6a9a475e', 1677464531),
(2500, 'afb30c58871e30b5131a39e4799cd7ff', 1677465204),
(2501, 'a5cd7367cad42ee3bec124bfe51e17dc', 1677465894),
(2502, '86fe03585ddc89c776e6db101280c327', 1677467433),
(2503, 'e0fd65985d79535cc69c8b14e006cd78', 1677468342),
(2504, 'b0ce094c40e947cef4d78a2dc4bcec6b', 1677469259),
(2505, '638a7a0525ea13ebf543bb1ebb05682e', 1677471075),
(2506, '63f03223bf9d6df01c79e06139312db5', 1677471948),
(2507, '92d087e1743fdd57dd0277a271f82aad', 1677472785),
(2508, 'b04a55033ef261a5eac03754f699ba77', 1677472816),
(2509, 'cb25bacd8c425237b643ef27c6b4ff64', 1677473741),
(2510, '13f09b63e7ceabcd4491c8f004da7b81', 1677475939),
(2511, 'd69c98c512ee3e494641da4313a49454', 1677477303),
(2512, '85a8ea8a3f7140d6ae75769972e21f72', 1677478824),
(2513, '0ed0e5c5953ab18ed5fb088b50271c28', 1677480158),
(2514, '53486b1f7140fe99f8b05e91f766ca72', 1677508231),
(2515, '9114aba55238500abaff8a705f14046a', 1677530993),
(2516, '8e1b9267757fefdf48d139a147e8972a', 1677554820),
(2517, '8b22ca84c8b32b448d1c95e01c4cde78', 1677573216),
(2518, '5a5e19ab4575efa0953effe6ebb51b12', 1677603058),
(2519, '0dd9282a852e8633311c21d37cdabba7', 1677603061),
(2520, 'b915ed45ac9eb178eb292df269516588', 1677624408),
(2521, '5c5054788b90be4ec16edf84d8c14f52', 1677651788),
(2522, '99dca5753c792b83a587e9301eed3f3e', 1677679495),
(2523, '74a9306651c6a27a2072bbc903b0aed0', 1677685673),
(2524, 'ba52de786d9d8554adbfb021b32b1d1b', 1677710660),
(2525, '28f5631b99312a0e461b95735641976c', 1677808458),
(2526, '81dc8addd3960c0e5f53f13c57338378', 1677886566),
(2527, 'ff2b84c2c44a1c78b9757c83a963f6dc', 1677905615),
(2528, 'ff10283fd0a7361bad9131b62d3c83f6', 1677912043),
(2529, '587159ca503288dff8268977482485e1', 1677953355),
(2530, '2234b67ad365fed95c10bf57182e131a', 1678058461),
(2531, '568a47bfaef780da58db86d50ca2e707', 1678127066),
(2532, '381fa9dc840dfa54d70730e4ce7883a8', 1678142530),
(2533, '3eafaecd7f5c075b6abc657ea8140ada', 1678174598),
(2534, '2828e4de201aa143cd75651b96636dc4', 1678183090),
(2535, 'd3e06c21c5006b1e69cb84d0b5215f1d', 1678190256),
(2536, 'fdf318e7c04df9545f11863b5512fbf3', 1678207151),
(2537, '1698523c694188281cdcc08d5f13c0ec', 1678216518),
(2538, '47ebddad4c924f02a97774e1d9c8744f', 1678300720),
(2539, 'c39ffc087deb922d3aedb4179cc2cdc6', 1678375118),
(2540, '48fa1ef7a756eb048480438385bef7f4', 1678435014),
(2541, '2ac8034e2cdefef3c4b35f93faa9efb4', 1678435015),
(2542, 'a02040deec6c5b6aad72f7afaaed52e2', 1678451070),
(2543, '2f78a7779d091e27b2c7bc74766e2926', 1678464697),
(2544, '00b06dcecc8189e7431ef102bad2aabd', 1678467877),
(2545, 'ac8269c58863d577323e50790f310fef', 1678471227),
(2546, 'c6585ad8704e6c04acd8a6e5bab05778', 1678474694),
(2547, '4c39dddf48ea0749042be9d58138763c', 1678476350),
(2548, '88cfb4fa57e2de235d5e71987418945c', 1678478715),
(2549, 'b2b0d0ae59c6609a59541d88ed051bfe', 1678500656),
(2550, '0cb1e8106f8c48e83a50f56a6b96210c', 1678565688),
(2551, '6f000372f69aff943933a8b71046bfa4', 1678582632),
(2552, 'ca7589f54d75f5ba7302952b5fb99b1a', 1678582635),
(2553, '5ed9329dc557ef4368c0fd6f0196c76b', 1678582638),
(2554, 'e94bac4e974eaea9872b79b686a133b2', 1678582642),
(2555, '12a00cb2a7fb165cd08d0b79e9a1cebe', 1678582642),
(2556, '0734bdd4100f101820be59f10bf65170', 1678582649),
(2557, 'f2556438be8cb53a4956bba975ca19a6', 1678582649),
(2558, '61737407fa6e93edb42dca6efc7eee68', 1678582649),
(2559, 'c329819e6a75cb9185ab0f388c9f95c5', 1678582649),
(2560, 'ff95dcee26a1b5d8388cfac948ae22fd', 1678582651),
(2561, 'aae712c3310b758516e87bf23a0ce1d5', 1678582651),
(2562, 'a1c6d67ae7ef5b08c27566c4d2bc80da', 1678582651),
(2563, '25abe82c7052d4aaa7cccad5bce3826a', 1678582651),
(2564, 'c53b8b08b1ad945718737f2541fba6d5', 1678582653),
(2565, '2392bebf37c56be0009795749916d75e', 1678582653),
(2566, 'e9c8d71b4134446d4a549523d0eebbd6', 1678582654),
(2567, '7bb40f44152ec8fe6ea4d1e95b9ef288', 1678582654),
(2568, '4bf8fc383f03961ff2c42fd4064c5ff4', 1678582658),
(2569, 'd03b0576d9ce0169d51349fbd645c127', 1678585316),
(2570, 'c15d53b94640d1797c7a43c737c4c472', 1678586812),
(2571, 'fc6178d11569d1a4928f4476dc7dd5f8', 1678586812),
(2572, 'dcbbb6264338c591583a25da2d35f5b8', 1678587179),
(2573, '3aa0be19438ae18efb9f7f0be2ca1147', 1678587179),
(2574, '71abdc966746af10450a99f9c6366de0', 1678587955),
(2575, 'c0ab95811f264e86ed2e76e65a54febf', 1678587955),
(2576, 'a86709d12e919e4f7c029223d0088d2a', 1678588471),
(2577, 'fb9fcce75c790c00c97cf5d1db9bf526', 1678588471),
(2578, '7401da600961a27e50c208c7c3ebb97a', 1678589767),
(2579, '6141240a3d91129e49f0dbacc12698e7', 1678589768),
(2580, 'd937a29af4c64a726c2df2284ed49a84', 1678589774),
(2581, '2aa3fb4ea7039a0884d979b9f192ac19', 1678589777),
(2582, '9cd4b64fedf841c8a4f6d23e8195c629', 1678614077),
(2583, 'da2b161f91e72cb8ec8ad740f97f19cb', 1678614084),
(2584, 'e542e9bf17f316bab18a33d8c9a3320d', 1678626352),
(2585, 'b266d15e11c460b121ecf3aab52e83e6', 1678626400),
(2586, '75958ba65aba12279ded6a7c96a83b4f', 1678651577),
(2587, '40833f1765a7963142ff18b375af259d', 1678651577),
(2588, '88684451c1a3155c27c9f7bf61c2a27c', 1678678396),
(2589, '6ff88c61723504df277a4fdc3bc203d5', 1678678396),
(2590, '6ca094816bdea12d5c993cab2c49df53', 1678693634),
(2591, 'd97e11ba8a9f40ee9773f4b5bf6e4d9f', 1678698370),
(2592, 'df4c219ed6357bbf1a91f790fc4301d7', 1678720199),
(2593, 'b9e7451466ea3cd16c5fa662a2e0b257', 1678723508),
(2594, 'cf9e1128d39ae4373d574232a4d113f1', 1678726560),
(2595, '575f541f3a6c67ddc67a88c736f264c6', 1678728011),
(2596, '92a9850975ec901b639e3641dd7baf50', 1678729325),
(2597, '2af9ad7dde5e677fd63a54bb7531cdf5', 1678732626),
(2598, '69034a8cc4fe0b8d970558f5cc8749dd', 1678734397),
(2599, '6d9fdb2e73aba62b324e866f7e6d64c1', 1678739067),
(2600, '71f8c1554a7ac773955b3fbeff46a248', 1678740730),
(2601, 'b0139c58efbfb80bf339d9d2e100605e', 1678788021),
(2602, 'f36083c529fc5653f4861316a94b4d1c', 1678789209),
(2603, 'a80752c1ee0fe241dccc793c824ab6de', 1678789754),
(2604, 'dabfcb0bf618539225c94095072534ef', 1678790811),
(2605, '7e914ca1021081ff15961312c0df3ccb', 1678791511),
(2606, '7f549a539cc9ba6380d552047e7e9403', 1678794975),
(2607, '81270ed5e0129b14f87f9a9c0909b2a8', 1678799198),
(2608, 'fdbe595a8c59110a8fbbb73fdef269a0', 1678799200),
(2609, 'be997a40e098268ab33771adadc2f738', 1678804554),
(2610, '87efde9df08de66b409d690aaf3673e8', 1678808448),
(2611, '2eddb6f51460327364b394b574ff5e18', 1678808867),
(2612, 'ea2779754b99a7261eeb144420f1fcbc', 1678821036),
(2613, '90d968c3fb6a334120f03171a1587fad', 1678838024),
(2614, '2cd5a494a97519185fcea6af52ad3ec5', 1678838869),
(2615, '746fab06c2623c966d3b34164abb69cd', 1678839650),
(2616, 'cd414e3bea20b9c677b209eabc8a014f', 1678840838),
(2617, 'd0b30f4011fbb0bd246c2b46e8b34c1b', 1678842180),
(2618, '1feb91b2363b7f5402c58fa1252f195f', 1678843507),
(2619, '3e1bdfa7c1b5fe7aca2e7db1b1cb8a0d', 1678844802),
(2620, '9f0e34be58ea47a20539a3d6ba65ef43', 1678850159),
(2621, 'fd8e80a405b0a03f7c046fcad967e9f9', 1678850571),
(2622, 'ff48edf33275bb1b8b28e8407253aaff', 1678851024),
(2623, '56d4b4082fa3677ea82907c26e52ed21', 1678851523),
(2624, '88bec1848ee354b7c8fe22e58625acc7', 1678851990),
(2625, '8e96da35446b7fb4a04d9de911e86427', 1678852465),
(2626, '87f6f7f7b7a039011751287b9102ca98', 1678852963),
(2627, 'b7a04b94bea9fcb2eb38452b5ba524c7', 1678853446),
(2628, 'a443788501b9ceeabb3a3b111b2453b5', 1678853895),
(2629, 'dea3953d4e7361c8bc3a3ee07f7db574', 1678854312),
(2630, '009e8234973a7f2a57f5a59ffe15da18', 1678854721),
(2631, '35807f67a36ff19f148ac1875346d70a', 1678855119),
(2632, '3026d52cea688a3aa13ae68eb7b51f6c', 1678855508),
(2633, 'b245abd863355b47bfbe5672936d78bf', 1678855915),
(2634, 'dbd569bfe766bd1d4e4234e2e3e641c1', 1678856360),
(2635, 'be62d5d619a0c05b80aac72d42ec34f2', 1678856774),
(2636, 'b441d26e34ebf99284ed091f993c5c28', 1678857183),
(2637, 'ffbead3f8f7ab8fe8aa635404a3fa1b7', 1678858059),
(2638, 'a94eeb32217eb1854727f0a7d5ac8c0d', 1678859003),
(2639, '2e1909f214ed210319a95af03235d5fa', 1678859863),
(2640, 'f23054131511f39241bc177180c0da03', 1678860680),
(2641, '52e0f5c063db90129afba831e89adb35', 1678861374),
(2642, 'bd42b6ce2898088e2e5ff540432573b4', 1678862071),
(2643, '5a46894274529cee85e361ce1f805eeb', 1678872351),
(2644, '4740cb3b7e26331350a7c3cd77c9aa1f', 1678878082),
(2645, '518952fd065b08ce9462a30b1b5b588e', 1678883354),
(2646, '2940c277ba3e2040a6ce9dfe1aa7b59e', 1678884841),
(2647, '8a1b891b40a12558caae9dc883efe177', 1678892705),
(2648, '0ce6858addaff025ee3d712f6e86a6d8', 1678896626),
(2649, '027d0e3943537df97de2f1a0ea12ba92', 1678900972),
(2650, 'a21d737e66361544249480054f844697', 1678903682),
(2651, '27e3938f78e36316745efc4113444a68', 1678923402),
(2652, 'ca541899994767761f07d6abb91d65a6', 1678935964),
(2653, 'fe0379fd62ddd400c29268d107926818', 1678941677),
(2654, '2082433b787cba86c8682b45917dabfb', 1678943111),
(2655, '705ccab56bb2bd69bdb891aa7fc5f3d8', 1678943918),
(2656, '052ff833fc58890bc83c9e4bdfecc124', 1678944659),
(2657, '3c15d3a5ca9b81cfb2f66e213f98bd0d', 1678945356),
(2658, '87b44f72b50d4ea05b640794ccb41e13', 1678946865),
(2659, 'cc7c7ac4ab50bbd9bc23c9f42f2a6579', 1678947653),
(2660, 'a572ac1910f21870a16ce1c3009a0ed3', 1678961324),
(2661, '119b38e73a81c34a0b240a264cbfd1b5', 1678963767),
(2662, '4c8c314bc65bebc6fa8a9941bde7224c', 1678966808),
(2663, '7173b8da1bf1bee47fbc7df219b5dd50', 1678969867),
(2664, '13c4d3e01924684973266ed4ebf030f5', 1678974244),
(2665, 'a8e8a1fc0b84c59abbe70522052c5b33', 1678987157),
(2666, 'c57d9c06254250dde69b733a6c26e15e', 1679061973),
(2667, '627a814416adbaf21e16ed67287753cc', 1679107410),
(2668, 'a3b6606ae569d55bd95a30fbaf0282f7', 1679127968),
(2669, 'c8e9445186c56f50413c0dd931e60d42', 1679147405),
(2670, '37c51db5af564f5be0024e6051b1192a', 1679250227),
(2671, '2cd40dbd81248fc54e878fc862a4673b', 1679315484),
(2672, 'a75b9fc95a43832c7280c4635bc4ad6d', 1679327319),
(2673, '1212d0ff14d29c781862ee6b52335806', 1679347390),
(2674, '3d5eade885feaf95ab2619d7d4eae83e', 1679497096),
(2675, '8f20ee4b399e25f155b99dd0d01a2837', 1679514950),
(2676, 'd70e59c722f2d35cb29d85e3adb71a71', 1679568186),
(2677, '74a2b3f35f9f71f3bc87f2196ce0df43', 1679571197),
(2678, 'f1d142c3ef2a4bf24fa9a060eb892804', 1679634837),
(2679, 'fbe44fa69d4ffb1741722d3ef4149333', 1679654382),
(2680, '8c639c7f586b1241217a90d4b0787e52', 1679688437),
(2681, '5925e80de39aca366c9907f13c3a3d22', 1679688486),
(2682, 'e96c3c3e328442cb1b2fff4bb2d33a22', 1679745241),
(2683, '721f106225db9cca4ddbff625445a9a7', 1679763594),
(2684, 'f3c95059b9bd444e57eceb0405d9b215', 1679782652),
(2685, 'e1edab1e538dfbeaec620edddffd1a9c', 1679862719),
(2686, '9afd1f56eaddd880b468626ddfc04c44', 1679951111),
(2687, '71c4629a35b994b7b88a95489f6a1f56', 1679988110),
(2688, 'd3b81079a4845509b3f48edfb69b4550', 1679998392),
(2689, '9f66ae13e3350967233764fdfa725532', 1680010928),
(2690, '0bbf23a034330e435fd0501dddc625cb', 1680010928),
(2691, '8ce1916e665533cecb97e337ae062d78', 1680015686),
(2692, '6cf26b30dc16d5e9ef1ab09d0286a2fb', 1680024429),
(2693, '14d3f0924d6f8201c2390147570c8085', 1680043106),
(2694, '0bc7408223cd99c25685eb25de5ec83e', 1680044559),
(2695, '407c59a81279736c12909e1b684fa7be', 1680106924),
(2696, '93b8bf4348cd19c33e7c8620167f9342', 1680109300),
(2697, 'd4d976173a4fb606fce84292b92f4838', 1680110481),
(2698, 'ece96e8ccc50ec08f41d059caa02109f', 1680114407),
(2699, '4a70c464b44f84d5c7f45ce95ef0703e', 1680116320),
(2700, 'ddf63feb5cdabf83939ffb77c33b2490', 1680118227),
(2701, '03f740bcfb73cc2bfd00e52f5f6010b6', 1680119232),
(2702, 'a4ecd3d2d94ebce493fde43f04728cf0', 1680143855),
(2703, 'd26ac5eb59d961b9a7cfbbe7b4d8758d', 1680161287),
(2704, '963c7b621f98581cb365d6eafe017dd8', 1680161288),
(2705, 'c421a304613e2498ebcab3d3f800397f', 1680161784),
(2706, 'b7fdc7b89ec04dcdbdd0956197fdd485', 1680161786),
(2707, '4594e03df63e306a41beb92c342b5d24', 1680174166),
(2708, 'ff7f9f29794d6ea5725cdfeac51f3142', 1680209248),
(2709, 'e7b2c3f94304f8f29570dc0ec894e144', 1680277634),
(2710, '46ad2ce2b44ed0934a006176c0369ece', 1680282285),
(2711, '4984fdc5b34ab9142221aa615c05c706', 1680283857),
(2712, 'c705d587326586c940421ed190cf31c9', 1680286632),
(2713, 'fb6cb8950b77cd99bd741ca6f41a7f0e', 1680290516),
(2714, 'fcea787ba0e905563c6e30fe89c0e810', 1680292269),
(2715, '3d2b81047132e66dcc614d0394a01483', 1680293006),
(2716, '40236d5d70765fc6f05e5928bea07e06', 1680293803),
(2717, 'a597b3e21c649b4c94a4d1800e83ef6c', 1680294585),
(2718, 'ad5fc1bb3edcf6dab68ff7cc139533b9', 1680295503),
(2719, 'eb279ccb6cfc8802265e84138ad58ea6', 1680296400),
(2720, '0774c4f8b70d363178cfc890cb9d7141', 1680297344),
(2721, '614660ca41bec02a6eaa64d136c49b03', 1680300969),
(2722, '0647607d459b6eceb6ec650faf7b3ff1', 1680301440),
(2723, '0040bfe17ba7cdab7bad19405913a048', 1680301956),
(2724, '4670ab13d57ec80626df9d8c1d48be4f', 1680302418),
(2725, '0a277c0984f69a34fde3cfab316450c7', 1680302825),
(2726, 'd606686912a6386fa191f78db1161c42', 1680303184),
(2727, 'd722d94e43f7166b299c50e03f9256b4', 1680303564),
(2728, '67ec36eb9952a64f04af0446dc0adbf2', 1680303998),
(2729, '2ebc12f79b44002ed71bfcc36b8cf0b4', 1680304459),
(2730, 'b3339bb63f3af4d731a513d06a3c0dd2', 1680305654),
(2731, 'c42c1650622dd4283dbe575e56f309a3', 1680306222),
(2732, '778e083393876b5715c204055ffd52f3', 1680306913),
(2733, '5c120da9ef57bedfe447c0ce47eeef87', 1680307425),
(2734, '7c7a1c7fe05581423edcfe4713c74ae1', 1680307878),
(2735, '39dee197a89c4dd855b40b15f443cb2e', 1680311782),
(2736, '09d5755d11503c8b8a54962968d5eb08', 1680339013),
(2737, '9bf33ce2ba9070dcc8264e3794f933ae', 1680343636),
(2738, 'b5c070c8e2a34bf7945ffc8a3491780e', 1680345338),
(2739, '1b66933e25c65b451030ae9c19c271e6', 1680349259),
(2740, '7e902a4c503ddc306ffc6cf702093b3e', 1680364568),
(2741, 'ed62b76fc12132d14063d42b3d387167', 1680372076),
(2742, '60fe0efd2e3f11ca0e2212f5d61098e5', 1680375060),
(2743, 'f5c473e6e33e0410a80d0cd40dbdf286', 1680393582),
(2744, 'f3cf8711c611d692fea92250b542165a', 1680409609),
(2745, '9d5c1b5c9e87356dff1c6ed899ee0fe7', 1680410965),
(2746, '33761c8c5481f7d23a81fd739920da18', 1680454656),
(2747, '0da06b0e48cfa00bf7a171f5f8b7f8dc', 1680539347),
(2748, '65b86faa3f4f0cce86e981ac2b96cfb0', 1680549708),
(2749, '8e74a4a0fe6fd7fa31f4d99302dd661e', 1680577413),
(2750, 'f5c2a800e4ea831f89cd8059559d3d1c', 1680581200),
(2751, 'd59bbbadf157640eeeb31a263013adb4', 1680584335),
(2752, '80ddc1a9d152b7dec73770a8035bf127', 1680585426),
(2753, 'bc81dec83d0a4f3e52a87d207e6ec362', 1680591910),
(2754, '58df8013d6f76c78fc4625e02a127d08', 1680593389),
(2755, '5286c070cb9df37c55865d7bed1ebb08', 1680594982),
(2756, '6d352f18f7fbc83aa52b379125d6a4f6', 1680600432),
(2757, 'a32822384c426bbcd133e5ad4176ff1a', 1680607562),
(2758, 'd992ebcaf3114623a238a2e4baba1f62', 1680611889),
(2759, '595837155701a2bc9f7cf87379e87fac', 1680613566),
(2760, '3abed078127ba2453c6ddafd10205f68', 1680614882),
(2761, '019d4f808b6abc97a3782feff4c8fe62', 1680616059),
(2762, '995a048fc092448ae565a9543b3e3063', 1680626892),
(2763, 'e6c8d4860d4ffd48de96824e5aba3924', 1680629533),
(2764, '01881022ff88afb4c91cdedb093298d3', 1680635746),
(2765, 'd9d67c6dc2ad27cc24770d5b34518aa3', 1680641223),
(2766, '93bb74837ad82b89283e58817edb34c1', 1680699282),
(2767, '70fb479509f0ab317131d3277535ad1f', 1680700492),
(2768, '0812db0a83772952bb93f4df5a448439', 1680701603),
(2769, 'a9feae8d6d0ea5ae1f584b385eb4a87c', 1680703701),
(2770, '97e5bc23895db30843f299583448a00a', 1680706448),
(2771, 'bdadbdc92a439b0d172330db29faa1d6', 1680712551),
(2772, '673756ac0f01abeedc070a9d3ff6c507', 1680712551),
(2773, 'e2d1f629f9c5b139df8662fa03a55a9d', 1680712551),
(2774, '5ead625ad9a1b7d0492b2a8201485f2d', 1680712551),
(2775, 'efe0d7f50e7854ce376d90f0fdbd62ca', 1680712551),
(2776, 'bca11797204297082b899a145737ca33', 1680712551),
(2777, '878d126f62fa9fb9cf57f5de4da44cf6', 1680712551),
(2778, 'b59428f55029796910b53cbc5e49da07', 1680712551),
(2779, 'c56b58fc2e59581550ef36fe534bb4db', 1680712551),
(2780, '9763d4f9b375459237f1ba7d58152d2c', 1680712551),
(2781, '41540d28e24b229f17548477df4dc9ad', 1680712551),
(2782, '5d3442a28ecd748b0ad5670e5a8789a1', 1680712551),
(2783, '5d1056efad5c4016f648e7d00f3517ea', 1680712551),
(2784, '30aa439551ce0a24a7ed5372569a936b', 1680712551),
(2785, 'd80da85b3cc3104b3d960129484d9481', 1680712551),
(2786, 'a6249156e226f9b33e8b14d7acc0d003', 1680712551),
(2787, '6f4f2ed8799d1ebdc68202500e5530cb', 1680712551),
(2788, '55984d8c8b89a9c5b7baf34085a67483', 1680712551),
(2789, '3484b20c9041efe67767d44c9a6c51a6', 1680712551),
(2790, '9eca1ca4f033b70976013ce701bf8c88', 1680712551),
(2791, 'ac1d23448534559229644686fd5659be', 1680712551),
(2792, 'c58dc68920da87d78aec379508ba565b', 1680712551),
(2793, 'a83fc8532049db16b3ed90e710447be6', 1680712551),
(2794, '77db95bb8b846bf7f09287067b37d8aa', 1680712551),
(2795, '6aa9afce2341f0255e424c161eb67e2f', 1680712551),
(2796, '68def08d014c9d6ff08ea43eddc00153', 1680712551),
(2797, '87d90feab215aa5d49d89bad701814d9', 1680712551),
(2798, 'd44ea6b5241371c2f6959011beb2ea48', 1680712551),
(2799, 'd63fbd319caf2075022c73ef769ebbc8', 1680712551),
(2800, 'e561c51bad038a0eb0e06bd2b3d56035', 1680712551),
(2801, '0cb0a56db5c548ce1a43476172cf67b2', 1680712551),
(2802, '23d6068ae918e32d4e7ef56c70d4d856', 1680712551),
(2803, '32fbd3b6dfa4cdb76c168e0c7430730d', 1680712551),
(2804, '4c6fc8be4170c527e066f79e7bd35826', 1680712551),
(2805, '16413e576e14b73dfa2ea1d9c3c12b90', 1680712551),
(2806, '71894267a3012ce070dfeca5ab3ed004', 1680712551),
(2807, '72ad6ca703051dbd6809fa6b50326230', 1680712551),
(2808, 'cbef4e4a8e63c34525652d4e7cc29241', 1680712551),
(2809, '9b1bec33f4ec9b73ec9815c0e98f59ab', 1680712551),
(2810, 'b78265b3d2eaaedf2e44a94398cd5a39', 1680712551),
(2811, '4f3e22f41d81ff5a27da742e817e0369', 1680712552),
(2812, '8357fc7cc541590a6575fb8a948c3773', 1680712552),
(2813, '0fe922d4ca96f4b28264d14c85101900', 1680712552),
(2814, '80ae99a397a1d04b4cd8ca391ff71086', 1680712552),
(2815, 'bc0eaa142c0a29dee11c817134b797ee', 1680712552),
(2816, '1f77a1b39a5331cac9835606462318ad', 1680712552),
(2817, '1c3ac742148f1f38bec09c3d4937c47f', 1680712552),
(2818, 'ad78eedb6c6a2ac97eb98ff4cc1b54d9', 1680712552),
(2819, 'f29cbf0713fc7a550921ee6d0f7a6f3e', 1680712552),
(2820, '261191983248be0975cc9c593baaa20d', 1680712552),
(2821, '735bc2c9ca631f47627b7478a75dd090', 1680712552),
(2822, '0be5ae07b99adb66998bb3b655904ffd', 1680712552),
(2823, '6ae497dce882bc1ebe74b3f7928ca084', 1680712552),
(2824, '1d97bbbed98455699a95de33d1e85dc2', 1680712553),
(2825, '32165482d2b9b427170ca13a20c7fb1b', 1680712554),
(2826, '4490e075b25d99be562a9ce433ef5024', 1680712619),
(2827, '863cb9b4fb74779818219e0b1606c59f', 1680718093),
(2828, 'c1f7da38b8151ac371ffb7cf0bb1ea30', 1680720447),
(2829, '3b821f5cf05f4347f08a7c7db330d133', 1680731617),
(2830, '8c52bd0a360d6a10135475ad8c981b98', 1680735715),
(2831, 'cf5b7ddeb2270872010aa5485e5ed3b8', 1680758817),
(2832, '3f718d731d5639dacbde52aaebeb5d99', 1680764173),
(2833, '072216029a1aa4bcc8291fc59a345149', 1680764596),
(2834, '09857ed38075cf94f58b3301be67aaa9', 1680766601),
(2835, '177a9990daeccaccf5d00bf79c58ccac', 1680768491),
(2836, '104e5ebf95a7cfa28863e46c44beeeab', 1680769697),
(2837, '33f848bb24fc5844b8a84bbe7e0feb6f', 1680772308),
(2838, 'a26de3f6e5bf5696a8076c0131f2530f', 1680779406),
(2839, 'caa8b4b60ce07d69ee25012ef929e248', 1680796675),
(2840, '8fc2b0491dbb8a8895fb82d763827146', 1680801027),
(2841, '2c95fc742781db666e7fc7e5e7eb430d', 1680801205),
(2842, '439b5375adf525d51aa690b8d02e497c', 1680801777),
(2843, 'f05e211fecceaff275604885749b05d7', 1680804019),
(2844, '6c750fbb6cefb1818cd966964dff78a5', 1680805395),
(2845, 'a9811fd809e21c95a0d37dc23352c135', 1680811904),
(2846, 'ef46b8615505aa916c11b5959280cd5d', 1680829413),
(2847, '2b9cb07769e5ad4fe1b8fd35e1a14d5c', 1680837939),
(2848, '515eb5cc3d2734189c056ce68c1ad62f', 1680839996),
(2849, '70cdc60b3565c28ff1d8e68f137ee6bf', 1680843654),
(2850, 'b80b87424e70fa3f9d5da4ba68aa6501', 1680850132),
(2851, '3498c55ae9e5747902e23557c71bb4a7', 1680878553),
(2852, '4598d02d0aae6ce3f87482ee322c3c50', 1680881545),
(2853, '059160fa519557e324d8161299560e8f', 1680893520),
(2854, '91d8fa8fa816dd7e3a33532dfd9e3101', 1680910365),
(2855, 'd6c93282f78d2ea2eb69836b3f900935', 1680918361);
INSERT INTO `total_visitors` (`id`, `session`, `time`) VALUES
(2856, '3056cd6bd214ae168177fc1bf1744847', 1680918507),
(2857, 'b6d968e6bd7cf104f8a9a72243ab9dd6', 1680933995),
(2858, '12c86c1d152f781e705915bc4b2eb9c7', 1680973511),
(2859, '19106c86cb7ebd3ceb8d57cef34f6fcb', 1680986496),
(2860, '3985ad8c6bb04ca4e9168623169f6de3', 1680993245),
(2861, 'c0d28bac21d198f42e2020e16c07d7a7', 1681007013),
(2862, '3e64c06bc459a14381f664c298af95e8', 1681008545),
(2863, 'c9e02b0a5cb0d086beb51cc208d101e1', 1681032125),
(2864, 'f3c0b50858cd90d7c8008bd9b34eae8f', 1681044742),
(2865, '8e1993b76fcd32da040f180de4e230b9', 1681051450),
(2866, 'dc0dc6007f9d3db1463b41ed36b9eb29', 1681063796),
(2867, 'f3f9f12fdd88454cb9d25e7f4a41a999', 1681067982),
(2868, 'ace0b71d15183e22afb0ae1c310b69ac', 1681086441),
(2869, '404aff7bf9a866cc9e2847d9b7fee2e4', 1681086802),
(2870, 'c3989b903d5e73ec8284b82e167bab36', 1681092216),
(2871, '951e57051550adb8c381252353e8912b', 1681092675),
(2872, 'ac4d9c27fc42c1aea4d8d17a433c4b58', 1681113308),
(2873, '78cad1bd24eef112ba4e9b63a70cefe0', 1681116612),
(2874, 'bc7898aa396993db9fd12b62f0823bfd', 1681120669),
(2875, 'c94a9222ff9938c903137ff403d9d5a6', 1681144221),
(2876, 'fc411c9d538be0a2a682f75b1f27e8c8', 1681181881),
(2877, 'e9f267a1dc760b5f47e6487b77461a41', 1681209824),
(2878, 'cd89eca6dd30ff31367f48ce8361af6c', 1681209825),
(2879, 'daf16af7832103f1bfef40ce2762e7f4', 1681223110),
(2880, 'd8ec7710502180ea2be7b6ac46e4f0e4', 1681259652),
(2881, 'd58d6d4d0d3747ae9179b6c52e703e58', 1681266401),
(2882, '4e0b3caaf551592f472d0891fd4977f3', 1681270324),
(2883, '18f6b13a891f24ae5f069eee1a8c9eef', 1681289452),
(2884, 'a9b9d47efd35752f70a65e9ab93834ea', 1681307733),
(2885, 'c5472a34b0234fd0d52f7837e852275f', 1681332669),
(2886, '670d220efc6ef2240564fbda9d1177ae', 1681348671),
(2887, '266217cb94413275c467a79f8d9734f9', 1681377322),
(2888, '2248f2aece9496d379e836cec03d6eba', 1681378437),
(2889, '4247f27e1e928f3d117e0c4fd35b6742', 1681453004),
(2890, '10aaf17a83f69321551a1274aab05bfa', 1681455346),
(2891, 'e8dc5fca727aca6d292e346ab66e43d2', 1681457712),
(2892, '96ff10c884db7672edb50c115768bf96', 1681459042),
(2893, '8c27e7e1e624d2c693538e89840a445e', 1681460020),
(2894, '6c6b98582c11f7397b3db8cccd807784', 1681462703),
(2895, 'a8dc59283fb1f27b001ac61cca5ad031', 1681464598),
(2896, 'aba073288fe63a0b15ff8a5188787310', 1681466576),
(2897, '1357c775bc62ccaf35a01c146369e586', 1681473513),
(2898, '6d14d5998d3d93bd932f247e4f74ec28', 1681479408),
(2899, 'ff6bcb1373ec9db12baa38c562a8c66b', 1681479410),
(2900, 'cc2f77abf22fd0620f7f3ddc4b2ca0f5', 1681479413),
(2901, 'b341083883e5127ec6218e9347fa6827', 1681479415),
(2902, '8c0cd209a619682a9c2f709e472e6a0a', 1681544297),
(2903, 'c346ac59df36b1f663eb763eae0d7395', 1681544298),
(2904, '9b6e68c7006cde47f66d4bc6f0d75cab', 1681575102),
(2905, '11bad174e320737ea79d14ad2860b905', 1681582152),
(2906, 'fceb3c88270e63fb5c9a82949e98146f', 1681704024),
(2907, '4b65328acca28a0dbf28d753fc1bad19', 1681743866),
(2908, '788ac46943a76873b84e4876f427af10', 1681759577),
(2909, 'e029df65385556270fc48bbf710c9c9d', 1681762571),
(2910, '9b99e6c53c58b68ac268f64270d7fca9', 1681765875),
(2911, 'f6b59e7a72ae850c21d3079598e5418d', 1681767641),
(2912, '44ef412ab9c398c79523602c8f9bbb81', 1681769434),
(2913, '5653e2827a6ec1a18419172f7f000a81', 1681771238),
(2914, 'a1c658cdf2456460fedce7a9b572150a', 1681773066),
(2915, 'ae506249a3db1838c89a840601cc942c', 1681773723),
(2916, '89268e7971e979bd3609ebfb86894258', 1681774370),
(2917, 'bb60d976c5e338195f4d4d4fe31ec0b5', 1681775002),
(2918, '9a19e5ff8f0b16357e485ca46214973f', 1681775658),
(2919, 'e31524017df155a94f1e52f46e38005b', 1681776327),
(2920, '12a38eb29aecbfedfe16e1ebd40964c7', 1681776985),
(2921, '9d0312476464f5d27f6a36e189c2e22d', 1681777642),
(2922, 'b06ada7e1a28d013871a94f1279e4221', 1681778291),
(2923, '72788a55284c6e3742cda3f1efd9e7c3', 1681778963),
(2924, '3560ca35e61ca28bc596490d107f85e2', 1681779629),
(2925, '2297115cc2f8966c1417d2f4e64d7045', 1681780285),
(2926, '7cd5928993384b86fe4eb4c10a7e593c', 1681780931),
(2927, '8c1acd6194e9ff7fff7adef2bd4c999c', 1681781584),
(2928, '7dee66fbbf8aa7ab535b5d8c95437a77', 1681782897),
(2929, 'd1eaa712df1886bc12e9710945cb139a', 1681783532),
(2930, '00d34e55e4a38a197de929eb27dd166d', 1681784190),
(2931, 'a116c83acac1aa2e7d4916a1e2cc408f', 1681795768),
(2932, 'f2dc15edcf5211667fbd24ba9dd447da', 1681822419),
(2933, '1bc943fea5a48f7542c9458e8ee959a1', 1681823115),
(2934, '8997a03bd4d313b2c356b21c528f99c2', 1681893313),
(2935, '1ae4f8e25e12f0959c10bf6abd47df82', 1681931749),
(2936, 'ae8411e94d0ce51d662c898c1e624e95', 1681932571),
(2937, '143d6df0d21ef368aaa40144f883ad7e', 1681975385),
(2938, 'a942a0c79c8f897e5d2f4716c4f45dcb', 1681984979),
(2939, '599aa5426f69b2b4fd4ea9f4575e7738', 1682007353),
(2940, '0122bf557391f948759ef5050ada17bf', 1682095903),
(2941, 'cfdac29be2244311c146e1b8af17acf9', 1682141025),
(2942, 'f9c112d9172ff86cafd719ef06955e1f', 1682179516),
(2943, 'fd99e985b1492ffa1a11a1a54f6976d1', 1682193451),
(2944, 'e98850b9f4048e9eb9d6db5c1859bef0', 1682196547),
(2945, '382d4055c1713079504a5619398c625f', 1682197014),
(2946, 'f6a590fb4914758ad6a75f6e5eebc33b', 1682199473),
(2947, 'e10ed7ea9686c0d5bc084c273d77ee5a', 1682200781),
(2948, '270a3790de74807ecb61f36721f95f90', 1682218603),
(2949, '0a841ccc12ec0314e38797e2218f7151', 1682219515),
(2950, '9a48f65571c5abec58e8b80a28c8dc63', 1682223254),
(2951, '7410c5bf49ff064a0ebce97d3c6f9020', 1682228337),
(2952, 'db508986d3117e09e253c094b2db4dc7', 1682230007),
(2953, '30e1e7deddee5b97fc8c36a789960806', 1682231648),
(2954, 'ff0b2811d0aab34ac5eb8097e606e601', 1682233254),
(2955, '958bc75f731007b36b3272fdde9a3db0', 1682238300),
(2956, 'ab46c643516d5c26686d0226e7b667ab', 1682240556),
(2957, 'c29db909bf70191fbdd30360d20a19e8', 1682245903),
(2958, 'b220e87c379ba37c6823229a57ed16e3', 1682248672),
(2959, '3eb347475967ce2a5ff377c60182dbae', 1682251144),
(2960, '7eeabfab409f246d1950f5c145647f6f', 1682263770),
(2961, '69f08ba63f97091d3b00e2da1f8b83ee', 1682265872),
(2962, '34c14fa375d77450c391812138b47c5c', 1682268654),
(2963, 'a28b01e333ad8a5df489582060f8e4ea', 1682271677),
(2964, '283f60d26ac311754bc54e56df36cd83', 1682272967),
(2965, 'f0ccc51d883755b3a5da1d401c56e58b', 1682273943),
(2966, 'b3b40e999ea046606e7da23afab5e8d8', 1682275074),
(2967, 'c5eb5d4ec210c034fcd704435b22608c', 1682279721),
(2968, 'c6f900f4701f5602216a19e162dcfb13', 1682282317),
(2969, 'dd4e9e7b95aa2aca50327e554f279700', 1682285415),
(2970, 'b4f6ac11f6f01bed616716c323f2aa6c', 1682300308),
(2971, 'e15a0ec077e6d2a3ab4b6e1016df83a2', 1682324099),
(2972, 'ce1d60aa6cef344097cd43c964acc1d7', 1682324100),
(2973, 'd09d55f1084a2e0f4cc691892baae852', 1682401253),
(2974, '05301e29bd6fea6e296bb9f0a7678364', 1682407434),
(2975, 'f9969d50581487b445e4882326440d8f', 1682416011),
(2976, 'a633ac28c0149afd8574490663b85b49', 1682423758),
(2977, 'c400fe9e670ecf77409ec476af4a8604', 1682441854),
(2978, 'fe9a2a837e2dbe90612a9b193c95130b', 1682471299),
(2979, 'c111ee1511c8c8c0d670c3552b5ce7ae', 1682478887),
(2980, '6961bdf70b2088eb15d95294df0264a1', 1682482358),
(2981, 'ed72163627f59f4bf0a8b3729d842128', 1682485494),
(2982, '35c9bd2b820b1a0f774aa14da5e7a074', 1682492125),
(2983, '8fde20f75a2d05a6eeb466c5fcbb2893', 1682506485),
(2984, '303e47ab072f8d15e2a7a1eed400c73b', 1682512058),
(2985, '0fc09961b55a4c4889461b6097eaaaa0', 1682525189),
(2986, '7ee43c64b2cac2bd0db9144c72d4b10e', 1682528315),
(2987, 'ef1af3dac889b6bed04c6fd233bad30e', 1682531493),
(2988, '892abe65335122f04e630391709e978b', 1682531499),
(2989, '45ffe4ba7eb2fa25f0cc80d9cb802629', 1682534568),
(2990, 'ad462237bb51971711a1bb7328578c9f', 1682537803),
(2991, '028052efa42f509d8a1ddd51cd01ce24', 1682550758),
(2992, '0e957d6a5f0fa36bd6d207eb807f194a', 1682569774),
(2993, 'df0fc5d65c627308888bacc0074220a5', 1682571828),
(2994, '1160b2a07d118c0faf2886885b57b3d8', 1682572936),
(2995, 'def10a5da93908e89958fceae21939c5', 1682572942),
(2996, '096d0b5c922d4e799d540861d7533605', 1682574965),
(2997, '3b94f9f54a5c8a3b5e3707b25732a4c7', 1682576095),
(2998, 'f4b9c3a67d1f99678e7cff031fe35931', 1682595894),
(2999, '6671dd725e436819cb71acfa86a882cb', 1682606723),
(3000, '4fb615082f24cb91952ff88324576311', 1682630329),
(3001, '06c1a57e3a91a6b431d3a03ad974b38e', 1682633491),
(3002, 'b67b3152d613ff9fbe235a1312698550', 1682635689),
(3003, '7183320b9732e99a8d778a21767728ac', 1682636808),
(3004, '8b9b8266bcbb52405cae1b969d20222e', 1682637203),
(3005, 'b52ac6b2f0ce51ae07d279fa590bc5db', 1682640566),
(3006, 'feb3cfc50680f5dadc75684d899e1100', 1682642617),
(3007, 'e7a8ac9dc2f383ce46a2e4861557e6bc', 1682647823),
(3008, '89f9671d23503c3c6b408fd34da6660a', 1682651394),
(3009, 'ce39e3743c36c39f63901a5c949e2876', 1682660358),
(3010, 'd598277f1c88a40d94b192e72a1a3a27', 1682670460),
(3011, 'b59845e417eaa858431990312e0e8d0c', 1682670466),
(3012, '3365baeee13fe5a11fb3b2e316739d1e', 1682673065),
(3013, '38e504fcd6fa8ef849d5e943813755da', 1682683872),
(3014, '583eabe82bd01a6c19df5670d7e27e5a', 1682684062),
(3015, 'f6d32f7238f287980e974c1001a59dc6', 1682688419),
(3016, '92d3e100f55b4afb53f7ac019834dfda', 1682688690),
(3017, '83a00ce4e90e8a78d8d5f983b39660e3', 1682693043),
(3018, 'a76184706882c273a0d718cea0c2db40', 1682698251),
(3019, '54facecfbb72e232286db0721a678714', 1682700767),
(3020, '5a4727e27c50f12caf2ca0627a6839e4', 1682702349),
(3021, '65312cde72450f474c5916c5d75285c2', 1682703979),
(3022, '101c4b6eb80b8e6edfbc3e458c48276b', 1682713425),
(3023, 'ef13989d03afdcf5f4d732f4ceeb2ce3', 1682713626),
(3024, 'f03fc26a59690aea4b92b98d191a05aa', 1682715289),
(3025, '20487c071ecd4124545b822e28d2a9a3', 1682715425),
(3026, '7f51eeaff48a7f2bf603b6f96f55fdf3', 1682717226),
(3027, 'be44b211803563ca9201d232cd3804ad', 1682717886),
(3028, '8b042711c07eac5baa0f1a3186a465cb', 1682724392),
(3029, 'aeefc563ba0bb85caf4dd4016f090b77', 1682726153),
(3030, '1fc293490cf22c111f17356649ceb0ee', 1682728307),
(3031, 'ff957a907bb3cfe6db1f921b3a9cd565', 1682729578),
(3032, '39fba52090958aa0f96119a1e9fb4e49', 1682736099),
(3033, 'ccb2677bc8b67be945c0cd10f2d2941a', 1682736440),
(3034, '769909ebf9392f69a6bd9bcfd79e4aed', 1682736446),
(3035, '03292ffbada3b7c5c08fd22a4a902059', 1682739667),
(3036, '88a28d49e7eecb3ef527f161279a4f75', 1682739932),
(3037, 'a92df8c486a526ea0c290916c75c5be2', 1682740557),
(3038, 'a713fd9e294fcf24422be8108daa9a3d', 1682743251),
(3039, 'ec376d2bdcc0ffceaffcd3fed0574c78', 1682745957),
(3040, 'ef557eb2dafc284f8896af4edfb5a696', 1682753166),
(3041, '6b7583d6174efdb3b3a4c7ada417afe4', 1682753552),
(3042, '4d8eaf9481254733ff0cbe30055f2e19', 1682753560),
(3043, '664f613524bd8bca05c0a6dc3579ca82', 1682755018),
(3044, '907f99c746f28a83ca05c4bd60f23d65', 1682756975),
(3045, '05d97b594ac109d8fe767e23edb0f795', 1682760172),
(3046, 'f12595d7e797d06383749dde01756d45', 1682760579),
(3047, '43c964962af2c337b4593359ef7cda49', 1682760586),
(3048, '4533125adc1451072cfe3ee414fc2610', 1682766711),
(3049, '1332b70ed3d7d44a3d5cde025630d2db', 1682766902),
(3050, 'ad0a9301b2a7262d14a70fa39e467c83', 1682770130),
(3051, 'b32a02705b8bc67b9a4f7f59f52fb6ad', 1682773354),
(3052, 'e2303e4026ef75bd8c22f18ca5c68c86', 1682773526),
(3053, 'b30c26f42af6c7a3640cf10769a0d93e', 1682780475),
(3054, '6ac102b13573f8b70246d5fb68912bec', 1682780540),
(3055, 'e180cd79025527d821a1059c76e7663b', 1682783320),
(3056, '5f719873322edab140150e860ef9e160', 1682789851),
(3057, 'f65eb914490f3b3345b2abd390f89561', 1682796207),
(3058, 'f6d9b0e99238e90f2b5e3ba678c3dfdb', 1682796259),
(3059, 'f3e9f5f7f0dc5543c7315ddd9b179400', 1682797065),
(3060, '44f0dd81e83bb6f384b9777ae6850fc3', 1682799484),
(3061, '0477c845d09f5ca2ac637b08c1bb840e', 1682799579),
(3062, 'c85e540c465919434d6366f0bd26e5d4', 1682801783),
(3063, '56bc5b53f55c84d3fc28d5022d8b3a8a', 1682803617),
(3064, '017c27e5447b332b969c37b4867cf124', 1682807893),
(3065, '6b23a5e135aa6d316c5d3d5fe9f80838', 1682812200),
(3066, 'ce7875dcc0fc28984acae620650f821b', 1682812297),
(3067, '02f9a78562247b30d6f545d56171ff9a', 1682813888),
(3068, '321ebfa2a8af03e38ea7d95a50857cba', 1682814655),
(3069, '2342b6cd99f59bf15be4044e7c1e2c1f', 1682821669),
(3070, '161383aa1680fee1c981947fa77e0202', 1682821680),
(3071, '274024a4f9bed783def7603e8652d4fc', 1682821751),
(3072, '7355a752a8c91530cd2cccf8647394dc', 1682822447),
(3073, '4bb8e91de2f23b70474471086e2e48e3', 1682825419),
(3074, '5c136bde1c4da05903189f0bb9c0b8b6', 1682831344),
(3075, '2e3403abb36f46bfdc047420bf2bbc2d', 1682831545),
(3076, 'a9b34072e11b57bbc8e853cad3be1529', 1682833563),
(3077, '66ccbb8cd20c0954158f3c2516bff736', 1682835538),
(3078, '01ac8fede523dbe1d62087e670a92fe7', 1682838259),
(3079, '9a785af2f3eae412e577fa47748eeb71', 1682839446),
(3080, '09fc2b2f6318c0b761779341cbf89e16', 1682841603),
(3081, '581b71d4407125ec36f593fd9680db27', 1682848351),
(3082, '47a6429d2cfdbca47dd2757f39f37b34', 1682847799),
(3083, 'bd97bf9472579cffb0f5181ccb1cfc00', 1682855072),
(3084, 'e9d5e5bb3adb544da380702d0ded42df', 1682863089),
(3085, 'eade88111f5d1dd20ae0eb27cc714974', 1682869245),
(3086, '7fa6ad107cfe7848442ff779e816854f', 1682878397),
(3087, '5276f41c5887dc1a5458ee89b85de5ab', 1682906520),
(3088, '5d57b595287ac67faddd42033f15cb17', 1682910564),
(3089, '8f73ea1c459d31e3cab865a5f2440e13', 1682912899),
(3090, '9a12c457ea4a7d44b8ad8dd18d98c049', 1682928614),
(3091, 'e31d2f74de9fca61e8a6aca1e9da02d6', 1682931360),
(3092, 'a64e593c98ea47069d2b00750844547d', 1682935019),
(3093, '0cad6e57ec12ee3bf95f34ca0ee09c8b', 1682935088),
(3094, '6c5749ffde192d018d49ec00bfa62255', 1682973309),
(3095, 'bcaf75863359c5774876acafb1db0ff2', 1682982816),
(3096, 'c1f4d3903e0c74273fc2eae5b4d2717f', 1682983608),
(3097, '951cd1d3fdf14a5e5657befe42744132', 1682984507),
(3098, '1328f4203ee1ad0fb6837fcbd7331192', 1682987031),
(3099, 'e93683917a92fd645291c74275fe7b49', 1682990464),
(3100, 'c1a2c4d563e3ba6ff088ae834b7c5099', 1682994002),
(3101, 'b6ebe6794d851f8bfde0011881e41351', 1682994019),
(3102, '7d67f907c8b7b42bbb03a3cb63a8fe3b', 1683004261),
(3103, '921aad61a60bf3439473bfe61255e727', 1683004562),
(3104, 'fe3e6f44d423b6a526780e642ceeec78', 1683007626),
(3105, 'a06a2cdc2c001431bfa35d68d4148803', 1683015455),
(3106, '036507acb4f6fbc31ded77b683aaa0c0', 1683029431),
(3107, '651073137789c2d00ad98c47e0ccc6f5', 1683031875),
(3108, '4f6c6ea0cce21a739a6ccd37e8e7d567', 1683035371),
(3109, 'ac409118f090fe55b08e17b9b84b4741', 1683035796),
(3110, 'aa2c3c92e8f4bd5b1d72099f85cdc6eb', 1683055461),
(3111, 'b525850e3997003d0fa7d28418b98d06', 1683058085),
(3112, 'a3aca31a9710b84defebc9c55e05702d', 1683059090),
(3113, 'd9629ea14cd3c8616e5f66dda5aa97b7', 1683076925),
(3114, 'c69424c841b012c1755824807365b333', 1683100732),
(3115, '3682a397f90d5ea61cc81a1af6df36c1', 1683108525),
(3116, 'cbdc4696e61e60043592fb7e173f903d', 1683135962),
(3117, '2fb3091e134b39a7e95f621cfa423194', 1683136517),
(3118, 'cfb75f246786ffc58d00b159c405b6d6', 1683149205),
(3119, '942d336d31c21cfe6dcd332fc6680b7d', 1683175163),
(3120, 'b4b54ab432a3532b83212e23f75d7e3c', 1683175416),
(3121, 'a3a918aa49ed6b62696f972851c00016', 1683175539),
(3122, '416a9d8982c0c19d474712d8975cba2d', 1683180742),
(3123, '97d6e6cb085ac75463d0850a659e5b44', 1683183071),
(3124, '677f335e27ff71d4bcdf2927ca9927c4', 1683189082),
(3125, '39a64984da73ce87fe2e03bdfbd297d6', 1683191517),
(3126, '410758b07ad937e72731f802d9f7685a', 1683197633),
(3127, '531ca746f782519ef15f5aa09a43a92b', 1683201819),
(3128, 'c8b414404bba8848ae8d06f5898e6aec', 1683203131),
(3129, '876040284934ffd34d1f83f7b87640c1', 1683204489),
(3130, '5ae7b25765635eb963b6ea466c85de7a', 1683218230),
(3131, '34081780f0486141712242857ceddb23', 1683218592),
(3132, '005786e7c2bf3d1384d89ebd76dcdc7a', 1683218937),
(3133, 'e7ff06eb8332972dcf015dea26e097fc', 1683219294),
(3134, '207b592484106142ebf33b5afd342de2', 1683219658),
(3135, '0e27fc46a29cdd2d4cea4d9389649378', 1683220020),
(3136, '46a866d051bdac9dd589dda8194531b7', 1683220410),
(3137, '929a1742a78986b2007622e3653463ef', 1683221165),
(3138, '7a6278bdb4ef4d6bc9168514b9388db4', 1683222028),
(3139, '2fdc89dbadaa982596b9bb5ed028c821', 1683223078),
(3140, '9f1e3b40c7438eaa1fc59018f6cd63fd', 1683223186),
(3141, '16b5ea6e9c3e000a3f3348c1c459e98c', 1683224062),
(3142, '024c4b5a59c287a976f44d215c81d739', 1683225079),
(3143, '4372a54868fd3a93253b50f8c786e6f9', 1683226196),
(3144, '75085656c313a8c7ded34a3a6020a293', 1683226429),
(3145, 'a9787bce7b8f2434736ec347120019b2', 1683229180),
(3146, 'd1529b9c4d6cfef80340f559e9fa3826', 1683244671),
(3147, 'a3eb40537c2ce7fbf612a397a3f4d4aa', 1683258376),
(3148, '0f149d2e34350a728a5eae4c70be683e', 1683260217),
(3149, '5a3009a3d2d93e3078c9c5729777f9b7', 1683261240),
(3150, 'c6079b10e85631e7841fb051232ecebb', 1683268948),
(3151, '19e6fb9718cfeab034565efdf9a00783', 1683268955),
(3152, '99601b9ec645811ffa579a18c2ec0a87', 1683271467),
(3153, '657183d03b9b5fbf841f4926ae158cdb', 1683275892),
(3154, '9a3c9704f278c68b5d2796c1fff77aa2', 1683279102),
(3155, '7a39109f36fdbe4e6a13657558e44eb7', 1683279480),
(3156, '2f20ce0020a1405d86c828a0b9fbaadd', 1683286345),
(3157, '95f07bac558d0efbf8b2e697fc4fdc0c', 1683287212),
(3158, '3d3110747f1947de201d79804c6fd222', 1683297774),
(3159, '4f98dc0f734ae8e672f353b5e68c031d', 1683301920),
(3160, '07c77287a71c27b547f5da5131724790', 1683303886),
(3161, '6adf2b6def0b88db4ab734f01e84c347', 1683313109),
(3162, '792c5b00b8f72d29d74d59b22594c66c', 1683318973),
(3163, '66f6a90e0b46fff297d2eb207727e881', 1683320309),
(3164, 'fde1fea5732e434a678e5805695a83e0', 1683325435),
(3165, 'dea0270837b2749c71da66bf2d99c495', 1683325473),
(3166, '2449777a00d113a8b3a01f9ec17e3679', 1683330029),
(3167, '69fe4d490304ad9d5f4b4552af4b73f7', 1683334933),
(3168, '7ebee940ecd3551dc3bc4d967dd9ede6', 1683372168),
(3169, '0eee335dc2c79ef35a6e55c2b60bc5d5', 1683378657),
(3170, '51df55c6de996021bb7b013204e1e1ca', 1683432226),
(3171, 'c160e6772c83727ae38bfdd0d1b6cf21', 1683432770),
(3172, '58729fbf7205092534a6d924b4d816a7', 1683435281),
(3173, 'e45d24d285677e609e1eefa0a2f1334f', 1683438136),
(3174, '9cd57958dea4b5dc5bdb3aad88ea2ed2', 1683441321),
(3175, '667f8000c97272fc92ef2204cca78b1f', 1683445098),
(3176, '76d66315e97e0912934028926e7f7e70', 1683452107),
(3177, '11711a6d3df4ba1efc0ebfccec023ae9', 1683481140),
(3178, 'bc33a9ee04ac1c36e7373328671fcaed', 1683514628),
(3179, 'c333dfadd836457be3186beaf4a74773', 1683520027),
(3180, 'fb6e91fb79d83b6b4588755edd83eee4', 1683520036),
(3181, 'fcc18a5dc870b6b5cd4426954947637d', 1683528216),
(3182, '17ae2e0112850a9dda893ec05243df5d', 1683528268),
(3183, 'f984daa4e8e3f3ab519a7460e8ed9694', 1683536615),
(3184, 'c51a7bee16d137f2f615d26fb740164b', 1683536633),
(3185, '4fa2838566f642f50ac4bbebe964ecbe', 1683543140),
(3186, '3ff8b8c7f2496ad0c36e5615ee723362', 1683561661),
(3187, 'a3f337d4e10042488d96e36774a8ea6c', 1683570031),
(3188, 'ae5acb6661f09cb37878b86aa9d1e7b4', 1683573006),
(3189, '2e1eab6acd7fd9597b5012d30f8ec13b', 1683575845),
(3190, 'a11ee334b26fc15c062e95eacc23c733', 1683576014),
(3191, '77300ac5f80fce1a2503b9e35fdb5bc9', 1683578791),
(3192, '0f02e0eb09bb79aa2286ec2c36b0d6f6', 1683587994),
(3193, 'bc925f39c89a5476d3d7d94fb9f00ae3', 1683606007),
(3194, 'ce34821db258f4419b294f4d5e3140ff', 1683610788),
(3195, 'cc689c040a1fcd32028f9262a640b30d', 1683629184),
(3196, '05a0c488663d8bf7e7904943410a11b1', 1683636678),
(3197, '56a23d41c8a4199c772195bf26d2cf5f', 1683638358),
(3198, 'dfb309b7f3725a7a7ca80ebdf3b036e2', 1683638373),
(3199, 'ffd0fcc318ba789db96001d121543caa', 1683638373),
(3200, 'fee3bad030089727f325fe06386c62e3', 1683638374),
(3201, 'd6964fb208b1f0ff0f02e20b5b84c8c0', 1683638375),
(3202, 'cef9e0201e9bc264984a7b6332d81f7d', 1683638375),
(3203, '2712cdd35070dfd61d83b441e851fda1', 1683638378),
(3204, '3fb31d3a2b046f9448b6ace1a7f6edbf', 1683638379),
(3205, 'ee4bc841b06e2ee00f81157efcf32bbe', 1683638379),
(3206, '25f2e56dcdd8c77a7090cba8d8aa3180', 1683638381),
(3207, '54845a3c326d6996bf8b435e84c32ae2', 1683638388),
(3208, '3d846e302a4f29b7347e000e734b86e3', 1683638389),
(3209, '6cc92b8262e0b4f78322a3c04cb1f244', 1683638392),
(3210, '17aa75b7bee6e00c25b589f453398be2', 1683638441),
(3211, '8a986a01d83a2efee476adff6dd55be9', 1683638463),
(3212, '008a0130944a3a6ecd729317b68dbdae', 1683638506),
(3213, '8f8baeff0c08c49f93bf41beef361025', 1683638506),
(3214, 'a081528897a4ee7e321ab22fed2655ce', 1683638507),
(3215, '8c311b5f5151eae97db9b880998bddc8', 1683638507),
(3216, '3dce568eff3bd79cea1e7c4e502b9e95', 1683638507),
(3217, 'ffa4d08f0434abc40bea22549036e8b1', 1683638507),
(3218, 'b11d831aae982152785f5da90955d3aa', 1683638507),
(3219, '4b53c93ef23e40c81f176c5a69b78459', 1683638508),
(3220, '8f4a84b86d50954b0f01f01f17a9dec4', 1683638512),
(3221, 'aa5757fddd832eac3073e1bd97064cef', 1683638512),
(3222, '0c65f19bb2690cd3c0b8b22cf86d01b9', 1683638513),
(3223, '3de9a0eb9ece08bfd41168d6603e5343', 1683638513),
(3224, '04362b1f0971b5055a211ecf98b5f902', 1683638513),
(3225, '2a638a62f801fa63e1286a8e6b8b1fb3', 1683638513),
(3226, '280da02d79647333f04c3c390e822b16', 1683638516),
(3227, 'f582746e914f898965ef1e1ba3801cd9', 1683638517),
(3228, '96b76143e0350584e459c7aabd682fef', 1683638570),
(3229, '466cd01fe57bb4d0747aa15bb5c0919d', 1683638695),
(3230, 'e43d20c49abade7f85685f1b56a5dc7c', 1683638730),
(3231, '6fc6bfe8c5ef57612afad40a47e9f4b9', 1683638731),
(3232, '2dd0a8e6f52b9304fcd3e98dc08fdf3c', 1683639090),
(3233, '04f26ebd097258668721dbd45e700b0e', 1683652720),
(3234, 'c306ffd423b3bcf99c44439babadd001', 1683659968),
(3235, '9b8b42b4a61bc21142d377724d20b971', 1683659968),
(3236, '058904a241625baeb8df58d9e827666b', 1683667224),
(3237, '9348e2b9b76eddec2f2c9bf51be60917', 1683667889),
(3238, '4efeaa5912c29cdc390e1fcae786b40a', 1683670764),
(3239, 'c1a1260215e81cdb8310f5bf9da96f35', 1683682138),
(3240, '38e32907aac98ffa360aed3bf5904333', 1683682138),
(3241, 'e3bd495a5f0335f416e39b9bbba2d80e', 1683690106),
(3242, 'e60f888efd608cd581404d379fee3655', 1683702280),
(3243, 'd9b4e51d950e5f8163e57bdeee609fea', 1683715203),
(3244, '0ed48a762e7aa7d20ee94204aa2e4a47', 1683771441),
(3245, 'd335a5d97281deb98999ee8618915f45', 1683771442),
(3246, '2f4e87e78be1146e7376c3b5efd93042', 1683789928),
(3247, '5094f867fe2aa64fab8c4c608284175c', 1683793622),
(3248, '948de2c83be809382921d6684fd7313b', 1683799064),
(3249, '17f8c356206ccc9cecbc3913a34d506b', 1683816060),
(3250, '8014bc5d31e086ed194f91e21d500d8d', 1683816217),
(3251, 'b7de94ef26446351dfe9af374ddb9940', 1683822918),
(3252, '4764119771657b462ef8573e7bce00bc', 1683822920),
(3253, 'fc81c59283bb827d127cfb55f4f5d6ec', 1683850258),
(3254, '5eab7ab6934e5494ebd335639b858c1a', 1683866195),
(3255, 'dbac5de6cf1426a8f3d96ca58b10bb62', 1683866496),
(3256, '748256d807f8a5be2cd68affec642da1', 1683867079),
(3257, 'c14d330d70d66ff557680f12c08676cc', 1683868801),
(3258, 'af8ee4bd7858b1db02382bd88b546001', 1683869760),
(3259, 'af1fa07762ed0b288f113a767cc8c40c', 1683873250),
(3260, 'b8ca5c6baea0a2d2a477f1f78817a90c', 1683884213),
(3261, 'b4e65d7542c9d04920ed9d5c11d883bb', 1683885549),
(3262, '4cf07edc667fbf25e7808c8bacccc1cf', 1683900576),
(3263, '729e4634996a008ea45b22bf730a6e73', 1683906294),
(3264, 'ebfa301430a163475d24ffe5fa22cae9', 1683906438),
(3265, 'e6b93e3eb003f88c2945d4644f82112c', 1683906633),
(3266, 'a5f4500ccc50b2e1e6fae1edb7daffcc', 1683907135),
(3267, '0b8ce0aa07e3aa376cb6b506b11f12da', 1683910021),
(3268, '5b4f9a101c2cd69ff1b4d49c6b59805b', 1683913827),
(3269, '8a578a8300843ae27ad42c980e5c4f2d', 1683914794),
(3270, 'c0da504e4643337478923f51efe04ddb', 1683915703),
(3271, '5d356e3c6b410eee8f7b08f4aa29c2ce', 1683920042),
(3272, 'f0553bf4fef7b5fe35c9091fae7e8fc8', 1683927351),
(3273, '1c62d1ecdd9b18476e5d532fe797598c', 1683927826),
(3274, '60d2a662b6810f3c3a97a9190dfb8b62', 1683934854),
(3275, 'a157a8295fa1ed59ebe4496d9492d641', 1683936020),
(3276, '96102bb7f2ad022ded9347a59550d7e1', 1683937046),
(3277, '2f6a1df90ab4ca6172d807ce4eb22778', 1683938179),
(3278, '7ad57640ab4be798608cc95dee036410', 1683941373),
(3279, '7754129e5273779be841c5dafc444003', 1683944917),
(3280, 'cc5ac398c3af82303b51ad88ba71df19', 1683951817),
(3281, '07bb88a1e2f3c31b169b10341012a6a2', 1683954036),
(3282, '2d35cb1958c46454dfc9c67f9a198f7a', 1683958101),
(3283, 'a854cbf3d09c782adf85a2f160c868ed', 1683960067),
(3284, '5b9dc0bdbbc689509cbfc25e9c6fc7b7', 1683961337),
(3285, '45dae57abcc1225b57772f0f69d65c82', 1683962371),
(3286, 'fab3b06120dcf37c2b0ac63288798517', 1683971622),
(3287, 'd18e20f0900003fe770e9aad0c5901d4', 1683977848),
(3288, 'a3fa8924ec43648e4898a4b08f857469', 1683978432),
(3289, '312b48becc708fbe1b2bc73e6f1a6817', 1684004831),
(3290, '363576a18c1f500c27a0e9731a6f7ee2', 1684005065),
(3291, '765d88ab17167d675b6c2155784795a4', 1684006028),
(3292, '5fa5be15e658e4c4f77a37b10503e1c8', 1684010419),
(3293, '2b9a69641d4cda69fd7b5a1e33a69dc5', 1684018411),
(3294, '1a28dd09d2c8a1d87abee2a6d4d1e1c5', 1684019516),
(3295, '0c00fcc73aef33da6c785d8dd4dd48c4', 1684026306),
(3296, 'be8bcd40335ab82bdebb136ae182c58b', 1684040076),
(3297, '122767d1797c60d3b78c891e70814beb', 1684044339),
(3298, '19b9f09f62ecc5f30ee75408d43f73cb', 1684047413),
(3299, '70f636027a4abef73214a33206fcdbb3', 1684069288),
(3300, '774343426044380c3151bc366d7ce58c', 1684080405),
(3301, '552540eab239b8921a8c680f6273df57', 1684128032),
(3302, '7b333411e9e665bf24d94e9aeb2259b9', 1684135766),
(3303, 'ff3a0340efd35f8b81a1e8562f9b0a99', 1684136643),
(3304, 'e76f3310a000781d0e9de33853b58477', 1684137547),
(3305, 'e58468a70f092fa31272d1d41ecf9e2e', 1684138491),
(3306, '21851baeb94a69968927f69ad3a0ac47', 1684138505),
(3307, '0a3299f1ab313df9743c30cdf0d330b4', 1684141909),
(3308, 'd7a70e2152538194ade1d4181fd995e1', 1684163852),
(3309, '14bec4e54b62dc7f01bd317d6a472b89', 1684165151),
(3310, '5c43ee06e99e9ef285a8b54e927124b4', 1684165523),
(3311, '9cc44b706ebfbf949bb71563a3eee729', 1684167165),
(3312, '1dd227fc29b2319e0cfbb8bed5e5e25d', 1684167587),
(3313, '41cfd4c834ddd46f81039cc7292c6606', 1684212643),
(3314, '9fc50ab30695d1b0da3050b5e1bedeaa', 1684247843),
(3315, '616f0a14773e420a5c6498625ad07140', 1684254592),
(3316, 'f6949262b20b2915a00a2e6bda5d9529', 1684256859),
(3317, 'ff136234d98715924551cbb87ed54817', 1684257817),
(3318, '99cbdf6cf59f043a170ef5d0afde12d2', 1684258855),
(3319, '394b2051a3ff97fe1d32c55cff55408e', 1684259883),
(3320, '81b47be130a62865a1e69182311fa755', 1684260931),
(3321, '656198345591c95d43ec62bdf9d9660c', 1684261999),
(3322, '88b13116776de5dde6c9246b1ae9aa51', 1684264015),
(3323, '49b1c86e0991f62c71b8f9a76f7fce95', 1684265758),
(3324, '2dfb6828de0691b28f0165c285f15b09', 1684267551),
(3325, '64ce8ba3dd5cb48e9c5d08f52a454cd2', 1684269717),
(3326, 'ac4c251ca8f016549a4a9d2f998bfce9', 1684274697),
(3327, '80fd09387c1486441288b844d37f191d', 1684278590),
(3328, '93575060b83eee671b0ec73934d2b89a', 1684311478),
(3329, '27059f937327f18f07deda25167685df', 1684337372),
(3330, 'e9cc9b99d312974a4cbe1601d4b8e461', 1684400180),
(3331, '0da79c4af62be265811ffa5b7dd34f5e', 1684403015),
(3332, 'ef095e749c8604059ef23a4702fa3b65', 1684422555),
(3333, '88c5d7f0a0e10ad4b61bc5bc0db9ff19', 1684434327),
(3334, 'bf048f5145d9014828e88ffa254953f8', 1684469839),
(3335, '7cdefeb94c4490754fa3f035882b0289', 1684473223),
(3336, 'c7cd85f6c5c3807d079965ed8ccb5808', 1684481047),
(3337, 'f420b9b2818af6400ad0f60f37433633', 1684522742),
(3338, 'df5e2fea35aff0d5a0c975d00453d466', 1684522742),
(3339, '37e01eeee764d7fe959a3dab83fa61ba', 1684530598),
(3340, 'd1de53f93128062bd617bd6fa6c4c7c2', 1684555700),
(3341, 'ab57a779263e100d872e05930d9ad2d0', 1684557467),
(3342, 'ecbb9d8e6b8d4850db1e7364fca37e6f', 1684562552),
(3343, '4d81cbcf35fb43d1a170fe2fe6b91a08', 1684564040),
(3344, 'd4318db5aec39eda7047550b5b117bf1', 1684571531),
(3345, 'cce81c54b21247a90e15268b1549e3bb', 1684577206),
(3346, 'db5137ee105a489a4da6a15f208ac2e4', 1684578276),
(3347, '0d154a5b56d2aa85238aacc18c605bf7', 1684599638),
(3348, '4390ff58b4f23588dd55b7834c1c7e96', 1684609518),
(3349, '41dae8bd42637e981aee199e5996e0c3', 1684618787),
(3350, '3a7d421126ed8cd320374b1ca856aea4', 1684621291),
(3351, 'e19112e2b9d23287e2a8c6ab0f79cd80', 1684626990),
(3352, 'd8b11c5ec63e97d4d515c13085da3024', 1684655768),
(3353, 'fb4c109aa1a89481b708295d7fa6f6a9', 1684655776),
(3354, '171bcde1b856e29c8cdc95af68a74df0', 1684662480),
(3355, '3cadc72d31432903ef3c8ee04096c457', 1684676989),
(3356, '21852e96fa2c25a3662e9cf1cd828949', 1684677817),
(3357, 'dc8ef649b487a9afefbd3fde3992a319', 1684678572),
(3358, 'd685ceca9960c3103e78126d9337d29b', 1684679379),
(3359, 'c931ab5aabf3b20c80bf10459605d97a', 1684680181),
(3360, '3ac8879e7f208034050e78c3fa8998db', 1684681225),
(3361, '503dc1f2a3858de1d766398e09ea7670', 1684681712),
(3362, '38e8ef208505388f8195df81b5694995', 1684682196),
(3363, 'e9d37e2557b028f138ccfaaef0c519c6', 1684682751),
(3364, 'eca6aef935e0afde43ff7af84147031b', 1684683295),
(3365, '30fb34de0e6ac6db7e371bab1c2a54b4', 1684683775),
(3366, '5e995fb561e26d2a95bcc013f67495c3', 1684684262),
(3367, '767657a956d256daabf79972ead9c01b', 1684684782),
(3368, 'a722674d32487b507ec20a3337d3d9e6', 1684685285),
(3369, 'fc06d29cb0c6e162c94268ae57fee9f8', 1684685787),
(3370, '72097abada623a329646ed6d064043c4', 1684686165),
(3371, '5a9c519c7bf14adfa7d403296c67112f', 1684686735),
(3372, 'fef852afefbcb7f6e8dc6e1c734561ce', 1684687335),
(3373, 'f8d688465142de08c2e8db8413c4fc4f', 1684688584),
(3374, 'd5a50c6d12ab1d7285516b3d1318c013', 1684689166),
(3375, 'b572fd8833916357b67fb2e4c6193666', 1684691666),
(3376, 'b4d8e8c6d329c7565854a29bcfa07306', 1684692279),
(3377, 'fcef3709272e6a3b4e0757e6ee61bbe0', 1684692879),
(3378, '7e23247db299e04a6261199dbbe939f4', 1684693353),
(3379, '1d7acd83c7edb7428e4267d20a86f931', 1684694943),
(3380, '17609cdb2f8891d6dd203bbfa61f336c', 1684695824),
(3381, '66c818040b738fcb84fac4027974c4e6', 1684696713),
(3382, '94237ec627609408b36d3b45c57a8e8a', 1684697602),
(3383, '10d8e4ffc1bf84dac89a7b9d810351f5', 1684698459),
(3384, 'ce1c967a68f6eb9366ca20c480fcf7ce', 1684699417),
(3385, '47a3abfd0a24132326307a7eaab55731', 1684700360),
(3386, 'e3f1b8467d978b52cd8025830fd4afd8', 1684701277),
(3387, '29039e5c7e289762b522042293f18ba8', 1684703189),
(3388, '49a945c6f084bf86b06a3ad6c59f0dff', 1684705123),
(3389, '5beaaa852d1ccde16a47d64c7e4483c7', 1684707502),
(3390, '3fbf501104ab8936d53e779462d9d8f7', 1684708633),
(3391, 'c9467ef58795d94df1e80768b281336b', 1684723318),
(3392, '24e1254974ca5e80a26e70e9307998fd', 1684726453),
(3393, 'a27201f66c5674ff8c89d39ee89f4967', 1684743565),
(3394, '44abaa381f104bd3fe3cd658ea0dac55', 1684746391),
(3395, 'fe5d83f0eb9f39ce37575052b90f02e2', 1684763743),
(3396, 'ef92ed9abe7a55217ddd9939a9136294', 1684764411),
(3397, 'f1cb4d04e253417882c5287714bbd6ec', 1684768956),
(3398, '934a583fdff850f4a32fc7f6cf06f5d5', 1684790434),
(3399, 'fc35bce366872367dea7769cd154ccb3', 1684796194),
(3400, 'c89f7b3a6ba1c08606ed8f6144ada3f8', 1684796197),
(3401, 'cb3b99f13c614e9f1381e9cdbc35670f', 1684801916),
(3402, '368e5dd0beb8e3fa002f24354f5fbb6c', 1684804197),
(3403, '0880d62a4bc1891ab55670af53901ec9', 1684806303),
(3404, '91bc246e6d894f56fc30bd87faf9885c', 1684816009),
(3405, '7ad43f253eb3484ed849cd064156daa7', 1684820885),
(3406, 'f903173d597bf63ca30c2ba82bad3a42', 1684825915),
(3407, '2ac46c0dde2bad3b8d8dc53f6cdecbd8', 1684827258),
(3408, '8ad2435e367ad4d40c089521d8c4cff4', 1684917516),
(3409, 'addd1122f89d640476b0c3c39ef1eb69', 1684917516),
(3410, '6704725a118cad668ab43c14854d80bb', 1684941885),
(3411, '9b0f5b4ab96ca217ef5aa95dea7ef630', 1684981966),
(3412, 'e504c3cee59a2d58dd4b403803ff7eb2', 1685014159),
(3413, '434bf70b6ed0f70e2ca3c8b497164a93', 1685069332),
(3414, '363ba2c5d75c2cd8e5cc159d51c06262', 1685134360),
(3415, '8e2550987b5fbc105915452cd0d59544', 1685145456),
(3416, '320f409a178f0c277356039530d7bfc0', 1685184565),
(3417, '15f9004c0e1cfdca31125ff9effddcce', 1685203474),
(3418, '1af440c1adf1489568c6e207cd187b59', 1685274079),
(3419, 'fab4ecfe5ba86467d35c32472c615a6f', 1685327278),
(3420, '2f4ea30ec802516b5ad44304dbeaafdd', 1685370980),
(3421, 'd53d95e2dcefc4765cd93e253c0b3c8f', 1685388496),
(3422, '164b54448f5153b3d1e9b34d2102230a', 1685388615),
(3423, '12b0fe0f20e5c955bb8414c21a003dac', 1685514861),
(3424, 'a760f9e86634b4e33e613c20cac4a8cc', 1685515390),
(3425, '11eb423b002ccb81ebbf92ef4bc12f99', 1685526328),
(3426, 'bc9025a21c6cf92b66e807f04aa777cc', 1685532205),
(3427, '974c7857e121ed689c8d2f5c48b7f938', 1685525819),
(3428, 'de0a415653a36fe27f38c3357398eea8', 1685539263),
(3429, '0274995d84a119c907de09dc62aa670a', 1685604491),
(3430, '725b314926a2ddc4099a751562625b18', 1685610737),
(3431, 'cdcf6464ac607e84009f775249bc94cc', 1685613125),
(3432, '3f721273b096da6c196a324d81b5f1b5', 1685614818),
(3433, '41faff0fca7c4d6a92342e5506ef9436', 1685615141),
(3434, 'fc46a40c8bfaa694f72ff313cc582d41', 1685625213),
(3435, '0df7d0b548dc123cc5b83430539fa0d2', 1685631106),
(3436, 'd92a735a9c3230a6545296b1377481d0', 1685633380),
(3437, '75f992bcf36102fc667b7519ab98eab3', 1685638701),
(3438, '76cb67958d47fcaf34ed46fa59733795', 1685639852),
(3439, '5a789e460f65ea72844158bd6ac17672', 1685640884),
(3440, 'bb33396beeed8615d621cad36a4b473e', 1685641885),
(3441, '084092458feb6f47859c80bcf28db952', 1685646981),
(3442, '04844d5f8df32955f89bea30bdcd3d53', 1685654172),
(3443, 'b990a79a9e4ca024b75eda3d6619db91', 1685655117),
(3444, '67378290074a0adb5db49f4ddc6ecfdc', 1685656052),
(3445, '5b53ae95b0317d35432fdd67721b6203', 1685661663),
(3446, 'ea8b2766afa4fde9cbe4e2b9dac77ed4', 1685662675),
(3447, '70dce490dd9b47726dca6102713a6688', 1685663722),
(3448, '64ef8106570a74c2b68daf7146affa45', 1685666955),
(3449, 'fe0c39bc6ea531e93c2eba71e95f456d', 1685687326),
(3450, '664cf39ed45c9c00d25e2d98335fc3c3', 1685689980),
(3451, '7fb26a744c814e5516b5f1d3593c1987', 1685693376),
(3452, 'e54acb9e76a62b145c6cc30d82b6bccf', 1685697780),
(3453, 'f4d6710047737097aee6b5cb9b5fe2c2', 1685700558),
(3454, 'd29d86944adef60adc9890d7e2a9e63f', 1685705893),
(3455, 'ce936a91f9c663b30bc414b75c033616', 1685707952),
(3456, '1dc28072c909aeccbc9b346a7c5451c9', 1685711100),
(3457, '9f028db65e56eea1c08fe922d77f50b8', 1685711564),
(3458, '9236ac1c46fbb2c3453d1d40be3e3ea7', 1685712825),
(3459, '505fa1cef4a1e1bfe1706121e78243bf', 1685714550),
(3460, 'aa180f791bf3b1340d4412d5995f8c48', 1685715041),
(3461, '4c8aee2dbabc49890c499056b5de411a', 1685716090),
(3462, '1e58f423d81a2af9f58d055b15d55cd3', 1685718594),
(3463, 'd79d5ac92e13563411846c42e5f792b1', 1685742173),
(3464, '0f078883a86fed12090a3f94c31a4d98', 1685762128),
(3465, 'bf9fd3f020d8ec5286e163ea48138e42', 1685762128),
(3466, 'cb05d658203a444b83f6b7573d1c43fc', 1685762129),
(3467, '89ed1accfe58dcb4a813d44cc76214c5', 1685762129),
(3468, 'ab83e6552f8fc895bb656fd383e56ac0', 1685768128),
(3469, '893ebdb624c9afb25a2f4ff7b13440c6', 1685768177),
(3470, '60f997bb2918d75e51f9ba72173f6028', 1685789425),
(3471, '1807bd909c211078fcdc17cc29294c29', 1685831592),
(3472, 'd4edbd45bcffd3079131a17c7a36302d', 1685837147),
(3473, 'b752ec785bb1c50bf982f949f8a5c9ea', 1685866010),
(3474, 'b0f6c082b1a32cc58ee67f365e7fda5e', 1685884379),
(3475, '6580823118dcae0904593594947b3cd1', 1685899738),
(3476, '744b840be4f5aa067598d54572873be2', 1685956917),
(3477, '8320232ec6abf8346b3ce13199756d63', 1685962325),
(3478, 'dd3fb89409ba58caca362e20b631147a', 1685971982),
(3479, '25e5115ed6063b52f63d0e4fcd7bc1b5', 1685992349),
(3480, '01484b5bcf3746258712d482ba867732', 1686007162),
(3481, 'df592d2eb6957660c5b43077fac44688', 1686009093),
(3482, '96540fb0f1cd6842c24e68855cb0106c', 1686013879),
(3483, '38a70b8fc412b485f34d2d1b06db9d72', 1686018588),
(3484, 'a1bdb6bdac1795c00efbc332ffd9bcc1', 1686047501),
(3485, '16f6693d742594ec2775f9df596f30fd', 1686061452),
(3486, 'a4488d2655d171f3bb6a9d4e38c9c1d6', 1686063743),
(3487, 'ffdfefd687a133a6709c9c5b52b9bd58', 1686066132),
(3488, '87df1403ab6172b655d81e12a0fa6100', 1686104897),
(3489, '6bdc782f22f898cc38d24fbc6c45dbe5', 1686111514),
(3490, 'caa10f07955e7ddc19c4308b099b5745', 1686112609),
(3491, '12b78917f7be51898fbfe0ce0334aaa5', 1686124676),
(3492, '7624a8d791f453ea173daed56c52d67b', 1686145338),
(3493, '5d8b96ed5b3cb2121209585224310ddf', 1686156910),
(3494, 'fa4f46cb179c37358e9fcfca1b4a812f', 1686156918),
(3495, 'af7964e0e16b5aea008cb0b6a177531d', 1686176685),
(3496, '56a5c01dc935fb3d9c65258af04bbf8e', 1686193858),
(3497, '026a976b05b91489f6f2163248f14441', 1686202264),
(3498, '0368a336d68f0190c913db8ad0600788', 1686203397),
(3499, 'e6c16e8a6af2cf3fda13653533661e10', 1686204547),
(3500, '1bfe990bdffba3c970d63d9634b058ac', 1686205577),
(3501, 'c7bfdcb501316544a1b93e041d658d5d', 1686205579),
(3502, 'ecd4ed33b0773798cddbcb947aec8ebd', 1686207178),
(3503, 'db406d80fe7a1fbbeb727bddd5e90553', 1686208057),
(3504, '8023aa7a46325d6bae64dc18befcb962', 1686209674),
(3505, 'a994bed579db6d92993af8a459c04a3d', 1686210448),
(3506, 'fc7219605e2502e3e1bc1e3ab527ee37', 1686211268),
(3507, 'b9e1ab417946fc1b1ede8e0536a2b8fb', 1686212109),
(3508, 'fe7c7a8683a69004c0f4ac6c49891444', 1686213195),
(3509, '979a2c7a477bbcec1bfe13854cbd397e', 1686213588),
(3510, '9e5f48f6f72f2fbd5e6ae3127bf354b4', 1686213864),
(3511, '92a05817fff3da0c34fb4cb0cba822ec', 1686214195),
(3512, 'd82966044c52cc6e223b1769fec41cf3', 1686214518),
(3513, 'b3ea49292874a25eb088634cda3a9d77', 1686214924),
(3514, 'f6c14f5784ca42b736301a8cca6fd690', 1686215262),
(3515, '54d0f1994eb20a9fa35c05ed56c29b47', 1686215607),
(3516, '67e012ac5b672b5c5bc53a055c612fd1', 1686215950),
(3517, 'a1da0fafe64f5869cd3da9ed659bf1ee', 1686216377),
(3518, '6e13c07f0db3425448798b2ab515b3b5', 1686216735),
(3519, '7892e6abfd06b791a63f10aa1957f667', 1686217768),
(3520, 'b0c4ea8cd3578410ff4acd080b9c7ff3', 1686218092),
(3521, '584b69ad38cf0c58a47bcdb36b5750ed', 1686218474),
(3522, '92a3b7c5fc17a0e0c0b9860e01fe6e6a', 1686221619),
(3523, 'ad3810e1ebe7aaf8c2490a8b1b8472a0', 1686225162),
(3524, '18c1f79945613ed12c653b8f1a8074e6', 1686255994),
(3525, 'ccc7002d3e3fe176ee5798b576188de5', 1686269572),
(3526, '76bf26868bba83033122b9a6c2974c74', 1686271585),
(3527, 'e8831fcc8ceb6ab5aa6a1e25bf8ef3e4', 1686272956),
(3528, 'a86c77263b9e4235ca1f433f549bc3c8', 1686321254),
(3529, 'c010731a905aa9217e18b773b04e05aa', 1686346079),
(3530, '8c1e253e85e63047ecfc777f939e69db', 1686364415),
(3531, '0babf0d4d44140564f8a1adcc82c7a0d', 1686423192),
(3532, 'bb4ff4d849184f3a4fca0debbe425b4f', 1686458525),
(3533, 'fbee962ff18499c0fa008bca670d1082', 1686473740),
(3534, '48f415443d97ba2f0a70a5f60b26a29c', 1686494033),
(3535, '33f83589f15a571dda953d5810210169', 1686495229),
(3536, 'aaac822c3d4464e7f6193efbcf21d696', 1686496557),
(3537, 'f77fedd1ec5efd24a0ce7fcb20e7f4a9', 1686500073),
(3538, 'f6ae1618d064d6b9678d9e2ad5cc0022', 1686519952),
(3539, '50e5f8950377b926b380b27fc8cd5f36', 1686521487),
(3540, 'c70f49cfb5703694f50ade8386627432', 1686522203),
(3541, '01ae110c6396ff32ac458a58613c566a', 1686537646),
(3542, '92f330b9f9ce5b4405c745a4268ccb5b', 1686557909),
(3543, '4c1b691318bab72d696c3f2d5693f2cd', 1686562391),
(3544, 'ff0ccd42a0d73c60d21ff0cb9f76559e', 1686566268),
(3545, 'f2a5de04be29b675386ce5a43ae5cfa7', 1686571391),
(3546, 'b68978c72ec913834e3950475b66c7ba', 1686613710),
(3547, 'ff4a48191d16347b7d10ee306bc75429', 1686617847),
(3548, 'e11941321c7896935167dc3d42d5f1fc', 1686628982),
(3549, 'e83d5328d252c684f7964fabd89c4d84', 1686630759),
(3550, '129c741617195544a9c4581f76894f6b', 1686640386),
(3551, '26f45774f7be45b6d227deb01b0ea648', 1686644379),
(3552, 'cab64cced33c8485b6e7a6c689528e74', 1686645539),
(3553, 'bcf5ef298d50a2a8e941b1f38855ef23', 1686650492),
(3554, '3f786767c594987d05b14cd5c1655f38', 1686654230),
(3555, '6d49ebe6db64fe326e468287a75c6f68', 1686655691),
(3556, '424c245341d5591b1f4dfd4f61644513', 1686658819),
(3557, '1808eaace906cb496b5c1ecce9a1212f', 1686660944),
(3558, 'cccd906941aee544e2a8a17a6051e940', 1686663132),
(3559, 'f9b79689b290860e538c7ec2cd9747db', 1686693945),
(3560, '94b7682d4e624cf876a90517550cbdf1', 1686696340),
(3561, '049d658216e2b903ad01a05fa55efbc8', 1686700546),
(3562, '9abe417b8e28607a50599819ed249c2b', 1686720165),
(3563, '5cb72d1a3a4b53385a94325d75d77b4f', 1686727351),
(3564, '0502bb63158bbd137560695a46756cc0', 1686769431),
(3565, '583288a25b1ec8392920cff95993ee63', 1686790154),
(3566, '35c1bc6153913d61a360efda79702776', 1686818219),
(3567, '2837e6e7b91498fb5a8266aa8f881f11', 1686897243),
(3568, '876b7a20b33eae93c5fa5a39f23f8740', 1686936822),
(3569, '74c083317c3d50af48e6d0198babcd66', 1686939930),
(3570, 'a8f14771b365524657af2e189c04c37b', 1686943780),
(3571, '12175248a4f01742fe983d675e18bef6', 1686956789),
(3572, '89b8eb4492df66bae3e985b76ad118fe', 1686978207),
(3573, '582b2ce036eeb27a66ac9b8e002169c7', 1686979867),
(3574, '70f9e99ad0dd7b348b68151c012a9219', 1687004483),
(3575, 'cd6d8e0da4454b85fa161722166e8e4e', 1687033159),
(3576, '77e243b15fcd311134aaa3916b441fdb', 1687070674),
(3577, '30be6d658109f226eee74008969d6d8f', 1687072000),
(3578, 'b338848d3a384c1825fa869eb5dffc9b', 1687076423),
(3579, '4697972c8550dfd9118cfbf19efbc8f8', 1687161159),
(3580, 'de65545cdd7ecfe1b9131ef84d15ca1c', 1687161160),
(3581, '9ee8f6a30e69e2de5199abea841ca986', 1687198683),
(3582, '6df1e66b32e6d87f64e68f525fdd9817', 1687199957),
(3583, 'f40dca8d1d8bceea6d64de24709d4d6f', 1687207415),
(3584, 'd70681553168c0911b182e7e408999c5', 1687220563),
(3585, '6b4570df32d3d6c4d6c4b1412873f03a', 1687225032),
(3586, 'a42a5642eec72212ed11549bf842bebe', 1687226106),
(3587, '15f76314c095a4d69154a45f3c050e18', 1687227599),
(3588, '4d95cf755a0c3f2aab30807b209ef7fd', 1687228354),
(3589, 'fd18c54811eb4d1492ff4d046dfb7db7', 1687229630),
(3590, '516affca99c126d3a7db45add5f25065', 1687230829),
(3591, '7c68b63df8cc34207c654c3967995942', 1687232776),
(3592, '7d0a9ed0c248e873d0a8a9bd4b7a9fcd', 1687234134),
(3593, '4d9b361d66025c7ef198581e7b401822', 1687234886),
(3594, 'e870a10200e27b35bf01feb8d90061d3', 1687238798),
(3595, '0de6c9c42860ac0c141a206dfe88b2d6', 1687286889),
(3596, '46c3723b61d95313707748083612b12d', 1687295734),
(3597, 'a98f6abb6c1431ef23d0f810f7aafd6b', 1687305093),
(3598, '3e46e8fb627711a290ca8b24a9fc45bb', 1687321360),
(3599, '467248ad3642006577b679344a2996ef', 1687330141),
(3600, 'e9015cd9ad80e934887b9a1f0843b70f', 1687345026),
(3601, 'ef0f4dd7d6898faa88d3918a058c7e9e', 1687349289),
(3602, 'c6c0f60ee7ba63d0ca8cea965b33942a', 1687353996),
(3603, 'd2786f57dc4f9eceeb119fbc7387eb19', 1687359810),
(3604, '716bcf334107973e6128f08ec084a3bb', 1687360694),
(3605, '7b54a0a241397b8c269f2dbb336b0ac4', 1687361598),
(3606, 'da7c0a492ee344b03ed689e7c5824582', 1687367825),
(3607, 'ef82d5c600a98fd52568eca6515ac95a', 1687371993),
(3608, '51de551db04b0ff6598aed6a1a53bf40', 1687373659),
(3609, '0dc068a510c1dcdd3b8d80ec405ad297', 1687375659),
(3610, '931bb22f4973fb9ccc470bd0f90265fe', 1687377585),
(3611, '456675f3398efa73ccb2f52f142bb052', 1687378040),
(3612, '760e051a9a48ac950839a94c98ee3d47', 1687380810),
(3613, '79223829f3d4b30fff2ca76dfa14e9de', 1687384693),
(3614, '1e7b3bf36fd11672e6d522944e2090e6', 1687385446),
(3615, '732109e52ffb667939e52d5d04c9a75c', 1687386112),
(3616, '2a9ccd9a9bbb82018f21dba82999e160', 1687388072),
(3617, 'e7ae834661093b3a988f74b7aff13535', 1687388754),
(3618, '154ac4fab03a5deb46ae33f5f9637df0', 1687390142),
(3619, '61f2a4df9f3dc4182bbe5ba9c971b7ce', 1687418983),
(3620, '916e66e2e93703970f0bed898c31d1ff', 1687437401),
(3621, '364f1dcf92684f1755c2f9b321bdf593', 1687446899),
(3622, '7af6ea82798e55dfd15e6dd41a1fc384', 1687471112),
(3623, '35360b9becee1cd4e544bdacb7f82749', 1687476405),
(3624, '25c42c61d5711b3b21fe5a09d8719b6b', 1687487560),
(3625, 'd9b0e12c88cab8af481b2c8d26fd9586', 1687566346),
(3626, '75e38a214a6f536baa4a8e35297ad69d', 1687575603),
(3627, 'be2b5104682cfd16317ab83dceb7dcb1', 1687605883),
(3628, '82e76513752f8ccf4b854523fe7baa26', 1687623128),
(3629, 'f7b1471b3dba5c14a5c1e4b0cd9b8653', 1687701810),
(3630, '6ad38959e50b991c00a35d047db4beae', 1687764010),
(3631, '8ece28690c2aaa3b24771ccca6977a90', 1687765949),
(3632, 'b78b5198652511bbe19e9588791f5b50', 1687767536),
(3633, '6f07f2cc767c409ff1440ecf12d65c32', 1687770688),
(3634, 'c12af0fd5a8c10afb5659b7d595655c5', 1687772420),
(3635, '569c375b657da6858cdc3b9ccc50339f', 1687772799),
(3636, '1413df19f9504ed85b5de93b8b5c4cfd', 1687773160),
(3637, 'e48cd92d6f30aedab7a8f80070b4c3c7', 1687773528),
(3638, '8aeefe699288b448f13a6e2c2535183f', 1687773926),
(3639, 'ca80e43eacb194936f429b26d1d710c8', 1687774360),
(3640, '1c0746f0db260a28ec2399416e14c1a2', 1687774792),
(3641, '6c36a32d51d1eedc50908f0d23ff22b5', 1687775165),
(3642, '6029a6f1f1824e77e8607c6678257116', 1687775618),
(3643, 'b38e9ee7e0a5bce0ed3f58611cbccb86', 1687775992),
(3644, '8b6062e7491058f618318f465943ca4a', 1687776359),
(3645, 'f8e85f8fe8e9681a26783472e952318f', 1687776733),
(3646, '197ffdfa5ba5f5dd50b3a25941076da2', 1687777090),
(3647, 'e87d5d602e33ac5ee4feb6636630d874', 1687777302),
(3648, '7f49d83c508496d2c94ffcfd5a944fc2', 1687777524),
(3649, '1a10f81c5e6efb68f3e5a464cc2cd54a', 1687780726),
(3650, 'fe260c333e58dfb2c404fc10abecd1b7', 1687781851),
(3651, '87ca237a2b786b687217578f87300d6d', 1687782116),
(3652, '40c9a5ead293e40b0e62624600b334a9', 1687783441),
(3653, '7ee5ce4575ee2c14274b8e1b53bae16c', 1687784905),
(3654, '42855c1e0f2d5fe9b2065d7b26a50e67', 1687827243),
(3655, '5b9640b9b36cedb62d0da98bb7123bfe', 1687827255),
(3656, '284b7926a568dbd14f6f589404e15a9f', 1687827256),
(3657, '0935f07f83c62aa4583ff9af9867e50f', 1687829746),
(3658, 'fee9099a602854797a4df4af32f4b218', 1687858990),
(3659, '794c49b1292a9c993e9a6b4682482235', 1687896387),
(3660, '4ad458a543a5ee133bd2898363c05c24', 1687912618),
(3661, '48c367803381201e32ee8f7710af1c59', 1687984503),
(3662, 'f2dbaf4fda9c436228fb2a39c96e5538', 1687988167),
(3663, 'd7ee41de36969e2d8a7798ded429c081', 1687995616),
(3664, '31af78109da0dad311148da52a3dfc7a', 1687997798),
(3665, 'a9abbe1a0525a3019c3d6ff51ec88d96', 1688054627),
(3666, 'c5452d2b75dffb24d9030bd65abf4568', 1688064785),
(3667, '8f206123395f48569df1b7b384e6532d', 1688096648),
(3668, 'a4b024a70a8e08ad7a9245855609ac20', 1688110574),
(3669, '614d756d0463c68f3241ee1b2a6e9663', 1688110575),
(3670, 'ec6810dcc5e936df94c49fa4df582425', 1688110576),
(3671, '2e121baaf1a4b2fd7be1b05c69a0a242', 1688117618),
(3672, '670fe3888500bcf50e646b838c8aa0e4', 1688122043),
(3673, '7a09de77d6814e5a70525c0623f03602', 1688134520),
(3674, '164d743e80b9e153288f7fe60a4e78db', 1688145487),
(3675, '9e1dc254264990eb2bfea82c15896784', 1688149038),
(3676, 'd1381bb50603f7c033d97d3784c95886', 1688153462),
(3677, '766be26476bd8773e4fc070cec77dcec', 1688188101),
(3678, 'b576f90a503cabc6dfe6bccb142721a5', 1688211917),
(3679, '55cc31aa05300e06a5c6c49c506aebf7', 1688212847),
(3680, 'e140483e63a8641432011c18066f6c3a', 1688214208),
(3681, '6cd822f4007c9b5ed716092ea79fde73', 1688251684),
(3682, '061563aeb54fc78e474d09fd87f6172a', 1688277455),
(3683, '751e000e056f5f853c296862ee9e71d5', 1688277455),
(3684, 'ba97dad052e4663b05f3c59e50c2f652', 1688280508),
(3685, '583c5759251aebba2bce44b9b5ca4241', 1688317415),
(3686, '4a8137ba670460913547fd8fcd86ca77', 1688327158),
(3687, 'a52236c68105c39b845831256908a2dd', 1688332313),
(3688, 'eeffa4974adc08e02c52c1ad7a8ef170', 1688339167),
(3689, '0018ad2a5b0cc218953efd04d83cab8a', 1688343677),
(3690, 'b1595e8a7e3b180ee104efaf10f9f67d', 1688390257),
(3691, '1b6a19c7cbfd83dc341b4fafddcb69a5', 1688400509),
(3692, '2c1d0c763a7aefe53a162414f7e18f24', 1688400824),
(3693, '3a53d39ae57056f92c0128f632662cd4', 1688419420),
(3694, 'db92d515021c1fe2601103078a736ac1', 1688455269),
(3695, '26e6665b9329ac0d775c4cd2304487d6', 1688456981),
(3696, 'e92a42264701f327b9cd33b74e8507e0', 1688458086),
(3697, 'b4618256361bcc0ac488a609a3ec0ec5', 1688459039),
(3698, '3f6f01acf76ad58f2632d913fb1a5d3c', 1688460941),
(3699, 'd7a98e2eaa6a4989c81ac763cfcf6254', 1688462113),
(3700, '6212d967bc316d56139e2c807bc629a6', 1688474469),
(3701, '43c01c3905a3981c24781c0292fdfbda', 1688478852),
(3702, 'b1aa4ac205559f2ece44b21251b1e31d', 1688489966),
(3703, 'bc8678ca45be4c4c23309ecbe8f91748', 1688498276),
(3704, 'd09f2996ba9c356bf840cfafde0e34c0', 1688517107),
(3705, '67b9adedd86f58f47f90103fc56234f5', 1688560891),
(3706, 'd45d2e81b218250a31923a61e966db3e', 1688578942),
(3707, '9f9f9b1a1d584ee4b0baec759c4a6dc5', 1688579766),
(3708, '84ca8be241637e019b8f2a64282f271f', 1688583906),
(3709, '7891e2ee36d25960c3f33bb26e2ddec8', 1688589877),
(3710, '86f5cf1014281dc47db1be491525ba7a', 1688595510),
(3711, '12100da66323bd6206d8458fba6a7108', 1688595798),
(3712, 'efc8b050439267c561f39d514e6a1ce8', 1688597371),
(3713, '7f927de1e1c6a94d65e60c2d1cb93282', 1688603377),
(3714, 'aa2a87bfdd360debbf4cbe3653fc701e', 1688607252),
(3715, '62bad5f88b49ee0d6aa380f97ddc7f3d', 1688607987),
(3716, 'd212a84c1e7bc9f7e8447dbe5f6be190', 1688623721),
(3717, '524ea06c38291cccb346fb1da03a9432', 1688626908),
(3718, '3192e7c3286bcd07240c4a20450dc01b', 1688629071),
(3719, '84ec3e3ec3d16d729f19fb892b2a3bf9', 1688635270),
(3720, 'b5cd2a691caefff33f8255f279c4e15e', 1688636136),
(3721, '6a10f47bc9778a4ad4a1b9fa7c0b11e7', 1688637062),
(3722, '5f821addef74e1b590362433fd00f17f', 1688649155),
(3723, 'b23a8e49caaa1320c712f4f4f233e675', 1688677018),
(3724, 'c7abb95f2a93e432e5983e0160cba73e', 1688679878),
(3725, 'd1fc3d4b8d34f1b071403d1645888419', 1688680516),
(3726, 'e5e45f6692b79865478b25b025b09bce', 1688680573),
(3727, '83ce4da49c45cc3d585396ad0c9b5903', 1688680573),
(3728, 'e1d0cb271f08315d8b17210bb53a5636', 1688680573),
(3729, 'd5431f4662b62d58570dbb50b5c710e2', 1688680573),
(3730, '98c425c6f363913fe1e75b48509b6453', 1688680574),
(3731, '26dfcd24f7dd3178270d067b1eae7918', 1688680574),
(3732, '9c044b75c62b911609cc20d6d8671bc0', 1688680576),
(3733, 'aa174aeb203b69aa1ab65b222e1f81a6', 1688680577),
(3734, '228994fc39b0424109f044417eda4283', 1688680579),
(3735, 'ca31e959248fd6bd84e74932558b0067', 1688680580),
(3736, '0bee06d1fbd5353af357b040e77dfbf4', 1688680582),
(3737, '80a416a752a5f43eb074b2eaeda8e96a', 1688680583),
(3738, 'ada2d78716bcf5c7b92d7aad82d90d75', 1688680593),
(3739, 'd2be63397461234b19951172175cfdc7', 1688680610),
(3740, 'c16d47e7ecab65fe3fde89f4025d9b9d', 1688680610),
(3741, 'f142f13b76ddc85203e211683c6b812e', 1688680620),
(3742, '1213e57d8e71763a332c170474870b68', 1688680643),
(3743, '08968c3f13774807fec10f20030512ab', 1688682772),
(3744, '63aff43299527ecd68b71d1e40a0b22a', 1688691385),
(3745, '6c9387438de66695c492c0666d63d613', 1688695010),
(3746, '2a9b05b324756bc714565f3a39881b1f', 1688695010),
(3747, 'fe503a3da310c094a7692e895438d132', 1688700847),
(3748, 'f5fe2dd652594e5c4025fc96fe1168fc', 1688702392),
(3749, '6a5d7c41ba4cb959616e300dabb0c95c', 1688704795),
(3750, '180289f964442c89eb84da4445957c95', 1688706092),
(3751, '691be58e59934598926f7b07c4e7b579', 1688708661),
(3752, 'd27542adfd47be81e0c9a35169b81d45', 1688709371),
(3753, 'a95b83fbf80cc782f71e9be3add0ed92', 1688709876),
(3754, 'c18c03ff0d7844f414ca063f0f89e470', 1688710833),
(3755, '588c6d7f2f884ba42176265e9217db7d', 1688711740),
(3756, '9d579794844347cdf7ecd72367b7908a', 1688712431),
(3757, 'a70af21667d20266c0823807ad166f0c', 1688713143),
(3758, '8cab947de68897f0599a95d8e95863d9', 1688720560),
(3759, 'e04d95318a9365f58f731f4c106f0d15', 1688720579),
(3760, '88f0fc31b65d80e6459b344d8019590d', 1688724068),
(3761, 'e64dd6d434c8417c62e694e6c28e08a5', 1688724073),
(3762, '5384fdbc362807ce87872832ebbf5f4a', 1688725542),
(3763, '4519cfef02bb1cea62cd26989bfa874c', 1688732907),
(3764, '7d95a31a20c80baafdaa13dcc741dec4', 1688757008),
(3765, 'aae4ee18ae20a6390fba1e66bd9250d6', 1688757729),
(3766, '34b963ece8b7ce663e2294f1876b570b', 1688759926),
(3767, '62ec7a5805a8e06f5beb18c984ac271d', 1688759927),
(3768, '086f3d4732afd03eb9976e1d7bd7899e', 1688781717),
(3769, 'c76e0655bf09e0fdc08ca2d98925f10a', 1688787825),
(3770, '8f3f5300149d815f7dbece107d0d7749', 1688827596),
(3771, 'ab7ea03f7768ddbb3955800ab531eac3', 1688867207),
(3772, '0bd2cb9bbf13d16557bb50961e6f0fb8', 1688867207),
(3773, '22dc8f9b1e3b623e1d3f29a8efa60c96', 1688880573),
(3774, 'e2efbf050339100200b380970cfb565c', 1688922978),
(3775, '4615db64aac30050f6a1901539c61505', 1688955425),
(3776, 'a581be7e6e1546a33592d9334bf8e193', 1689024372),
(3777, 'f3e673a902315eda36cd10ed4b165fcf', 1689069047),
(3778, '0b37bc53fdff1941df033d3afba26896', 1689074648),
(3779, '4a74d7edec2a54568da3b1595384175e', 1689077572);
INSERT INTO `total_visitors` (`id`, `session`, `time`) VALUES
(3780, '2481d760ba09b5255b169a9291be20a1', 1689079516),
(3781, '48314bde36067e161a918c4bee457fe2', 1689080812),
(3782, '1ec326fdc424c5bf7cf10ca3fe85d5e3', 1689088045),
(3783, '4f9de61ae6a6db6d4da6a460a676d2d2', 1689090615),
(3784, '89ee9f7e6e8885ad5077a742d1753ff3', 1689092038),
(3785, 'db8717ce52b2d11012b6efd7150c5fbe', 1689097970),
(3786, 'ec82cf4cc73cfef1c05d8b6548916cc4', 1689099498),
(3787, '41b83b3b48eee90e8edfc107d93c953d', 1689101419),
(3788, '90bc4f0f9b5eb578caa2132c59fec17c', 1689104378),
(3789, '95e3ff3d8c92ce70a7633378d686b9e5', 1689105672),
(3790, '93f2ab958066d29832c7cddeb85ac3fa', 1689108473),
(3791, 'e4233d61498bd854c60b0c51cb805377', 1689109364),
(3792, 'ee66bd8fa0297e05ecd1becbb761f76d', 1689110174),
(3793, '18b5c2c4d6702b7db5dfd5cfe60c9394', 1689114654),
(3794, '26ad22440d7dac084a52d816c46234c3', 1689115218),
(3795, 'a85abd1bbc2e43f2cfef5ac0b0844604', 1689116377),
(3796, 'dd2087686a14a02a43f1696996160a00', 1689142525),
(3797, '7576ebc705086cfbdf02489d167265b1', 1689144802),
(3798, 'ef612f38a3243af9ac262e08b569bac7', 1689146834),
(3799, '7f0bf9185721401339e425d9de2a00f4', 1689154293),
(3800, '4603a262c61970da0c8341cf1eb084ea', 1689156205),
(3801, 'f8565b6082db4c9c8e5b0f688a244d20', 1689180388),
(3802, 'a89406230d7655b4f2d90435c2ac1a92', 1689199535),
(3803, 'cbd6f3e07410a44b6a247b6290db7dd4', 1689208680),
(3804, '32242b1770f86371e6cc8c0b6312fd10', 1689213852),
(3805, '55aaa3962333a0d41f67528c1fbc110d', 1689218846),
(3806, 'd4416ebfd422e596cebc618e9c7fefc5', 1689231664),
(3807, '4564eaed4d32b530cdcba3796a3ae481', 1689287088),
(3808, '1ea76dba2ef199b29b272f5d2b024e70', 1689299356),
(3809, '6665ca77a23dfe378b96744079367085', 1689303502),
(3810, '0edce22152cc04917c693b67ca0dba6a', 1689326736),
(3811, '1fdeb117458ab4b4391ff6d332c0c7f7', 1689341129),
(3812, 'c1dfe8de98fea7dc1aa471c3333ac09c', 1689344743),
(3813, '739160ecc334c7d7d6149d2b0e7d974a', 1689348407),
(3814, '4ab2049e9508a14d1aba9d9303ee0691', 1689349540),
(3815, '0cf41e69ac3c8fa1a49f5b8f2849d043', 1689350246),
(3816, '6036c88e9c881d7daeed48a7ca22d766', 1689351009),
(3817, '9b246532fcc44a8e622a96989c077ef5', 1689351668),
(3818, 'b57c56cf1c3e6ea9b0793b954c4348e9', 1689352380),
(3819, '35ebb8c2983c3cf591c556d4b475d0ab', 1689353059),
(3820, '7fcc2d8d250340f3096d615a640015b0', 1689353777),
(3821, '54b0f9100ada9c0175c6173e3d453d2c', 1689354583),
(3822, '40045d675f23bd6c2620b75d88a212b7', 1689355433),
(3823, 'f9f044dfdda332e8629e65265340905f', 1689356265),
(3824, 'e4045357a21aafb80ab7fe38ce970c91', 1689357124),
(3825, 'a90966d1c89b0a12f14c3fe7d8c6325b', 1689357979),
(3826, '525aca65fd0dc3f000cb894bb34db6d8', 1689358598),
(3827, '625cef5c00ac907495437b901b37e58b', 1689358943),
(3828, '1b4f72475a4e26173f8ae9223fa11eeb', 1689359039),
(3829, '80b4e51f8be2def8d0fe9b4e72b59648', 1689360361),
(3830, '0cd3f0afdddfd45ff0ea2f850334562a', 1689361652),
(3831, 'aa0eacb24b7e14107bba5b9794b1aff3', 1689362888),
(3832, 'b2569a3895bcc20f29fd6661650e6e70', 1689364253),
(3833, 'e5869834399e9a00bcf3b7b76950a916', 1689365644),
(3834, '99f91dbe6c039312cb7c39af36d32530', 1689367206),
(3835, '16729a1b6b8da36e2573e40458fd717e', 1689368732),
(3836, '4a5e93db6cc4b32e1176b5dfcb781267', 1689378576),
(3837, '24c64233b799991406d1f1adb4c3f178', 1689378965),
(3838, 'd66270eadf9b599f8f125d615dc4e3d9', 1689385743),
(3839, 'abdedfb4fb8627f48c105caa585b811e', 1689406349),
(3840, '460b83a35aedcf4fc00535b30325eb6c', 1689408567),
(3841, 'fabd1767ad2d25d68aabd6e5f24e6e3d', 1689411857),
(3842, '4eb87fa377567b0817cd1e72a0783ab7', 1689449725),
(3843, '8a3b199e4729dfff29bac07b5b9e010a', 1689467413),
(3844, '45b06ee4fc82bc855ae391a7356ecb54', 1689475754),
(3845, '958ed0626d19db5cc3b7d5cc6555623f', 1689475763),
(3846, '9a5e6feb09253d582ba62625158a4f37', 1689476655),
(3847, '5af047b8cc235906129e5be24b6afe63', 1689476657),
(3848, 'cb3d9ae4798ee467f325bc40c23bd084', 1689485293),
(3849, '7aa98e883fcf37a11d975af84cb4e2b9', 1689505355),
(3850, 'b48bd37231881f0f4ef644621d9e0076', 1689518837),
(3851, 'b19af291edc045ae6509190bca41caeb', 1689533148),
(3852, 'fd9365ca98b7768cad191bcfb82867ed', 1689544055),
(3853, '9eed7bba1a902afd6cfb5c554c033bee', 1689548176),
(3854, 'a37848992c9c68110fa10777b42cd928', 1689588223),
(3855, '0e4834de41f5134c4cb83524b7665571', 1689588946),
(3856, 'fc3388829d25b8a83189274a5ce1eba8', 1689591586),
(3857, '81f57b84e39df113e92f5464a6601dfd', 1689596877),
(3858, 'd8c7e56cbd34bdeb6149e3713db05c8a', 1689614492),
(3859, '826e8578a4086425cc640ed6d2dd6a65', 1689633246),
(3860, 'dc821ad84c9168554601b8e773d04fbc', 1689634920),
(3861, '1a002cbbe76b41b87142fbb6d3992995', 1689639425),
(3862, 'b4e352238479d5ef89b5119fa2f700e1', 1689640175),
(3863, '738daffefd68c58bb3a98dd6e8b8c1a5', 1689658395),
(3864, '39780b020f639202fd5ef1149d087470', 1689671890),
(3865, 'f74dcdad81e88732a09ad32b5ea3b6f6', 1689684930),
(3866, 'acda2a6f83e31f1f62b20be2c51b7d56', 1689700256),
(3867, 'ebe9bf6bdfcf2a40b04f1bc9a32c9317', 1689700256),
(3868, '7379013daf21a5169dfb9e1564340192', 1689704386),
(3869, '934804019adb80e0d6e92ca1442e580b', 1689710101),
(3870, 'ff066175a41daae746dc687ea9ccf117', 1689745840),
(3871, '924b73d85acc1e24c4f7f719f8a1e5f0', 1689751134),
(3872, '688c495360eba62584e5364dc15d89dc', 1689773123),
(3873, 'a8c967963c678ca865ba4b44f77b1c6b', 1689777558),
(3874, '6b88daa5b3cbbf002f26b62a66839c43', 1689782370),
(3875, '0ac837a3975ff1a3eba12d8bca195539', 1689782805),
(3876, '6d1c85a58d14eed454ac6789b4c186a8', 1689823392),
(3877, 'eefc1754853a8d053068329c37d1d5fb', 1689859924),
(3878, '2c778f3cf86c38c3afce4f524566351e', 1689881455),
(3879, '3f534691179fd73ce56da7e2f5775805', 1689896487),
(3880, 'b90cebb0bc3169cf921a6fa8ef3a7605', 1689943203),
(3881, '14dafa3e4cdd9eb051d76d9f908088b2', 1689948642),
(3882, '820f02b89f5d7f8da87d09b2e3e8e96b', 1689950853),
(3883, '7ea92628d3a10164b84c3da3ec237831', 1689951922),
(3884, 'b243a41b80810cedd940b20bd9a838e1', 1689967258),
(3885, 'adbdeff4c1d4c43e6d4a2808ab81a0ed', 1689979553),
(3886, '448d5b413fddf2853e0bc77896849196', 1689998942),
(3887, 'f575b92272e469ad4bf2faa862e051be', 1690019908),
(3888, 'fb29e73830abf5a5498c5d1c9246ff7d', 1690019908),
(3889, '64fab54f07c366332f93f47a5451a438', 1690020391),
(3890, '68101e9cb16d15766df65d82e12fa094', 1690024788),
(3891, 'f96c9fe4b6d9ff17a9cb42cfb7b65b0d', 1690037196),
(3892, 'e96bb05e495c690fb70729ebf3d8c630', 1690040322),
(3893, 'fd4dedab816acc0d1b189b323e143a70', 1690096367),
(3894, 'ad7954b10427ce4c6ffdd4e6758d5e4a', 1690096368),
(3895, 'd7c12c641c5588fd94f018e1ddff1113', 1690107205),
(3896, '137678e3df547a96d8da7474bdad5278', 1690108067),
(3897, 'c12e0417dc88e84b4753e1c0a234ea1b', 1690125997),
(3898, '43608b52e65a0be09c7e4aa0f95d7121', 1690132445),
(3899, '5dfce01fc6f4db300470859554a5f978', 1690147319),
(3900, '38d4da0f86ea90942f64972dd0a4d280', 1690148952),
(3901, '9f594fa153ea0f9463a62c930dc25e8e', 1690161799),
(3902, 'a0c66fd157cdcecc5c8ec2219ade6aaf', 1690167082),
(3903, '3a2169861d7171834bb0e3b614302788', 1690170116),
(3904, 'fb99522fa9dcfd6a0ac0008d8a6c08e7', 1690173809),
(3905, '33271dee411b0ab7379db8d23e109eec', 1690177685),
(3906, 'ce41fb06328cad7454a5f1e687f6bd8e', 1690177685),
(3907, 'f39901ed235739f6398aec96dd1ff6e9', 1690183471),
(3908, 'e7bdc47cfa4022fd572052a46318015a', 1690195243),
(3909, '355f36b343770133d7fcf04535d872b0', 1690203405),
(3910, 'f5961ebb3f27f8c00b5a32f3594ba786', 1690244687),
(3911, '57ea6fa27a055469ad36d4262a690f1c', 1690247601),
(3912, '4b379752a6b25f73264ebabaecb9a7fd', 1690251678),
(3913, '4d05bc86ddc64a871fea124646c73a9f', 1690253342),
(3914, 'b2c9df738537854960ebd5311cd9ad0e', 1690254680),
(3915, '6a58bc51c18dfaec7ba90fa660a0d07e', 1690256013),
(3916, '999776b350f9407d50ef499e718438d7', 1690257456),
(3917, '3095bdf331b1306ea7b6d219adea7b7d', 1690258846),
(3918, '2b43598fe285cd7d971867eb38f476f4', 1690270402),
(3919, '0bd0d5ecbc1b3ceb32db1e1bc141e768', 1690271795),
(3920, '3160d83b80cb8738bd655b7b3730f26a', 1690273316),
(3921, '20189bac39f2d149d0d2927cafe9d35f', 1690273823),
(3922, '873e3c2ea05aa6bdf13fd5f9f26780e1', 1690278381),
(3923, '7038bde97f62a57fe5a7070bafead949', 1690282038),
(3924, '32c88e53fdf5e1bd81e55ae7f843aaf6', 1690287624),
(3925, '3081cdd435d352827a299ae49aee4376', 1690294380),
(3926, '48968a66b548863834a7fbff7c7e387b', 1690308502),
(3927, '42a7d9e7b9d697f1e636b479a6c95ae2', 1690309606),
(3928, '6e389a9727031ef2a7fc59f1e9977326', 1690326032),
(3929, 'c1fac0f6232969242534fa21fa9a5728', 1690337221),
(3930, 'e0fce9a68713b0b6ab94f8a15a7d0a96', 1690341497),
(3931, '26e7fbed667ce32a3dbdd3c697203603', 1690348556),
(3932, '42281abdacd0e9259350ff7ed8f0314a', 1690362219),
(3933, 'ad2abeac5b1d20865f42931e6d4b122f', 1690366807),
(3934, '722353c3614a290255638301dfb4b4c4', 1690375442),
(3935, '86aa2ef3412f331ea10e673fb10d4b85', 1690378215),
(3936, 'be96786817ddff004287f7bbdd9bc35b', 1690404309),
(3937, '92c4e962f64735defd392cba5bf7b28d', 1690409646),
(3938, '475fbd5ef31462b2cd4ba8c84feb3e79', 1690410800),
(3939, '99c03f2457f69fe9ee09b1b6c96249a9', 1690412329),
(3940, '1d2f22f02330d1e2099dfc338ffd01d3', 1690426206),
(3941, '012772f5b5c471f43ba1d42406434333', 1690431566),
(3942, 'b315ae197898d38c10ac688b9ec0e1ed', 1690443721),
(3943, '7afb052c904ad9b943327d9caf2341e6', 1690461343),
(3944, '52512c53586ef3a73f37f54f0a796c25', 1690465782),
(3945, '7a31edc3d0f97431e2da3fc06937544e', 1690491470),
(3946, 'c1525d2670eae6e1347ad136ef005c57', 1690504123),
(3947, '078584f9d7c40aca7cb7a233ba17b4ad', 1690505662),
(3948, '8b7cc28179bbe1601f4055f8b7eb14bc', 1690507278),
(3949, '61665256fc87db697c29cad6c899ea1e', 1690509012),
(3950, '94ee7868f34a2c30a99bef3c4c2557cc', 1690509282),
(3951, '82379674575cdfd505c9832a14a9f997', 1690522331),
(3952, '780e890728f8daaa5252ad29b7171af9', 1690526106),
(3953, '4d619a9feb8fad8d5f3203ae34a91975', 1690529111),
(3954, '332cd09c007b5a99b40a21ee8c4afe40', 1690549552),
(3955, '4c98f17219a9a8000a91dfaaea23fe4f', 1690553486),
(3956, '9dcffe5cee41984bb285874ebee344ff', 1690557640),
(3957, '3426a36f36c7240dfea42c178f43c515', 1690558395),
(3958, 'ac429c5c93451c3c7eb88a393525d575', 1690563135),
(3959, '69760c38d1edcf83e26c0bd16675f72d', 1690569546),
(3960, '7d3287dae030f6106e9a719315811629', 1690576919),
(3961, 'e059973d0aecfd2f0c5b359814556192', 1690584132),
(3962, '0cbbf9b2ab6650c971408ff475b0f2aa', 1690587895),
(3963, 'cff9197a06434381e63d35e20d0f9a45', 1690596931),
(3964, '411a42351142106ceb6abc94129bcd32', 1690606635),
(3965, '84b8813e29c1d5bcaa1d1f564dcba479', 1690610126),
(3966, '8c98a875ab39ce41666b0e7279b31074', 1690616347),
(3967, 'b7fe71349fea165d141a826f4f8cc8d9', 1690621614),
(3968, '491d452bc737cbf72381260df7fa5f30', 1690622925),
(3969, '5e975247f4827c7c2b9dcc0b2fbfa523', 1690629503),
(3970, '1487156585414fe6ac55d667fc1f17cb', 1690631766),
(3971, 'ea869028e4529a8b562663c56055b5cf', 1690633479),
(3972, '90ee9045f9ffc0b58e643ea8874cc9a1', 1690635072),
(3973, '763947e44ee85c52c3ceb46b0968dbdd', 1690635267),
(3974, 'ec21ecaf4310c33a5da497b5fdf7e04b', 1690638923),
(3975, '90407df354133a9383cab2525b0d32fd', 1690640345),
(3976, '1e5ea6cc789901a480bf095754172556', 1690647389),
(3977, '7632b48dfdafce29a721c738ea2658bd', 1690648930),
(3978, '6d8c8dc4a06ea0374ed2534649ce3ccf', 1690658762),
(3979, '1ac0ce57981f253d99cf2b21b50ca636', 1690661768),
(3980, '5ec55259af99cede07ead61d58ed242d', 1690665016),
(3981, '700827bcbd6adc5e3d0d9c97ec774393', 1690667531),
(3982, 'b4ae07f68ca0ba8758f8d8e841d656d4', 1690667552),
(3983, '533fe4cb6faa7dfe6516b20907456bd7', 1690668160),
(3984, 'b177ad5591a6ede516ee3d8607d05ddc', 1690668180),
(3985, '16b8a04b3e5e086eb22cf683d7bf448c', 1690671064),
(3986, '701b04df8ae60976d94f218010a6de0c', 1690674619),
(3987, '34f1b4720505e5bbd67a2b60b97d966a', 1690675637),
(3988, '610a494f3648fd5d8abd4bb2577ced9c', 1690685363),
(3989, '22c269787911a6ee11074cb7ffbd29f5', 1690685619),
(3990, '9127cdae2899c38cdb96c7aec5dcc1a9', 1690692052),
(3991, '2a278e381cd104262fd889ac7788b77a', 1690696373),
(3992, '16c04cea4a23e9e10660d704b8afe071', 1690701797),
(3993, '68f70a4438cb839af05b486f60752167', 1690710168),
(3994, '211e58731b7a1d0758a8e606b177e05c', 1690710172),
(3995, '391a38ce81466eed27114f9c7ed103a8', 1690713343),
(3996, '0ea364a0d92f6e1a1118019bc39c357c', 1690746426),
(3997, '8aa93c74577072dbce545c4fbb486568', 1690752458),
(3998, 'ece653785ce8342e439abe61349b53a9', 1690752567),
(3999, 'ea22ade9bd8752f1db1222d80c87fcfa', 1690766473),
(4000, '131b2fe95698fc36e12b6ac25cdead13', 1690767023),
(4001, 'a86af5a31e470f894e6c2cfed91e73b5', 1690775968),
(4002, '5830e92de72e6982eec6b5e2ec6c2637', 1690792890),
(4003, 'deec8e832d3c5f9d974dc2909417955a', 1690803196),
(4004, '6ad478e00c623043702ada2acc5df564', 1690808197),
(4005, '67c41184f356ddc6d3c269077b2670c5', 1690813451),
(4006, 'cfd013c48660f800c205a7c0f29281dc', 1690813464),
(4007, 'ad0c8a3684b19343d7d736bb5a45858c', 1690826880),
(4008, '552e6aa35100d2a97c34010a69507a24', 1690829916),
(4009, 'd846a385495ddc59d12718016e4dad94', 1690831510),
(4010, 'a532501785f8ca77b9087ad7533c039c', 1690833118),
(4011, '8c3fcbeb8e8457998c7cd1170fb1aca6', 1690834774),
(4012, '8dadfa6ee36e1e06a8d1b1092b3e5785', 1690841727),
(4013, 'ecd906674f383389c7c5c360901b211e', 1690844813),
(4014, '49345b4e81d60989a25ca1d4f3e4c7fc', 1690846056),
(4015, 'e9ff820a1b2363eaaa87725648eaa4b1', 1690848543),
(4016, '88b8edb1a3a8aa8e9be4003e85db0704', 1690852850),
(4017, '71512cabbc6b071525170b060643ce6b', 1690854186),
(4018, '06c2f7f3beb885b8445f8729ddc1b653', 1690854895),
(4019, 'b9d1bcaf05b9716f93372af29940725d', 1690855559),
(4020, '3e9af081378d60d39c531a77446b1ae5', 1690856345),
(4021, '1f6108f416b3e2db1ba6584abd6887eb', 1690857003),
(4022, '199d7ae7054a5ac879de6911579d6d22', 1690859480),
(4023, '8185a883e8dfb44de9df61da1d3e8056', 1690870265),
(4024, '7c17da1cecf613bdccf62502e1fce7c6', 1690870539),
(4025, '1b1db3bb52ab39990906e0828c8a0bd7', 1690872732),
(4026, 'bf3bcfd92162df00ccfea5edc6298cfe', 1690873808),
(4027, 'c42799a71fe709de103558af033a6a95', 1690880449),
(4028, 'f0cb63f7734ea3695cd9c4663bd9093d', 1690880464),
(4029, 'd637f4fa665fd8912e40d09f78d5fc73', 1690882009),
(4030, '1f00539128068bc8c1fd643af1f0b395', 1690883867),
(4031, '58ff459688042ce2a5f26f8be2435d85', 1690897308),
(4032, 'dfa6c99a08f99c5fb3fb2ae8d2bfdbb4', 1690897332),
(4033, '89c3ca5d8a12f27e4ce05733d968c350', 1690900591),
(4034, '184c7f0fdc36b4823c7a69edb122cbab', 1690903731),
(4035, '35e63888793268359a2a57b52d1e02b5', 1690904135),
(4036, '180c7b48361bc338767b6ca1ea095d38', 1690904164),
(4037, '13a1425574d9f16229d535abdc02fcd7', 1690904714),
(4038, 'd139590ff1a2b036e3ad21efe31c8f12', 1690909058),
(4039, '28abfd8d5762488376a22a67aa183e3e', 1690910139),
(4040, '19c877d89e01b572f6c3d07531de0b29', 1690910335),
(4041, 'c4431dd329444c7d835855ee0614d57a', 1690912953),
(4042, 'c9225f16dcb7384e0b256963dab499a2', 1690913430),
(4043, '5a7b6e1c6b8c1cfb7512a3cde52c3b53', 1690916570),
(4044, '117274f3d334702830310b576270a9fa', 1690920259),
(4045, '38394089ad30cfb94ee82b92e908e71c', 1690921443),
(4046, '43033638ec6939e935932ccc67c41d8d', 1690922123),
(4047, 'd77a86069fb1d3a3c3044cbd8f7e3eef', 1690922836),
(4048, 'a4d808e309882526a14f310ffaaad0fe', 1690923332),
(4049, '85fc8e09ad3b8383e9fabaf85219ecff', 1690923477),
(4050, '5e980cb50d4369f7dd51852f6467cbd6', 1690924190),
(4051, 'd1622c12debe891ab63e12f22b7a676f', 1690924850),
(4052, '236ff1cf14b7a4854108114003f665dd', 1690925532),
(4053, '6c4eb8c8669f1aff72088a343739c87a', 1690931537),
(4054, '87c05e9650c1e881e2fe322cbe35180c', 1690932446),
(4055, '2a8bfa031472d7acc8fac3c7bb681450', 1690932701),
(4056, '6a71fef32d26408faa832b429e2af521', 1690933390),
(4057, 'cec5628810230b705e6e8791a1253a8d', 1690934347),
(4058, 'a192a9d2608f0d67330f42ac17a738f2', 1690935317),
(4059, '2097181cff4a9d931f5ddc5f39c1e9e2', 1690936209),
(4060, 'eadac4604cb5b9af8f505fd959af8fb3', 1690937158),
(4061, '5e69e4286d0044bcda0c03be3880c7aa', 1690938083),
(4062, 'cfbb52d75ae275c868c3834b48013c87', 1690938970),
(4063, '7ef7bb4198c2c2a0bd23320a8703d444', 1690939136),
(4064, 'c99dcca60359402ce399e96a243abf1b', 1690939185),
(4065, '4c7f83d467fc75ed219197ce257044ac', 1690940010),
(4066, '17c712adfa15eb75753036df20099d19', 1690940957),
(4067, '7789491db69762ae8b8a6f6d2b5f0618', 1690942440),
(4068, '3a6a970e752dae698588d35748c94009', 1690942539),
(4069, '813d56ab4306694acbe25bd24731a6fb', 1690943206),
(4070, 'b9df6a7e5cac96493be8af55fde5e4a2', 1690944583),
(4071, '1d8d883fef184e02d33817c59a695910', 1690952778),
(4072, '17980b52f5f56bcea51d020e058dc05d', 1690955305),
(4073, 'c9908d7b9462e728449a73ec0de64d5b', 1690955415),
(4074, 'e5c1da918f85a3be47c61f354259a291', 1690965006),
(4075, 'e8a628fb98fb977338658ef5bd22421c', 1690965027),
(4076, '236a01faaa4355794acd67e2c816d5eb', 1690965081),
(4077, '169aaa1519aa54f3d6aeaaad44a46c95', 1690972052),
(4078, 'ca1d69aaa8c1ff0df7ab4f18d317c1cc', 1690976438),
(4079, 'ce6d385ea9568e41ef6fc7ce201394d0', 1690981242),
(4080, 'd595751d08e68e986b26e9cf276ac8b5', 1690984798),
(4081, '2e5996898c2ed171f662645073bcfe1a', 1690991081),
(4082, '6bcf557f4cbff6ed815e33bcc8c4ce98', 1690999592),
(4083, '71d5cc6c27986d053bc35d33f370f0b8', 1691007333),
(4084, '957015a4f7b31bab243e8183dec87aad', 1691009583),
(4085, 'c5bd105678b9b7ec5e7fe13ce320fed6', 1691014176),
(4086, '941d8b5ff723a485ca568e62b5616c49', 1691014927),
(4087, '65672d0726e47a07489b29854c85bdff', 1691024654),
(4088, '11d7dd714a8cb6ed2367fa6091ca21f0', 1691032157),
(4089, 'd448e01048f37e9b040a4385f4b10404', 1691045137),
(4090, '01cde21856af78ed090b9eeb6efe17ba', 1691045776),
(4091, '94951495d893282f0421c275cd9b7f29', 1691056054),
(4092, '8c3d1762a404c4363f1628d4ee9a2bec', 1691058323),
(4093, '9fc26f613d189e14f4b0e9f9dfd01870', 1691062904),
(4094, '42d194d319cb89c64906aa79fdfa8dd2', 1691138126),
(4095, '3a915a899b6937d9abd253307fc489b3', 1691141165),
(4096, 'e4e469af27e9f03f03d6c7cf1dc5cccb', 1691147815),
(4097, 'e8ae8814faa538eb3877844f598f1e16', 1691147832),
(4098, 'c8209ad07d01235130a0073261441671', 1691149724),
(4099, '0c9345813dfe19c8030cb45a488b4c79', 1691157436),
(4100, '9e3ac1edcd0bde76f57cca2dec39471a', 1691158130),
(4101, '580deb4aca4b395a972c14f0dd01646c', 1691158392),
(4102, 'bc112aaa39712c906aa2c16b7b3b1b3f', 1691160866),
(4103, 'dcefaa7468290ce0403d5968733a41b9', 1691161087),
(4104, '903080d34a7735a3285b26019d3f1262', 1691168421),
(4105, '238c123b7c3ae4658b70d7f48ac34fc2', 1691168530),
(4106, 'e730bb538cc3a88f9becba1cb19a9126', 1691173085),
(4107, '459fbc8c6f8124ec4189b58f47492d6c', 1691181276),
(4108, 'b2bb9091794031eb014e4c5059d92dad', 1691181295),
(4109, '7d65094ee5d931c2b570a09ecc240efd', 1691181389),
(4110, 'ebedb60a82fc711ffa8180a8f8f1d9dc', 1691181870),
(4111, '66c49b2d2a74ebf93c4599d25cdac74b', 1691182970),
(4112, 'ac19ae33f9ce1c071394dd74efde01d6', 1691184342),
(4113, 'd6bf196e7c8ffa728a185f109df0e3fc', 1691187710),
(4114, '2d96305735949a419e70173b3fbb26db', 1691188184),
(4115, '5c24fdd87a1291c0f392455de40e8134', 1691202707),
(4116, '2282a765906e73744aefd12b0576b8cc', 1691211905),
(4117, '5ad3f967bc6171057c40a22f10bfa611', 1691212650),
(4118, '3e537b4e35e3531543310ec5fbb952a8', 1691214905),
(4119, 'ef3da71818f8efc38205ca8a487c9753', 1691232014),
(4120, 'dddc330c9b8cef866df7f5ee6b32052e', 1691237509),
(4121, 'f21477f1f087c1887acdc6434a749002', 1691254386),
(4122, '9032ba02e1feb308b926084d5505488f', 1691254762),
(4123, 'd9d72af1c55bb6adf698d126fde4ff01', 1691267480),
(4124, '45a6980660801e0efb80432274627862', 1691284161),
(4125, 'a7e6ed79a34e4715f0f5460ce6181999', 1691288416),
(4126, '00b223db8c71166c713ec0fba35c58ac', 1691295891),
(4127, 'c7b7967b11950fa621ab550ffd3fac17', 1691295891),
(4128, '728605ed6e0232a04db67cdba7c083d3', 1691305363),
(4129, 'da5c1ce23f250db1b3421bf81ecf3c6c', 1691309650),
(4130, '8bf691a0857091c92077e68fc95f6b1a', 1691310026),
(4131, 'db4e6b4cc21f1c120eda144e1b1f1322', 1691333559),
(4132, '9e4304be35294218f52e7af37f66ff93', 1691333835),
(4133, '8c5af46c8ad992668dd596a2ed656f00', 1691333996),
(4134, '397d978931a9f53f98b5931a6c57f660', 1691344464),
(4135, '283c13e68a6e6a533fc8fd5121a275d6', 1691355148),
(4136, '3271fffefaf83a956118855aad2fd90d', 1691357483),
(4137, 'd066a2381c3d30377e8a6dd36e2e51df', 1691393666),
(4138, 'c1499b0082100d3c523d6b3a2ebedc84', 1691393667),
(4139, 'e9c465ee680210f4fea3b0a95ad0e4c2', 1691417782),
(4140, '886a4eec89ffeb1f1f130505b3a53f83', 1691418010),
(4141, '6386ad7f6e8ead78078748b329af6040', 1691428286),
(4142, '3cc7dfda9ec4dd9ead6470c48a67ef12', 1691428324),
(4143, 'c3514d3fb3fa77bb61d981fc8a79f8c9', 1691429899),
(4144, 'c5e0d262aeee66b23ff2afe0374a1721', 1691430015),
(4145, '015a88c0e0a69f0476507701116d413e', 1691434940),
(4146, '418da61d894ac0c087481db35feb5d88', 1691436706),
(4147, 'b9a9dd27619605fa97ccf242a176db03', 1691438006),
(4148, '0b47625f013e383d6098a91bd58a7923', 1691438375),
(4149, 'ec8d97d3e82dd9014ead5deecc06d7d8', 1691444771),
(4150, '15d375b691753c01917c928afa8ddd42', 1691445569),
(4151, '1da1f16de6e2ada57d69e1f815662732', 1691455400),
(4152, 'ba820380dd68c2936463746229e4a84d', 1691461211),
(4153, 'be0e09b3aa57162c96c9a18ea00b704f', 1691462146),
(4154, 'c7a1c32986a2ebc4b21c6d301ca00e05', 1691462561),
(4155, '25bd85b0549660a3588b00ea29a87e7d', 1691468439),
(4156, '35db8733fce0ffd272d9c7ff4c05932e', 1691481382),
(4157, '6d8dcfbcc8d1a68c69fe2e42a8b152bf', 1691483310),
(4158, '7700d6acc6424a9065d1754c626bd710', 1691491080),
(4159, 'f1ba38173b8b4505c72ad7d9da6b0bca', 1691494458),
(4160, 'b6e63a74b985a618b173953359f9cec5', 1691493726),
(4161, '5b5786c9a661c9cd1f24c54b06f3dd79', 1691505144),
(4162, '515e89a8b87c47b37a1cb1b3e3028c19', 1691516146),
(4163, '3fd6479169086ae45ad70c4c38acf6c8', 1691523270),
(4164, '677fe229ce332bd160bfe2b5067d0ce9', 1691526975),
(4165, '4893987c9a42388847eab0507681bcf7', 1691554387),
(4166, 'b2c27ee07fa3dc9ab72852a1dadd29c3', 1691586189),
(4167, 'e9f80f1bf7a6ca4e6b8d4c71bfd91a88', 1691591234),
(4168, '5d83fa7496cc81b5a914ab8f9ccd18e0', 1691592644),
(4169, '9856fe78d22dc814f021d858ec2187e5', 1691604542),
(4170, '2a7d244edc307b9625579938f36d9fcc', 1691668281),
(4171, '50c82dd403bdc4301e0500beda3e45a0', 1691670558),
(4172, 'b49eeb728d8ec455048f4dc421eea830', 1691680890),
(4173, '1271764034010c8bc15689ce3ff5977b', 1691680918),
(4174, '5fd6d5e74e3b33fa58b0c8889c3b72d3', 1691690134),
(4175, 'bb11331c1b21616aefbb258dbcbd8c69', 1691697543),
(4176, '66d8db9fb64246859ad9242c364ec8e2', 1691700785),
(4177, '5ee8f9e03a1563bcc836dcf6618b2372', 1691717867),
(4178, '0978726fac02c10eff144b21f45439af', 1691727598),
(4179, '70cd0ce79cfebde08bfc05b073c08e6c', 1691730347),
(4180, '8dba49cee553c1781ad542b8362182c5', 1691734440),
(4181, '152ab4bcab52a553b6faa56c53b0eb82', 1691734614),
(4182, '137a0f72496c50aee84b1a8b33744424', 1691735929),
(4183, 'dd9aa7f34690e2e3b23c329f1d15ddb2', 1691737243),
(4184, '3e6130c42df2574bccad3274974a14a6', 1691764727),
(4185, '8a7053a6540923408446e332bca342cb', 1691766968),
(4186, '98cbd530c0769480f415718237c53121', 1691770723),
(4187, 'cae5fca0384676a5e8b0396a38eaca34', 1691771816),
(4188, '61fea3de307a9bb17c9e0f9ab6d523c6', 1691781933),
(4189, '20d2f56dd71d6bc5d729225bd3131bb4', 1691822459),
(4190, 'e2ca16c4f49db8331ab3996d3f2a2af9', 1691823186),
(4191, '8db2b595ec998a3de80d79dd82ab89d9', 1691827789),
(4192, '9b927a52c9e44d505a534b936cae3e6e', 1691829415),
(4193, 'b7ac5babbadf67d69ca7e26a76070a0a', 1691831251),
(4194, 'd17a059e74e63ed78859fb8dc8b71c6d', 1691834616),
(4195, 'dcb144b033b7409f8850bbfff9d5da2a', 1691838689),
(4196, '2baca77a0defeb1106cf54ed9735f807', 1691842023),
(4197, '9681af5e4eef0ca15971d873fc04e2fe', 1691847849),
(4198, 'f0947f40b16960e25dbdf470cd3fc01b', 1691848100),
(4199, 'cb99b8403ad4a2103b6c918f9e005b26', 1691851883),
(4200, '2b5cdbcbacd5747751bd7537c424dec3', 1691859213),
(4201, '5ce8d150fdf3ed6a3217874806ac5b6e', 1691869643),
(4202, '26b1882225723704b2dbd015a58a0bc0', 1691882703),
(4203, '820146f958a385040e817e2760a0f258', 1691884449),
(4204, 'de6fd60931d79679f5438c16cac1b0d4', 1691886852),
(4205, 'b12c91f66c26558c03796c1fdcb5fca1', 1691892152),
(4206, '420af747c53e47a53a244bef0fc8363a', 1691897625),
(4207, '3e26a3c6e9c8b5237300a052f4fa219a', 1691912436),
(4208, '350bcfd960a50a6568b603a74b8bd55c', 1691934481),
(4209, '218cb0a26f32805666562892026727d2', 1691939824),
(4210, '8a4fc3cdf29b823b6fa13413156a48e3', 1691943831),
(4211, 'ff2bfac6311edd607229b7ac771ba8ef', 1691983053),
(4212, '80e4c187b52f75f77980ffd1129d22d7', 1691998647),
(4213, '336581ce562ac57a3c2d9eb036ea6d87', 1692012471),
(4214, '777fbda762bf41609c3385e581e58a25', 1692038930),
(4215, '9241b9f87f2e3b1c93c81bdf0b8a70d4', 1692053119),
(4216, 'e1018070a5ddd9f5826813ea4284732c', 1692058758),
(4217, 'fef37fd9412c942339ea2304de2f0362', 1692116905),
(4218, '6b7e416859dab994fb777e4335335948', 1692127553),
(4219, '07b0d1143e9d11db0cdac11ea196ba02', 1692129726),
(4220, 'e22e425ef0efc1a2e99bd2ddc9f5ca04', 1692131481),
(4221, '511c84a2d615015553f860be3fd6e809', 1692140403),
(4222, '0997d1b09f597fa328fc2a7d1eea275e', 1692146047),
(4223, '1e2f336f9198bc8aa7c8f34f8ec39094', 1692150409),
(4224, 'bf36c91056d5ed18d76539017fa02189', 1692164689),
(4225, 'daab54cb0aad394a0ba2d55d57ffeba2', 1692202644),
(4226, '72ae82c2d4f7ed3114daf2aeabea686d', 1692274117),
(4227, 'f0fc216eaaa18c48795d075a36bbc540', 1692297590),
(4228, '4d2623f5fb3756e4d307692400d36d75', 1692301593),
(4229, 'f2f6eedd411ec5ab11e2286f4a1073c6', 1692338597),
(4230, '3499564e1fc7945914bb7759600862c3', 1692348633),
(4231, '868e7b693e0dc2cc212d60c465dd8985', 1692364856),
(4232, 'f39113f519b58d815429ec463428f0c5', 1692366746),
(4233, 'a32304f470f8f4f98403ff62d1d98a54', 1692383881),
(4234, '057f0fb4f434d5b1e483254694da4426', 1692390311),
(4235, '9c1a6afc4decf9a69a22cad9a7b7de64', 1692396850),
(4236, 'bf73ec15edbf2377ce7624156b317cab', 1692404453),
(4237, 'c328e4eb0e74eceb5f59fb62da2aad18', 1692408135),
(4238, '8e512e15d730a652def40bfc027e54e1', 1692423744),
(4239, '13e961643fa8a060b1ad2cd31275bfda', 1692434529),
(4240, '35a052280cae6bfffab24a0fa0d8546e', 1692444557),
(4241, 'b88c13beec5ab7d710bd30e3790c954a', 1692465131),
(4242, '56bd212d1cada5e3ebd55ac985b63549', 1692476952),
(4243, '238aa0e61a7d4965c0e9a88c7c1ac52a', 1692484205),
(4244, 'f37ca30834bc1e511d1b115166ab15b1', 1692484559),
(4245, '75bb5b2950615c00747899e95cbb7232', 1692488188),
(4246, '43624385e6a958dbb1c3801f3d42260f', 1692491132),
(4247, '56ad9bb74b51fa78d7e860ae03104f1c', 1692501879),
(4248, '8a2b2f37b7324e9573a7a49929ee7879', 1692513257),
(4249, 'bfb4781a42349fcdb948ef2b6341337e', 1692520605),
(4250, '3211af4063272111c49429fecbde76a3', 1692520606),
(4251, '5dd81b0a04671bff7e380067e2b0ee87', 1692524113),
(4252, '3e507ae3687099f1346d0332ef140c7f', 1692525889),
(4253, 'd8e6981ffc712d921bc0483d113a61f1', 1692529566),
(4254, '969b1b5103ca234e81bd810fa1efa4f5', 1692538877),
(4255, '6376cb15834331b5ee9ac7034e6a9046', 1692541514),
(4256, '3eab2c582cef29cd4410783271d4cb8e', 1692548538),
(4257, '5b4cce260f4f11c54d4b26ff2ce81893', 1692551733),
(4258, '1bfeb9c5fea3400ef171b1437d9bf0b9', 1692556099),
(4259, 'b8241d32a2e0e1674c6dbb255f5b3a25', 1692556962),
(4260, '29cf69118e8403bb9b979bd3dc9c58f3', 1692557806),
(4261, '809e3e4b2300b8554248924ad57d46af', 1692558659),
(4262, 'ddc46885ac865bdd3d30c6b2959c1abf', 1692559541),
(4263, '5fa1762487dd6ffbd19f43b080d4f73e', 1692560426),
(4264, 'd6612db83e5012a50dbbb45710532d40', 1692560992),
(4265, '8667d1a37b35998f4454c97b34c2183b', 1692561308),
(4266, 'a76424fea833d9aa819c7cf0c6c69e1d', 1692562250),
(4267, '707665b07887c2d4f910d42671e21578', 1692563215),
(4268, '1985aa62ba7c876ee26d438423d06b5f', 1692563798),
(4269, 'b19360a3062eeee3388d2d06662112ac', 1692564472),
(4270, '9efd4afdabbdc23581b3e536c4d908cb', 1692565111),
(4271, 'c5dbae866a3d15923d5ba1be50e4017a', 1692565742),
(4272, 'faac8eba986ccf9084d8344f13b66fd4', 1692566345),
(4273, 'b5584f13fca9de09de0136de94ec1448', 1692566996),
(4274, 'ede806a18fa34a9f8ce890160b827972', 1692567628),
(4275, '0b99ff78d2fae8bd75f6ab71a3875afe', 1692568276),
(4276, '5f32fcad42e9eb122a3fdb79337bf4e6', 1692568920),
(4277, 'f1021ce6f123d358f48d7de6865d28ca', 1692569557),
(4278, 'dc5e5c0298a7f65dad1985bd6af7a9e5', 1692569870),
(4279, '306b537cd4743b0f06121e6aa7dfeb25', 1692600028),
(4280, 'fdb7385bf5d7b5d9fc4837e5d1fb49ba', 1692602150),
(4281, '11341c01030a512ea4ba899aa607ab38', 1692605535),
(4282, '4915d6aeeb50af2a2c7c7f12ac09c985', 1692607218),
(4283, '5e4221fd83c8cbf09e4855503f3095c7', 1692608918),
(4284, '27c5ad88722a3cb65a17a66a9d6a2226', 1692610635),
(4285, '9fbf87611985a79aac0793901c8e47a8', 1692613112),
(4286, '65b9eb16a7d033dfaa89f0f96e5b10a0', 1692616908),
(4287, '27a998449cc74c22711b43d702633ded', 1692618663),
(4288, 'ededad5d20021174312fdd74692da513', 1692620479),
(4289, '73cfb757853bd0da6a3e6c2377919db2', 1692621283),
(4290, '401d6dbf85e669469865e17a5cd612d5', 1692621947),
(4291, 'd1a2afe5520bf626fce3d1b1f0b738c5', 1692622647),
(4292, 'f056674b7ca1aaf77c0d707202492a2c', 1692623384),
(4293, '05534b87fe7114e99389fc2cbd995ad6', 1692624125),
(4294, 'b619c27b6d543460f4e19b33403c4959', 1692624387),
(4295, '0ed131b9e835adcdadfd3a5477daea41', 1692624387),
(4296, 'b01992f09aaab1ff811f19d76a3892b2', 1692624966),
(4297, '2a93ab06460dfacde62e54c91cc2fe67', 1692625721),
(4298, '792a9cf3e094b97da8a6b3ebce85a3e4', 1692626533),
(4299, '870014e5a25640ca1750926cfc7da0dc', 1692626745),
(4300, '75b1fdb2c7d948d3ebc945eadb63d0fa', 1692627283),
(4301, '643a166f99d4955058abfc6344ee8bed', 1692630481),
(4302, 'ffac5be647a8619fe5481e072bcd34c2', 1692632749),
(4303, 'e5dbabcba2810cf9182044ac1def4040', 1692633931),
(4304, '94b9465f2916a449a501238511da45a6', 1692662576),
(4305, 'c55f7a2a603ad5f10807a2416a212788', 1692663740),
(4306, '1e9ddcf4228b3cb3c4bee6d8fadf4178', 1692674239),
(4307, '7dfeb2e636b724faf1a7dd4dc1f165b0', 1692696034),
(4308, 'f86dfc6ac985cc0bf6e6945e13756d36', 1692707792),
(4309, '828cbbc80ae48e92de5854b417467f91', 1692725500),
(4310, '4c48244065ced4c635679a84c201e5ee', 1692757181),
(4311, '1f4805909e051398f2f42e1c68f4b416', 1692763981),
(4312, 'c71d333e6bc93ca4b811da59ee512ba6', 1692830982),
(4313, 'd180d51ad9fb08298ef05b6a6301675d', 1692831476),
(4314, 'aa51354ccc931710f16460ca33653dc2', 1692848484),
(4315, 'e49254307d728f14fcabf23631ff6ebc', 1692850485),
(4316, '31d4f325ac1b54d1b00e5c4f1652f706', 1692850488),
(4317, '3647c1b2bcb0d7a966af1ec4c810b78c', 1692850493),
(4318, 'be3b43da7e40c39fc805bd216e93c9bc', 1692850499),
(4319, 'e6f3da851b1328ac2cc90f20dc42677f', 1692850504),
(4320, '187acefdac5b4ffc5bc95209e714fd61', 1692850509),
(4321, '2ed7558abf7e6f59c1fd64910220286b', 1692850515),
(4322, '84ba9ff973fdc970c33993ab04f9dcd4', 1692850521),
(4323, '7a60c15f244414864a400d7355daa6a9', 1692850527),
(4324, '53b9c21c5fa92f1c5c599f6cb7650d29', 1692850532),
(4325, '1fadb4278de1dce102afe6c7f95c9520', 1692850537),
(4326, '098026e93f80ca54a8ca529661155a6f', 1692850543),
(4327, '5e6967354eaee773f3ae9630f5d2d42c', 1692874956),
(4328, '70203caf7781c011079978cc59743618', 1692902629);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `urun`
--

CREATE TABLE `urun` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `spot` text DEFAULT NULL,
  `icerik` text DEFAULT NULL,
  `gorsel` text DEFAULT NULL,
  `tags` text DEFAULT NULL,
  `meta_desc` text DEFAULT NULL,
  `kat_id` varchar(22) DEFAULT NULL,
  `fiyat` decimal(22,4) DEFAULT NULL,
  `eski_fiyat` varchar(22) DEFAULT NULL,
  `stok` int(11) DEFAULT NULL,
  `kdv` varchar(2) DEFAULT NULL,
  `kdv_oran` varchar(11) DEFAULT NULL,
  `kargo` varchar(2) DEFAULT NULL,
  `kargo_ucret` varchar(22) DEFAULT NULL,
  `star_rate` varchar(11) DEFAULT NULL,
  `hit` int(22) DEFAULT 0,
  `tarih` datetime DEFAULT NULL,
  `urun_kod` varchar(11) DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL,
  `dil` varchar(22) DEFAULT NULL,
  `ek_bilgi` text DEFAULT NULL,
  `embed` text DEFAULT NULL,
  `yorum_durum` varchar(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `urun`
--

INSERT INTO `urun` (`id`, `baslik`, `spot`, `icerik`, `gorsel`, `tags`, `meta_desc`, `kat_id`, `fiyat`, `eski_fiyat`, `stok`, `kdv`, `kdv_oran`, `kargo`, `kargo_ucret`, `star_rate`, `hit`, `tarih`, `urun_kod`, `durum`, `dil`, `ek_bilgi`, `embed`, `yorum_durum`) VALUES
(24, 'Apple Watch Uzay Grisi Alüminyum Kasa', 'Apple Watch seri 1 42 mm   alüminyum kasa ve gece mavisi spor kordon MQ122TU/A akıllı saat, daha sağlıklı ve mutlu bir yaşam için kullanıcılarına yardımcı olur.', '<div class=\"container contain-lg-5 contain-md-4 contain-sm-5\">\r\n<div class=\"row\">\r\n<div class=\"col lg-3 md-5 sm-5\">\r\n<h2 id=\"h2\"><strong>Apple Watch Seri 1 42 mm Al&uuml;minyum Kasa MQ122TU/A Akıllı Saat &Ouml;zellikleri</strong></h2>\r\n<p>&nbsp;</p>\r\n<div id=\"yazi-1\">\r\n<p>Apple Watch seri 1 42 mm&nbsp; &nbsp;al&uuml;minyum kasa ve gece mavisi spor kordon MQ122TU/A akıllı saat,&nbsp;daha sağlıklı ve mutlu bir yaşam i&ccedil;in kullanıcılarına yardımcı olur. G&uuml;nl&uuml;k aktivitelerin takibini yapan, antrenman verilerini &ouml;l&ccedil;en, sağlık değerlerini sunan &uuml;r&uuml;n, saat takibini de yapmanızı m&uuml;mk&uuml;n kılar. Apple kalitesi, iOS&nbsp;uyumluluğu ve şık g&ouml;r&uuml;n&uuml;m&uuml; ile kullanıcılarının g&ouml;zdesi olan saat, hem kadın hem de erkekler tarafından tercih edilebilir. &Ccedil;ift &ccedil;ekirdekli işlemcinin hızıyla &ccedil;alışan&nbsp;watchOS\'un g&uuml;c&uuml;yle yepyeni &ouml;zellikler kazanan Apple saat, hayatınızı kolaylaştırmak i&ccedil;in tasarlanır. iPhone 5, 5c, 5s, 6, 6 Plus, 6s, 6s plus, 7, 7 plus ve SE modellerine uyumludur.&nbsp;</p>\r\n<p>G&uuml;nl&uuml;k Hayatınızı Apple Watch ile Kaydedin</p>\r\n<ul>\r\n<li>G&uuml;nl&uuml;k hareket raporunuz, egzersiz s&uuml;reniz ve hareket t&uuml;rleriniz Apple watch ile kayıt altında tutulur. G&uuml;n boyu yaktığınız kaloriyi ekranda&nbsp;g&ouml;rerek diyet ve spor programınızı kontrol edebilirsiniz.&nbsp;</li>\r\n<li>Alınan kayıtları dilerseniz arkadaşlarınıza paylaşarak karşılaştırma yapabilirsiniz. Yeni akıllı ko&ccedil;luk sistemi ile yeni g&ouml;revler ve hedefler oluşturarak kendinizi saat yardımıyla daha kondisyonlu bir hale getirebilirsiniz.&nbsp;Akıllı iOS&nbsp;telefonlarla kusursuz eşleşme yapar. Bu sayede t&uuml;m egzersiz raporları telefon &uuml;zerinden detaylıca g&ouml;r&uuml;nt&uuml;lenebilir.&nbsp;</li>\r\n<li>Hem i&ccedil; hem de dış alan sporları saat ile &ouml;l&ccedil;&uuml;lebilir. Koşudan k&uuml;rek &ccedil;ekmeye, y&uuml;r&uuml;y&uuml;şten bisiklete kadar bir&ccedil;ok spor kullanıcıların se&ccedil;iminin ardından kayıt almaya başlar.&nbsp;</li>\r\n<li>Apple Watch, kalp atışı gibi genel sağlık durumunuzu değerlendirmenize yardımcı olan&nbsp;dataları da toplar. Dinlenme, spor ve etkinlik sonra kalp atış hızları kaydedilir, kalp ritminin normale d&ouml;nme s&uuml;resi &uuml;zerinden sağlık ipu&ccedil;ları alınabilir.</li>\r\n</ul>\r\n</div>\r\n</div>\r\n</div>\r\n</div>\r\n<div class=\"container contain-lg-5 contain-md-4 contain-sm-5\">\r\n<div class=\"row\">\r\n<div class=\"col lg-3 md-5 sm-5\">\r\n<div id=\"yazi-2\">\r\n<ul>\r\n<li>Telefona gelen aramalar ve&nbsp;mesajlar saat &uuml;zerinden g&ouml;r&uuml;nt&uuml;lenir. Siri ile komutlar iletilerek işlem yapılabilir. Ara&ccedil; kullanırken, spor yaparken d&uuml;nyadan kopmamanız ve iletişime devam etmeniz Apple Watch ile m&uuml;mk&uuml;nd&uuml;r.&nbsp;&Ccedil;ift &ccedil;ekirdekli işlemci sayesinde cihaz her an kullanıma hazırdır. Sevdiğiniz uygulamaları a&ccedil;abilir, halkalarınızı g&ouml;r&uuml;nt&uuml;leyebilir, yol tarifi alabilir veya mesajlarınıza saat &uuml;zerinden yanıt verebilirsiniz.&nbsp;</li>\r\n<li>Apple Watch seri 1 42 mm al&uuml;minyum kasa ve spor kordon MQ122TU/A akıllı saat &ouml;zellikleri arasında&nbsp;Wi-Fi bağlantı kabiliyeti ve Bluetooth desteği bulunur.&nbsp;Cihaz, akıllı &ouml;zellik g&ouml;sterir.&nbsp;NFC ile bağlantı m&uuml;mk&uuml;nd&uuml;r.&nbsp;</li>\r\n</ul>\r\n<p>Bir Saatten &Ccedil;ok Daha Fazlası&nbsp;</p>\r\n<ul>\r\n<li>Ekran: 1.65 in&ccedil;&nbsp;</li>\r\n<li>Ekran &Ccedil;&ouml;z&uuml;n&uuml;rl&uuml;ğ&uuml;: 312 x 390&nbsp;</li>\r\n<li>Ekran Teknolojisi:&nbsp;AMOLED</li>\r\n<li>Cihaz İşletim Sistemi: WatchOS</li>\r\n<li>Boyutlar: (en x boy x kalınlık): 36.4 x&nbsp;42.5 x 10.5 mm</li>\r\n<li>Dahili depolama: 8 GB&nbsp;</li>\r\n</ul>\r\n<p>Gece Mavisi Kordon, Al&uuml;minyum G&ouml;vde&nbsp;</p>\r\n<p>Apple Watch Seri 1 MQ122TU/A akıllı saat, Fluoro elastomer kau&ccedil;uk kordon bulundurur. Gece mavisi kordon, al&uuml;minyumdan imal edilen g&ouml;vde ile tamamlanır. Kare ekranla sunulan modelin kordonu 51 gram ağırlığındadır. Apple Watch seri 1 42 mm al&uuml;minyum kasa ve spor kordon MQ122TU/A akıllı saat modelleri i&ccedil;in&nbsp;g&ouml;vde&nbsp;ağırlığı ise 30 gramdır. Saatin kordonu farklı &ccedil;eşitler alınarak değiştirilebilir, b&ouml;ylelikle farklı kombinlere uygun değişiklikler yapılır.&nbsp;</p>\r\n</div>\r\n</div>\r\n</div>\r\n</div>', '4860581904649-755-9526429483058.jpg', 'Apple,Watch,Akıllı Saat', '', '11', '1999.0000', '2450', 7, '0', '', '1', '10', '5', 31, '2019-09-06 01:53:52', 'MEAZDQ9', '1', 'tr', '<table class=\"data-list tech-spec\" style=\"width: 1111px;\">\r\n<tbody>\r\n<tr>\r\n<th style=\"width: 497px; text-align: left;\">Adımsayar</th>\r\n<td style=\"width: 602px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 497px; text-align: left;\">GPS (K&uuml;resel Konumlama Sistemi)</th>\r\n<td style=\"width: 602px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 497px; text-align: left;\">İşletim T&uuml;r&uuml;</th>\r\n<td style=\"width: 602px;\">iOS</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 497px; text-align: left;\">Kalp Ritmi &Ouml;l&ccedil;me</th>\r\n<td style=\"width: 602px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 497px; text-align: left;\">Kamera</th>\r\n<td style=\"width: 602px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 497px; text-align: left;\">Sesli G&ouml;r&uuml;şme</th>\r\n<td style=\"width: 602px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 497px; text-align: left;\">Su Ge&ccedil;irmezlik</th>\r\n<td style=\"width: 602px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 497px; text-align: left;\">Titreşim</th>\r\n<td style=\"width: 602px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 497px; text-align: left;\">Uyku Takibi</th>\r\n<td style=\"width: 602px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 497px; text-align: left;\">Uyumlu Marka</th>\r\n<td style=\"width: 602px;\">Apple</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table class=\"data-list tech-spec\" style=\"width: 1102px;\"><caption>Diğer</caption>\r\n<tbody>\r\n<tr>\r\n<th style=\"width: 496px; text-align: left;\">Garanti S&uuml;resi (Ay)</th>\r\n<td style=\"width: 596px;\">24</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 496px; text-align: left;\">Yurt Dışı Satış</th>\r\n<td style=\"width: 596px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 496px; text-align: left;\">Stok Kodu</th>\r\n<td style=\"width: 596px;\">HBV000002B91W</td>\r\n</tr>\r\n</tbody>\r\n</table>', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/6EiI5_-7liQ\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', ''),
(25, 'Xiaomi Mi Band 4 Akıllı Bileklik', 'Uyku takibi, bildirimleri/mesajları/aramaları görme, titreşim, farklı aktivitelerinizi takip edebilirsiniz.', '<p><strong>50 metre</strong>&nbsp;suya kadar dayanıklılık sayesinde y&uuml;zerken de akıllı bilekliği kullanmaya devam edebilirsiniz.<br /><br /><strong>Sesli asistan</strong>&nbsp;Mi Band 4\'&uuml;n &ouml;nemli &ouml;zelliklerinden bir diğeri.<br /><br />&Ouml;rneğin ; m&uuml;ziği değiştir gibi komutlar yardımıyla sesli asistandan yararlanabilirsiniz.<br /><br />Mi Band 4&rsquo;&uuml;n batarya boyutu&nbsp;<strong>135 mAh&rsquo;e</strong>&nbsp;y&uuml;kseltildi. Bu kapasite ile cihaz yine&nbsp;<strong>haftalar s&uuml;ren kullanım &ouml;mr&uuml;</strong>&nbsp;vadediyor.<br /><br />* Bluetooth 5.0<br />* 0,95 in&ccedil; 120 x 240piksel &Ccedil;&ouml;z&uuml;n&uuml;rl&uuml;kte AMOLED Renkli Ekran<br />* 5ATM suya dayanıklılık derecesi (50 metreye kadar)<br />* 135mAh pil ile tek bir şarjla 20 g&uuml;nden fazla dayanacak şekilde derecelendirilmiştir</p>\r\n<p>* Mi Band 4\'te T&uuml;rk&ccedil;e dil desteği bulunmamaktadır, Mi Fit uygulaması T&uuml;rk&ccedil;e kullanılabilir.</p>\r\n<p><strong>Xiaomi Mi Band 4 Akıllı Bileklik</strong><br /><br />&zwnj;Xiaomi Mi &zwnj;Band 4 akıllı bileklik Modelleri, sporu yaşamının ayrılmaz bir par&ccedil;ası haline getirenler i&ccedil;in vazge&ccedil;ilmez bir aksesuar niteliğinde. Sağlıklı yaşam felsefesini benimseyen aktif kullanıcılar i&ccedil;in hayatı kolaylaştıran bir asistan gibi her an hizmete hazır olan &zwnj;Xiaomi Mi &zwnj;&zwnj;Band, hareket ederek geride bırakılan t&uuml;m zamanı ve t&uuml;m aktiviteleri kayıt altına alarak motivasyonu en &uuml;st noktalara taşıyor. Attığınız her adımdan haberdar olmanızı sağlarken, hareketsiz &zwnj;ge&ccedil;irilen her saatte sizi uyararak hareket etmenizi sağlıyor. G&uuml;ne enerjik ve sağlıklı bir başlangı&ccedil; i&ccedil;in gerekli olan uyku s&uuml;resi hakkında detaylı bilgi veren &zwnj;Xiaomi Mi &zwnj;Band 4, siz uyurken uyku kalitenizi &ouml;l&ccedil;erek derin uyku saatiniz hakkında sizi bilgilendiriyor. Cep telefonlarına kurulan &ouml;zel Mi Fit uygulaması ile t&uuml;m aktivite detaylarını telefonunuzdan takip edebileceğiniz gibi, yenilenen renkli &zwnj;Amoled ekrana sahip &zwnj;Xiaomi Mi &zwnj;Band 4 akıllı bileklik ekranından da t&uuml;m detaylara pratik bir şekilde ulaşabilirsiniz.<br /><br /><strong>Renkli &zwnj;Amoled Ekran</strong><br /><br />Daha &ouml;nce Mi &zwnj;Band kullananlar tarafından en &ccedil;ok beklenen ve merak edilen &ouml;zellik olarak &ouml;ne &ccedil;ıkan renkli &zwnj;Amoled ekran &ouml;zelliği, akıllı bilekliğin daha canlı ve enerjik bir g&ouml;r&uuml;n&uuml;me kavuşmasını sağlıyor. Bir &ouml;nceki versiyonlarda, &ouml;zellikle g&uuml;n ışığında ekran g&ouml;r&uuml;n&uuml;rl&uuml;ğ&uuml; ile ilgili yaşanan sorunlar, tatmin edici oranda y&uuml;kseltilmiş parlaklık seviyesi ile ortadan kalkıyor. Daha b&uuml;y&uuml;k puntoyla yazılan kelimeler ve belirginleştirilen fig&uuml;rlerle yenilenmiş Mi &zwnj;Band aray&uuml;z&uuml; ihtiyacınız olan t&uuml;m bilgiye kolayca ulaşmanızı sağlıyor. 240 &zwnj;x 120 piksel ekran &ccedil;&ouml;z&uuml;n&uuml;rl&uuml;ğ&uuml; ile satışa sunulan &zwnj;Xiaomi Mi &zwnj;Band 4 akıllı bileklik fiyatları g&ouml;z &ouml;n&uuml;nde bulundurulduğunda &uuml;r&uuml;n&uuml;n olduk&ccedil;a avantajlı olduğu g&ouml;r&uuml;l&uuml;yor. Mi &zwnj;Band 3 ile kıyaslandığında %39,9 oranında b&uuml;y&uuml;yen ekran boyutu sayesinde daha kullanışlı bir hale gelen &zwnj;Xiaomi Mi &zwnj;Band 4 akıllı bileklik, g&ouml;rselliği ve pratik kullanımıyla hayatı kolaylaştırmaya devam ediyor.<br /><br /><strong>Rengarenk Bileklik Se&ccedil;enekleri</strong><br /><br />&zwnj;Xiaomi Mi &zwnj;Band 4 akıllı bileklik daha &ouml;nceki versiyonlarında olduğu gibi birbirinden farklı renklerde bileklik se&ccedil;enekleri ile satışa sunuluyor. Bileklikleri, g&uuml;nl&uuml;k hayatta kullandığınız kıyafetin renklerine ya da ruh halinize g&ouml;re se&ccedil;erek istediğiniz zaman değiştirebilirsiniz. Yumuşak ve dayanıklı formu ile bilekte yokmuş hissi veren Mi &zwnj;Band 4 akıllı bileklikler; &zwnj;toksik olmayan, kokusuz ve cilt ile uyumlu silikon malzemeden imal ediliyor. &Uuml;stelik bileklikleri değiştirmek de &ccedil;ok kolay. Esneyen silikon yapısı sayesinde &zwnj;display\'i kolunuza sabitleyen bant, hafif bir basın&ccedil; uygulayarak &zwnj;display ekrandan ayrılabiliyor. Farklı bilek genişliklerine uygun kordonu sayesinde bilek kalınlığına g&ouml;re ayarlanabilen &zwnj;Xiaomi Mi &zwnj;Band 4 akıllı bileklik modellerinden birine sahip olarak g&uuml;nl&uuml;k spor aktivitelerinizi kolayca kayıt altına alabilirsiniz.<br /><br /><strong>6 Eksenli &zwnj;Sens&ouml;rler</strong><br /><br />&zwnj;Xiaomi Mi &zwnj;Band 4 akıllı bileklik &ouml;zellikleri son teknoloji ile geliştirilerek kullanıma sunuluyor. Yenilenen 6 eksenli &zwnj;sens&ouml;r teknolojisi ve daha g&uuml;&ccedil;l&uuml; hale getirilmiş algı kabiliyeti ile attığınız her adımı ka&ccedil;ırmadan kaydediyor. &zwnj;Xiaomi Mi &zwnj;Band 4 akıllı bileklik modelleri spor yapmadan &ouml;nce uygulama ayarlarıyla dakikalarınızı ka&ccedil;ırmanıza izin vermiyor. Farklı spor aktivitelerini algılaması i&ccedil;in &ouml;zel olarak geliştirilen yeni programlaması; y&uuml;r&uuml;me, koşma, bisiklet s&uuml;rme, y&uuml;zme, ip egzersizi gibi antrenman &ccedil;eşitlerini otomatik olarak algılayarak kaydediyor. Antrenmanlar arasında durup ayar yapmakla uğraşmak artık tarihe karışıyor. Siz istediğiniz aktivite ile uğraşın, Mi &zwnj;Band 4 sizin i&ccedil;in hepsini kaydediyor.<br /><br /><strong>Su &zwnj;Ge&ccedil;irmez ve Dayanıklı</strong><br /><br />&zwnj;Xiaomi Mi &zwnj;Band 4 akıllı bileklik modelleri, su &zwnj;ge&ccedil;irmez &ouml;zellikleri ile 50 m derinliğe kadar yapılan dalışlarda su ve basınca karşı dayanıklılık g&ouml;steriyor. Bu &ouml;zelliği ile y&uuml;zme tutkunları i&ccedil;in m&uuml;kemmel bir performans &ouml;l&ccedil;er olma &ouml;zelliği taşıyan &zwnj;Xiaomi Mi &zwnj;Band 4 akıllı bileklik fiyatları kullanıcıları memnun bırakıyor. Su ile temas halinde olunan diğer aktivitelerde ve duşta da g&uuml;venle kullanılabilen &zwnj;Xiaomi Mi &zwnj;Band 4 akıllı bileklik modelleri, her dakikanızı kayıt altına alarak g&uuml;n boyu performansınızı destekliyor. Su &zwnj;ge&ccedil;irmez &ouml;zelliğinin yanında, dayanıklı malzemeden yapılmış ekran y&uuml;zeyi sayesinde, en zorlu aktivitelerde bile cihazınız zarar g&ouml;rmeden işlevini kusursuz şekilde yerine getiriyor.<br /><br /><strong>M&uuml;zik &Ccedil;alar Kontrol&uuml;</strong><br /><br />Artık uzun y&uuml;r&uuml;y&uuml;şlerde ya da koşularda sevdiğiniz şarkının sesini a&ccedil;mak i&ccedil;in telefonunuzu kurcalamanıza gerek yok. &zwnj;Xiaomi Mi &zwnj;Band 4 akıllı bileklik modelleri, geliştirilen &ouml;zellikleri sayesinde artık m&uuml;zik uygulamalarında da kullanıcısına tek tuşla kontrol imk&acirc;nı sunuyor. D&uuml;nya &ccedil;apında yaygın olarak kullanılan &zwnj;Spotify gibi m&uuml;zik uygulamalarına kolayca y&ouml;netebilen Mi &zwnj;Band 4, ses a&ccedil;ma / kapama ve şarkı başlatıp / durdurma gibi &ouml;zellikleri ile m&uuml;zikseverlerden tam puan alıyor. Diğer m&uuml;zik uygulamalarını da &zwnj;Xiaomi Mi &zwnj;Band\'ınızı kullanarak birka&ccedil; ufak dokunuşla kolayca kontrol edebilirsiniz.<br /><br /><strong>Daha Dinamik ve Akıllı</strong><br /><br />&zwnj;Xiaomi Mi &zwnj;Band 4 akıllı bileklik modelleri, geliştirilmiş parlaklık ayarı sayesinde daha canlı ve parlak bir g&ouml;r&uuml;nt&uuml; deneyimi sağlıyor. A&ccedil;ık havada ve g&uuml;neşli havalarda silik bir g&ouml;r&uuml;nt&uuml; vererek parlaklık ve ekran kalitesinde tam memnuniyet sağlayamadığı konusunda şikayetler alan Xiaomi, Mi &zwnj;Band 4 akıllı bileklik ile bu sorunu geride bıraktığını ispatlıyor.<br /><br />&zwnj;Xiaomi Mi &zwnj;Band &zwnj;3\'e oranla %39,9 oranında b&uuml;y&uuml;yen &zwnj;&zwnj;display, yazıları ve fig&uuml;rleri daha belirgin ve okunaklı hale getiriyor. Zenginleştirilmiş fig&uuml;rleri ile Mi &zwnj;Band 4 &ccedil;ok daha eğlenceli ve işlevsel bir hal alıyor.<br /><br />Geliştirilmiş 6 eksenli &zwnj;sens&ouml;r teknolojisi, attığınız her adımı ka&ccedil;ırmadan sayarak m&uuml;kemmel bir adım sayar olma &ouml;zelliği g&ouml;steriyor. 6 eksenli &zwnj;&zwnj;sens&ouml;r, nabız &ouml;l&ccedil;&uuml;m performansını da g&uuml;&ccedil;lendirerek daha doğru değerlere ulaşmanıza yardımcı oluyor.<br /><br />Artırılmış g&uuml;&ccedil; kapasitesi sayesinde 20 g&uuml;ne kadar uzayabilen kullanım imk&acirc;nı sunan &zwnj;Xiaomi Mi &zwnj;Band 4 akıllı bileklik modelleri, şarj s&uuml;releri bakımından kullanım yoğunluğuna ve tercih edilen ayarlara g&ouml;re farklılık g&ouml;sterebiliyor.<br /><br />Hareketsiz zaman bildirimi ile istediğiniz zaman aralıklarında hareket uyarısı vererek daha aktif bir g&uuml;n &zwnj;ge&ccedil;irmenize katkı sağlıyor. &zwnj;Idle &zwnj;Alerts &ouml;zelliği &zwnj;opsiyonel olarak devre dışı bırakılabiliyor.<br /><br />Alarm ayarı sayesinde kurulan saat geldiğinde titreşim ile uyanmanıza yardımcı oluyor. Telefona kurulan Mi Fit uygulamasından kolayca y&ouml;netebileceğiniz alarm uygulaması istenilen sıklıkta ve aralıkta ayarlanabiliyor.<br /><br /><strong>B&uuml;y&uuml;yen Ekran Boyutları</strong><br /><br />Ekran Boyutları: 21.6 mm boy &zwnj;x 10.8 mm en<br /><br />&Ccedil;&ouml;z&uuml;n&uuml;rl&uuml;k: &zwnj;240x 120 piksel<br /><br />Ekran T&uuml;r&uuml;: Renkli &zwnj;Amoled Ekran<br /><br />Su &zwnj;Ge&ccedil;irmezlik: 50 &zwnj;m\'ye kadar su &zwnj;ge&ccedil;irmez &ouml;zellik<br /><br />Ayarlanabilir ve değiştirilebilir kordon<br /><br />İos ve Anroid Uyumlu<br /><br /><strong>D&uuml;nyanın 4. B&uuml;y&uuml;k Akıllı Telefon &Uuml;reticisi: &zwnj;Xiaomi</strong><br /><br />&zwnj;&zwnj;Xiaomi, Nisan &zwnj;2010\'da bir bilişim firmasının &zwnj;Ceo\'su olarak tanınan &zwnj;Lei &zwnj;Jun tarafından &Ccedil;in, &zwnj;Pekin\'de kuruldu. İnovatif tasarımları ve piyasadaki rakipleri ile kıyaslandığında d&uuml;ş&uuml;k fiyat aralığında satışa sunduğu elektronik &uuml;r&uuml;nleri ile kısa s&uuml;rede t&uuml;m d&uuml;nyada tanınan bir marka haline geldi. Bug&uuml;n telefon, akıllı bileklik, televizyon gibi yaygın kullanılan &uuml;r&uuml;nlerde tercih edilen bir marka haline gelen &zwnj;Xiaomi markasının birbirinden farklı alanlarda onlarca &uuml;r&uuml;n&uuml; kullanıcılara sunuluyor. İnovasyon ile hayal g&uuml;c&uuml;n&uuml; başarılı bir şekilde bir araya getiren &zwnj;&zwnj;Xiaomi, Ar- &zwnj;Ge &ccedil;alışmalarına ara vermeden devam ederken farklı alanlarda da yeni &uuml;r&uuml;nler yaratmayı s&uuml;rd&uuml;r&uuml;yor. Kısa s&uuml;rede d&uuml;nya devi elektronik markalarla yarışır hale gelen &zwnj;Xiaomi markasının ulaşılabilir fiyat aralıklarında satışa sunulan &uuml;r&uuml;nleri kaliteden &ouml;d&uuml;n vermeden m&uuml;şteri memnuniyetini en &uuml;st seviyelerde tutuyor.</p>', '5842303750105-932-10229774352434.jpg', 'Akıllı bileklik,Saat,Xiaomi,Mi', 'Uyku takibi, bildirimleri/mesajları/aramaları görme, titreşim, farklı aktivitelerinizi takip edebilirsiniz.', '11', '230.0000', '', 19, '1', '8', '0', '', '4', 34, '2019-09-06 02:02:33', '1MQ19ZV', '1', 'tr', '<table class=\"data-list tech-spec\" style=\"width: 788px;\">\r\n<tbody>\r\n<tr>\r\n<th style=\"width: 375px; text-align: left;\">dımsayar</th>\r\n<td style=\"width: 401px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 375px; text-align: left;\">GPS (K&uuml;resel Konumlama Sistemi)</th>\r\n<td style=\"width: 401px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 375px; text-align: left;\">Kalp Ritmi &Ouml;l&ccedil;me</th>\r\n<td style=\"width: 401px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 375px; text-align: left;\">Kamera</th>\r\n<td style=\"width: 401px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 375px; text-align: left;\">Sesli G&ouml;r&uuml;şme</th>\r\n<td style=\"width: 401px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 375px; text-align: left;\">Su Ge&ccedil;irmezlik</th>\r\n<td style=\"width: 401px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 375px; text-align: left;\">Titreşim</th>\r\n<td style=\"width: 401px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 375px; text-align: left;\">Uyku Takibi</th>\r\n<td style=\"width: 401px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 375px; text-align: left;\">Uyumlu Marka</th>\r\n<td style=\"width: 401px;\">Universal</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table class=\"data-list tech-spec\" style=\"width: 784px; border-color: EBEBEB; background-color: fff;\" border=\"1\"><caption>Diğer</caption>\r\n<tbody>\r\n<tr>\r\n<th style=\"width: 372px; text-align: left;\">Garanti S&uuml;resi (Ay)</th>\r\n<td style=\"width: 402px;\">24</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 372px; text-align: left;\">Yurt Dışı Satış</th>\r\n<td style=\"width: 402px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 372px; text-align: left;\">Stok Kodu</th>\r\n<td style=\"width: 402px;\">HBV00000KKJ56</td>\r\n</tr>\r\n</tbody>\r\n</table>', '', ''),
(26, 'Samsung Galaxy S10 128 GB (Samsung Türkiye Garantili)', 'Geliştirdiği akıllı telefonlara eklediği yenilikçi teknolojiler ve telefonlarda yer verdiği sıra dışı tasarımlarıyla teknoloji tutkunlarının gözdesi haline gelen Samsung, Galaxy S serisinin çehresini bir kez daha değiştiriyor. ', '<h2 style=\"font-style: inherit;\"><strong>Samsung Galaxy S10 128 GB &Ouml;zellikleri</strong></h2>\r\n<p style=\"font-style: inherit; font-weight: inherit;\">&nbsp;<span style=\"font-style: inherit; font-weight: inherit;\">Geliştirdiği akıllı telefonlara eklediği yenilik&ccedil;i teknolojiler ve telefonlarda yer verdiği sıra dışı tasarımlarıyla teknoloji tutkunlarının g&ouml;zdesi haline gelen Samsung, Galaxy S serisinin &ccedil;ehresini bir kez daha değiştiriyor. Samsung Galaxy S10 128 GB ile &ldquo;Sonsuz Ekran&rdquo; konseptini, ekrana yerleşik kamerayla birleştirerek &ldquo;Sonsuz-O Ekran&rdquo;a d&ouml;n&uuml;şt&uuml;ren marka; modelin performansından kamera becerilerine kadar sayısız &ouml;zelliği birka&ccedil; adım ileriye taşıyarak kullanıcılara akıcı bir telefon deneyimi yaşatırken profesyonel seviye fotoğraf ve video &ccedil;ekebilmelerine de fırsat sunuyor. Teknik yeterlilikleri ve yenilik&ccedil;iliğine karşın ulaşılabilir aralıklarda olan Samsung Galaxy S10 128 GB fiyatları, &uuml;r&uuml;n&uuml;n daha &ccedil;ok teknoloji tutkunuyla buluşmasına fırsat tanıyor.</span></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><strong style=\"font-style: inherit; font-weight: 700 !important;\"><span style=\"font-style: inherit; font-weight: inherit;\">Limitleri Zorlayan Performansa ve Fark Yaratan Tasarıma Tanıklık Edin</span></strong></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><span style=\"font-style: inherit; font-weight: inherit;\">- HDR10+ sertifikalı 6.1 in&ccedil; genişliğindeki Super AMOLED ekranla multimedya i&ccedil;eriklerini ve oyunları, şimdiye kadar hi&ccedil; olmadığı kadar net ve parlak g&ouml;rebilir, izleme deneyiminizi bambaşka bir noktaya taşıyabilirsiniz.</span></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><span style=\"font-style: inherit; font-weight: inherit;\">- Canlı odaklama destekli 10 megapiksellik &ouml;n kamerayla harikulade selfie &ccedil;ekimler ger&ccedil;ekleştirebilir, &uuml;&ccedil;l&uuml; arka kamerayla ultra geniş sahneleri sorunsuz yakalayabilirsiniz.</span></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><span style=\"font-style: inherit; font-weight: inherit;\">- Dahili donanım g&uuml;c&uuml; ve kamera yetenekleri sayesinde 4K &ccedil;&ouml;z&uuml;n&uuml;rl&uuml;kl&uuml; videoları, ger&ccedil;ek HDR desteğiyle s&uuml;re sınırlamasına takılmadan 60 fps hızında kaydedebilir, yenilenen optik g&ouml;r&uuml;nt&uuml; sabitleme mekanizmasıyla el titremesinden kaynaklı g&ouml;r&uuml;nt&uuml; sorunlarından kurtulabilirsiniz.</span></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><span style=\"font-style: inherit; font-weight: inherit;\">- 3400 mAh kapasiteli bataryasıyla g&uuml;n boyunca telefonunuzu kullanabilir, cihazı kablolu ya da kablosuz olarak hızlı şarj edebilirsiniz.</span></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><span style=\"font-style: inherit; font-weight: inherit;\">- Wi-Fi 6 standartlarındaki bağlantı desteğiyle internete ve yerel ağlara y&uuml;ksek hızda bağlanabilir, veri aktarımını saniyeler i&ccedil;erisinde tamamlayabilirsiniz.</span></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><span style=\"font-style: inherit; font-weight: inherit;\">- Y&uuml;ksek kapasiteli dahili depolama alanını arzu ederseniz 512 GB kapasiteli hafıza kartlarıyla artırabilir, dijital verilerinizi telefonunuzda dilediğiniz gibi saklayabilirsiniz.</span></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><strong style=\"font-style: inherit; font-weight: 700 !important;\"><span style=\"font-style: inherit; font-weight: inherit;\">Android 9.0 ve Samsung One UI ile Bambaşka Bir Telefon Deneyimi</span></strong></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><span style=\"font-style: inherit; font-weight: inherit;\">Android 9.0 ve Samsung One UI kullanıcı aray&uuml;z&uuml;yle sahiplerini karşılayan Samsung Galaxy S10 128 GB modelleri, tamamen yenilenen tasarımı, hayranlık uyandıran performansı, fark yaratan kameraları ve Samsung&rsquo;a &ouml;zg&uuml; yapay zeka kabiliyetleriyle &ouml;ne &ccedil;ıkıyor.</span></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><strong style=\"font-style: inherit; font-weight: 700 !important;\"><span style=\"font-style: inherit; font-weight: inherit;\">Ekran Genişliği:</span></strong><span style=\"font-style: inherit; font-weight: inherit;\">&nbsp;6.1 in&ccedil;</span></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><strong style=\"font-style: inherit; font-weight: 700 !important;\"><span style=\"font-style: inherit; font-weight: inherit;\">Batarya Kapasitesi:</span></strong><span style=\"font-style: inherit; font-weight: inherit;\">&nbsp;3400 mAh</span></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><strong style=\"font-style: inherit; font-weight: 700 !important;\"><span style=\"font-style: inherit; font-weight: inherit;\">RAM/Dahili Depolama Kapasitesi:</span></strong><span style=\"font-style: inherit; font-weight: inherit;\">&nbsp;8 GB/128 GB</span></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><strong style=\"font-style: inherit; font-weight: 700 !important;\"><span style=\"font-style: inherit; font-weight: inherit;\">Kamera &Ccedil;&ouml;z&uuml;n&uuml;rl&uuml;kleri:</span></strong><span style=\"font-style: inherit; font-weight: inherit;\">&nbsp;12 MP, 12 MP ve 16 MP arka, 10 MP &ouml;n</span></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><span style=\"font-style: inherit; font-weight: inherit;\">Prizma beyaz, prizma siyah ve prizma yeşil olmak &uuml;zere &uuml;&ccedil; ayrı renk se&ccedil;eneğiyle sunulan Samsung Galaxy S10 128 GB, teknoloji meraklılarını g&ouml;r&uuml;n&uuml;m&uuml;yle etkilemeyi başarıyor. Samsung Galaxy S8 serisiyle başlayan Sonsuz Ekran konseptini farklı bir noktaya taşıyan model, ekranın altındaki boşlukların azaltılması, &uuml;st&uuml;ndeki boşlukların ise yok denecek kadar az hale getirilmesiyle Samsung Galaxy S serisinde d&ouml;n&uuml;m noktası oluyor. Ekranın &uuml;st kısmına konumlandırılan kamera, modelde sağ &uuml;stte ekran i&ccedil;erisinde yer alıyor. Ahize gibi birimler ise ekranın &uuml;st b&ouml;l&uuml;m&uuml;ndeki k&uuml;&ccedil;&uuml;k alanda bulunuyor. Parmak izi okuyucu tarafında da yeniliğe giden Samsung, parmak izi okuyucuyu telefonun arkasından alıp ekranın altına entegre hale getiriyor. Ultrasonik yapıdaki parmak izi okuyucu, kullanıcının parmak izini hem iki hem de &uuml;&ccedil; boyutlu olarak tarayıp &ouml;ğreniyor ve gerek g&uuml;venlik gerekse pratiklik anlamında beklentileri fazlasıyla karşılıyor. Geleneksel yapıdaki parmak izi okuyucularla aynı hızlarda tarama hızı sunarken ekranın kirli ya da ıslak olması fark etmeksizin tarama işlemini sorunsuz şekilde ger&ccedil;ekleştiriyor.</span></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><span style=\"font-style: inherit; font-weight: inherit;\">Modelin yan kısımlarında g&uuml;&ccedil;, ses seviye değiştirme ve Bixby tuşları; arka kısmında kalp atış hızı sens&ouml;r&uuml;, LED flaş ve &uuml;&ccedil;l&uuml; kamera, alt kısmında 3.5 mm kulaklık &ccedil;ıkışı, hoparl&ouml;r, USB-C portu yer alıyor. Video &ccedil;ekimlerinde ve sesli g&ouml;r&uuml;şmelerde devreye giren ana mikrofon ve g&uuml;r&uuml;lt&uuml; engelleyici mikrofonlar telefonun alt ve &uuml;st kısımlarında kendine yer buluyor. Uzun s&uuml;redir yerleşik hoparl&ouml;r&uuml;yle stereo ses desteği sunan Galaxy S serisinin son &uuml;yesi, bu &ouml;zelliği devam ettiriyor. 157 gramlık ağırlığıyla taşınabilirlik sınırlarının da altında kalan; 149.9 mm uzunluğu, 70.4 mm genişliği ve 7.8 mm kalınlığıyla cepte bile kolaylıkla taşınabilen Samsung Galaxy S10 128 GB, tek elle kullanım modu ve Samsung&rsquo;un kullanım rahatlığı sağlayan yazılım &ccedil;&ouml;z&uuml;mleriyle tek elle de kontrol edilebiliyor.</span></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><strong style=\"font-style: inherit; font-weight: 700 !important;\"><span style=\"font-style: inherit; font-weight: inherit;\">G&ouml;zlerinizi HDR+ Sertifikalı Sonsuz-O Ekran&rsquo;dan Alamayacaksınız</span></strong></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><span style=\"font-style: inherit; font-weight: inherit;\">HDR destekli multimedya i&ccedil;eriklerinin yaygınlaşmaya başlamasıyla &ouml;nem kazanan ekran parlaklığı, Samsung Galaxy S10 128 GB &ouml;zellikleri sayesinde aşılması g&uuml;&ccedil; bir sorun olmaktan &ccedil;ıkıyor. Parlaklık seviyesi 1200 nit değerine kadar &ccedil;ıkabilen 6.1 in&ccedil; genişliğindeki Super AMOLED yapısındaki Sonsuz-O Ekran, HDR+ sertifikası almaya hak kazanarak yeterliliğini ispat ediyor. 3040 x 1440 piksel &ccedil;&ouml;z&uuml;n&uuml;rl&uuml;ğ&uuml;ndeki 19:9 Quad HD+ ekran, 550 ppi piksel yoğunluğuyla ekrandaki g&ouml;r&uuml;nt&uuml;lerin alabildiğine ger&ccedil;ek&ccedil;i şekilde g&ouml;r&uuml;nmesini m&uuml;mk&uuml;n kılıyor. &Ccedil;izilmeye karşı Corning Gorilla Glass 6 ile korunan ekran, teknoloji meraklılarına g&uuml;ven verirken &ccedil;oğu noktada harici ekran kaplayıcı gibi &ccedil;&ouml;z&uuml;mlerin kullanılması gerekliliğini de ortadan kaldırıyor.</span></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><strong style=\"font-style: inherit; font-weight: 700 !important;\"><span style=\"font-style: inherit; font-weight: inherit;\">Samsung Galaxy S10 ile Y&uuml;ksek Performans ve İleri Seviye Verimlilik</span></strong></p>\r\n<p style=\"font-style: inherit; font-weight: inherit;\"><span style=\"font-style: inherit; font-weight: inherit;\">Edindiği akıllı cep telefonunun y&uuml;ksek performanslı olmasını hedefleyen kullanıcıların rahatlıkla tercih edebilecekleri Samsung Galaxy S10 128 GB, yenilenen g&ouml;r&uuml;n&uuml;m&uuml;n&uuml;, g&uuml;&ccedil;lendirilen dahili donanım bileşenleriyle tamamlıyor. Samsung &uuml;retimi Exynos 9 9820 yonga setine ev sahipliği yapan &uuml;r&uuml;n, iki adet &ccedil;ift, bir adet d&ouml;rt &ccedil;ekirdekli işlemciyle dikkat &ccedil;ekiyor. &Ccedil;alışma frekansını 2.73 GHz frekansına &ccedil;ıkarabilen ana &ccedil;ift &ccedil;ekirdekli işlemci, frekansını 2.31 GHz seviyesine taşıyabilen diğer &ccedil;ift &ccedil;ekirdekli işlemciyle destekleniyor ve y&uuml;ksek performans gerektiren işlemlerde, bu işlemciler devreye giriyor. Rutin işlemlerde ve y&uuml;ksek performansa gereksinim olmadığı anlarda ise &ccedil;alışma hızı en fazla 1.95 GHz olabilen d&ouml;rt &ccedil;ekirdekli işlemci g&ouml;rev &uuml;stleniyor. Oyun meraklıları ise y&uuml;ksek &ccedil;&ouml;z&uuml;n&uuml;rl&uuml;kte akıcı oyun deneyimini, Mali-G76 MP12 grafik yongasıyla yaşayabiliyor.</span></p>', '9547480414621-157-10107307622450.jpg', '', '', '10', '5499.0000', '6599', 10, '0', '', '0', '', '5', 28, '2019-09-06 02:08:46', '23VCV4U', '1', 'tr', '', '', ''),
(27, 'Pierre Cardin Erkek T-Shirt 50210220-Vr030', '', '<table>\r\n<tbody>\r\n<tr>\r\n<td class=\"no-border\">\r\n<div id=\"productDescriptionContent\">\r\n<p>Pierre Cardin Erkek T-Shirt 50210220-Vr030</p>\r\n<br /><strong>Fit:</strong>&nbsp;SlimYaka<br /><strong>Tipi:</strong>&nbsp;Polo Yaka<br /><strong>&Uuml;r&uuml;n Tipi:</strong>&nbsp;T-Shirt<br /><strong>Cinsiyet:</strong>&nbsp;Erkek<br /><strong>Desen:</strong>&nbsp;Baskılı<br /><strong>Kol Boyu:</strong>&nbsp;Kısa Kol<br /><strong>Kumaş Karışımı:</strong>&nbsp;Pamuk Karışımı<br /><strong>Pamuk:</strong>&nbsp;%100</div>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<div id=\"ctl00_ContentPlaceHolder1_ProductControl1_MainControl1_TabControl1_ProductDescription1_CustomContentBottom\">&nbsp;</div>\r\n<table>\r\n<tbody>\r\n<tr>\r\n<td class=\"no-border\">\r\n<table>\r\n<tbody>\r\n<tr>\r\n<td>&nbsp;</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table>\r\n<tbody>\r\n<tr>\r\n<td>\r\n<div id=\"productTechSpecContainer\">\r\n<table class=\"data-list tech-spec\"><caption>&nbsp;</caption>\r\n<tbody>\r\n<tr>\r\n<th>Cinsiyet</th>\r\n<td>Erkek</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table class=\"data-list tech-spec\"><caption>Diğer</caption>\r\n<tbody>\r\n<tr>\r\n<th>Garanti S&uuml;resi (Ay)</th>\r\n<td>12</td>\r\n</tr>\r\n<tr>\r\n<th>Yurt Dışı Satış</th>\r\n<td>Yok</td>\r\n</tr>\r\n<tr>\r\n<th>Stok Kodu</th>\r\n<td>HBV00000KS6JG</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</div>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>', '9548884881660-391-6729647326283-948-10229591441458.jpg', '', '', '2', '50.0000', '', 35, '0', '', '0', '', '4', 30, '2019-09-06 02:13:42', 'JN6ZREH', '1', 'tr', '', '', ''),
(28, 'Samsung UE-40N5300 Full HD Uydu Alıcılı LED Televizyon', 'Ürettiği tüketici elektroniği cihazları ile dikkat çeken Samsung, kullanıcılara LED TV modelleri de sunuyor.', '<table>\r\n<tbody>\r\n<tr>\r\n<td class=\"no-border\">\r\n<div id=\"productDescriptionContent\">\r\n<p>Samsung UE-40N5300 Full HD Uydu Alıcılı Smart LED Televizyon</p>\r\n<p>Samsuıng&rsquo;un satışa sunduğu LED TV modeli, &uuml;st&uuml;n ses ve g&ouml;r&uuml;nt&uuml; teknolojileri ile dikkat &ccedil;ekiyor. Modelde yer alan Smart TV &ouml;zelliği sayesinde bir&ccedil;ok uygulama, kolaylıkla LED TV&rsquo;de &ccedil;alıştırılabiliyor. Farklı tasarımı ile dikkat &ccedil;eken LED TV, sadece siyah renk &ccedil;eşidi ile kullanıcılarla buluşuyor. Modelde bulunan Wi-Fi Direct teknolojisi ve d&acirc;hili Wi-Fi &ouml;zelliği sayesinde kolaylıkla internete bağlanılabiliyor.</p>\r\n<p><strong>Samsung LED TV ile Harika Sesler ve G&ouml;r&uuml;nt&uuml;ler</strong></p>\r\n<ul>\r\n<li>LED TV modelinde bulunan g&ouml;r&uuml;nt&uuml; &ouml;zellikleri arasında Micro Dimming Pro, PurColour Teknolojisi, Contrast Enhancer ve HyperReal Engine &ouml;zellikleri de bulunuyor. Bu &ouml;zellikler sayesinde kullanıcılar, harika bir seyir deneyimi yaşıyor.</li>\r\n<li>Samsung 40N5300 Smart TV modeli, Full HD (FHD) &ccedil;&ouml;z&uuml;n&uuml;rl&uuml;k standardı ve 1920 x 1080 piksel ekran &ccedil;&ouml;z&uuml;n&uuml;rl&uuml;ğ&uuml; ile kullanıcılara en net g&ouml;r&uuml;nt&uuml;leri veriyor. B&ouml;ylelikle kullanıcılar, cam gibi g&ouml;r&uuml;nt&uuml;leri izleme fırsatı da buluyor.</li>\r\n<li>Samsung LED TV modelinde PQI 500 yazılımsal ve 50 Hz ger&ccedil;ek g&ouml;r&uuml;nt&uuml; yenileme hızı bulunuyor. B&ouml;ylelikle sahneler, bir tek karesi bile atlanmadan kolaylıkla izlenebiliyor. Ayrıca, modelde Mega Dynamic Contrast teknolojisi de kullanılıyor.</li>\r\n<li>20 W (10 W + 10 W) ses &ccedil;ıkış g&uuml;c&uuml;ne sahip LED TV modelinde Dolby Digital ve Dolby Digital Plus ses ve g&ouml;r&uuml;nt&uuml; &ccedil;&ouml;z&uuml;c&uuml;ler de kullanılıyor. Samsung LED TV, &uuml;st&uuml;n ses &ouml;zellikleri sayesinde kullanıcıların &ouml;ncelikli tercihleri arasına giriyor.</li>\r\n<li>A+ enerji verimliliği sınıfında bulunan LED TV modelinde akıllı enerji tasarrufu sistemi ve otomatik kapanma &ouml;zelliği de bulunuyor. Model, 220-240 V voltaj ve 50/60 Hz frekans aralığında &ccedil;alışıyor.</li>\r\n<li>917,1 mm genişliği, 527,7 mm y&uuml;ksekliği ve 77 mm derinliği ile dikkat &ccedil;eken LED TV modeli, daha &ccedil;ok b&uuml;y&uuml;k mek&acirc;nlar i&ccedil;in uygun bir TV modeli gibi g&ouml;r&uuml;n&uuml;yor. Samsung TV, 7 kilogramlık ağırlığı ile en hafif LED TV modelleri arasında bulunuyor.</li>\r\n</ul>\r\n<p><strong>Ek &Ouml;zellikler</strong></p>\r\n<ul>\r\n<li>D&acirc;hili Uydu Alıcısı: Var</li>\r\n<li>HDMI Girişi: 2 Adet</li>\r\n<li>USB Girişi: 1 Adet</li>\r\n<li>D&acirc;hili Wi-Fi: Var</li>\r\n<li>Ekran Boyutu: 40 in&ccedil;</li>\r\n</ul>\r\n<p><strong>Kutu İ&ccedil;eriği</strong></p>\r\n<p>&Uuml;r&uuml;n&uuml;n kutu i&ccedil;eriğinde bir adet Samsung 40N5300 Full HD Uydu Alıcılı Smart LED Televizyon, bir adet sihirli kumanda, bir adet pil (kumanda i&ccedil;in), bir adet g&uuml;&ccedil; kablosu, bir adet kullanım kılavuzu ve garanti belgesi bulunuyor.</p>\r\n<p><strong>İşlevselliği Artıran Ek Detaylar</strong></p>\r\n<p>Modelde yer alan USB bağlantı noktaları sayesinde bir&ccedil;ok ses, video ve g&ouml;r&uuml;nt&uuml; formatı<ins>,</ins>&nbsp;LED TV&rsquo;ye aktarılabiliyor ve t&uuml;m TV yayınları<ins>,</ins>&nbsp;bir harici diske veya USB belleğe kaydedilebiliyor. Samsung LED TV modelinin sahip olduğu HDMI girişleri sayesinde diz&uuml;st&uuml; ve masa&uuml;st&uuml; bilgisayarlar<ins>,</ins>&nbsp;kolaylıkla LED TV&rsquo;ye bağlanabiliyor. Dijital yayınların kolaylıkla izlenmesini sağlayan Common Interface (CI+) girişi de bu modelde bulunuyor. Harici ses sistemlerinin LED TV modelleri ile bağlantılı &ccedil;alışabilmesini sağlayan optik ses &ccedil;ıkışı da cihazda kullanılıyor. &Uuml;lkemizdeki en yaygın ses ve g&ouml;r&uuml;nt&uuml; aktarma yollarından biri olan SCART teknolojisi, bu modelde de bulunuyor. Modelde bulunan diğer bağlantı t&uuml;rleri ise komponent (bileşen) girişi, kompozit (AV) girişi, anten/kablolu anten girişi, uydu anteni girişi ve PC/DVI ses girişi olarak sıralanıyor. Modelin multimedya &ouml;zellikleri arasında ConnectShare, Digital Clean View, Picture in Picture, Yayında Altyazı Desteği ve Multiroom Link &ouml;zellikleri de bulunuyor. 4 &ccedil;ekirdekli işlemci bulunan modelde bir adet program rehberi (EPG) de yer alıyor. Samsung&rsquo;un uzun yıllara dayanan sekt&ouml;r tecr&uuml;besini yansıtan TV modeli, alıcıları ile buluşmayı bekliyor.</p>\r\n<p>&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<pre>Model N5300\r\nTV Serisi Q/UHD/FHD :Flat FHD\r\nEkran Boyutu (Inch) :40\r\nEkran Teknolojisi :LED TV\r\n&Ccedil;&ouml;z&uuml;n&uuml;rl&uuml;k :FHD (1920x1080)</pre>\r\n</div>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<div id=\"ctl00_ContentPlaceHolder1_ProductControl1_MainControl1_TabControl1_ProductDescription1_CustomContentBottom\">&nbsp;</div>\r\n<table>\r\n<tbody>\r\n<tr>\r\n<td class=\"no-border\">\r\n<table>\r\n<tbody>\r\n<tr>\r\n<td>&nbsp;</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table>\r\n<tbody>\r\n<tr>\r\n<td>\r\n<div id=\"productTechSpecContainer\">​</div>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>', '2071276390925-158-9955282812978.jpg', '', '', '8', '2155.0000', '2799,00', 3, '1', '2', '1', '44', '1', 32, '2019-09-06 02:19:52', 'NGRONGZ', '1', 'tr', '', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/4_cwAbkJLeY\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '');
INSERT INTO `urun` (`id`, `baslik`, `spot`, `icerik`, `gorsel`, `tags`, `meta_desc`, `kat_id`, `fiyat`, `eski_fiyat`, `stok`, `kdv`, `kdv_oran`, `kargo`, `kargo_ucret`, `star_rate`, `hit`, `tarih`, `urun_kod`, `durum`, `dil`, `ek_bilgi`, `embed`, `yorum_durum`) VALUES
(29, '49\'\' 123 Ekran Uydu Alıcılı 4K Ultra HD Smart LED TV', 'TV\'yi hangi açıdan izlediğinizin artık önemi yok!LG UHD TV ile renk kayması veya bozulma olmaksızın doğru renklerin keyfini çıkarın.', '<h2 class=\"flix-headline flix-d-h3\"><strong>Ger&ccedil;ek g&ouml;r&uuml;nt&uuml;n&uuml;n &ouml;z&uuml;</strong></h2>\r\n<div class=\"flix-copy flix-d-p\">D&ouml;rt &ccedil;ekirdekli işlemci sayesinde g&ouml;r&uuml;nt&uuml;deki bulanıklık azaltılır ve g&ouml;r&uuml;nt&uuml; keskinliği arttırılarak &ccedil;&ouml;z&uuml;n&uuml;rl&uuml;k seviyesi 4K\'ya y&uuml;kseltilir.</div>\r\n<div class=\"flix-copy flix-d-p\">&nbsp;</div>\r\n<div class=\"flix-copy flix-d-p\">\r\n<h2 class=\"flix-headline flix-d-h3\"><strong>Ger&ccedil;ek&ccedil;i bir sahne i&ccedil;in 4K Aktif HDR</strong></h2>\r\n<div class=\"flix-copy flix-d-p\">Y&uuml;ksek Dinamik Aralık anlamına gelen HDR ile daha canlı renkler, daha y&uuml;ksek kontrast ve karanlık sahnelerde daha fazla detaya hazır olun. LG UHD TV, HDR10 Pro ve HLG Pro da dahil olmak &uuml;zere &ccedil;oklu HDR formatlarını desteklemektedir.</div>\r\n<div class=\"flix-copy flix-d-p\">&nbsp;</div>\r\n<div class=\"flix-copy flix-d-p\">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;\r\n<table class=\"fl1x-table\" style=\"width: 950px;\"><caption class=\"flix-headline flix-d-small\">ANA &Ouml;ZELLİKLER</caption>\r\n<tbody>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 399px; text-align: left;\" scope=\"row\">Ekran boyutu (İn&ccedil;/cm)</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 539px;\">49\"/123cm</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 399px; text-align: left;\" scope=\"row\">Ekran Tipi</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 539px;\">Direct LED</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 399px; text-align: left;\" scope=\"row\">&Ccedil;&ouml;z&uuml;n&uuml;rl&uuml;k</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 539px;\">3840 x 2160</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 399px; text-align: left;\" scope=\"row\">LG Smart TV</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 539px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 399px; text-align: left;\" scope=\"row\">Dahili HD Uydu Alıcısı</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 539px;\">Var</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;\r\n<table class=\"fl1x-table\" style=\"width: 973px;\"><caption class=\"flix-headline flix-d-small\">G&Ouml;R&Uuml;NT&Uuml;</caption>\r\n<tbody>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 403px; text-align: left;\" scope=\"row\">4K Aktif HDR</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 560px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 403px; text-align: left;\" scope=\"row\">Desteklenen HDR Formatları</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 560px;\">HDR 10, HLG</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 403px; text-align: left;\" scope=\"row\">Renk D&uuml;zenleme Motoru</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 560px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 403px; text-align: left;\" scope=\"row\">Ger&ccedil;ek Renk Doğruluğu</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 560px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 403px; text-align: left;\" scope=\"row\">&Ccedil;&ouml;z&uuml;n&uuml;rl&uuml;k Y&uuml;kseltici</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 560px;\">Var (4K)</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 403px; text-align: left;\" scope=\"row\">G&uuml;r&uuml;lt&uuml; Azaltıcı</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 560px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 403px; text-align: left;\" scope=\"row\">HDR Efekti</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 560px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 403px; text-align: left;\" scope=\"row\">HEVC</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 560px;\">Var (4K/60p, 10 bit)</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 403px; text-align: left;\" scope=\"row\">VP9</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 560px;\">Var (4K/60p, 10 bit)</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;\r\n<table class=\"fl1x-table\" style=\"width: 977px;\"><caption class=\"flix-headline flix-d-small\">SES</caption>\r\n<tbody>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 404px; text-align: left;\" scope=\"row\">Hoparl&ouml;r Sistemi</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 561px;\">2.0 Hoparl&ouml;r Sistemi</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 404px; text-align: left;\" scope=\"row\">Ses &Ccedil;ıkışı</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 561px;\">10W + 10W</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 404px; text-align: left;\" scope=\"row\">Surround Ses &Ouml;zelliği</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 561px;\">Ultra Surround</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 404px; text-align: left;\" scope=\"row\">Sihirli Ses Ayarlama</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 561px;\">Uyumlu</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 404px; text-align: left;\" scope=\"row\">Hi-Fi Ses</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 561px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 404px; text-align: left;\" scope=\"row\">Akıllı Ses Modu</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 561px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 404px; text-align: left;\" scope=\"row\">Net Ses III</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 561px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 404px; text-align: left;\" scope=\"row\">LG Sound Sync</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 561px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 404px; text-align: left;\" scope=\"row\">DTS Decoder</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 561px;\">Var (DTS-HD)</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 404px; text-align: left;\" scope=\"row\">Audio Codec</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 561px;\">AC3 (Dolby Digital), EAC3, HE-AAC, AAC, MP2, MP3, PCM, DTS, DTS-HD, DTS Express, WMA, apt-X</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n&nbsp;\r\n<table class=\"fl1x-table\" style=\"width: 981px;\"><caption class=\"flix-headline flix-d-small\">YAYIN</caption>\r\n<tbody>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 48px;\" scope=\"row\">Dijital</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 919px;\">DVB-T2/C/S2</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n&nbsp;&nbsp;\r\n<table class=\"fl1x-table\" style=\"width: 1500px;\"><caption class=\"flix-headline flix-d-small\">AI TV (Yapay Zeka)</caption>\r\n<tbody>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 408px; text-align: left;\" scope=\"row\">LG ThinQ AI</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 1080px;\">webOS (AI ThinQ)</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 408px; text-align: left;\" scope=\"row\">Akıllı Ses Tanıma</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 1080px;\">Var (Sihirli Kumanda gerektirir.)<br />*İngilizce (ABD/Avustralya/Kanada/Birleşik Krallık), Almanca, İspanyolca (Meksika/İspanya), Fransızca, İtalyanca, Leh&ccedil;e, Portekizce (Brezilya), T&uuml;rk&ccedil;e, Rus&ccedil;a, Korece dilleri desteklenmektedir.</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;\r\n<table class=\"fl1x-table\" style=\"width: 995px;\"><caption class=\"flix-headline flix-d-small\">SMART TV</caption>\r\n<tbody>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 414px; text-align: left;\" scope=\"row\">İşletim Sistemi</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 571px;\">webOS</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 414px; text-align: left;\" scope=\"row\">Başlatma Men&uuml;s&uuml;</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 571px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 414px; text-align: left;\" scope=\"row\">Focus Zoom</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 571px;\">Var (Sihirli Kumanda gerektirir.)</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 414px; text-align: left;\" scope=\"row\">Live Zoom</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 571px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 414px; text-align: left;\" scope=\"row\">Evrensel Kontrol</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 571px;\">Var (Sihirli Kumanda gerektirir.)</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 414px; text-align: left;\" scope=\"row\">360 VR</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 571px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 414px; text-align: left;\" scope=\"row\">Sihirli Link</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 571px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 414px; text-align: left;\" scope=\"row\">Mobil Bağlantı</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 571px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 414px; text-align: left;\" scope=\"row\">Kanallarım</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 571px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 414px; text-align: left;\" scope=\"row\">Hızlı Erişim</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 571px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 414px; text-align: left;\" scope=\"row\">Kanal Tavsiyesi</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 571px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 414px; text-align: left;\" scope=\"row\">LG Uygulama Mağazası</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 571px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 414px; text-align: left;\" scope=\"row\">Web Tarayıcısı</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 571px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 414px; text-align: left;\" scope=\"row\">M&uuml;zik &Ccedil;alar</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 571px;\">Var</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n&nbsp;&nbsp;&nbsp;\r\n<table class=\"fl1x-table\" style=\"width: 992px;\"><caption class=\"flix-headline flix-d-small\">SMART SHARE</caption>\r\n<tbody>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 416px; text-align: left;\" scope=\"row\">Bluetooth</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 566px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 416px; text-align: left;\" scope=\"row\">Miracast</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 566px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th class=\"spec_title flix-d-h6\" style=\"width: 416px; text-align: left;\" scope=\"row\">DLNA (Ağ Dosya Tarayıcısı)</th>\r\n<td class=\"spec_desc flix-d-p\" style=\"width: 566px;\">Var</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</div>\r\n</div>', '5715226870961-903-10195601621042.jpg', 'TV,LG Televizyon,LED TV', '', '8', '3999.0000', '5299,00', 36, '0', '', '0', '', '5', 29, '2019-09-06 02:25:46', 'DWP71C1', '1', 'tr', '', '', ''),
(30, 'iPad Pro-64GB WIFI Space Grey-12.9\'\'', 'iPad Pro, yeni nesil bir iPad olmanın çok ötesinde. Modern dünyada kişisel bilgisayarlar için yepyeni bir vizyon.', '<p>Bir&ccedil;ok taşınabilir PC&rsquo;nin sahip olduğundan daha fazla g&uuml;c&uuml; parmaklarınızın ucuna getiriyor. En karmaşık işlerinizi bile dokunmak, kaydırmak veya kalemle yazı yazmak kadar basitleştiriyor. 12.9&nbsp;in&ccedil; ve yeni 9.7&nbsp;in&ccedil; modeliyle iPad&nbsp;Pro, daha &ouml;nceki hi&ccedil;bir aygıtla karşılaştırılamayacak kadar yetenekli, &ccedil;ok y&ouml;nl&uuml; ve kolay taşınabilir. Tek&nbsp;kelimeyle,&nbsp;m&uuml;kemmel.</p>\r\n<p>&nbsp;</p>\r\n<h2><strong>Muhteşem gelişim, ekranlarda.</strong></h2>\r\n<div class=\"dText\">\r\n<p class=\"section-headline large-6 medium-10 medium-centered small-12\">iPad deneyiminin kilit noktası, ekranı. Multi-Touch&rsquo;ı kullanarak nasıl etkileşime ge&ccedil;ebildiğiniz ve i&ccedil;erikleri nasıl olağan&uuml;st&uuml; detaylı bir şekilde g&ouml;rebildiğiniz. İşte&nbsp;bu&nbsp;y&uuml;zden, şimdiye kadarki en canlı Retina ekranımızı yarattık. 12.9&nbsp;in&ccedil; iPad&nbsp;Pro, iOS aygıtlarımız i&ccedil;inde en y&uuml;ksek &ccedil;&ouml;z&uuml;n&uuml;rl&uuml;ğe sahip. Yeni 9.7&nbsp;in&ccedil; iPad&nbsp;Pro&nbsp;ise, d&uuml;nyanın en parlak ve ışığı en az yansıtan ekranına. Bu aynı zamanda, bizim de en&nbsp;gelişmiş&nbsp;ekranımız.</p>\r\n<p class=\"section-headline large-6 medium-10 medium-centered small-12\">&nbsp;</p>\r\n<h2><strong>Hollywood standartlarında bir renk standardı.</strong></h2>\r\n<p>9.7 in&ccedil; iPad Pro&rsquo;nun ekranı, dijital sinema end&uuml;strisiyle aynı renk d&uuml;zenini kullanıyor. Bu geniş renk paleti, iPad&nbsp;Pro&rsquo;ya &ouml;nceki iPad modellerine g&ouml;re y&uuml;zde&nbsp;25&rsquo;e kadar daha y&uuml;ksek renk doygunluğu sağlıyor. Dolayısıyla renkler daha canlı, ger&ccedil;ek&ccedil;i ve etkileyici g&ouml;r&uuml;n&uuml;yor.</p>\r\n</div>', '6622717920690-791-v2-92938_medium.jpg', '', '', '16', '7398.0000', '', 14, '0', '', '0', '', '5', 35, '2019-09-06 02:37:18', 'H4YE7V3', '1', 'tr', '', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/YJ5q8Wrkbdw\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', ''),
(31, 'IPHONE XS 64 GB AKILLI TELEFON', 'Bugüne kadarki en büyük iPhone ekranı dahil iki farklı boyutta Super Retina. Daha da hızlı Face ID. Bir akıllı telefonda kullanılan en akıllı ve en güçlü çip. ', '<p><strong><span class=\"c1\">Super&nbsp;Retina. B&uuml;y&uuml;k ve daha b&uuml;y&uuml;k boyutta.</span></strong></p>\r\n<p><span class=\"c1\">Tam&nbsp;ekran tasarım, yapmayı sevdiğiniz her şey i&ccedil;in g&uuml;zel, b&uuml;y&uuml;k bir alan sunuyor. iPhone X<span class=\"small-caps\">S</span>&nbsp;Max ise 6.5 in&ccedil;lik dev ekranıyla tamamen farklı bir boyuta ge&ccedil;iyor. Bu&nbsp;bizim, şimdiye kadarki en&nbsp;b&uuml;y&uuml;k iPhone ekranımız.<br /><br /></span></p>\r\n<p><strong>&Ouml;zel &uuml;retim OLED.</strong></p>\r\n<p>iPhone&nbsp;X<span class=\"small-caps\">S</span>&rsquo;in OLED panelleri, sekt&ouml;rdeki en iyi renk doğruluğuna, ger&ccedil;ek tonda siyahlara ve olağan&uuml;st&uuml; parlaklık ve kontrast değerine sahip bir HDR&nbsp;ekranı m&uuml;mk&uuml;n kılıyor.&nbsp;Apple aygıtları arasında en y&uuml;ksek piksel yoğunluğuyla en keskin g&ouml;r&uuml;nt&uuml;ler bu&nbsp;ekranlarda.<br /><br /></p>\r\n<p><strong>G&ouml;rebileceğiniz en ger&ccedil;ek&ccedil;i renkler</strong></p>\r\n<p>Gelişmiş renk y&ouml;netimi sayesinde i&ccedil;erikleriniz otomatik olarak geniş renk yelpazesinde sunuluyor. B&ouml;ylece her şey muhteşem g&ouml;r&uuml;n&uuml;yor.<br /><br /></p>\r\n<p><strong>HDR10 ve daha geniş stereo ses.</strong></p>\r\n<p>iTunes, Netflix ve Amazon&nbsp;Prime Video&rsquo;daki i&ccedil;erikler i&ccedil;in Dolby Vision ve HDR10 desteği sayesinde sinema geceleri iPhone&rsquo;a taşınıyor. Ve &ccedil;ok daha geniş kapsamlı stereo ses&nbsp;&ccedil;alma &ouml;zelliğiyle her şey kulağa harika geliyor. &Uuml;stelik, &ouml;nceden &ccedil;ektikleriniz dahil t&uuml;m HDR fotoğraflarınız artık y&uuml;zde 60 daha fazla dinamik aralığa&nbsp;sahip olacak.<br /><br /></p>\r\n<p><strong><span class=\"c1\">Suya dayanıklılıkta yeni bir aşama.</span></strong></p>\r\n<p><span class=\"c1\">Bir akıllı telefonda kullanılan en sağlam cam, kasayı suya daha da dayanıklı hale getirmek i&ccedil;in cerrahi sınıf paslanmaz &ccedil;elik şeritle kusursuz bir bi&ccedil;imde birleştirildi ve&nbsp;yalıtıldı. B&ouml;ylece 30&nbsp;dakika boyunca 2&nbsp;metre derinliğe kadar dayanıklılık sağlandı. Hatta iPhone&nbsp;X<span class=\"small-caps\">S</span>&nbsp;&ccedil;ay, kahve, soda ve benzeri sıvı d&ouml;k&uuml;lmelerine karşı bile dayanıklı.<br /><br /></span></p>\r\n<p><strong>Sıra dışı materyaller.</strong></p>\r\n<p>Bir&nbsp;akıllı telefonda şimdiye kadar kullanılan en sağlam cam. Atomik d&uuml;zeyde işlemler sonucu elde edilen yeni ve&nbsp;muhteşem altın rengi g&ouml;r&uuml;n&uuml;m. Hassaslıkla&nbsp;işlenmiş cerrahi sınıf paslanmaz &ccedil;elik şeritler.&nbsp;Suya ve toza dayanıklılıkta yeni bir aşama.</p>\r\n<p><strong>Cerrahi sınıf paslanmaz &ccedil;elik.</strong></p>\r\n<p>&Uuml;&ccedil;&nbsp;farklı renkte yapısal şerit &uuml;retmek i&ccedil;in kusursuzca işlenmiş, Apple tasarımı &ouml;zel bir alaşım kullanıyoruz.</p>\r\n<p><strong>Kablosuz şarj.</strong></p>\r\n<p>Cam&nbsp;arka y&uuml;zeyi sayesinde iPhone&nbsp;X<span class=\"small-caps\">S</span>&nbsp;kablosuzolarak şarj edilebiliyor.<a class=\"footnote\" href=\"https://www.apple.com/tr/iphone-xs/#footnote-3\">3</a>&nbsp;Hatta iPhone&nbsp;X&rsquo;dan bile&nbsp;hızlı şarj oluyor.</p>\r\n<p><strong>PVD renk işlemi.</strong></p>\r\n<p>Cam tasarımla olağan&uuml;st&uuml; bir uyum i&ccedil;indeki renkleri ve yansımayı elde etmek i&ccedil;in, altın&nbsp;ve uzay grisi renklerindeki g&ouml;vdelerin paslanmaz &ccedil;elik şeritleri gelişmiş bir fiziksel buhar biriktirme işleminden (PVD) ge&ccedil;iriliyor.<br /><br /></p>\r\n<p><strong>Daha gelişmiş Face&nbsp;ID.</strong></p>\r\n<p>Parola olarak y&uuml;z&uuml;n&uuml;z&uuml; kullandığınızda g&uuml;vende olmak kolay hale geliyor. iPhone&rsquo;unuzun kilidini a&ccedil;mak, uygulama ve hesaplarınıza giriş yapmak i&ccedil;in bir bakışınız yetiyor. Ve&nbsp;daha bir&ccedil;ok şey i&ccedil;in. &Uuml;stelik, Face ID şimdiye kadar bir akıllı telefonda kullanılan en g&uuml;venli y&uuml;z doğrulama teknolojisi. Ayrıca şimdi &ccedil;ok daha hızlı.</p>\r\n<p><span class=\"c1\">&nbsp;</span></p>', '7837702077813-545-phonexrr.jpg', '', '', '5', '1.0000', '', 48, '0', '', '1', '16', '5', 89, '2019-09-06 02:49:00', 'SJJSDYD', '1', 'tr', '', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/8XBNlTDoICk\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', ''),
(33, 'Apple iMac Intel Core 27\" All In One Bilgisayar', '', '<table class=\"data-list tech-spec\" style=\"width: 1003px;\">\r\n<tbody>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">3D Desteği</th>\r\n<td style=\"width: 529px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Ağırlık</th>\r\n<td style=\"width: 529px;\">9,42kg</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Bellek Hızı</th>\r\n<td style=\"width: 529px;\">2666 MHz</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Bellek Yuvası</th>\r\n<td style=\"width: 529px;\">2</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Bluetooth &Ouml;zelliği</th>\r\n<td style=\"width: 529px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Boyutlar</th>\r\n<td style=\"width: 529px;\">51,6cmx65,0cmx20,3cm</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">&Ccedil;&ouml;z&uuml;n&uuml;rl&uuml;k (max)</th>\r\n<td style=\"width: 529px;\">5120 x 2880</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Dokunmatik Ekran</th>\r\n<td style=\"width: 529px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Ekran Boyutu</th>\r\n<td style=\"width: 529px;\">27 in&ccedil;</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Ekran Kartı Bellek Tipi</th>\r\n<td style=\"width: 529px;\">GDDR5</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Ekran Kartı Kapasitesi</th>\r\n<td style=\"width: 529px;\">8 GB</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Ekran Kartı Modeli</th>\r\n<td style=\"width: 529px;\">Belirtilmemiş</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Ekran Kartı Tipi</th>\r\n<td style=\"width: 529px;\">Harici Ekran Kartı</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Ekran Panel Tipi</th>\r\n<td style=\"width: 529px;\">Belirtilmemiş</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Ethernet</th>\r\n<td style=\"width: 529px;\">Belirtilmemiş</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Harddisk Kapasitesi</th>\r\n<td style=\"width: 529px;\">2 TB</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">HDD Hızı</th>\r\n<td style=\"width: 529px;\">Belirtilmemiş</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">HDMI</th>\r\n<td style=\"width: 529px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">İşlemci Cache</th>\r\n<td style=\"width: 529px;\">Belirtilmemiş</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">İşlemci Hızı</th>\r\n<td style=\"width: 529px;\">Belirtilmemiş</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">İşlemci Nesli</th>\r\n<td style=\"width: 529px;\">9.Nesil</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">İşlemci Numarası</th>\r\n<td style=\"width: 529px;\">Belirtilmemiş</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">İşlemci Tipi</th>\r\n<td style=\"width: 529px;\">Intel Core i5</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">İşletim Sistemi</th>\r\n<td style=\"width: 529px;\">Mac OS</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Kart Okuyucu</th>\r\n<td style=\"width: 529px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Klavye ve Mouse</th>\r\n<td style=\"width: 529px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Kullanım Amacı</th>\r\n<td style=\"width: 529px;\">Ev - Ofis</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Optik S&uuml;r&uuml;c&uuml;</th>\r\n<td style=\"width: 529px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Ram Tipi</th>\r\n<td style=\"width: 529px;\">DDR4</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Sistem Belleği [RAM]</th>\r\n<td style=\"width: 529px;\">8 GB</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">SSD Kapasitesi</th>\r\n<td style=\"width: 529px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">USB 2.0</th>\r\n<td style=\"width: 529px;\">1 Adet</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">USB 3.0</th>\r\n<td style=\"width: 529px;\">4 Adet</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">USB 3.1</th>\r\n<td style=\"width: 529px;\">2 Adet</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Webcam</th>\r\n<td style=\"width: 529px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 462px; text-align: left;\">Wireless &Ouml;zelliği</th>\r\n<td style=\"width: 529px;\">Var</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table class=\"data-list tech-spec\" style=\"width: 999px; float: left;\"><caption>Diğer</caption>\r\n<tbody>\r\n<tr>\r\n<th style=\"width: 461px; text-align: left;\">Garanti S&uuml;resi (Ay)</th>\r\n<td style=\"width: 532px;\">24</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 461px; text-align: left;\">Yurt Dışı Satış</th>\r\n<td style=\"width: 532px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 461px; text-align: left;\">Stok Kodu</th>\r\n<td style=\"width: 532px;\">HBV00000JVOSP</td>\r\n</tr>\r\n</tbody>\r\n</table>', '9442642009817-456-10185916121138.jpg', '', '', '13', '9600.0000', '1500', 0, '0', '', '1', '12', '5', 65, '2019-09-06 11:46:51', 'GL9L1V9', '1', 'tr', '', '', ''),
(34, 'Monster Tulpar T5 V19.1 15.6\'\' FHD', 'Monster Tulpar T5 V19.1 Intel Core i7 9750H 16GB 256GB SSD GTX1660Ti Freedos 15.6\" FHD Taşınabilir Bilgisayar', '<table class=\"data-list tech-spec\" style=\"width: 992px;\">\r\n<tbody>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">10/100 Ethernet</th>\r\n<td style=\"width: 543px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Bellek Hızı</th>\r\n<td style=\"width: 543px;\">2666 MHz</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Bellek Yuvası</th>\r\n<td style=\"width: 543px;\">2</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Bluetooth &Ouml;zelliği</th>\r\n<td style=\"width: 543px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Boyutlar</th>\r\n<td style=\"width: 543px;\">359,8 x 243,3 x 25,85 mm</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Cihaz Ağırlığı</th>\r\n<td style=\"width: 543px;\">2 - 4 kg</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Dokunmatik Ekran</th>\r\n<td style=\"width: 543px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Ekran Boyutu</th>\r\n<td style=\"width: 543px;\">15,6 in&ccedil;</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Ekran Kartı Bellek Tipi</th>\r\n<td style=\"width: 543px;\">GDDR5</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Ekran Kartı Hafızası</th>\r\n<td style=\"width: 543px;\">6 GB</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Ekran Kartı Tipi</th>\r\n<td style=\"width: 543px;\">Belirtilmemiş</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Ekran Kartı</th>\r\n<td style=\"width: 543px;\">Nvidia Geforce GTX1660 Ti</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Ekran &Ouml;zelliği</th>\r\n<td style=\"width: 543px;\">Full HD</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Ekran Panel Tipi</th>\r\n<td style=\"width: 543px;\">IPS</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">eMMC Kapasitesi</th>\r\n<td style=\"width: 543px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Harddisk Kapasitesi</th>\r\n<td style=\"width: 543px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">HDD Hızı</th>\r\n<td style=\"width: 543px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">HDMI</th>\r\n<td style=\"width: 543px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">İşlemci Cache</th>\r\n<td style=\"width: 543px;\">9 MB Cache</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">İşlemci Hızı</th>\r\n<td style=\"width: 543px;\">2,60 GHz</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">İşlemci Nesli</th>\r\n<td style=\"width: 543px;\">9.Nesil</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">İşlemci Tipi</th>\r\n<td style=\"width: 543px;\">Intel Core i7</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">İşlemci</th>\r\n<td style=\"width: 543px;\">9750H</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">İşletim Sistemi</th>\r\n<td style=\"width: 543px;\">Yok (Free Dos)</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Kart Okuyucu</th>\r\n<td style=\"width: 543px;\">Var</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Klavye</th>\r\n<td style=\"width: 543px;\">Aydınlatmalı</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Kullanım Amacı</th>\r\n<td style=\"width: 543px;\">Oyun ve Eğlence</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Max Ekran &Ccedil;&ouml;z&uuml;n&uuml;rl&uuml;ğ&uuml;</th>\r\n<td style=\"width: 543px;\">1920 x 1080</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Optik S&uuml;r&uuml;c&uuml;</th>\r\n<td style=\"width: 543px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Parmak İzi Okuyucu</th>\r\n<td style=\"width: 543px;\">Yok</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Ram (Sistem Belleği)</th>\r\n<td style=\"width: 543px;\">16 GB</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Ram Tipi</th>\r\n<td style=\"width: 543px;\">DDR4</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Renk</th>\r\n<td style=\"width: 543px;\">Siyah</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">SSD Kapasitesi</th>\r\n<td style=\"width: 543px;\">256 GB</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">Usb 2.0</th>\r\n<td style=\"width: 543px;\">1</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">USB 3.0</th>\r\n<td style=\"width: 543px;\">2</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">USB 3.1</th>\r\n<td style=\"width: 543px;\">1 Adet</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px; text-align: left;\">&Uuml;r&uuml;n Modeli</th>\r\n<td style=\"width: 543px;\">Oyun Bilgisayarları</td>\r\n</tr>\r\n<tr>\r\n<th style=\"width: 437px;\">Webcam</th>\r\n<td style=\"width: 543px;\">Var</td>\r\n</tr>\r\n</tbody>\r\n</table>', '2116317627951-26-089845874346710169530384434.jpg', '', '', '14', '7899.0000', '', 0, '0', '', '0', '', '5', 24, '2019-09-06 12:24:59', 'Q5A04SK', '1', 'tr', '', '', '');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `urunmodul_ayar`
--

CREATE TABLE `urunmodul_ayar` (
  `id` int(11) NOT NULL,
  `divider` varchar(22) NOT NULL,
  `back_color` varchar(22) NOT NULL,
  `padding` varchar(22) NOT NULL,
  `font_weight` varchar(22) NOT NULL,
  `tab_font_size` varchar(22) NOT NULL,
  `tab_back_color` varchar(22) NOT NULL,
  `tab_text_color` varchar(22) NOT NULL,
  `tab_border_color` varchar(22) NOT NULL,
  `tab_border_radius` varchar(22) NOT NULL,
  `tab_act_text_color` varchar(22) NOT NULL,
  `tab_limit` varchar(2) NOT NULL,
  `tab_urun_limit` varchar(22) NOT NULL,
  `spot_color` varchar(22) NOT NULL,
  `baslik_color` varchar(22) NOT NULL,
  `width` varchar(22) NOT NULL,
  `star_rate` varchar(2) NOT NULL,
  `incele_button_back` varchar(22) NOT NULL,
  `incele_button_color` varchar(22) NOT NULL,
  `populer` varchar(2) NOT NULL,
  `yeni` varchar(2) NOT NULL,
  `urun_grup` varchar(2) NOT NULL,
  `urun_grup_back` varchar(22) NOT NULL,
  `urun_grup_textcolor` varchar(22) NOT NULL,
  `urun_grup_incele_back` varchar(22) NOT NULL,
  `urun_grup_incelecolor` varchar(22) NOT NULL,
  `urun_grup_border` varchar(22) NOT NULL,
  `urun_grup_limit` varchar(2) NOT NULL,
  `tags` text NOT NULL,
  `meta_desc` text NOT NULL,
  `detay_altmenu_tip` varchar(2) NOT NULL,
  `detay_altmenu_bg` varchar(22) DEFAULT NULL,
  `detay_altmenu_hover` varchar(22) DEFAULT NULL,
  `detay_altmenu_border` varchar(22) DEFAULT NULL,
  `detay_altmenu_textcolor` varchar(22) DEFAULT NULL,
  `detay_altmenu_hovertextcolor` varchar(22) DEFAULT NULL,
  `detay_altmenu_megaborder` varchar(22) NOT NULL,
  `detay_altmenu_megashadow` varchar(22) NOT NULL,
  `detay_etiket` varchar(2) NOT NULL,
  `detay_benzer_urun` varchar(2) NOT NULL,
  `detay_arama` varchar(2) NOT NULL,
  `detay_populer` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `urunmodul_ayar`
--

INSERT INTO `urunmodul_ayar` (`id`, `divider`, `back_color`, `padding`, `font_weight`, `tab_font_size`, `tab_back_color`, `tab_text_color`, `tab_border_color`, `tab_border_radius`, `tab_act_text_color`, `tab_limit`, `tab_urun_limit`, `spot_color`, `baslik_color`, `width`, `star_rate`, `incele_button_back`, `incele_button_color`, `populer`, `yeni`, `urun_grup`, `urun_grup_back`, `urun_grup_textcolor`, `urun_grup_incele_back`, `urun_grup_incelecolor`, `urun_grup_border`, `urun_grup_limit`, `tags`, `meta_desc`, `detay_altmenu_tip`, `detay_altmenu_bg`, `detay_altmenu_hover`, `detay_altmenu_border`, `detay_altmenu_textcolor`, `detay_altmenu_hovertextcolor`, `detay_altmenu_megaborder`, `detay_altmenu_megashadow`, `detay_etiket`, `detay_benzer_urun`, `detay_arama`, `detay_populer`) VALUES
(1, 'divider', 'FAFAFA', '85', 'medium', '16px', 'FAFAFA', '243559', '000000', '0', '7FBD44', '4', '15', '666666', '7FBD44', '1', '1', '243559', '7FBD44', '1', '1', '1', '607296', 'FFFFFF', '243559', 'FFFFFF', '5DD830', '12', 'En yeni ürünler,ticaret paketleri,vivakurumsal,viva agency', 'Ürünler', '1', 'FFFFFF', '7FBD44', '243559', '333333', 'FFFFFF', '4D4D4D', '1', '1', '1', '1', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `urun_cat`
--

CREATE TABLE `urun_cat` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `gorsel` text DEFAULT NULL,
  `icon` varchar(222) DEFAULT NULL,
  `dil` varchar(22) DEFAULT NULL,
  `tags` text DEFAULT NULL,
  `meta_desc` text DEFAULT NULL,
  `ust_id` varchar(22) DEFAULT NULL,
  `anasayfa` varchar(2) DEFAULT NULL,
  `anasayfa_grup` varchar(2) DEFAULT NULL,
  `grup_sira` int(11) DEFAULT NULL,
  `sira` int(11) DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `urun_cat`
--

INSERT INTO `urun_cat` (`id`, `baslik`, `gorsel`, `icon`, `dil`, `tags`, `meta_desc`, `ust_id`, `anasayfa`, `anasayfa_grup`, `grup_sira`, `sira`, `durum`) VALUES
(1, 'Giyim', 'grup5.jpg', 'fa-anchor', 'tr', '', '', '0', '1', '1', 3, 1, '1'),
(2, 'Erkek Giyim', 'grup.jpg', 'fa-male', 'tr', '', '', '1', '0', '1', 4, 1, '1'),
(3, 'Kadın Giyim', 'grup2.jpg', 'fa-female', 'tr', '', '', '1', '0', '1', 5, 2, '1'),
(4, 'Cep Telefonu', 'grup3.jpg', 'fa-mobile', 'tr', '', '', '0', '1', '1', 7, 2, '1'),
(5, 'iPhone', '8148591415956-852-__iPhone_5_phones_044256_.jpg', 'fa-share-alt', 'tr', '', '', '4', '0', '1', 1, 1, '1'),
(6, 'Aksesuarlar', 'grup6.jpg', 'fa-bug', 'tr', '', '', '0', '1', '1', 8, 3, '1'),
(7, 'Bilgisayar', '', 'fa-laptop', 'tr', '', '', '0', '', '', 0, 3, '1'),
(8, 'Televizyon', '', 'fa-television', 'tr', '', '', '0', '', '', 0, 4, '1'),
(9, 'Çocuk Giyim', '5744016775861-308-child-dress.png', '', 'tr', '', '', '1', '0', '1', 6, 3, '1'),
(10, 'Samsung', '237661511637-214-fa(1).png', '', 'tr', '', '', '4', '0', '1', 2, 2, '1'),
(11, 'Akıllı Saatler', '3836879744194-317-smart-watches.jpg', '', 'tr', '', '', '6', '0', '1', 9, 6, '1'),
(12, 'Kol Saatleri', '7291814303025-776-watches.jpg', '', 'tr', '', '', '6', '0', '1', 10, 6, '1'),
(13, 'iMac', '5536007117480-541-imac.jpg', '', 'tr', '', '', '7', '0', '1', 11, 6, '1'),
(14, 'Monster Notebook', '2068621614016-947-mnstr.jpg', '', 'tr', '', '', '7', '0', '1', 12, 6, '1'),
(15, 'Tablet', '', 'fa-tablet', 'tr', '', '', '0', '1', '0', 0, 6, '1'),
(16, 'iPad', '3880988555029-201-iPad-Pro-960x540.jpg', '', 'tr', '', '', '15', '0', '0', 0, 7, '1'),
(17, 'Galaxy Tab', '6220867261290-192-0_0_600_1_70__News_samsung-galaxy-tab-s.jpg', '', 'tr', '', '', '15', '0', '0', 0, 7, '1'),
(18, 'PC/PS4/XBOX ONE Oyunları', '', 'fa-gamepad', 'tr', '', '', '0', '1', '0', 0, 7, '1'),
(19, 'Spor Oyunları', '2732251072302-486-FIFA-20-Demo.png', '', 'tr', '', '', '18', '0', '0', 0, 1, '1'),
(20, 'Aksiyon', '9576658839359-284-images.jfif', '', 'tr', '', '', '18', '0', '0', 0, 2, '1'),
(21, 'Yarış', '8823379264213-430-Forza-Horizon-4-780x405.jpg', '', 'tr', '', '', '18', '0', '0', 0, 3, '1'),
(22, 'Simulasyon', '9849278829060-687-apps.2077.13510798887944958.1cbb07fe-9248-4631-abbf-fd9d580231db.jfif', '', 'tr', '', '', '18', '0', '0', 0, 4, '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `urun_galeri`
--

CREATE TABLE `urun_galeri` (
  `id` int(11) NOT NULL,
  `gorsel` text DEFAULT NULL,
  `urun_id` varchar(22) DEFAULT NULL,
  `sira` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `urun_galeri`
--

INSERT INTO `urun_galeri` (`id`, `gorsel`, `urun_id`, `sira`) VALUES
(1, 'urun.jpg', '12', 2),
(2, '3.jpg', '12', 1),
(3, '4.jpg', '12', 3),
(4, 'urun2.jpg', '12', 4),
(5, '3.jpg', '12', 5),
(37, '017415652410232366727218.jpg', '23', 2),
(38, '16591117510232366825522.jpg', '23', 1),
(39, '081827466422699526429351986.jpg', '24', 4),
(40, '17918072165929526429515826.jpg', '24', 1),
(41, '014948663301760007163_apple-watch-sport-space-grey-smart-watch-with-black-sport-band-refurbished.jpeg', '24', 2),
(42, '19969559693709images.jfif', '24', 3),
(43, '0200840144418110232366694450.jpg', '25', 0),
(44, '1195069163572010232366727218.jpg', '25', 1),
(45, '2691619701217810232366825522.jpg', '25', 2),
(46, '0427654698956710107307655218.jpg', '26', 0),
(47, '1623763056937610107307687986.jpg', '26', 1),
(48, '2173658374231310107307720754.jpg', '26', 2),
(49, '3619837681297210107307753522.jpg', '26', 3),
(50, '0233490320388210169043386418.jpg', '27', 0),
(51, '1664127310737910211469000754.jpg', '27', 1),
(52, '2606819199863810229592129586.jpg', '27', 2),
(53, '0317770268302410147897540658.jpg', '28', 0),
(54, '1499446577858110147897573426.jpg', '28', 1),
(55, '080466507468379977992118322.jpg', '29', 0),
(56, '133005221700299977992151090.jpg', '29', 1),
(57, '249646902782849977992216626.jpg', '29', 2),
(58, '06692588357254v2-92938-1_medium.jpg', '30', 0),
(59, '14864252381958v2-92938-2_medium.jpg', '30', 1),
(60, '05576289277523v2-91794-5_medium.jpg', '31', 0),
(61, '1697823371738v2-91794-6_medium.jpg', '31', 1),
(62, '26565144648775v2-92527-2_medium.jpg', '31', 2),
(63, '32590100183151v2-92527-3_medium.jpg', '31', 3),
(64, '08209195872768v2-87994-1_medium.jfif', '32', 0),
(65, '0163811076898110185916153906.jpg', '33', 2),
(66, '151448798738410185916186674.jpg', '33', 3),
(67, '2627483388874610185916219442.jpg', '33', 1),
(69, '1248936336021810169530449970.jpg', '34', 2),
(70, '273326202575110169530515506.jpg', '34', 3),
(71, '079375325236469804638584882.jpg', '35', 1),
(72, '186904102470729804638650418.jpg', '35', 3),
(73, '240929949330169804638715954.jpg', '35', 2);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `urun_yorum`
--

CREATE TABLE `urun_yorum` (
  `id` int(11) NOT NULL,
  `urun_id` varchar(222) DEFAULT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `isim` varchar(222) DEFAULT NULL,
  `soyisim` varchar(222) DEFAULT NULL,
  `yildiz` varchar(2) DEFAULT NULL,
  `yorum` text DEFAULT NULL,
  `gizli` varchar(2) DEFAULT NULL,
  `tarih` timestamp NULL DEFAULT NULL,
  `onay` varchar(2) DEFAULT NULL,
  `uye_id` varchar(22) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `uyeler`
--

CREATE TABLE `uyeler` (
  `id` int(11) NOT NULL,
  `isim` varchar(255) DEFAULT NULL,
  `soyisim` varchar(255) DEFAULT NULL,
  `telefon` varchar(255) DEFAULT NULL,
  `eposta` varchar(255) DEFAULT NULL,
  `tcno` varchar(255) DEFAULT NULL,
  `cinsiyet` varchar(255) DEFAULT NULL,
  `uyesifre` varchar(255) DEFAULT NULL,
  `ip` varchar(255) DEFAULT NULL,
  `tarih` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `uyeler`
--

INSERT INTO `uyeler` (`id`, `isim`, `soyisim`, `telefon`, `eposta`, `tcno`, `cinsiyet`, `uyesifre`, `ip`, `tarih`) VALUES
(4, 'asd', 'cre', '55523423', 'emre@emre.com', '122132131', 'Erkek', 'f05507438fa41851de69d1818565dc1d', '46.1.232.33', '2022-09-12 00:14:29'),
(5, 'özgür', 'sevimli', '5443956512', 'rainboysterss@gmail.com', '49762021104', 'Erkek', 'f05507438fa41851de69d1818565dc1d', '46.1.232.33', '2022-09-12 00:50:53'),
(6, 'sema', 'çiftçioğlu', '5554443232', 'semaemrem@gmail.com', '49872062218', 'Kadın', 'f05507438fa41851de69d1818565dc1d', '46.1.232.33', '2022-09-12 06:29:25');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `uyeler_adres`
--

CREATE TABLE `uyeler_adres` (
  `id` int(11) NOT NULL,
  `baslik` varchar(255) DEFAULT NULL,
  `sehir` varchar(255) DEFAULT NULL,
  `ilce` varchar(255) DEFAULT NULL,
  `posta_kodu` varchar(255) DEFAULT NULL,
  `adres` text DEFAULT NULL,
  `fatura_adres` text DEFAULT NULL,
  `uye_id` varchar(11) DEFAULT NULL,
  `adres_id` varchar(10) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=COMPACT;

--
-- Tablo döküm verisi `uyeler_adres`
--

INSERT INTO `uyeler_adres` (`id`, `baslik`, `sehir`, `ilce`, `posta_kodu`, `adres`, `fatura_adres`, `uye_id`, `adres_id`) VALUES
(1, 'Ev Adresimiz', 'Tekirdağ', 'Süleymanpaşa', '59000', 'Barbaros Test mh. 32 test', 'Kumbağ mh deneme sk. 66 /4', '1', '30307942'),
(2, 'denemee', 'Tekirdağ', 'etetet', '343434', 'sdafasdfasdf', 'asdfasdfasdfasdfsadf', '2', '89794591'),
(3, 'ewrwerwe', 'Adana', 'werew', 'rewr', 'ewrwer', 'ewrwe', '4', '33119922'),
(4, 'ev', 'Ankara', 'sincan', '06930', 'selçuklu mahg kaplan sok 21 21', 'selçuklu mahg kaplan sok 21 21', '5', '36857009'),
(5, 'ev', 'Ankara', 'etimesgut', '06930', 'etimesgut', 'etimesgut', '6', '62901670');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `uyeler_ayar`
--

CREATE TABLE `uyeler_ayar` (
  `id` int(11) NOT NULL,
  `durum` varchar(2) NOT NULL,
  `sms_ekle` varchar(2) NOT NULL,
  `eposta_ekle` varchar(2) NOT NULL,
  `adres_alani` varchar(2) DEFAULT NULL,
  `destek_alani` varchar(2) DEFAULT NULL,
  `siparisler_alani` varchar(2) DEFAULT NULL,
  `yorumlar_alani` varchar(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `uyeler_ayar`
--

INSERT INTO `uyeler_ayar` (`id`, `durum`, `sms_ekle`, `eposta_ekle`, `adres_alani`, `destek_alani`, `siparisler_alani`, `yorumlar_alani`) VALUES
(1, '1', '1', '1', '1', '1', '1', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `uyeler_destek`
--

CREATE TABLE `uyeler_destek` (
  `id` int(11) NOT NULL,
  `user_id` varchar(22) DEFAULT NULL,
  `support_id` varchar(11) DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL,
  `tarih` timestamp NULL DEFAULT NULL,
  `konu` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `uyeler_destek`
--

INSERT INTO `uyeler_destek` (`id`, `user_id`, `support_id`, `durum`, `tarih`, `konu`) VALUES
(1, '4', '62259736', '1', '2022-09-12 00:15:19', 'test');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `uyeler_destek_mesaj`
--

CREATE TABLE `uyeler_destek_mesaj` (
  `id` int(11) NOT NULL,
  `mesaj` text DEFAULT NULL,
  `tarih` timestamp NULL DEFAULT NULL,
  `support_id` varchar(25) DEFAULT NULL,
  `tip` varchar(2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `uyeler_destek_mesaj`
--

INSERT INTO `uyeler_destek_mesaj` (`id`, `mesaj`, `tarih`, `support_id`, `tip`) VALUES
(1, 'test', '2022-09-12 00:15:19', '62259736', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `uyeler_sozlesme`
--

CREATE TABLE `uyeler_sozlesme` (
  `id` int(11) NOT NULL,
  `icerik` text DEFAULT NULL,
  `dil` varchar(11) DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `uyeler_sozlesme`
--

INSERT INTO `uyeler_sozlesme` (`id`, `icerik`, `dil`, `durum`) VALUES
(4, '<div><div></div></div><blockquote><h3><b>Üyelik Sözleşmesi Koşulları</b></h3></blockquote><div><div><br></div><div><b>ÜYELİK SÖZLEŞMEMİZ’DEKİ GÜNCEL DEĞİŞİKLİKLER</b></div><div>Üyelik Sözleşmemiz’de 6698 sayılı Kişisel Verilerin Korunması Kanunu kapsamında birtakım değişiklikler yapılmıştır. Kişisel Verilerin Korunması Kanunu kapsamında değiştirilen “Gizlilik ve Çerez Politikalarımız”da yapılan değişikliklere ilişkin kısa bilgiyi aşağıda görebilirsiniz.</div><div><br></div><div><b>Üyelik Sözleşmemiz’deki Güncel Değişiklikler</b></div><div>Gizlilik Politikamızda yaptığımız güncelleme kapsamında ayrı bir politika haline getirilen \"Çerez (Cookie) Politikası\"na ilişkin olarak Üyelik Sözleşmesi’ne \"Çerez Politikası\" kavramı eklenmiştir.</div><div>Üyelik Sözleşmesi’ne \"Misafir\"* tanımı eklenerek kişisel verilerin plus.agenabusinessgroup.com’a üye olmaksızın giren kullanıcılara da belirli avantajlar sunulması amacıyla gerekli bilgilerin alınıp işlenebildiği belirtilmiştir.</div><div>\"Gizlilik\" maddesinin ismi \"Gizlilik ve Kişisel Verilerin Korunması\" olarak değiştirilerek Kişisel Verilerin Korunması Kanunu kapsamında plus.agenabusinessgroup.com kullanıcılarının sahip olduğu haklar ile Agena Yatırım Danışmanlık’ın kişisel verileri işleme amaç ve şekillerine ilişkin olarak Gizlilik Politikası’na yönlendirme yapılmıştır.</div><div>Güncellenen Üyelik Sözleşmemiz’i aşağıda detaylı inceleyebilirsiniz. Gizlilik Politikası’na</div><div>buradan</div><div>ulaşabilirsiniz.<br><br></div><div><b>ÜYELİK SÖZLEŞMESİ</b></div><div>1. TARAFLAR</div><div>1.1. İşbu üyelik sözleşmesi (\"Üyelik Sözleşmesi\") merkezi Cevizli Mah. Coşkunlar Sk. No:16-18/24 Maltepe/İstanbul adresinde bulunan Agena Danışmanlık Hizmetleri Tic. A.Ş. (\"ABG\") ile Üye (\"Üye\") arasında, Üye’nin ABG’nin Websitesi’nde sunduğu Hizmetler’den yararlanmasına ilişkin koşulların belirlenmesi için akdedilmiştir.</div><div>1.2. ABG ve Üye işbu Üyelik Sözleşmesi’nde münferiden \"Taraf\" ve müştereken \"Taraflar\" olarak anılacaklardır.</div><div>2. TANIMLAR</div><div>Çerez (Cookie) Politikası Websitesi’nin fonksiyonel işlerliğini sağlamak, Üyeler’in alışveriş deneyimini iyileştirmek ve Üyeler’in Websitesi’ni ziyaretlerine ilişkin bilgiler doğrultusunda tercih ve beğenilerine uygun içerik sunmak amacıyla kullanılan çerezler hakkında bilgilendirme içeren ve Websitesi üzerinden (</div><div><a target=\"_blank\" rel=\"nofollow\" href=\"https://plus.agenabusinessgroup.com/sayfa/gizlilik-sozlesmesi\">https://plus.agenabusinessgroup.com/sayfa/gizlilik-sozlesmesi</a></div><div>) erişilebilecek olan metni ifade eder.</div><div>Gizlilik ve Kişisel Verilerin Korunması Politikası Üyeler’in Websitesi üzerinden ilettikleri kişisel verilerin, ABG tarafından hangi amaçlarla ve ne şekilde kullanılacağı gibi konular da dahil olmak üzere ABG’nin kişisel verilere ilişkin genel gizlilik politikasını düzenleyen ve Websitesi üzerinden (</div><div><a target=\"_blank\" rel=\"nofollow\" href=\"https://plus.agenabusinessgroup.com/sayfa/gizlilik-sozlesmesi\">https://plus.agenabusinessgroup.com/sayfa/gizlilik-sozlesmesi</a></div><div>) erişilebilecek olan metni ifade eder.</div><div>Hesabım Sayfası Üye’nin Websitesi’nde yer alan çeşitli uygulamalardan ve Hizmetler’den yararlanabilmesi için gerekli işlemleri gerçekleştirebildiği, kişisel verilerini ve uygulama bazında kendisinden talep edilen bilgilerini girdiği sadece ilgili Üye tarafından belirlenen kullanıcı adı ve şifre ile erişilebilen Üye’ye özel sayfayı ifade eder.</div><div>Hizmet Üyeler’in ve Ziyaretçiler’in işbu Üyelik Sözleşmesi içerisinde tanımlı olan iş ve işlemlerini gerçekleştirmelerini sağlamak amacıyla ABG ya da ABG’nin belirlediği iş ortağı tarafından sunulan hizmet ve uygulamaları ifade eder.</div><div>Sanal Mağaza ABG’nin Websitesi üzerinde ABG usul ve kurallarına uygun olarak Satıcılar’a tahsis etmiş olduğu ve Satıcılar’ın bir ya da birden fazla ürün ve/veya hizmetin satışına yönelik içerik ve görsellerden oluşan ilanlarını yayınlayabilme imkânına sahip oldukları sanal alanı ifade eder.</div><div>Satıcı ABG ile yaptığı Satıcı İş Ortaklığı ve İlan Sözleşmesi kapsamında Websitesi’ne üye olan ve Websitesi üzerinde oluşturduğu hesap üzerinden yayınladığı ilanlar aracılığıyla çeşitli ürün ve/veya hizmetleri satışa arz eden tüzel/gerçek kişi üyeyi ifade eder.</div><div>Üye ABG ile yaptığı işbu Üyelik Sözleşmesi kapsamında Websitesi’ne üye olan ve Satıcı tarafından Websitesi üzerinde verilen ilanlarla satışa arz edilen ürün ve/veya hizmetleri satın alan gerçek kişiyi ifade eder.</div><div>Websitesi Mülkiyeti ABG’ye ait olan ve ABG’nin işbu Sözleşme ile belirlenen Hizmetler’i üzerinde sunmakta olduğu <a target=\"_blank\" rel=\"nofollow\" href=\"http://www.agenabusinessgroup.com\">www.agenabusinessgroup.com</a> alan adına sahip internet sitesini, ve mobil siteyi ifade eder.</div><div>Ziyaretçi Websitesi’ni Üye olmadan kullanan ve Hizmetler’den faydalanan gerçek kişiyi ifade eder.</div><div><b>3. ÜYELİK SÖZLEŞMESİ’NİN KAPSAM VE AMACI</b></div><div>3.1. ABG, Websitesi’ni işletmekte olup, 6563 sayılı Elektronik Ticaretin Düzenlenmesi Hakkında Kanun uyarınca aracı hizmet sağlayıcıdır.</div><div>3.2. Üyelik Sözleşmesi uyarınca Üye, Websitesi’ne üye olmak, Hizmetler’den faydalanmak ve bu platformda Satıcılar tarafından Sanal Mağazalar’da satılan ürün ve/veya hizmetleri satın almak istemektedir.</div><div>3.3. Üyelik Sözleşmesi’nin amacını, Hizmetler’den yararlanmasına ilişkin koşulların belirlenmesi ve bu doğrultuda Taraflar’ın hak ve yükümlülüklerinin tespiti oluşturmaktadır. Üyelik Sözleşmesi’nin Üye tarafından kabulü ile Üye, Websitesi’nde yer alan ve yer alacak olan Hizmetler’e, kullanıma, içeriklere, uygulamalara ve Üyeler’e yönelik her türlü beyanı da kabul etmiş olduğunu beyan ve taahhüt eder.</div><div>3.4. Şüpheye mahal vermemek adına, işbu Üyelik Sözleşmesi, yalnızca Taraflar arasında olup, Websitesi’nde yer alan ve yer alacak olan Hizmetler’e yönelik şekil ve şartları kapsamaktadır. Üyeler ile Satıcılar arasındaki ilişki işbu Üyelik Sözleşmesi’nin kapsamına girmemektedir ve ABG, Üyeler ile Satıcılar arasındaki ilişkiden hiçbir şekilde sorumlu değildir. Üyeler, Sanal Mağaza’dan gerçekleştirecekleri işlemlere ilişkin olarak Satıcılar’a karşı 6502 sayılı Tüketicinin Korunması Hakkında Kanun başta olmak üzere sair mevzuat çerçevesinde haklarını arayabileceklerdir.</div><div><b>4. TARAFLAR’IN HAK VE YÜKÜMLÜLÜKLERİ</b></div><div>4.1. Üyelik statüsünün kazanılması için, Üyelik Sözleşmesi’nin onaylanması ve üyelik sayfasında talep edilen bilgilerin doğru ve güncel bilgilerle doldurması gerekmektedir. Üye olmak isteyen kullanıcının 18 (on sekiz) yaşını doldurmuş olması gerekmektedir. Üyelik Sözleşmesi’ni doldururken doğru ve güncel bilgi sağlamayan Üye, bu sebeple doğabilecek tüm zararlardan bizzat sorumludur.</div><div>4.2. Üyelik hak ve yükümlülüklerinin hangi kişiye ait olduğu konusunda ihtilaf olması ve bu hususta söz konusu kişilerin ABG’den talepte bulunması halinde ABG, ilgili Üyelik hesabı kullanılarak herhangi bir Hizmet için ABG’ye ödeme yapan en son kişinin Üyelik hesabının sahibi olduğunu kabul ederek, bu doğrultuda işlem yapma hakkına sahiptir.</div><div>4.3. ABG’nin Websitesi’nde yer alan herhangi bir ürün veya hizmetin satıcısı konumunda olmaması ve 6563 sayılı Elektronik Ticaretin Düzenlenmesi Hakkında Kanun uyarınca yalnızca \"aracı hizmet sağlayıcı\" ve 5651 sayılı İnternet Ortamında Yapılan Yayınların Düzenlenmesi ve Bu Yayınlar Yoluyla İşlenen Suçlarla Mücadele Edilmesi Hakkında Kanun uyarınca \"yer sağlayıcı\" olması sebebiyle; Websitesi’nde yer alan ve kendisi tarafından yayınlanmamış içeriğe ilişkin bir sorumluluğu bulunmamakta ve söz konusu içeriğin hukuka uygun olup olmadığını kontrol etme gibi bir yükümlülüğü bulunmamaktadır. ABG, böyle bir yükümlülüğü olmamasına rağmen ve takdiri tamamen kendisine ait olmak üzere, söz konusu içeriği dileği zaman kontrol etme ve gerekli görürse erişime kapatma ve silme hakkına sahiptir. Websitesi’nde yayınladığı herhangi bir görsel, yazılı ve sair içerikle ABG’nin ya da üçüncü kişilerin haklarını ihlal eden kişiler, ABG’ye ve/veya söz konusu üçüncü kişilere karşı sorumludur.</div><div>4.4. Üye, Websitesi üzerinden herhangi bir Satıcı’dan yapacağı alımlarda akdedilecek mesafeli satış sözleşmelerinde Satıcı’nın satıcı taraf, kendisinin ise alıcı taraf olduğunu; ABG’nin bahsi geçen mesafeli satış sözleşmesi ilişkisinde taraf olmadığını; dolayısıyla da kendisine karşı sadece Satıcı’nın yürürlükteki tüketici hukuku mevzuatı ve sair mevzuat kapsamında her anlamda bizzat sorumlu olduğunu kabul ve beyan eder. Bu bağlamda Üye, Sanal Mağaza’da sergilenen ve satılan tüm ürünlerin kalitesinden, mevzuata uygunluğundan, garanti belgesi verilmesinden, faturalandırılmasından ve sair diğer gerekli belgenin tesliminden ve satış sonrası gereksinim duyulan servis vs. hizmetlerinden ve ürünlerin süresinde teslim edilmesinden yalnızca Satıcı’nın sorumlu olduğunu kabul ve beyan eder.</div><div>4.5. Üye, Websitesi üzerinde gerçekleştirdiği işlemlerde ve yazışmalarda, işbu Üyelik Sözleşmesi’nin hükümlerine, Websitesi’nde belirtilen tüm koşullara, yürürlükteki mevzuata ve ahlak kurallarına uygun olarak hareket edeceğini kabul ve beyan eder. Üye’nin Websitesi dâhilinde yaptığı işlem ve eylemlere ilişkin hukuki ve cezai sorumluluk kendisine aittir.</div><div>4.6. ABG, yürürlükteki mevzuat uyarınca yetkili makamların talebi halinde, Üye’nin kendisinde bulunan bilgilerini 6698 sayılı Kişisel Verilerin Korunması Kanunu uyarınca gerekli olduğu takdirde Üye’yi önceden bilgilendirmek suretiyle ve her durumda veri aktarım kurallarına tabi olarak söz konusu makamlarla paylaşabilecektir.</div><div>4.7. Websitesi’ne üyelik sırasında ve/veya alışveriş sırasında Üyeler’den alınan kişisel veriler, Üye ve/veya Satıcılar arasında sahtecilik, dolandırıcılık, Websitesi’nin kötüye kullanımı, 6100 sayılı Türk Ticaret Kanunu anlamında suç oluşturabilecek konularda çıkan uyuşmazlıklarda, yalnızca talep edilen konu ile sınırlı olmak üzere tarafların yasal haklarını kullanabilmeleri amacıyla, 6698 sayılı Kişisel Verilerin Korunması Kanunu uyarınca gerekli olduğu takdirde ilgili kişi önceden bilgilendirilmek suretiyle ve her durumda veri aktarım kurallarına tabi olarak uyuşmazlığa taraf olabilecek diğer Üye ve/veya Satıcılar’a iletebilecektir.</div><div>4.8. Üye’nin Hesabım Sayfası’na erişmek ve Websitesi üzerinden işlem gerçekleştirebilmek için ihtiyaç duyduğu kullanıcı adı ve şifre bilgisi, Üye tarafından oluşturulmakta olup, söz konusu bilgilerin güvenliği ve gizliliği tamamen Üye’nin sorumluluğundadır. Üye, kendisine ait kullanıcı adı ve şifre ile gerçekleştirilen işlemlerin kendisi tarafından gerçekleştirilmiş olduğunu, bu işlemlerden kaynaklanan sorumluluğunun peşinen kendisine ait olduğunu, bu şekilde gerçekleştirilen iş ve işlemleri kendisinin gerçekleştirmediği yolunda herhangi bir def’i ve/veya itiraz ileri süremeyeceğini ve/veya bu def’i veya itiraza dayanarak yükümlülüklerini yerine getirmekten kaçınmayacağını kabul, beyan ve taahhüt eder.</div><div>4.9. Üye, Websitesi’ni aşağıda sayılan haller başta olmak üzere hukuka ve ahlaka aykırı bir şekilde kullanmayacaktır:</div><div>4.9.1. Websitesi’nin herhangi bir kişi adına veri tabanı, kayıt veya rehber yaratmak, amacıyla kullanılması;</div><div>4.9.2. Websitesi’nin bütününün veya bir bölümünün bozma, değiştirme veya ters mühendislik yapma amacıyla kullanılması;</div><div>4.9.3. Yanlış bilgiler veya başka bir kişinin bilgileri kullanılarak işlem yapılması, yanlış veya yanıltıcı ikametgâh adresi, elektronik posta adresi, iletişim, ödeme veya hesap bilgileri de dahil yanlış veya yanıltıcı kişisel veriler kullanmak suretiyle gerçek olmayan Üyelik hesapları oluşturulması ve bu hesapların Üyelik Sözleşmesi’ne veya yürürlükte mevzuata aykırı şekilde kullanılması, başka bir Üye’nin hesabının izinsiz kullanılması, başka birinin yerine geçilerek ya da yanlış bir isimle işlemlere taraf ya da katılımcı olunması;</div><div>4.9.4. Yorum ve puanlama sistemlerinin; Websitesi’ndeki yorumları Websitesi dışında yayınlamak gibi Websitesi dışı amaçlar için veya sistemleri manipüle edecek şekilde kullanılma amaçları dışında kullanılması;</div><div>4.9.5. Virüs veya Websitesi’ne, Websitesi’nin veri tabanına, Websitesi üzerinde yer alan herhangi bir içeriğe zarar verici herhangi başka bir teknoloji yayılması;</div><div>4.9.6. Üyeler veya Satıcılar hakkında elektronik posta adresleri de dâhil herhangi bir bilginin ilgili kişilerin izni olmaksızın toplanması veya 6698 sayılı Kişisel Verilerin Korunması Hakkında Kanun uyarınca ihlal teşkil edecek diğer uygulamalarda bulunulması;</div><div>4.9.7. Websitesi tarafından belirlenmiş olan iletişimler ve teknik sistemler üzerinde makul olmayan veya orantısız derecede büyük yüklemeler yaratacak ya da teknik işleyişe zarar verecek faaliyetlerde bulunulması, ABG’nin önceden yazılı iznini alınmaksızın Websitesi üzerinde otomatik program, robot, web crawler, örümcek, veri madenciliği (data mining) ve veri taraması (data crawling) gibi \"screen scraping\" yazılımları veya sistemleri kullanılması ve bu şekilde Websitesi’nde yer alan herhangi bir içeriğin tamamının veya bir kısmının izinsiz kopyalanarak, yayınlanması veya kullanılması;</div><div>4.9.8. Hizmetler’in, Websitesi’nde sunulan kampanya ve avantajların kötü niyetle ve haksız fayda sağlanması amacına yönelik kullanılması, kampanya koşullarının kötü niyetle ihlal edilmesi.</div><div>4.10. Üye, Websitesi’nde yaptığı işlemleri Websitesi’ne teknik olarak hiçbir surette zarar vermeyecek şekilde yürütmekle yükümlüdür. Üye, Websitesi’ne sağlayacağı tüm bilgi, içerik, materyal ve sair içeriğin sisteme zarar verecek her türlü program, virüs, yazılım, lisansız ürün, truva atı vb. içermemesi için gerekli koruyucu yazılımları ve lisanslı ürünleri kullanmak da dâhil olmak üzere gerekli her türlü tedbiri aldığını kabul ve taahhüt eder. Üye ayrıca Hesap Sayfası’na robot veya otomatik giriş yöntemleriyle girmeyeceğini kabul eder.</div><div><b>5. SÖZLEŞME’NİN FESHİ</b></div><div>5.1. Taraflar’dan herhangi biri, işbu Üyelik Sözleşmesi’ni tek taraflı olarak ve tazminat ödemeksizin her zaman feshedilebilir. Böyle bir fesih halinde Taraflar fesih tarihine kadar doğmuş olan hak ve borçları karşılıklı olarak tamamen ifa edeceklerdir.</div><div>5.2. ABG, Üye’nin işbu Üyelik Sözleşmesi’nin herhangi bir maddesini ihlal ettiğini tespit etmesi veya buna ilişkin makul bir şüphe duyması halinde üyeliği askıya alma, sonlandırma, dava ve takip haklarına sahiptir.</div><div><b>6. GİZLİLİK ve KİŞİSEL VERİLERİN KORUNMASI</b></div><div>6.1. ABG, Üye’nin Websitesi’nde sunulan Hizmetler’den yararlanabilmek için Websitesi üzerinden kendisine sağladığı kişisel verilerin 6698 sayılı Kişisel Verilerin Korunması Kanunu da dahil her türlü mevzuata uygun bir şekilde işlenmesine, güvenliğinin sağlanmasına ve korunmasına önem vermektedir. ABG, bu kapsamda Üye’nin sağladığı kişisel verileri Websitesi’nde yer alan Gizlilik ve Kişisel Verilerin Korunması Politikası’na ve Çerez (Cookie) Politikası’na uygun olarak toplamakta, kullanmakta, aktarmakta ve diğer şekillerde işleyebilmektedir. Üye, kişisel verilerinin kullanılması ile ilgili koşullar ve bu konudaki haklarıyla ilgili olarak daha fazla bilgi edinmek için Websitesi’nde yer alan Gizlilik ve Kişisel Verilerin Korunması Politikası’nı her zaman inceleyebileceğini ve burada belirtilen şekilde info@agenabusinessgroup.com adresine elektronik posta göndererek ya da Websitesi’nde yer alan Başvuru Formu’nda belirtilen diğer yöntemlerle kullanabileceğini anlamaktadır.</div><div>6.2. Üye tarafından Websitesi’nde Üyelik oluşturmak veya Websitesi’nden faydalanmak amacıyla paylaşılan kişisel veriler; Üyelik Sözleşmesi ile belirlenen yükümlülüklerin ifası, Websitesi’nin işletilmesi için gereken uygulamaların yürütülmesi, Üye veya Ziyaretçi’ye çeşitli avantajların sağlanıp sunulabilmesi, ödeme işlemlerinin gerçekleştirilmesi, sipariş teslimatlarının yapılması, müşteri hizmetleri ve şikayet takibi işlemlerinin gerçekleştirilmesi ve Üye’ye özel reklam, satış, pazarlama, anket, benzer amaçlı her türlü elektronik iletişim, profilleme, istatistiksel çalışmalar yapılması amacıyla ABG ya da iş ortakları tarafından Gizlilik ve Kişisel Verilerin Korunması Politikası’na ve Çerez (Cookie) Politikası’na uygun olarak toplanmakta, saklanmakta ve işlenmektedir. Ayrıca, bu kişisel veriler Üye’ye özel avantajların sunulabilmesi, satış, pazarlama ve benzeri faaliyetlerin yapılabilmesine yönelik olarak 6698 sayılı Kişisel Verilerin Korunması Kanunu’ndaki ve ilgili diğer mevzuattan doğan yükümlülükleri yerine getirilmesi şartıyla Üye ile iletişime geçilmesi amacıyla Agena Danışmanlık A.Ş ve iştirakleriyle paylaşılacaktır. (Agena Şirketler Grubu ve iştirakleri hakkında detaylı bilgi için;&nbsp; <a target=\"_blank\" rel=\"nofollow\" href=\"http://www.agenabusinessgroup.com\">http://www.agenabusinessgroup.com</a></div><div><b>7. FİKRİ MÜLKİYET HAKLARI</b></div><div>Agena markası ve logosu, Websitesi’nin tasarımı, yazılımı, alan adı ve bunlara ilişkin olarak ABG tarafından oluşturulan her türlü marka, tasarım, logo, ticari takdim şekli, slogan ve diğer tüm içeriğin her türlü fikri mülkiyet hakkı ile ABG’nin mülkiyetindedir. Üye, ABG’nin veya bağlı şirketlerinin mülkiyetine tabi fikri mülkiyet haklarını ABG’nin izni olmaksızın kullanamaz, paylaşamaz, dağıtamaz, sergileyemez, çoğaltamaz veya bunlardan türemiş çalışmalar yapamaz. Üye,&nbsp; Websitesi’nin bütünü ya da bir kısmını başka bir ortamda ABG’nin izni olmaksızın kullanamaz. Üye’nin, üçüncü kişilerin veya ABG’nin fikri mülkiyet haklarını ihlal edecek şekilde davranması halinde, Üye, ABG’nin ve/veya söz konusu üçüncü kişinin tüm doğrudan ve dolaylı zararları ile masraflarını tazmin etmekle yükümlüdür.</div><div><br></div><div><b>8. SÖZLEŞME DEĞİŞİKLİKLERİ</b></div><div>ABG, tamamen kendi takdirine bağlı olmak üzere, işbu Üyelik Sözleşmesi’ni ve Websitesi’nde yer alan Gizlilik ve Kişisel Verilerin Korunması Politikası ve Çerez (Cookie) Politikası da dahil her türlü politikayı, hüküm ve şartı uygun göreceği herhangi bir zamanda, yürürlükteki mevzuat hükümlerine aykırı olmamak kaydıyla Websitesi’nde ilan ederek tek taraflı olarak değiştirebilir. İşbu Üyelik Sözleşmesi’nin değişen hükümleri, Websitesi’nde ilan edildikleri tarihte geçerlilik kazanacak, geri kalan hükümler aynen yürürlükte kalarak hüküm ve sonuçlarını doğurmaya devam edecektir. Şüpheye mahal vermemek adına, işbu Üyelik Sözleşmesi Üye tarafından tek taraflı olarak değiştirilemez.</div><div><br></div><div><b>9. MÜCBİR SEBEP</b></div><div>Ayaklanma, ambargo, devlet müdahalesi, isyan, işgal, savaş, seferberlik, grev, lokavt, iş eylemleri veya boykotlar dahil olmak üzere işçi-işveren anlaşmazlıkları, siber saldırı, iletişim sorunları, altyapı ve internet arızaları, sisteme ilişkin iyileştirme veya yenileştirme çalışmaları ve bu sebeple meydana gelebilecek arızalar, elektrik kesintisi, yangın, patlama, fırtına, sel, deprem, göç, salgın veya diğer bir doğal felaket veya ABG’nin kontrolü dışında gerçekleşen, kusurundan kaynaklanmayan ve makul olarak öngörülemeyecek diğer olaylar (\"Mücbir Sebep\") ABG’nin işbu Üyelik Sözleşmesi’nden doğan yükümlülüklerini ifa etmesini engeller veya geciktirirse, ABG ifası Mücbir Sebep sonucunda engellenen veya geciken yükümlülüklerinden dolayı sorumlu tutulamaz ve bu durum işbu Üyelik Sözleşmesi’nin bir ihlali olarak kabul edilemez.</div><div><br></div><div><b>10. MUHTELİF HÜKÜMLER</b></div><div>10.1. Delil sözleşmesi. Üye, işbu Üyelik Sözleşmesi’nden doğabilecek ihtilaflarda ABG’nin resmi defter ve ticari kayıtları ile ABG’nin veri tabanında, sunucularında tutulan e-arşiv kayıtlarının, elektronik bilgilerin, elektronik yazışmaların ve bilgisayar kayıtlarının, bağlayıcı, kesin ve münhasır delil teşkil edeceğini ve bu maddenin 6100 sayılı Hukuk Muhakemeleri Kanunu’nun 193. maddesi anlamında delil sözleşmesi niteliğinde olduğunu kabul eder.</div><div>10.2. Uygulanacak Hukuk ve Uyuşmazlıkların Çözümü. İşbu Üyelik Sözleşmesi münhasıran Türkiye Cumhuriyeti kanunlarına tabi olacaktır. İşbu Üyelik Sözleşmesi’nden kaynaklanan veya işbu Üyelik Sözleşmesi ile bağlantılı olan her türlü ihtilaf, İstanbul Merkez (Çağlayan) Mahkemeleri ve İcra Müdürlükleri’nin münhasır yargı yetkisinde olacaktır.</div><div>10.3. Bildirim ABG, Üye ile Üye’nin kayıt olurken bildirmiş olduğu elektronik posta adresi vasıtasıyla veya telefon numarasına arama yapmak ve SMS göndermek suretiyle iletişim kuracaktır. Üye, elektronik posta adresini ve telefon numarasını güncel tutmakla yükümlüdür.</div><div>10.4. Üyelik Sözleşmesi’nin Bütünlüğü ve Bölünebilirliği. İşbu Üyelik Sözleşmesi, konuya ilişkin olarak Taraflar arasındaki anlaşmanın tamamını oluşturmaktadır. İşbu Üyelik Sözleşmesi’nin herhangi bir hükmünün yetkili herhangi bir mahkeme, tahkim heyeti veya idari makam tarafından tümüyle veya kısmen geçersiz veya uygulanamaz olduğu veya makul olmadığına karar verilmesi halinde, söz konusu geçersizlik, uygulanamazlık veya makul olmama ölçüsünde işbu Üyelik Sözleşmesi bölünebilir olarak kabul edilecek ve diğer hükümler tümüyle yürürlükte kalmaya devam edecektir.</div><div>10.5. Üyelik Sözleşmesi’nin Devri. Üye, ABG’nin önceden yazılı onayını almaksızın işbu Üyelik Sözleşmesi’ndeki haklarını veya yükümlülüklerini tümüyle veya kısmen temlik edemeyecektir.</div><div>10.6. Tadil ve Feragat. Taraflar’ dan birinin Üyelik Sözleşmesi’nde kendisine verilen herhangi bir hakkı kullanmaması ya da icra etmemesi, söz konusu haktan feragat ettiği anlamına gelmeyecek veya söz konusu hakkın daha sonra kullanılmasını ya da icra edilmesini engellemeyecektir.</div><div>10 (on) maddeden ibaret bu Üyelik Sözleşmesi, Üye tarafından her bir hükmü okunarak ve bütünüyle anlaşılarak elektronik ortamda onaylanmak suretiyle yürürlüğe girmiştir.</div></div>', 'tr', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `varyant`
--

CREATE TABLE `varyant` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `tur` varchar(2) DEFAULT NULL,
  `urun_id` varchar(222) DEFAULT NULL,
  `sira` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `varyant`
--

INSERT INTO `varyant` (`id`, `baslik`, `tur`, `urun_id`, `sira`) VALUES
(4, 'RENK', '0', '12', 1),
(7, 'BEDEN', '0', '23', 2),
(8, 'RENK SEÇİMİ', '0', '25', 1),
(9, 'RENK SEÇİMİ', '0', '27', 1),
(10, 'BEDEN', '0', '27', 2),
(11, 'RENK SEÇİMİ', '0', '31', 1),
(15, 'RENK', '0', '35', 1),
(16, 'Kapasite', '0', '32', 1);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `varyant_oz`
--

CREATE TABLE `varyant_oz` (
  `id` int(11) NOT NULL,
  `ozellik` text DEFAULT NULL,
  `varyant_id` varchar(222) DEFAULT NULL,
  `sira` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `varyant_oz`
--

INSERT INTO `varyant_oz` (`id`, `ozellik`, `varyant_id`, `sira`) VALUES
(10, 'Space Gray', '4', 1),
(11, 'Black', '4', 2),
(16, 'S', '7', 1),
(17, 'M', '7', 2),
(18, 'XL', '7', 3),
(19, 'Siyah', '8', 1),
(20, 'Beyaz', '8', 2),
(21, 'Kırmızı', '9', 1),
(22, 'Mavi', '9', 2),
(23, 'Beyaz', '9', 3),
(24, 'Yeşil', '9', 4),
(25, 'S', '10', 1),
(26, 'M', '10', 2),
(27, 'L', '10', 3),
(28, 'XL', '10', 4),
(29, 'Gümüş', '11', 1),
(30, 'Altın', '11', 2),
(35, 'Gümüş', '15', 1),
(36, 'Siyah', '15', 2),
(37, '64GB', '16', 1),
(38, '128GB', '16', 2);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `video`
--

CREATE TABLE `video` (
  `id` int(11) NOT NULL,
  `baslik` varchar(222) DEFAULT NULL,
  `gorsel` text DEFAULT NULL,
  `spot` text DEFAULT NULL,
  `embed` text NOT NULL,
  `tags` text DEFAULT NULL,
  `meta_desc` text NOT NULL,
  `hit` int(11) DEFAULT 0,
  `dil` varchar(22) DEFAULT NULL,
  `sira` int(11) DEFAULT NULL,
  `anasayfa` varchar(2) DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `video`
--

INSERT INTO `video` (`id`, `baslik`, `gorsel`, `spot`, `embed`, `tags`, `meta_desc`, `hit`, `dil`, `sira`, `anasayfa`, `durum`) VALUES
(1, 'Deneme Videoları', '1.jpg', '<p>This is a wider card with supporting text below as a natural lead-in to additional content. This content is a little bit longer.</p>', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/XULUBg_ZcAU\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'video,icerik,tags,kurumsal', '1', 44, 'tr', 1, '1', '1'),
(4, 'Deneme Videosu İçeriği', '9855304784141-608-1133905172-550-aluminum-mini-soda-can-mockup_69509-32.jpg', '<p>Morbi mattis ullamcorper velit. Ut tincidunt tincidunt erat. Vivamus euismod mauris. Praesent metus tellus, elementum eu, semper a, adipiscing nec, purus. Quisque malesuada placerat nisl.</p>\r\n<p>Vestibulum fringilla pede sit amet augue. Praesent porttitor, nulla vitae posuere iaculis, arcu nisl dignissim dolor, a pretium mi sem ut ipsum. Maecenas ullamcorper, dui et placerat feugiat, eros pede varius nisi, condimentum viverra felis nunc et lorem. Pellentesque posuere. Praesent metus tellus, elementum eu, semper a, adipiscing nec, purus.</p>\r\n<p>Nullam sagittis. Pellentesque libero tortor, tincidunt et, tincidunt eget, semper nec, quam. Ut leo. Etiam iaculis nunc ac metus. Morbi mattis ullamcorper velit.</p>', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/XULUBg_ZcAU\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '', '', 31, 'tr', 2, '1', '1'),
(5, 'Telefon Tanıtım Videosu', '4613897744566-57-160942156-471-Screenshot.png', '<p>Fusce ac felis sit amet ligula pharetra condimentum. Ut a nisl id ante tempus hendrerit. Sed magna purus, fermentum eu, tincidunt eu, varius ut, felis. Sed consequat, leo eget bibendum sodales, augue velit cursus nunc, quis gravida magna mi a libero. Pellentesque libero tortor, tincidunt et, tincidunt eget, semper nec, quam.</p>\r\n<p>Praesent nonummy mi in odio. Morbi ac felis. Donec pede justo, fringilla vel, aliquet nec, vulputate eget, arcu. Etiam sollicitudin, ipsum eu pulvinar rutrum, tellus ipsum laoreet sapien, quis venenatis ante odio sit amet eros. Vivamus aliquet elit ac nisl.</p>\r\n<p>In enim justo, rhoncus ut, imperdiet a, venenatis vitae, justo. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos hymenaeos. Nam ipsum risus, rutrum vitae, vestibulum eu, molestie vel, lacus. Proin sapien ipsum, porta a, auctor quis, euismod ut, mi.</p>\r\n<p>Suspendisse pulvinar, augue ac venenatis condimentum, sem libero volutpat nibh, nec pellentesque velit pede quis nunc. Vestibulum dapibus nunc ac augue. Fusce commodo aliquam arcu. Cras id dui. Etiam iaculis nunc ac metus.</p>\r\n<p>Pellentesque egestas, neque sit amet convallis pulvinar, justo nulla eleifend augue, ac auctor orci leo non est. Praesent ac massa at ligula laoreet iaculis. Vestibulum fringilla pede sit amet augue. Sed a libero. Curabitur ullamcorper ultricies nisi.</p>', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/XULUBg_ZcAU\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '', '', 26, 'tr', 3, '1', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `video_ayar`
--

CREATE TABLE `video_ayar` (
  `id` int(11) NOT NULL,
  `back_color` varchar(22) NOT NULL,
  `width` varchar(2) NOT NULL,
  `padding` varchar(22) NOT NULL,
  `divider` varchar(22) NOT NULL,
  `font_weight` varchar(22) NOT NULL,
  `baslik_color` varchar(22) NOT NULL,
  `spot_color` varchar(22) NOT NULL,
  `button_bg` varchar(22) NOT NULL,
  `video_limit` varchar(22) NOT NULL,
  `tags` text NOT NULL,
  `meta_desc` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `video_ayar`
--

INSERT INTO `video_ayar` (`id`, `back_color`, `width`, `padding`, `divider`, `font_weight`, `baslik_color`, `spot_color`, `button_bg`, `video_limit`, `tags`, `meta_desc`) VALUES
(1, 'FFFFFF', '1', '30', 'divider', 'bold', '0', '666666', 'danger', '4', '2', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `yonetici`
--

CREATE TABLE `yonetici` (
  `id` int(11) NOT NULL,
  `user_adi` varchar(222) DEFAULT NULL,
  `pass_sifre` varchar(222) DEFAULT NULL,
  `isim` varchar(222) DEFAULT NULL,
  `foto` text DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `yonetici`
--

INSERT INTO `yonetici` (`id`, `user_adi`, `pass_sifre`, `isim`, `foto`) VALUES
(1, 'admin', '6246aef766b2650cee3804cf49661f71', 'Administrator', '4946254375390-208-LOGO 201.png');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `yorum`
--

CREATE TABLE `yorum` (
  `id` int(11) NOT NULL,
  `isim` varchar(222) DEFAULT NULL,
  `icerik` text DEFAULT NULL,
  `tarih` datetime DEFAULT NULL,
  `gorsel` text DEFAULT NULL,
  `star_rate` varchar(2) DEFAULT NULL,
  `pozisyon` varchar(222) DEFAULT NULL,
  `sira` int(11) DEFAULT NULL,
  `dil` varchar(22) DEFAULT NULL,
  `durum` varchar(2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `yorum`
--

INSERT INTO `yorum` (`id`, `isim`, `icerik`, `tarih`, `gorsel`, `star_rate`, `pozisyon`, `sira`, `dil`, `durum`) VALUES
(3, 'Burak İşler', 'Sed fringilla mauris sit amet nibh. Aliquam eu nunc. Sed lectus. Fusce pharetra convallis urna. Vestibulum dapibus nunc ac augue.Sed lectus. Fusce pharetra convallis urna. Vestibulum dapibus nunc ac augue.\r\n', '0000-00-00 00:00:00', 'no-image', '5', 'Pazarlamacı', 2, 'tr', '1'),
(10, 'Süleyman Dinçer', 'Fusce fermentum. Nam at tortor in tellus interdum sagittis. Fusce a quam. Curabitur vestibulum aliquam leo. Donec posuere vulputate arcu.', '2019-08-04 18:56:22', 'no-image', '4', 'Sportif Direktör', 2, 'tr', '1'),
(11, 'Pınar Arslan', 'Vestibulum turpis sem, aliquet eget, lobortis pellentesque, rutrum eu, nisl. Fusce vel dui. Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Ut varius tincidunt libero. Aliquam erat volutpat.Quisque rutrum. Cras id dui. Donec elit libero, sodales.', '2019-08-04 18:57:57', 'no-image', '3', 'Çevre Mühendisi', 3, 'tr', '1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `yorum_ayar`
--

CREATE TABLE `yorum_ayar` (
  `id` int(11) NOT NULL,
  `back_color` varchar(22) DEFAULT NULL,
  `width` varchar(2) DEFAULT NULL,
  `padding` varchar(22) DEFAULT NULL,
  `divider` varchar(22) DEFAULT NULL,
  `baslik_color` varchar(22) DEFAULT NULL,
  `spot_color` varchar(22) DEFAULT NULL,
  `font_weight` varchar(22) DEFAULT NULL,
  `yorum_limit` varchar(22) DEFAULT NULL,
  `star_color` varchar(22) DEFAULT NULL,
  `box_isim_color` varchar(22) DEFAULT NULL,
  `box_pozisyon_color` varchar(22) DEFAULT NULL,
  `box_icerik_color` varchar(22) DEFAULT NULL,
  `meta_desc` text DEFAULT NULL,
  `tags` text DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Tablo döküm verisi `yorum_ayar`
--

INSERT INTO `yorum_ayar` (`id`, `back_color`, `width`, `padding`, `divider`, `baslik_color`, `spot_color`, `font_weight`, `yorum_limit`, `star_color`, `box_isim_color`, `box_pozisyon_color`, `box_icerik_color`, `meta_desc`, `tags`) VALUES
(1, 'F8F8F8', '1', '90', 'divider', '0', '666666', 'bold', '6', '0', '0', '666666', '0', '2', '1');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `about_ayar`
--
ALTER TABLE `about_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `about_page`
--
ALTER TABLE `about_page`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `ayarlar`
--
ALTER TABLE `ayarlar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `bakim`
--
ALTER TABLE `bakim`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `banka`
--
ALTER TABLE `banka`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `beceri`
--
ALTER TABLE `beceri`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `beceri_ayar`
--
ALTER TABLE `beceri_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `belge`
--
ALTER TABLE `belge`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `belge_ayar`
--
ALTER TABLE `belge_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `blog`
--
ALTER TABLE `blog`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `blog_ayar`
--
ALTER TABLE `blog_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `cerez_ayar`
--
ALTER TABLE `cerez_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `dil`
--
ALTER TABLE `dil`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `ebulten`
--
ALTER TABLE `ebulten`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `ebulten_ayar`
--
ALTER TABLE `ebulten_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `ekip`
--
ALTER TABLE `ekip`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `ekip_ayar`
--
ALTER TABLE `ekip_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `ekip_sosyal`
--
ALTER TABLE `ekip_sosyal`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `footer_ayar`
--
ALTER TABLE `footer_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `footer_menu`
--
ALTER TABLE `footer_menu`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `galeri_ayar`
--
ALTER TABLE `galeri_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `galeri_kat`
--
ALTER TABLE `galeri_kat`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `galeri_resim`
--
ALTER TABLE `galeri_resim`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `header_ayar`
--
ALTER TABLE `header_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `header_menu`
--
ALTER TABLE `header_menu`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `hit`
--
ALTER TABLE `hit`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `hizmet`
--
ALTER TABLE `hizmet`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `hizmet_ayar`
--
ALTER TABLE `hizmet_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `htmlsayfa`
--
ALTER TABLE `htmlsayfa`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `insan_kaynaklari`
--
ALTER TABLE `insan_kaynaklari`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `kargo`
--
ALTER TABLE `kargo`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `katalog`
--
ALTER TABLE `katalog`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `loader`
--
ALTER TABLE `loader`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `marka`
--
ALTER TABLE `marka`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `marka_ayar`
--
ALTER TABLE `marka_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `mesaj`
--
ALTER TABLE `mesaj`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `moduller`
--
ALTER TABLE `moduller`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `ozellik`
--
ALTER TABLE `ozellik`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `ozellik_ayar`
--
ALTER TABLE `ozellik_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `page_header`
--
ALTER TABLE `page_header`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `paywant_user`
--
ALTER TABLE `paywant_user`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `popup`
--
ALTER TABLE `popup`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `pricing`
--
ALTER TABLE `pricing`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `pricing_ayar`
--
ALTER TABLE `pricing_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `pricing_ozellik`
--
ALTER TABLE `pricing_ozellik`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `proje`
--
ALTER TABLE `proje`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `proje_ayar`
--
ALTER TABLE `proje_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `proje_kat`
--
ALTER TABLE `proje_kat`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `proje_resim`
--
ALTER TABLE `proje_resim`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `sabit_header`
--
ALTER TABLE `sabit_header`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `sayac`
--
ALTER TABLE `sayac`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `sayac_ayar`
--
ALTER TABLE `sayac_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `siparis`
--
ALTER TABLE `siparis`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `siparis_urunler`
--
ALTER TABLE `siparis_urunler`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `slider`
--
ALTER TABLE `slider`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `slider_ayar`
--
ALTER TABLE `slider_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `sms`
--
ALTER TABLE `sms`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `sms_numaralar`
--
ALTER TABLE `sms_numaralar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `sosyal`
--
ALTER TABLE `sosyal`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `sozlesme`
--
ALTER TABLE `sozlesme`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `sss`
--
ALTER TABLE `sss`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `sss_ayar`
--
ALTER TABLE `sss_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `teklif_form`
--
ALTER TABLE `teklif_form`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `tetikleyiciler`
--
ALTER TABLE `tetikleyiciler`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `ticaret_bilgi`
--
ALTER TABLE `ticaret_bilgi`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `total_visitors`
--
ALTER TABLE `total_visitors`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `urun`
--
ALTER TABLE `urun`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `urunmodul_ayar`
--
ALTER TABLE `urunmodul_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `urun_cat`
--
ALTER TABLE `urun_cat`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `urun_galeri`
--
ALTER TABLE `urun_galeri`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `urun_yorum`
--
ALTER TABLE `urun_yorum`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `uyeler`
--
ALTER TABLE `uyeler`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `uyeler_adres`
--
ALTER TABLE `uyeler_adres`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `uyeler_ayar`
--
ALTER TABLE `uyeler_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `uyeler_destek`
--
ALTER TABLE `uyeler_destek`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `uyeler_destek_mesaj`
--
ALTER TABLE `uyeler_destek_mesaj`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `uyeler_sozlesme`
--
ALTER TABLE `uyeler_sozlesme`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `varyant`
--
ALTER TABLE `varyant`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `varyant_oz`
--
ALTER TABLE `varyant_oz`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `video`
--
ALTER TABLE `video`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `video_ayar`
--
ALTER TABLE `video_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `yonetici`
--
ALTER TABLE `yonetici`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `yorum`
--
ALTER TABLE `yorum`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `yorum_ayar`
--
ALTER TABLE `yorum_ayar`
  ADD PRIMARY KEY (`id`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `about_ayar`
--
ALTER TABLE `about_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `about_page`
--
ALTER TABLE `about_page`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Tablo için AUTO_INCREMENT değeri `ayarlar`
--
ALTER TABLE `ayarlar`
  MODIFY `id` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `bakim`
--
ALTER TABLE `bakim`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `banka`
--
ALTER TABLE `banka`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `beceri`
--
ALTER TABLE `beceri`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Tablo için AUTO_INCREMENT değeri `beceri_ayar`
--
ALTER TABLE `beceri_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `belge`
--
ALTER TABLE `belge`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Tablo için AUTO_INCREMENT değeri `belge_ayar`
--
ALTER TABLE `belge_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `blog`
--
ALTER TABLE `blog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Tablo için AUTO_INCREMENT değeri `blog_ayar`
--
ALTER TABLE `blog_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `cerez_ayar`
--
ALTER TABLE `cerez_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Tablo için AUTO_INCREMENT değeri `dil`
--
ALTER TABLE `dil`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- Tablo için AUTO_INCREMENT değeri `ebulten`
--
ALTER TABLE `ebulten`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Tablo için AUTO_INCREMENT değeri `ebulten_ayar`
--
ALTER TABLE `ebulten_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `ekip`
--
ALTER TABLE `ekip`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Tablo için AUTO_INCREMENT değeri `ekip_ayar`
--
ALTER TABLE `ekip_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `ekip_sosyal`
--
ALTER TABLE `ekip_sosyal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Tablo için AUTO_INCREMENT değeri `footer_ayar`
--
ALTER TABLE `footer_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `footer_menu`
--
ALTER TABLE `footer_menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Tablo için AUTO_INCREMENT değeri `galeri_ayar`
--
ALTER TABLE `galeri_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `galeri_kat`
--
ALTER TABLE `galeri_kat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Tablo için AUTO_INCREMENT değeri `galeri_resim`
--
ALTER TABLE `galeri_resim`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- Tablo için AUTO_INCREMENT değeri `header_ayar`
--
ALTER TABLE `header_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `header_menu`
--
ALTER TABLE `header_menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- Tablo için AUTO_INCREMENT değeri `hit`
--
ALTER TABLE `hit`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3263;

--
-- Tablo için AUTO_INCREMENT değeri `hizmet`
--
ALTER TABLE `hizmet`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Tablo için AUTO_INCREMENT değeri `hizmet_ayar`
--
ALTER TABLE `hizmet_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `htmlsayfa`
--
ALTER TABLE `htmlsayfa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `insan_kaynaklari`
--
ALTER TABLE `insan_kaynaklari`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `kargo`
--
ALTER TABLE `kargo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Tablo için AUTO_INCREMENT değeri `katalog`
--
ALTER TABLE `katalog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Tablo için AUTO_INCREMENT değeri `loader`
--
ALTER TABLE `loader`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `marka`
--
ALTER TABLE `marka`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Tablo için AUTO_INCREMENT değeri `marka_ayar`
--
ALTER TABLE `marka_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `mesaj`
--
ALTER TABLE `mesaj`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `moduller`
--
ALTER TABLE `moduller`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Tablo için AUTO_INCREMENT değeri `ozellik`
--
ALTER TABLE `ozellik`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Tablo için AUTO_INCREMENT değeri `ozellik_ayar`
--
ALTER TABLE `ozellik_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `page_header`
--
ALTER TABLE `page_header`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- Tablo için AUTO_INCREMENT değeri `paywant_user`
--
ALTER TABLE `paywant_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Tablo için AUTO_INCREMENT değeri `popup`
--
ALTER TABLE `popup`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `pricing`
--
ALTER TABLE `pricing`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Tablo için AUTO_INCREMENT değeri `pricing_ayar`
--
ALTER TABLE `pricing_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `pricing_ozellik`
--
ALTER TABLE `pricing_ozellik`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- Tablo için AUTO_INCREMENT değeri `proje`
--
ALTER TABLE `proje`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Tablo için AUTO_INCREMENT değeri `proje_ayar`
--
ALTER TABLE `proje_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `proje_kat`
--
ALTER TABLE `proje_kat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Tablo için AUTO_INCREMENT değeri `proje_resim`
--
ALTER TABLE `proje_resim`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Tablo için AUTO_INCREMENT değeri `sabit_header`
--
ALTER TABLE `sabit_header`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `sayac`
--
ALTER TABLE `sayac`
  MODIFY `id` int(1) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Tablo için AUTO_INCREMENT değeri `sayac_ayar`
--
ALTER TABLE `sayac_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `siparis`
--
ALTER TABLE `siparis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Tablo için AUTO_INCREMENT değeri `siparis_urunler`
--
ALTER TABLE `siparis_urunler`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Tablo için AUTO_INCREMENT değeri `slider`
--
ALTER TABLE `slider`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- Tablo için AUTO_INCREMENT değeri `slider_ayar`
--
ALTER TABLE `slider_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `sms`
--
ALTER TABLE `sms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `sms_numaralar`
--
ALTER TABLE `sms_numaralar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Tablo için AUTO_INCREMENT değeri `sosyal`
--
ALTER TABLE `sosyal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Tablo için AUTO_INCREMENT değeri `sozlesme`
--
ALTER TABLE `sozlesme`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Tablo için AUTO_INCREMENT değeri `sss`
--
ALTER TABLE `sss`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Tablo için AUTO_INCREMENT değeri `sss_ayar`
--
ALTER TABLE `sss_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `teklif_form`
--
ALTER TABLE `teklif_form`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `tetikleyiciler`
--
ALTER TABLE `tetikleyiciler`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Tablo için AUTO_INCREMENT değeri `ticaret_bilgi`
--
ALTER TABLE `ticaret_bilgi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Tablo için AUTO_INCREMENT değeri `total_visitors`
--
ALTER TABLE `total_visitors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4329;

--
-- Tablo için AUTO_INCREMENT değeri `urun`
--
ALTER TABLE `urun`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- Tablo için AUTO_INCREMENT değeri `urunmodul_ayar`
--
ALTER TABLE `urunmodul_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `urun_cat`
--
ALTER TABLE `urun_cat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- Tablo için AUTO_INCREMENT değeri `urun_galeri`
--
ALTER TABLE `urun_galeri`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- Tablo için AUTO_INCREMENT değeri `urun_yorum`
--
ALTER TABLE `urun_yorum`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `uyeler`
--
ALTER TABLE `uyeler`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Tablo için AUTO_INCREMENT değeri `uyeler_adres`
--
ALTER TABLE `uyeler_adres`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Tablo için AUTO_INCREMENT değeri `uyeler_ayar`
--
ALTER TABLE `uyeler_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `uyeler_destek`
--
ALTER TABLE `uyeler_destek`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `uyeler_destek_mesaj`
--
ALTER TABLE `uyeler_destek_mesaj`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `uyeler_sozlesme`
--
ALTER TABLE `uyeler_sozlesme`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Tablo için AUTO_INCREMENT değeri `varyant`
--
ALTER TABLE `varyant`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Tablo için AUTO_INCREMENT değeri `varyant_oz`
--
ALTER TABLE `varyant_oz`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- Tablo için AUTO_INCREMENT değeri `video`
--
ALTER TABLE `video`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Tablo için AUTO_INCREMENT değeri `video_ayar`
--
ALTER TABLE `video_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `yonetici`
--
ALTER TABLE `yonetici`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Tablo için AUTO_INCREMENT değeri `yorum`
--
ALTER TABLE `yorum`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Tablo için AUTO_INCREMENT değeri `yorum_ayar`
--
ALTER TABLE `yorum_ayar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

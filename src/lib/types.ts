export type Category = {
  id: number;
  slug: string;
  title: string;
  icon?: string | null;
  color?: string | null;
  description?: string | null;
  sira?: number;
  durum?: number;
  projectCount?: number;
};

export type Project = {
  id: number;
  slug: string;
  title: string;
  spot?: string | null;
  icerik?: string | null;
  url: string;
  embed_url?: string | null;
  thumb?: string | null;
  icon?: string | null;
  tag?: string | null;
  category_id?: number | null;
  ders?: string | null;
  sinif_duzeyleri?: string | null;
  beceriler?: string | null;
  tags?: string | null;
  meta_desc?: string | null;
  sira?: number;
  durum?: number;
  featured?: number;
  categories?: Category | null;
};

export type Slide = {
  id: number;
  baslik: string;
  spot?: string | null;
  url?: string | null;
  button_text?: string | null;
  gorsel?: string | null;
  area?: string | null;
  sira?: number;
  durum?: number;
};

export type PageRow = {
  id: number;
  slug: string;
  baslik: string;
  spot?: string | null;
  icerik?: string | null;
  meta_desc?: string | null;
  tags?: string | null;
  sira?: number;
  durum?: number;
};

export type MessageRow = {
  id: number;
  isim: string;
  eposta: string;
  telno?: string | null;
  kurum?: string | null;
  konu?: string | null;
  mesaj?: string | null;
  durum: number;
};

export type ProposalRow = {
  id: number;
  ad_soyad: string;
  eposta: string;
  telefon?: string | null;
  kurum?: string | null;
  konu?: string | null;
  sinif_duzeyi?: string | null;
  icerik?: string | null;
  durum: number;
};

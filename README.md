# 🛒 Analisis Retensi Pelanggan — Marketplace Olist Brazil

[![Olist Dashboard](docs/images/olist_dashboard.png)](https://public.tableau.com/app/profile/reisya.junita/viz/OlistDashboard_17966106820200/Dashboard)

Analisis ini bertujuan untuk memahami perilaku retensi pelanggan pada platform marketplace Olist Brazil menggunakan data transaksi periode 2016–2018. Definisi pelanggan (`sekali beli` dan `repeat order`) dihitung berdasarkan pesanan berstatus `delivered`.

---

## 📌 Business Questions
1. Berapa persen perbandingan customer sekali order vs repeat order?
2. Kategori produk apa yang paling banyak dibeli pelanggan repeat order?
3. Berapa rata-rata review score pelanggan repeat order, dan bagaimana dibandingkan dengan pelanggan sekali beli?
4. Metode pembayaran apa yang paling banyak digunakan pelanggan repeat order?
5. Apakah proporsi pelanggan repeat order berbeda antara pelanggan yang pesanan pertamanya tepat waktu dan yang terlambat?

---

## 🔍 Key Findings
- **97% (90,557)** pelanggan hanya melakukan 1 kali pembelian (`delivered`), sedangkan hanya **3% (2,801)** yang repeat order dari total 93,358 pelanggan.
- Kategori yang paling banyak dibeli pelanggan repeat adalah **bed_bath_table** (842 order), **sports_leisure** (575), dan **furniture_decor** (574).
- Rata-rata review score pelanggan repeat adalah **4.21**, dibandingkan **4.15** pada pelanggan sekali beli.
- **Credit card** dipakai oleh **82.04% (2,298)** pelanggan repeat, jauh di atas metode lain.
- Pelanggan yang pesanan pertamanya tepat waktu repeat **3.04%**, dibandingkan **2.52%** pada yang terlambat. Selisihnya kecil.
- Analisis bersifat deskriptif dan belum membuktikan penyebab repeat order. Temuan kategori dan metode pembayaran belum dibandingkan dengan pelanggan sekali beli.

---

## 🛠️ Tools
| Tool | Kegunaan |
|------|----------|
| MySQL | Pengolahan dan query data |
| Python | Visualisasi data |
| Tableau | Dashboard interaktif |

---

## 📁 Struktur Folder

```text
OLIST_ANALYSIS/
│
├── data/
│   ├── raw/                          ← CSV asli dari dataset Olist
│   └── processed/                    ← Output hasil query analisis
│
├── docs/
│   ├── images/                       ← Grafik per business question
│   │   ├── grafik_bq1.png
│   │   ├── grafik_bq2.png
│   │   ├── grafik_bq3.png
│   │   ├── grafik_bq4.png
│   │   ├── grafik_bq5.png
│   │   └── olist_dashboard.png
│   ├── business_report.md            ← Laporan bisnis lengkap
│   └── data_dictionary.md            ← Dokumentasi tabel dan kolom
│
├── notebooks/
│   ├── 01_eda.ipynb                  ← Exploratory Data Analysis
│   └── 02_retention_insight.ipynb    ← Visualisasi insight retensi
│
├── scripts/
│   └── ingest_reviews.py             ← Load data reviews ke MySQL
│
├── sql/
│   ├── 01_setup/
│   │   ├── 00_database_setup.sql     ← Setup struktur database
│   │   └── 01_load_raw_data.sql      ← Load CSV ke MySQL
│   ├── 02_staging/
│   │   ├── 02_stg_customers.sql
│   │   ├── 03_stg_orders.sql
│   │   ├── 04_stg_order_items.sql
│   │   ├── 05_stg_products.sql
│   │   ├── 06_stg_product_translation.sql
│   │   ├── 07_stg_order_reviews.sql
│   │   ├── 08_stg_order_payments.sql
│   │   ├── 09_add_index.sql
│   │   └── 09b_customer_type_view.sql ← View jenis pelanggan (sekali beli / repeat order)
│   └── 03_analysis/
│       ├── 10_BQ1_customer_frequency.sql
│       ├── 11_BQ2_product_category.sql
│       ├── 12_BQ3_review_score.sql
│       ├── 13_BQ4_payment_method.sql
│       └── 14_BQ5_delivery.sql
│
├── requirements.txt
├── .env.example                      ← Template kredensial lokal (.env tidak di-commit)
├── .gitignore
└── README.md
```

---

## ⚙️ Cara Menjalankan Project

### 1. Clone Repository

```bash
git clone https://github.com/reisyajunita/olist-customer-retention-analysis.git
cd olist-customer-retention-analysis
```

### 2. Install Dependencies

```bash
pip install -r requirements.txt
```

### 3. Konfigurasi Environment Variables

Buat file `.env` di root folder project dan isi dengan konfigurasi koneksi MySQL:

```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_password
DB_PORT=3306
DB_NAME=olist_raw
```

Sesuaikan nilai konfigurasi dengan pengaturan MySQL pada komputer masing-masing.

### 4. Siapkan Dataset

Unduh dataset dari [Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), lalu letakkan file CSV di folder `data/raw/`.

Sesuaikan lokasi file CSV pada script `sql/01_setup/01_load_raw_data.sql` dengan lokasi file di komputer masing-masing.

### 5. Jalankan SQL Scripts dan Script Ingest

Jalankan secara berurutan:

1. `sql/01_setup/00_database_setup.sql` — Membuat database dan struktur awal.
2. `sql/01_setup/01_load_raw_data.sql` — Memuat data mentah ke database.
3. `python scripts/ingest_reviews.py` — Memuat data reviews ke tabel `raw_order_reviews`.
4. `sql/02_staging/02_stg_customers.sql` sampai `08_order_payments.sql` — Membangun tabel staging.
5. `sql/02_staging/09_add_index.sql` — Menambahkan index untuk mempercepat query.
6. `sql/02_staging/09b_customer_type_view.sql` — Membuat view `v_customer_type` (jenis pelanggan sekali beli / repeat order). Wajib dijalankan sebelum query analisis.
7. `sql/03_analysis/` — Query analisis untuk BQ1 sampai BQ5 (`10_BQ1_...` sampai `14_BQ5_...`).

### 6. Jalankan Jupyter Notebook

Buka notebook sesuai urutan:

- `01_eda.ipynb` — Exploratory Data Analysis dan catatan kualitas data.
- `02_retention_insight.ipynb` — Menjalankan query BQ1 sampai BQ5, visualisasi, dan insight. Sel terakhir mengekspor hasil ke `data/processed/` untuk dashboard.

---

## 📄 Dokumentasi
- [Business Report](docs/business_report.md)
- [Data Dictionary](docs/data_dictionary.md)
- [Tableau Dashboard](https://public.tableau.com/app/profile/reisya.junita/viz/OlistDashboard_17966106820200/Dashboard)
---

## 📊 Dataset
[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
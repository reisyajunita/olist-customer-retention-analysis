# Business Report - Customer Retention Analysis

## Executive Summary
Analisis ini bertujuan untuk memahami perbandingan pelanggan sekali order dan repeat order serta karakteristik pelanggan repeat order pada platform marketplace Olist.

Hasil analisis menunjukkan bahwa hanya 3% pelanggan (2,801) yang melakukan repeat order dari total 93,358 pelanggan dengan pesanan berstatus delivered. Pelanggan repeat paling banyak membeli kategori bed_bath_table (842 order), sports_leisure (575), dan furniture_decor (574). Rata-rata review pelanggan repeat (4.21) hampir sama dengan pelanggan sekali beli (4.15), dan credit card dipakai oleh 82.04% pelanggan repeat. Pelanggan dengan pesanan pertama tepat waktu sedikit lebih sering repeat (3.04%) dibandingkan yang terlambat (2.52%), tetapi selisihnya kecil.

Analisis ini bersifat deskriptif sehingga belum dapat menyimpulkan penyebab repeat order. Perusahaan disarankan membandingkan pelanggan repeat dengan pelanggan sekali beli sebelum merancang strategi promosi.

---

## 1. Business Context (Konteks Bisnis)
Olist merupakan platform marketplace yang menghubungkan penjual dengan pelanggan di Brazil.

Dalam bisnis marketplace, retensi pelanggan umumnya dianggap penting karena mempertahankan pelanggan yang sudah ada sering dinilai lebih murah dibandingkan mendapatkan pelanggan baru. Namun, data biaya akuisisi tidak tersedia pada dataset ini, sehingga analisis difokuskan pada perilaku pelanggan yang melakukan repeat order.

---

## 2. Business Problem (Masalah Bisnis)
Perusahaan perlu memahami seberapa besar proporsi pelanggan yang kembali melakukan pembelian, serta karakteristik pelanggan tersebut (kategori produk, review, metode pembayaran, dan ketepatan pengiriman). Tanpa pemahaman ini, strategi promosi berisiko tidak tepat sasaran.

---

## 3. Business Objective (Tujuan Bisnis)
Tujuan dari analisis ini adalah melihat karakteristik pelanggan yang melakukan repeat order (kategori produk, review, metode pembayaran, dan ketepatan pengiriman), sehingga perusahaan dapat mempertimbangkan strategi promosi ke berbagai segmen pelanggan.

---

## 4. Business Questions (Pertanyaan Bisnis)
1. Berapa persen perbandingan customer sekali order vs repeat order?
2. Kategori produk apa yang paling banyak dibeli pelanggan repeat order?
3. Berapa rata-rata review score pelanggan repeat order, dan bagaimana dibandingkan dengan pelanggan sekali beli?
4. Metode pembayaran apa yang paling banyak digunakan pelanggan repeat order?
5. Apakah proporsi pelanggan repeat order berbeda antara pelanggan yang pesanan pertamanya tepat waktu dan yang terlambat?

---

## 5. Dataset Overview
- **Sumber data:** [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- **Deskripsi:** Dataset ini berisi perilaku pelanggan dalam bertransaksi melalui platform marketplace Olist dengan rentang waktu dari **2016 sampai 2018**.
- **Tabel yang digunakan:** `olist_customers_dataset.csv`, `olist_order_items_dataset.csv`, `olist_order_payments_dataset.csv`, `olist_order_reviews_dataset.csv`, `olist_orders_dataset.csv`, `olist_products_dataset.csv`, `product_category_name_translation.csv`.

---

## 6. Methodology
- **Jenis Analisis:** Analisis deskriptif digunakan untuk menggambarkan perilaku pelanggan berdasarkan data historis tanpa melakukan prediksi.
- **Tools:** MySQL untuk pengolahan dan query data, Python untuk visualisasi, dan Tableau untuk dashboard.
- **Pendekatan Pengolahan Data:**
  - **Raw:** Data mentah diimpor dari CSV ke MySQL tanpa perubahan
  - **Staging:** Data dibersihkan dan dipilih kolom yang relevan
  - **Analisis:** Query SQL untuk menjawab setiap business question
  - **Visualisasi:** Hasil analisis divisualisasikan di notebook dan dashboard
  - **Definisi:** Pelanggan repeat order adalah customer_unique_id dengan 2 pesanan atau lebih berstatus delivered (view v_customer_type). Ketepatan pengiriman dihitung dari pesanan pertama pelanggan: tepat waktu bila tanggal tiba tidak melewati tanggal estimasi. Review score dirata-ratakan per pesanan, lalu per pelanggan.
  
---

## 7. Key Findings

### BQ1: Perbandingan Customer Sekali Order vs Repeat Order
**Fakta:** **97%** (90,557) pelanggan hanya melakukan 1 kali pembelian, sedangkan hanya **3%** (2,801) pelanggan yang melakukan pembelian berulang (repeat order).

![Perbandingan Customer Sekali Order vs Repeat Order](images/grafik_bq1.png)

**Insight:** Tingkat retensi pelanggan Olist **sangat rendah**, mayoritas pelanggan tidak kembali setelah pembelian pertama. 

---

### BQ2: Kategori Produk yang Paling Banyak Dibeli Pelanggan Repeat Order
**Fakta:** Kategori yang paling banyak dibeli pelanggan repeat adalah `bed_bath_table` (842 order), diikuti `sports_leisure` (575), `furniture_decor` (574), dan `health_beauty` (485).

![Kategori Produk Repeat Order](images/grafik_bq2.png)

**Insight:** Hasil ini menunjukkan apa yang dibeli pelanggan repeat, bukan kategori yang mendorong repeat order, karena belum dibandingkan dengan pelanggan sekali beli.

---

### BQ3: Rata-rata Nilai Review Score Pelanggan Repeat Order
**Fakta:** Rata-rata review score pelanggan repeat adalah **4.21**, dibandingkan **4.15** pada pelanggan sekali beli. Mayoritas pelanggan repeat memberi nilai **5** (1,699 pelanggan), dan 203 pelanggan memberi nilai 1–2.

![Distribusi Review Score: Repeat Order vs Sekali Beli](images/grafik_bq3.png)

**Insight:** Distribusi review kedua kelompok serupa, dengan sekitar 80% bernilai 4 atau 5, dan selisih rata-rata tergolong kecil. Score pelanggan repeat dihitung dari beberapa pesanan sehingga tidak sepenuhnya sebanding dengan pelanggan sekali beli.

---

### BQ4: Metode Pembayaran Pelanggan Repeat Order
**Fakta:** `credit_card` dipakai oleh **2,298 pelanggan repeat (82.04%)**, diikuti `boleto` (648), `voucher` (220), dan `debit_card` (62). Satu pelanggan dapat memakai lebih dari satu metode sehingga persentase tidak dijumlahkan.

![Metode Pembayaran Pelanggan Repeat Order](images/grafik_bq4.png)

**Insight:** Pelanggan repeat didominasi pengguna kartu kredit, tetapi belum dibandingkan dengan pelanggan sekali beli, sehingga belum dapat disimpulkan bahwa metode pembayaran berkaitan dengan repeat order.

---

### BQ5: Ketepatan Pengiriman Pesanan Pertama dan Repeat Order
**Fakta:** Dari 86,995 pelanggan yang pesanan pertamanya tepat waktu, **3.04%** (2,641) melakukan repeat order. Dari 6,355 pelanggan yang pesanan pertamanya terlambat, **2.52%** (160) melakukan repeat order.

![Pelanggan Repeat berdasarkan Ketepatan Pengiriman Pesanan Pertama](images/grafik_bq5.png)

**Insight:** Pelanggan dengan pesanan pertama tepat waktu sedikit lebih sering repeat, dengan selisih 0.52 poin persentase. Selisih ini kecil, dan analisisnya deskriptif sehingga belum membuktikan pengaruh ketepatan pengiriman.

---

## 8. Recommendations
1. **Jadikan kategori `bed_bath_table`, `sports_leisure`, dan `furniture_decor` kandidat prioritas pengujian promosi.** Bandingkan dulu dengan pola pembelian pelanggan sekali beli. (Dasar: BQ2)
2. **Pelajari penyebab review rendah** pada pelanggan yang memberi score 1–2 sebelum merancang perbaikan layanan. (Dasar: BQ3)
3. **Bandingkan metode pembayaran pelanggan sekali beli dengan pelanggan repeat** sebelum merancang program cicilan atau cashback. (Dasar: BQ4)
4. **Pantau ketepatan pengiriman sebagai salah satu faktor yang berkaitan dengan repeat order.** Selisihnya kecil, jadi uji lebih lanjut sebelum membuat fitur rekomendasi seller. (Dasar: BQ5)

---

## 9. Limitations
1. Analisis bersifat deskriptif sehingga tidak membuktikan sebab-akibat.
2. BQ2 dan BQ4 hanya menggambarkan pelanggan repeat dan belum dibandingkan dengan pelanggan sekali beli.
3. Pada BQ3, sekitar 603 pelanggan tidak memiliki review, dan score pelanggan repeat dirata-ratakan dari beberapa pesanan.
4. Pada BQ5, analisis hanya memakai pesanan pertama berstatus delivered, 8 pelanggan tanpa tanggal tiba tidak ikut terhitung, dan tidak ada uji statistik.
5. Hanya pesanan berstatus delivered pada periode 2016–2018 yang dianalisis. Pelanggan yang baru membeli di akhir periode belum punya waktu untuk repeat, sehingga persentase repeat bisa lebih rendah dari kondisi sebenarnya.
6. Satu pesanan dapat berisi beberapa kategori dan metode pembayaran, sehingga angka antar kategori dan antar metode tidak dijumlahkan.

---

## 10. Dashboard
Hasil analisis divisualisasikan dalam dashboard interaktif menggunakan Tableau Public.

**Tableau Public:** https://public.tableau.com/app/profile/reisya.junita/viz/OlistDashboard_17966106820200/Dashboard
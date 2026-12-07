# Data Dictionary – Dataset Olist

## 1. Overview

- **Sumber Data:** [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- **Jenis Data:** Data transaksi e-commerce
- **Entitas Utama:** Customer, Order, Product, Payment
- **Rentang Waktu:** 2016 – 2018
- **Grain Analisis Utama:** Level customer (hasil agregasi dari data order)



## 2. Raw Tables
Tabel raw di MySQL diberi nama `raw_customers`, `raw_orders`, `raw_order_items`, `raw_order_payments`, `raw_order_reviews`, `raw_products`, `raw_product_category_translation`, `raw_sellers`, `raw_geolocation`.

### Table: raw_customers

| Nama Kolom               | Tipe Data | Deskripsi |
|--------------------------|----------|-----------|
| customer_id              | TEXT  | ID unik customer untuk setiap pesanan |
| customer_unique_id       | TEXT  | ID unik customer yang sama untuk beberapa pesanan |
| customer_zip_code_prefix | TEXT     | 5 digit awal kode pos customer |
| customer_city            | TEXT  | Kota lokasi customer |
| customer_state           | TEXT  | Negara bagian lokasi customer |



### Table: raw_orders

| Nama Kolom                    | Tipe Data | Deskripsi |
|-------------------------------|----------|-----------|
| order_id                      | TEXT  | ID unik setiap pesanan |
| customer_id                   | TEXT  | ID customer yang melakukan pesanan |
| order_status                  | TEXT  | Status pesanan |
| order_purchase_timestamp      | TEXT | Waktu pesanan dibuat |
| order_approved_at             | TEXT | Waktu pesanan disetujui |
| order_delivered_carrier_date  | TEXT | Tanggal pesanan diserahkan ke kurir |
| order_delivered_customer_date | TEXT | Tanggal pesanan diterima customer |
| order_estimated_delivery_date | TEXT | Estimasi tanggal pengiriman |



### Table: raw_order_items

| Nama Kolom | Tipe Data | Deskripsi |
|-----------|----------|-----------|
| order_id | TEXT | ID pesanan |
| order_item_id | TEXT | Nomor item dalam satu pesanan |
| product_id | TEXT | ID produk yang dibeli |
| seller_id | TEXT | ID penjual |
| shipping_limit_date |TEXT| Batas waktu pengiriman oleh penjual |
| price |TEXT| Harga produk |
| freight_value |TEXT| Biaya pengiriman |



### Table: raw_order_payments

| Nama Kolom | Tipe Data | Deskripsi |
|-----------|----------|-----------|
| order_id |TEXT| ID pesanan |
| payment_sequential | TEXT | Nomor urutan pembayaran |
| payment_method | TEXT | Metode pembayaran |
| payment_installments | TEXT | Jumlah cicilan pembayaran |
| payment_value | TEXT | Total nilai pembayaran |

### Table: raw_order_reviews
| Nama Kolom | Tipe Data | Deskripsi |
|-----------|----------|-----------|
| review_id | TEXT | ID unik ulasan |
| order_id | TEXT | ID pesanan yang diulas |
| review_score | TEXT | Skor kepuasan (skala 1-5) |
| review_comment_title | TEXT | Judul ulasan yang ditulis customer |
| review_comment_message | TEXT | Isi pesan teks ulasan dari customer |
| review_creation_date | TEXT | Tanggal survei kepuasan dikirim ke customer |
| review_answer_timestamp | TEXT | Tanggal customer mengisi survei tersebut |


### Table: raw_products

| Nama Kolom | Tipe Data | Deskripsi |
|-----------|----------|-----------|
| product_id | TEXT | ID unik produk |
| product_category_name | TEXT | Nama kategori produk (Bahasa Portugis) |
| product_name_lenght | TEXT | Panjang nama produk |
| product_description_lenght | TEXT | Panjang deskripsi produk |
| product_photos_qty | TEXT | Jumlah foto produk |
| product_weight_g | TEXT | Berat produk (gram) |
| product_length_cm | TEXT | Panjang produk (cm) |
| product_height_cm | TEXT | Tinggi produk (cm) |
| product_width_cm | TEXT | Lebar produk (cm) |



### Table: raw_product_category_translation

| Nama Kolom | Tipe Data | Deskripsi |
|-----------|----------|-----------|
| product_category_name | TEXT | Nama kategori produk asli |
| product_category_name_english | TEXT | Terjemahan kategori produk dalam Bahasa Inggris |

### Table: raw_sellers

| Nama Kolom | Tipe Data | Deskripsi |
|-----------|----------|-----------|
| seller_id | TEXT | ID unik untuk setiap penjual (merchant) |
| seller_zip_code_prefix | TEXT | 5 digit awal kode pos lokasi penjual |
| seller_city | TEXT | Kota lokasi penjual |
| seller_state | TEXT | Negara bagian lokasi penjual (kode wilayah) |

### Table: raw_geolocation

| Nama Kolom | Tipe Data | Deskripsi |
|-----------|----------|-----------|
| geolocation_zip_code_prefix | TEXT | 5 digit awal kode pos |
| geolocation_lat | TEXT | Garis lintang (latitude) |
| geolocation_lng | TEXT | Garis bujur (longitude) |
| geolocation_city | TEXT | Nama kota |
| geolocation_state | TEXT | Kode negara |


## 3. Staging Tables


### Table: stg_customers

Tabel customer hasil pembersihan data dari `olist_customers_dataset`.  
Tabel ini berisi kolom-kolom yang digunakan sebagai dasar analisis pada level customer.

| Nama Kolom | Tipe Data | Deskripsi |
|-----------|----------|-----------|
| customer_id | VARCHAR | ID unik customer untuk setiap pesanan |
| customer_unique_id | VARCHAR | ID unik customer yang sama untuk beberapa pesanan |

### Table: stg_orders

Tabel order hasil pembersihan data dari `olist_orders_dataset`.  
Tabel ini berisi informasi pesanan yang digunakan dalam analisis retensi pelanggan.

| Nama Kolom | Tipe Data | Deskripsi |
|-----------|----------|-----------|
| order_id | VARCHAR | ID unik setiap pesanan |
| customer_id | VARCHAR | ID customer yang melakukan pesanan |
| order_status | VARCHAR | Status pesanan |
| order_purchase_timestamp | DATETIME | Waktu pesanan dibuat |
| order_delivered_customer_date | DATETIME | Tanggal pesanan diterima customer |
| order_estimated_delivery_date | DATETIME | Estimasi tanggal pengiriman |

### Table: stg_order_items

Tabel order items hasil pembersihan data dari `olist_order_items_dataset`.
Tabel ini berisi informasi item-item yang ada dalam setiap pesanan, termasuk produk yang dibeli, harga, dan biaya pengiriman.

| Nama Kolom | Tipe Data | Deskripsi |
|-----------|----------|-----------|
| order_id | VARCHAR | ID pesanan |
| order_item_id | VARCHAR | Nomor item dalam satu pesanan |
| product_id | VARCHAR | ID produk yang dibeli |
| shipping_limit_date | DATETIME | Batas waktu pengiriman oleh penjual |
| price | DECIMAL | Harga produk |
| freight_value | DECIMAL | Biaya pengiriman |

### Table: stg_order_payments

Tabel order payments hasil pembersihan data dari `olist_order_payments_dataset`.
Tabel ini berisi informasi metode pembayaran yang digunakan dalam setiap pesanan, termasuk total nilai pembayarannya.

| Nama Kolom | Tipe Data | Deskripsi |
|-----------|----------|-----------|
| order_id | VARCHAR | ID pesanan |
| payment_sequential | DECIMAL | Nomor urutan pembayaran |
| payment_method | TEXT | Metode pembayaran |
| payment_value | DECIMAL | Total nilai pembayaran |

### Table: stg_order_reviews

Tabel order reviews hasil pembersihan data dari `olist_order_reviews_dataset`.
Tabel ini berisi informasi review score yang diberikan pelanggan setiap pesanan.

| Nama Kolom | Tipe Data | Deskripsi |
|-----------|----------|-----------|
| review_id | VARCHAR | ID unik ulasan |
| order_id | VARCHAR | ID pesanan yang diulas |
| review_score | DECIMAL | Skor kepuasan (skala 1-5) |

### Table: stg_products

Tabel products hasil pembersihan data dari `olist_products_dataset`.
Tabel ini berisi informasi nama kategori produk dalam bahasa Portugis.

| Nama Kolom | Tipe Data | Deskripsi |
|-----------|----------|-----------|
| product_id | VARCHAR | ID unik produk |
| product_category_name | VARCHAR | Nama kategori produk (Bahasa Portugis) |

### Table: stg_product_translation

Tabel product translation hasil pembersihan data dari `olist_product_category_name_translation_dataset`.
Tabel ini berisi informasi terjemahan nama kategori produk dari bahasa Portugis ke bahasa Inggris.

| Nama Kolom | Tipe Data | Deskripsi |
|-----------|----------|-----------|
| product_category_name | VARCHAR | Nama kategori produk asli |
| product_category_name_english | VARCHAR | Terjemahan kategori produk dalam Bahasa Inggris |

## 4. Views

### View: v_customer_type

View ini menentukan jenis pelanggan (sekali beli atau repeat order) berdasarkan jumlah pesanan unik berstatus *delivered* per `customer_unique_id`. Dibentuk dari `stg_customers` dan `stg_orders`, dan dipakai bersama oleh BQ1 sampai BQ5.

| Nama Kolom | Tipe Data | Deskripsi |
|-----------|----------|-----------|
| customer_unique_id | VARCHAR | ID unik pelanggan |
| total_order | BIGINT | Jumlah pesanan unik berstatus delivered |
| kategori | VARCHAR | `sekali beli` (1 pesanan) atau `repeat order` (2 pesanan atau lebih) |
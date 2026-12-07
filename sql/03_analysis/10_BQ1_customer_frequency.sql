-- ============================================================
-- 10_BQ1_customer_frequency.sql
-- Tujuan: Melihat perbandingan pelanggan sekali beli
--         dengan pelanggan repeat order dalam bentuk persen.
-- View: 'v_customer_type'
-- ============================================================

USE olist_raw;

SELECT kategori,
       COUNT(*) AS jumlah_customer,
       ROUND(COUNT(*) / SUM(COUNT(*)) OVER () * 100, 2) AS persentase
FROM v_customer_type
GROUP BY kategori;
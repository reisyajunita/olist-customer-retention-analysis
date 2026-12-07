-- ============================================================
-- 13_BQ4_payment_method.sql
-- Tujuan: Metode pembayaran yang dipakai pelanggan repeat order.
-- Catatan: satu pelanggan dapat memakai lebih dari satu metode,
--          sehingga jumlah_customer antar metode tidak dijumlahkan.
-- Staging tables / view: 'v_customer_type', 'stg_customers',
-- 'stg_orders', 'stg_order_payments'
-- ============================================================

USE olist_raw;

SELECT sop.payment_method,
       COUNT(DISTINCT vc.customer_unique_id) AS jumlah_customer,
       ROUND(COUNT(DISTINCT vc.customer_unique_id)
             / (SELECT COUNT(*) FROM v_customer_type
                WHERE kategori = 'repeat order') * 100, 2) AS persen_dari_repeat
FROM v_customer_type AS vc
JOIN stg_customers AS sc ON vc.customer_unique_id = sc.customer_unique_id
JOIN stg_orders AS so ON sc.customer_id = so.customer_id
JOIN stg_order_payments AS sop ON so.order_id = sop.order_id
WHERE vc.kategori = 'repeat order'
  AND so.order_status = 'delivered'
GROUP BY sop.payment_method
ORDER BY jumlah_customer DESC;
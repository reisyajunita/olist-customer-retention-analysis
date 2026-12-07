-- ============================================================
-- 14_BQ5_delivery.sql
-- Tujuan: Membandingkan proporsi pelanggan repeat order antara
--         pelanggan yang pesanan pertamanya tiba tepat waktu
--         dan yang pesanan pertamanya terlambat.
-- Staging tables / view: 'v_customer_type', 'stg_customers', 'stg_orders'
-- ============================================================

USE olist_raw;

WITH ranked_order AS (
    SELECT sc.customer_unique_id,
           so.order_delivered_customer_date AS delivered_date,
           so.order_estimated_delivery_date AS estimated_date,
           ROW_NUMBER() OVER (
               PARTITION BY sc.customer_unique_id
               ORDER BY so.order_purchase_timestamp, so.order_id
           ) AS rn
    FROM stg_customers AS sc
    JOIN stg_orders AS so ON sc.customer_id = so.customer_id
    WHERE so.order_status = 'delivered'
)
SELECT CASE WHEN DATEDIFF(ro.delivered_date, ro.estimated_date) > 0
            THEN 'telat' ELSE 'tepat waktu' END AS status_pengiriman_order_pertama,
       COUNT(*) AS jumlah_customer,
       SUM(vc.kategori = 'repeat order') AS jumlah_repeat,
       ROUND(SUM(vc.kategori = 'repeat order') / COUNT(*) * 100, 2) AS persen_repeat
FROM ranked_order AS ro
JOIN v_customer_type AS vc ON ro.customer_unique_id = vc.customer_unique_id
WHERE ro.rn = 1
  AND ro.delivered_date IS NOT NULL
GROUP BY status_pengiriman_order_pertama;
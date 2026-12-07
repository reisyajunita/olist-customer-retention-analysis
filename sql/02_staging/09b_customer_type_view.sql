-- ============================================================
-- 09b_customer_type_view.sql
-- Tujuan: Satu definisi jenis pelanggan (sekali beli / repeat order)
--         yang dipakai bersama oleh BQ2 sampai BQ5.
-- Staging tables: 'stg_customers', 'stg_orders'
-- ============================================================

USE olist_raw;

CREATE OR REPLACE VIEW v_customer_type AS
SELECT sc.customer_unique_id,
       COUNT(DISTINCT so.order_id) AS total_order,
       CASE WHEN COUNT(DISTINCT so.order_id) = 1 THEN 'sekali beli'
            ELSE 'repeat order'
       END COLLATE utf8mb4_0900_ai_ci AS kategori
FROM stg_customers AS sc
JOIN stg_orders AS so ON sc.customer_id = so.customer_id
WHERE so.order_status = 'delivered'
GROUP BY sc.customer_unique_id;
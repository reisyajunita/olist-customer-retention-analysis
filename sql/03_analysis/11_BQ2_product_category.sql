-- ============================================================
-- 11_BQ2_product_category.sql
-- Tujuan: Kategori produk yang paling banyak dibeli pelanggan repeat order.
-- Catatan: satu pesanan dapat berisi beberapa kategori, sehingga
--          jumlah_order antar kategori tidak dijumlahkan.
-- Staging tables / view: 'v_customer_type', 'stg_customers', 'stg_orders',
-- 'stg_order_items', 'stg_products', 'stg_product_translation'
-- ============================================================

USE olist_raw;

SELECT COALESCE(spt.product_category_name_english,
                sp.product_category_name,
                'tanpa kategori') AS kategori_produk,
       COUNT(DISTINCT so.order_id) AS jumlah_order,
       COUNT(DISTINCT vc.customer_unique_id) AS jumlah_customer
FROM v_customer_type AS vc
JOIN stg_customers AS sc ON vc.customer_unique_id = sc.customer_unique_id
JOIN stg_orders AS so ON sc.customer_id = so.customer_id
JOIN stg_order_items AS soi ON so.order_id = soi.order_id
JOIN stg_products AS sp ON soi.product_id = sp.product_id
LEFT JOIN stg_product_translation AS spt
       ON sp.product_category_name = spt.product_category_name
WHERE vc.kategori = 'repeat order'
  AND so.order_status = 'delivered'
GROUP BY COALESCE(spt.product_category_name_english,
                  sp.product_category_name,
                  'tanpa kategori')
ORDER BY jumlah_order DESC
LIMIT 10;
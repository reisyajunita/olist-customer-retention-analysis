-- ============================================================
-- 12_BQ3_review_score.sql
-- Tujuan: Membandingkan review score pelanggan repeat order
--         dengan pelanggan sekali beli.
-- Catatan: review dirata-ratakan per pesanan (satu pesanan dapat
--          memiliki lebih dari satu review), lalu per pelanggan.
-- Staging tables / view: 'v_customer_type', 'stg_customers',
-- 'stg_orders', 'stg_order_reviews'
-- ============================================================

USE olist_raw;

WITH review_per_order AS (
    SELECT order_id, AVG(review_score) AS review_score
    FROM stg_order_reviews
    GROUP BY order_id
),
cust_review AS (
    SELECT vc.customer_unique_id, vc.kategori,
           AVG(rpo.review_score) AS review_score
    FROM v_customer_type AS vc
    JOIN stg_customers AS sc ON vc.customer_unique_id = sc.customer_unique_id
    JOIN stg_orders AS so ON sc.customer_id = so.customer_id
    JOIN review_per_order AS rpo ON so.order_id = rpo.order_id
    WHERE so.order_status = 'delivered'
    GROUP BY vc.customer_unique_id, vc.kategori
)
SELECT kategori,
       COUNT(*) AS jumlah_customer,
       ROUND(AVG(review_score), 2) AS avg_rating
FROM cust_review
GROUP BY kategori;

WITH review_per_order AS (
    SELECT order_id, AVG(review_score) AS review_score
    FROM stg_order_reviews
    GROUP BY order_id
),
cust_review AS (
    SELECT vc.customer_unique_id, vc.kategori,
           AVG(rpo.review_score) AS review_score
    FROM v_customer_type AS vc
    JOIN stg_customers AS sc ON vc.customer_unique_id = sc.customer_unique_id
    JOIN stg_orders AS so ON sc.customer_id = so.customer_id
    JOIN review_per_order AS rpo ON so.order_id = rpo.order_id
    WHERE so.order_status = 'delivered'
    GROUP BY vc.customer_unique_id, vc.kategori
)
SELECT kategori,
       ROUND(review_score) AS review_score,
       COUNT(*) AS jumlah_customer,
       ROUND(COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY kategori) * 100, 2)
           AS persen_dalam_kategori
FROM cust_review
GROUP BY kategori, ROUND(review_score)
ORDER BY kategori, review_score;
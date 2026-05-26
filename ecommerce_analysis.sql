-- ================================================
-- Olist Brazilian E-Commerce SQL Analysis
-- Analyst: Bolu Obisesan
-- Tool: DBeaver + SQLite
-- Dataset: Kaggle - Olist Brazilian E-Commerce
-- ================================================


-- Query 1: Total Revenue by Product Category
-- Which product categories generate the most revenue?

SELECT 
    t.product_category_name_english AS category,
    ROUND(SUM(oi.price), 2) AS total_revenue,
    COUNT(oi.order_id) AS total_orders
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p ON oi.product_id = p.product_id
JOIN product_category_name_translation t ON p.product_category_name = t.product_category_name
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 10;


-- Query 2: Top 10 Customers by Spend
-- Who are the highest spending customers and where are they from?

SELECT 
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,
    ROUND(SUM(oi.price), 2) AS total_spent,
    COUNT(o.order_id) AS total_orders
FROM olist_customers_dataset c
JOIN olist_orders_dataset o ON c.customer_id = o.customer_id
JOIN olist_order_items_dataset oi ON o.order_id = oi.order_id
GROUP BY c.customer_unique_id, c.customer_city, c.customer_state
ORDER BY total_spent DESC
LIMIT 10;


-- Query 3: Sales and Revenue by State
-- Which Brazilian states generate the most orders and revenue?

SELECT 
    c.customer_state,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM olist_customers_dataset c
JOIN olist_orders_dataset o ON c.customer_id = o.customer_id
JOIN olist_order_items_dataset oi ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY total_orders DESC
LIMIT 10;


-- Query 4: Average Delivery Time by State
-- Which states receive the fastest and slowest deliveries?

SELECT 
    c.customer_state,
    ROUND(AVG(JULIANDAY(o.order_delivered_customer_date) - 
    JULIANDAY(o.order_purchase_timestamp)), 1) AS avg_delivery_days,
    COUNT(o.order_id) AS total_orders
FROM olist_orders_dataset o
JOIN olist_customers_dataset c ON o.customer_id = c.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY avg_delivery_days ASC
LIMIT 10;


-- Query 5: Most Popular Payment Methods
-- How do customers prefer to pay and what is the average payment value?

SELECT 
    payment_type,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(payment_value), 2) AS total_value,
    ROUND(AVG(payment_value), 2) AS avg_payment
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY total_orders DESC;


-- Query 6: Monthly Revenue Trend
-- Is the business growing month over month?

SELECT 
    STRFTIME('%Y-%m', o.order_purchase_timestamp) AS month,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM olist_orders_dataset o
JOIN olist_order_items_dataset oi ON o.order_id = oi.order_id
WHERE o.order_purchase_timestamp IS NOT NULL
GROUP BY month
ORDER BY month ASC;


-- Query 7: Top Rated Sellers
-- Which sellers have the best ratings and highest revenue?

SELECT 
    s.seller_id,
    s.seller_city,
    s.seller_state,
    ROUND(AVG(r.review_score), 2) AS avg_rating,
    COUNT(r.review_id) AS total_reviews,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM olist_sellers_dataset s
JOIN olist_order_items_dataset oi ON s.seller_id = oi.seller_id
JOIN olist_orders_dataset o ON oi.order_id = o.order_id
JOIN olist_order_reviews_dataset r ON o.order_id = r.order_id
GROUP BY s.seller_id, s.seller_city, s.seller_state
HAVING total_reviews >= 50
ORDER BY avg_rating DESC
LIMIT 10;




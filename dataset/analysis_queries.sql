-- STEP 1 Create the Database

-- Create our project database
CREATE DATABASE IF NOT EXISTS ecommerce_db;

-- Select it
USE ecommerce_db;

-- Confirm
SELECT DATABASE();

-- Check total rows
SELECT COUNT(*) FROM ecommerce_orders;

-- Preview data
SELECT * FROM ecommerce_orders LIMIT 5;

-- Q1: Which states generate the most revenue?
SELECT 
    customer_state,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(total_value), 2) AS total_revenue,
    ROUND(AVG(total_value), 2) AS avg_order_value
FROM ecommerce_orders
GROUP BY customer_state
ORDER BY total_revenue DESC
LIMIT 10;
/** Business Insight: "São Paulo alone accounts
 for the majority of total revenue — a key market for business focus"**/
 
 -- Q2: What are the monthly sales trends?
SELECT
    order_month_year,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(total_value), 2) AS monthly_revenue
FROM ecommerce_orders
WHERE order_year IN (2017, 2018)
GROUP BY order_month_year
ORDER BY order_month_year ASC;

/**Business Insight: "Revenue grew 8x from Jan 2017 to Jan 2018,
 with a notable spike in November 2017 likely driven by Black Friday"**/
 
 
 -- Q3: Which states have fastest/slowest delivery?
SELECT
    customer_state,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(delivery_days), 1) AS avg_delivery_days,
    ROUND(MIN(delivery_days), 1) AS fastest_delivery,
    ROUND(MAX(delivery_days), 1) AS slowest_delivery
FROM ecommerce_orders
WHERE delivery_days IS NOT NULL
GROUP BY customer_state
ORDER BY avg_delivery_days ASC;

/**Business Insight: "Delivery time increases significantly for northern/remote states — 
logistics investment needed in AM, PA, MA regions"**/


-- Q4: What is the customer satisfaction distribution?
SELECT
    review_score,
    COUNT(*) AS total_reviews,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM ecommerce_orders
WHERE review_score IS NOT NULL
GROUP BY review_score
ORDER BY review_score DESC;

/**Business Insight: "76.8% of customers rated 4-5 stars showing strong satisfaction, 
however 11.4% gave 1-star reviews worth investigating"**/

-- Q5: Best performing months ranked
SELECT
    order_year,
    order_month,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(total_value), 2) AS total_revenue,
    ROUND(AVG(review_score), 2) AS avg_satisfaction
FROM ecommerce_orders
GROUP BY order_year, order_month
ORDER BY total_revenue DESC
LIMIT 10;

/**Business Insight: "November 2017 was peak revenue month driven by Black Friday,
 while 2018 showed consistent high performance across all months"**/
 
 
 /** "Wrote 5 business SQL queries on 110K+ rows using aggregations,
 window functions, and GROUP BY to extract actionable insights"**/
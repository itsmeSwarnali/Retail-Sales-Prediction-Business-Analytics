-- =====================================================
-- Project: Rossmann Retail Sales Forecasting
-- Database: rossmann_retail
-- Purpose: Business Analysis and KPI Calculation
-- =====================================================


-- 1. Overall business KPIs

SELECT
    SUM(sales) AS total_revenue,
    SUM(customers) AS total_customer_visits,
    COUNT(DISTINCT store_id) AS total_stores,
    ROUND(AVG(sales), 2) AS avg_daily_store_sales
FROM sales
WHERE open = 1;


-- 2. Top 10 stores by total revenue

SELECT
    store_id,
    SUM(sales) AS total_revenue
FROM sales
GROUP BY store_id
ORDER BY total_revenue DESC
LIMIT 10;


-- 3. Average daily sales by promotional status

SELECT
    promo,
    ROUND(AVG(sales), 2) AS avg_daily_sales
FROM sales
WHERE open = 1
GROUP BY promo
ORDER BY promo;


-- 4. Store-level promotional performance

SELECT
    store_id,
    promo,
    ROUND(AVG(sales), 2) AS avg_daily_sales
FROM sales
WHERE open = 1
GROUP BY store_id, promo
ORDER BY store_id, promo;


-- 5. Total revenue by store type

SELECT
    st.store_type,
    SUM(s.sales) AS total_revenue
FROM sales AS s
JOIN stores AS st
    ON s.store_id = st.store_id
GROUP BY st.store_type
ORDER BY total_revenue DESC;


-- 6. Revenue per store by store type

SELECT
    st.store_type,
    COUNT(DISTINCT s.store_id) AS total_stores,
    SUM(s.sales) AS total_revenue,
    ROUND(
        SUM(s.sales)::NUMERIC /
        NULLIF(COUNT(DISTINCT s.store_id), 0), 2
    ) AS revenue_per_store
FROM sales AS s
JOIN stores AS st
    ON s.store_id = st.store_id
GROUP BY st.store_type
ORDER BY revenue_per_store DESC;


-- 7. Stores with above-average total revenue

SELECT
    store_id,
    SUM(sales) AS total_revenue
FROM sales
GROUP BY store_id
HAVING SUM(sales) > (
    SELECT AVG(total_rev)
    FROM (
        SELECT
            store_id,
            SUM(sales) AS total_rev
        FROM sales
        GROUP BY store_id
    ) AS store_revenue
)
ORDER BY total_revenue DESC;


-- 8. Monthly revenue and customer trends

SELECT
    DATE_TRUNC('month', date)::DATE AS month,
    SUM(sales) AS total_revenue,
    SUM(customers) AS total_customer_visits
FROM sales
GROUP BY DATE_TRUNC('month', date)
ORDER BY month;


-- 9. Revenue per customer visit by store

SELECT
    store_id,
    SUM(sales) AS total_revenue,
    SUM(customers) AS total_customer_visits,
    ROUND(
        SUM(sales)::NUMERIC /
        NULLIF(SUM(customers), 0), 2
    ) AS revenue_per_customer
FROM sales
GROUP BY store_id
ORDER BY revenue_per_customer DESC NULLS LAST;


-- 10. Promotional sales lift (observational)

WITH promotion_analysis AS (
    SELECT
        AVG(CASE WHEN promo = 1 THEN sales END)
            AS promo_sales,
        AVG(CASE WHEN promo = 0 THEN sales END)
            AS non_promo_sales
    FROM sales
    WHERE open = 1
)

SELECT
    ROUND(promo_sales, 2) AS avg_promo_sales,
    ROUND(non_promo_sales, 2) AS avg_non_promo_sales,
    ROUND(
        (promo_sales - non_promo_sales) * 100 /
        NULLIF(non_promo_sales, 0), 2
    ) AS promotional_lift_pct
FROM promotion_analysis;


-- 11. Rank stores by revenue within each store type

WITH store_revenue AS (
    SELECT
        st.store_type,
        s.store_id,
        SUM(s.sales) AS total_revenue
    FROM sales AS s
    JOIN stores AS st
        ON s.store_id = st.store_id
    GROUP BY st.store_type, s.store_id
)

SELECT
    store_type,
    store_id,
    total_revenue,
    RANK() OVER (
        PARTITION BY store_type
        ORDER BY total_revenue DESC
    ) AS revenue_rank
FROM store_revenue
ORDER BY store_type, revenue_rank;


-- 12. Month-over-month revenue growth

WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', date)::DATE AS month,
        SUM(sales) AS total_revenue
    FROM sales
    GROUP BY DATE_TRUNC('month', date)
),

monthly_comparison AS (
    SELECT
        month,
        total_revenue,
        LAG(total_revenue) OVER (
            ORDER BY month
        ) AS previous_month_revenue
    FROM monthly_revenue
)

SELECT
    month,
    total_revenue,
    previous_month_revenue,
    ROUND(
        (total_revenue - previous_month_revenue)
        * 100.0 /
        NULLIF(previous_month_revenue, 0), 2
    ) AS monthly_growth_pct
FROM monthly_comparison
ORDER BY month;


-- 13. Seven-day rolling average of daily revenue

WITH daily_revenue AS (
    SELECT
        date,
        SUM(sales) AS total_revenue
    FROM sales
    GROUP BY date
)

SELECT
    date,
    total_revenue,
    ROUND(
        AVG(total_revenue) OVER (
            ORDER BY date
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ), 2
    ) AS rolling_7day_avg
FROM daily_revenue
ORDER BY date;
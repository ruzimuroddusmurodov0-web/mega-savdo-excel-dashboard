
-- ==========================================
-- 1. DATA EXPLORATION & CLEANING (1 - 8)
-- ==========================================

-- 1. Show first 10 rows
SELECT *
FROM supermarket_analysis sa
LIMIT 10;


-- 2. Count total rows
SELECT COUNT(*) AS total_rows
FROM supermarket_analysis sa;


-- 3. Count total columns
SELECT COUNT(*) AS total_columns
FROM information_schema.columns c
WHERE c.table_schema = 'public'
  AND c.table_name = 'supermarket_analysis';


-- 4. Check NULL and empty values in all columns
SELECT
    COUNT(*) FILTER (WHERE NULLIF(TRIM(sa."Invoice ID"), '') IS NULL) AS invoice_id_empty,
    COUNT(*) FILTER (WHERE NULLIF(TRIM(sa."Branch"), '') IS NULL) AS branch_empty,
    COUNT(*) FILTER (WHERE NULLIF(TRIM(sa."City"), '') IS NULL) AS city_empty,
    COUNT(*) FILTER (WHERE NULLIF(TRIM(sa."Customer type"), '') IS NULL) AS customer_type_empty,
    COUNT(*) FILTER (WHERE NULLIF(TRIM(sa."Gender"), '') IS NULL) AS gender_empty,
    COUNT(*) FILTER (WHERE NULLIF(TRIM(sa."Product line"), '') IS NULL) AS product_line_empty,
    COUNT(*) FILTER (WHERE sa."Unit price" IS NULL) AS unit_price_null,
    COUNT(*) FILTER (WHERE sa."Quantity" IS NULL) AS quantity_null,
    COUNT(*) FILTER (WHERE sa."Tax 5%" IS NULL) AS tax_null,
    COUNT(*) FILTER (WHERE sa."Sales" IS NULL) AS sales_null,
    COUNT(*) FILTER (WHERE sa."Date" IS NULL) AS date_null,
    COUNT(*) FILTER (WHERE sa."Time" IS NULL) AS time_null,
    COUNT(*) FILTER (WHERE NULLIF(TRIM(sa."Payment"), '') IS NULL) AS payment_empty,
    COUNT(*) FILTER (WHERE sa."cogs" IS NULL) AS cogs_null,
    COUNT(*) FILTER (WHERE sa."gross margin percentage" IS NULL) AS margin_null,
    COUNT(*) FILTER (WHERE sa."gross income" IS NULL) AS income_null,
    COUNT(*) FILTER (WHERE sa."Rating" IS NULL) AS rating_null
FROM supermarket_analysis sa;


-- 5. Check for duplicate Invoice IDs
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT "Invoice ID") AS unique_invoices
FROM supermarket_analysis;

-- 6. Count orders by branch
SELECT
    sa."Branch" AS branch,
    COUNT(DISTINCT sa."Invoice ID") AS total_orders
FROM supermarket_analysis sa
GROUP BY sa."Branch"
ORDER BY branch ASC;


-- 7. List all unique product categories
SELECT DISTINCT
    sa."Product line" AS category
FROM supermarket_analysis sa
ORDER BY category ASC;


-- 8. List all unique payment methods
SELECT DISTINCT
    sa."Payment" AS payment_method
FROM supermarket_analysis sa
ORDER BY payment_method ASC;


-- ==========================================
-- 2. BASIC KPI & METRICS (9 - 15)
-- ==========================================

-- 9. Find highest sale amount
SELECT
    ROUND(MAX(sa."Sales")::numeric, 2) AS max_sale
FROM supermarket_analysis sa;


-- 10. Find lowest sale amount
SELECT
    ROUND(MIN(sa."Sales")::numeric, 2) AS min_sale
FROM supermarket_analysis sa;


-- 11. Calculate total sales
SELECT
    ROUND(SUM(sa."Sales")::numeric, 2) AS total_sales
FROM supermarket_analysis sa;


-- 12. Calculate total gross income
SELECT
    ROUND(SUM(sa."gross income")::numeric, 2) AS total_income
FROM supermarket_analysis sa;


-- 13. Count total orders
SELECT
    COUNT(DISTINCT sa."Invoice ID") AS total_orders
FROM supermarket_analysis sa;


-- 14. Calculate total items sold and total sales
SELECT
    SUM(sa."Quantity") AS total_items,
    ROUND(SUM(sa."Sales")::numeric, 2) AS total_sales
FROM supermarket_analysis sa;


-- 15. Calculate average sale per order
SELECT
    ROUND(AVG(sa."Sales")::numeric, 2) AS avg_sale
FROM supermarket_analysis sa;


-- ==========================================
-- 3. BRANCH & CATEGORY ANALYSIS (16 - 23)
-- ==========================================

-- 16. Total sales by branch (highest to lowest)
SELECT
    sa."Branch" AS branch,
    ROUND(SUM(sa."Sales")::numeric, 2) AS total_sales
FROM supermarket_analysis sa
GROUP BY sa."Branch"
ORDER BY total_sales DESC;


-- 17. Total sales by branch (lowest to highest)
SELECT
    sa."Branch" AS branch,
    ROUND(SUM(sa."Sales")::numeric, 2) AS total_sales
FROM supermarket_analysis sa
GROUP BY sa."Branch"
ORDER BY total_sales ASC;


-- 18. Sales share (%) of each branch
SELECT
    sa."Branch" AS branch,
    ROUND(SUM(sa."Sales")::numeric, 2) AS branch_sales,
    ROUND(SUM(SUM(sa."Sales")) OVER ()::numeric, 2) AS all_sales,
    ROUND(
        (SUM(sa."Sales") * 100.0 /
        SUM(SUM(sa."Sales")) OVER ())::numeric, 1
    ) AS sales_percent
FROM supermarket_analysis sa
GROUP BY sa."Branch"
ORDER BY sales_percent DESC;


-- 19. Orders, items sold, and sales by category
SELECT
    sa."Product line" AS category,
    COUNT(DISTINCT sa."Invoice ID") AS total_orders,
    SUM(sa."Quantity") AS total_items,
    ROUND(SUM(sa."Sales")::numeric, 2) AS total_sales
FROM supermarket_analysis sa
GROUP BY sa."Product line"
ORDER BY total_items DESC;


-- 20. Total gross income by category
SELECT
    sa."Product line" AS category,
    ROUND(SUM(sa."gross income")::numeric, 2) AS total_income
FROM supermarket_analysis sa
GROUP BY sa."Product line"
ORDER BY total_income DESC;


-- 21. Average order value by category
SELECT
    sa."Product line" AS category,
    ROUND(AVG(sa."Sales")::numeric, 2) AS avg_sale,
    ROUND(SUM(sa."Sales")::numeric, 2) AS total_sales
FROM supermarket_analysis sa
GROUP BY sa."Product line"
ORDER BY avg_sale DESC;


-- 22. Category with the most expensive product
WITH category_prices AS (
    SELECT
        sa."Product line" AS category,
        MAX(sa."Unit price") AS highest_price
    FROM supermarket_analysis sa
    GROUP BY sa."Product line"
)
SELECT
    category,
    highest_price
FROM category_prices
WHERE highest_price = (
    SELECT MAX(highest_price)
    FROM category_prices
);


-- 23. Total sales by category and branch
SELECT
    sa."Branch" AS branch,
    sa."Product line" AS category,
    ROUND(SUM(sa."Sales")::numeric, 2) AS total_sales
FROM supermarket_analysis sa
GROUP BY sa."Branch", sa."Product line"
ORDER BY branch ASC, total_sales DESC;


-- ==========================================
-- 4. CUSTOMER & PAYMENT ANALYSIS (24 - 30)
-- ==========================================

-- 24. Orders and sales by customer type
SELECT
    sa."Customer type" AS customer_type,
    COUNT(DISTINCT sa."Invoice ID") AS total_orders,
    ROUND(SUM(sa."Sales")::numeric, 2) AS total_sales
FROM supermarket_analysis sa
GROUP BY sa."Customer type"
ORDER BY total_sales DESC;


-- 25. Total sales by gender
SELECT
    sa."Gender" AS gender,
    COUNT(DISTINCT sa."Invoice ID") AS total_orders,
    ROUND(SUM(sa."Sales")::numeric, 2) AS total_sales
FROM supermarket_analysis sa
GROUP BY sa."Gender"
ORDER BY total_sales DESC;


-- 26. Average order value by customer type
SELECT
    sa."Customer type" AS customer_type,
    ROUND(AVG(sa."Sales")::numeric, 2) AS avg_sale
FROM supermarket_analysis sa
GROUP BY sa."Customer type"
ORDER BY avg_sale DESC;


-- 27. Average rating by customer type
SELECT
    sa."Customer type" AS customer_type,
    ROUND(AVG(sa."Rating")::numeric, 1) AS avg_rating
FROM supermarket_analysis sa
GROUP BY sa."Customer type"
ORDER BY avg_rating DESC;


-- 28. Most popular payment methods (by order count)
SELECT
    sa."Payment" AS payment_method,
    COUNT(DISTINCT sa."Invoice ID") AS total_orders
FROM supermarket_analysis sa
GROUP BY sa."Payment"
ORDER BY total_orders DESC;


-- 29. Total sales by payment method
SELECT
    sa."Payment" AS payment_method,
    COUNT(DISTINCT sa."Invoice ID") AS total_orders,
    ROUND(SUM(sa."Sales")::numeric, 2) AS total_sales
FROM supermarket_analysis sa
GROUP BY sa."Payment"
ORDER BY total_sales DESC;


-- 30. Average order value by payment method
SELECT
    sa."Payment" AS payment_method,
    ROUND(AVG(sa."Sales")::numeric, 2) AS avg_sale
FROM supermarket_analysis sa
GROUP BY sa."Payment"
ORDER BY avg_sale DESC;


-- ==========================================
-- 5. ADVANCED SQL: RANK, SUBQUERY & CTE (31 - 35)
-- ==========================================

-- 31. Top 3 categories by gross income
SELECT
    sa."Product line" AS category,
    COUNT(DISTINCT sa."Invoice ID") AS total_orders,
    ROUND(SUM(sa."Sales")::numeric, 2) AS total_sales,
    ROUND(SUM(sa."gross income")::numeric, 2) AS total_income
FROM supermarket_analysis sa
GROUP BY sa."Product line"
ORDER BY total_income DESC
LIMIT 3;


-- 32. Rank categories by income inside each branch
SELECT
    sa."Branch" AS branch,
    sa."Product line" AS category,
    RANK() OVER (
        PARTITION BY sa."Branch"
        ORDER BY SUM(sa."gross income") DESC
    ) AS branch_rank,
    ROUND(SUM(sa."gross income")::numeric, 2) AS total_income,
    ROUND(SUM(sa."Sales")::numeric, 2) AS total_sales
FROM supermarket_analysis sa
GROUP BY sa."Branch", sa."Product line"
ORDER BY branch ASC, branch_rank ASC;


-- 33. Find orders higher than average sale
SELECT
    sa."Invoice ID" AS invoice_id,
    sa."Branch" AS branch,
    sa."Product line" AS category,
    ROUND(sa."Sales"::numeric, 2) AS order_sale
FROM supermarket_analysis sa
WHERE sa."Sales" > (
    SELECT AVG("Sales")
    FROM supermarket_analysis
)
ORDER BY order_sale DESC;


-- 34. Find the most profitable branch using CTE
WITH branch_income AS (
    SELECT
        sa."Branch" AS branch,
        SUM(sa."gross income") AS total_income
    FROM supermarket_analysis sa
    GROUP BY sa."Branch"
)
SELECT
    branch,
    ROUND(total_income::numeric, 2) AS total_income
FROM branch_income
WHERE total_income = (
    SELECT MAX(total_income)
    FROM branch_income
);


-- 35. Find the top profitable category in each branch
WITH category_rank AS (
    SELECT
        sa."Branch" AS branch,
        sa."Product line" AS category,
        ROUND(SUM(sa."gross income")::numeric, 2) AS total_income,
        RANK() OVER (
            PARTITION BY sa."Branch"
            ORDER BY SUM(sa."gross income") DESC
        ) AS rank_num
    FROM supermarket_analysis sa
    GROUP BY sa."Branch", sa."Product line"
)
SELECT
    branch,
    category,
    total_income,
    rank_num
FROM category_rank
WHERE rank_num = 1
ORDER BY branch ASC;


-- ==========================================
-- 6. CLEAN VIEW FOR EXCEL DASHBOARD (36)
-- ==========================================

CREATE OR REPLACE VIEW v_supermarket_clean AS
SELECT DISTINCT
    TRIM(sa."Invoice ID") AS invoice_id,
    TRIM(sa."Branch") AS branch,
    TRIM(sa."Customer type") AS customer_type,
    TRIM(sa."Gender") AS gender,
    TRIM(sa."Product line") AS category,
    ROUND(sa."Unit price"::numeric, 2) AS unit_price,
    sa."Quantity" AS quantity,
    ROUND(sa."Tax 5%"::numeric, 2) AS tax_5,
    ROUND(sa."Sales"::numeric, 2) AS sales,
    sa."Date"::date AS order_date,
    sa."Time" AS order_time,
    TRIM(sa."Payment") AS payment_method,
    ROUND(sa."cogs"::numeric, 2) AS cogs,
    ROUND(sa."gross income"::numeric, 2) AS gross_income,
    ROUND(sa."Rating"::numeric, 1) AS rating
FROM supermarket_analysis sa
WHERE NULLIF(TRIM(sa."Invoice ID"), '') IS NOT NULL
  AND sa."Sales" IS NOT NULL;
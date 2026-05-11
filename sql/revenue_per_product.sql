.mode column

WITH product_revenue AS (
    SELECT 
        MAX(description) AS description,
        SUM(revenue) AS product_revenue
    FROM sales_complete
    WHERE is_cancelled = 0 
        AND is_return = 0 
        AND TRIM(description) <> "" 
        AND description = UPPER(description) 
        AND description <> "?"
    GROUP BY stock_code
),
rel_freq AS (
    SELECT 
        description,
        product_revenue,
        product_revenue * 100.0 / SUM(product_revenue) OVER () AS freq
    FROM product_revenue
)

SELECT 
    description,
    product_revenue,
    SUM(freq) OVER (ORDER BY product_revenue DESC) as cum_rel_freq
FROM rel_freq

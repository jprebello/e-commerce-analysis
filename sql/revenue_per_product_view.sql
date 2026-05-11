DROP VIEW IF EXISTS revenue_per_product;
CREATE VIEW revenue_per_product AS
SELECT 
    stock_code, 
    SUM(revenue) AS total_reveneu, 
    MAX(description) AS description
FROM sales_complete
WHERE is_cancelled = 0 
    AND is_return = 0 
    AND TRIM(description) <> "" 
    AND description = UPPER(description) 
    AND description <> "?"
GROUP BY stock_code

DROP TABLE IF EXISTS sales_complete;
CREATE TABLE sales_complete AS
SELECT *, 
    CASE
        WHEN invoice_no LIKE "C%" THEN 1
        ELSE 0
    END AS is_cancelled,
    CASE
        WHEN quantity < 0 THEN 1
        ELSE 0
    END AS is_return,
    quantity * unit_price AS revenue
FROM sales

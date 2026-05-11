WITH returns AS (
	SELECT 
	    stock_code, 
	    MAX(description) AS description,
	    SUM(quantity) * -1 AS total_returns
	FROM sales_complete
	WHERE 
	    is_return = 1 
	    AND TRIM(description) <> "" 
	    AND description = UPPER(description) 
	    AND description <> "?"
	GROUP BY stock_code
), rel_freq AS (
    SELECT *,
        total_returns * 100.0 / SUM(total_returns) OVER () AS freq
    FROM returns
)

SELECT *,
   SUM(freq) OVER (ORDER BY total_returns DESC) AS cum_rel_freq
FROM rel_freq

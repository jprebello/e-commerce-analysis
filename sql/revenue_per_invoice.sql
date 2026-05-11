WITH revenue AS (
	SELECT 
	    invoice_no, 
	    SUM(revenue) AS total_revenue
	FROM sales_complete
	WHERE is_cancelled = 0 AND is_return = 0
	GROUP BY invoice_no
	ORDER BY total_revenue DESC
), rel_freq AS (
    SELECT *,
        total_revenue * 100.0 / SUM(total_revenue) OVER () AS freq
    FROM revenue
)

SELECT *,
    SUM(freq) OVER (ORDER BY total_revenue DESC) AS cum_rel_freq
FROM rel_freq

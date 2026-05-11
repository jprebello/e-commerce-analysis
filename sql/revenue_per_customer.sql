WITH revenue AS (
	SELECT 
	    customer_id,
	    SUM(revenue) AS total_revenue 
	FROM sales_complete
	WHERE customer_id IS NOT NULL AND is_cancelled = 0 AND is_return = 0
	GROUP BY customer_id
), rel_freq AS (
    SELECT *,
        total_revenue * 100.0 / SUM(total_revenue) OVER () AS freq
    FROM revenue
)

SELECT *,
    SUM(freq) OVER (ORDER BY total_revenue DESC) AS cum_rel_freq
FROM rel_freq

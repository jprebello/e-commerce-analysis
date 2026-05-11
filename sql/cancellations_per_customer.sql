WITH cancellations AS (
	SELECT 
	    customer_id, 
	    COUNT(DISTINCT invoice_no) AS total_cancellations
	FROM sales_complete
	WHERE is_cancelled = 1 AND customer_id IS NOT NULL
	GROUP BY customer_id
), rel_freq AS (
    SELECT *,
        total_cancellations * 100.0 / SUM(total_cancellations) OVER () AS freq
    FROM cancellations 
)

SELECT *,
    SUM(freq) OVER (ORDER BY total_cancellations DESC) AS cum_rel_freq
FROM rel_freq

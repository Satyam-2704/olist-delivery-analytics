SELECT
    customer_state,
    COUNT(*) AS eligible_orders,
    SUM(CASE WHEN is_late THEN 1 ELSE 0 END) AS late_orders,
    ROUND(
        100.0 * SUM(CASE WHEN is_late THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS late_rate_pct
FROM orders
WHERE eligible_for_lateness = TRUE
GROUP BY customer_state
HAVING COUNT(*) >= 500
ORDER BY late_rate_pct DESC, eligible_orders DESC;

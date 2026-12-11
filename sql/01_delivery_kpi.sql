SELECT
    COUNT(*) AS eligible_orders,
    SUM(CASE WHEN is_late THEN 1 ELSE 0 END) AS late_orders,
    ROUND(
        100.0 * SUM(CASE WHEN is_late THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 2
    ) AS late_rate_pct
FROM orders
WHERE eligible_for_lateness = TRUE;

WITH state_metrics AS (
    SELECT
        customer_state,
        COUNT(*) AS eligible_orders,
        SUM(CASE WHEN is_late THEN 1 ELSE 0 END) AS late_orders
    FROM orders
    WHERE eligible_for_lateness = TRUE
    GROUP BY customer_state
),
state_shares AS (
    SELECT
        *,
        100.0 * late_orders
            / NULLIF(SUM(late_orders) OVER (), 0)
            AS share_of_late_orders_pct
    FROM state_metrics
)
SELECT
    customer_state,
    eligible_orders,
    late_orders,
    ROUND(share_of_late_orders_pct, 2) AS share_of_late_orders_pct
FROM state_shares
WHERE eligible_orders >= 500
ORDER BY late_orders DESC;

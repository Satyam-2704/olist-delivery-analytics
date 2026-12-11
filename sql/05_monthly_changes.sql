WITH monthly_metrics AS (
    SELECT
        purchase_month,
        COUNT(*) AS eligible_orders,
        SUM(CASE WHEN is_late THEN 1 ELSE 0 END) AS late_orders,
        100.0 * SUM(CASE WHEN is_late THEN 1 ELSE 0 END)
            / COUNT(*) AS late_rate_pct
    FROM orders
    WHERE eligible_for_lateness = TRUE
      AND purchase_month BETWEEN '2017-01' AND '2018-08'
    GROUP BY purchase_month
),
monthly_changes AS (
    SELECT
        *,
        LAG(late_rate_pct) OVER (
            ORDER BY purchase_month
        ) AS previous_month_rate
    FROM monthly_metrics
)
SELECT
    purchase_month,
    eligible_orders,
    late_orders,
    ROUND(late_rate_pct, 2) AS late_rate_pct,
    ROUND(previous_month_rate, 2) AS previous_month_rate,
    ROUND(
        late_rate_pct - previous_month_rate, 2
    ) AS change_pp
FROM monthly_changes
ORDER BY purchase_month;

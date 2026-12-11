WITH delay_groups AS (
    SELECT
        review_score,
        CASE
            WHEN delay_days <= 0 THEN 'On time'
            WHEN delay_days <= 3 THEN '1–3 days late'
            WHEN delay_days <= 7 THEN '4–7 days late'
            WHEN delay_days <= 14 THEN '8–14 days late'
            ELSE '15+ days late'
        END AS delay_group,
        CASE
            WHEN delay_days <= 0 THEN 0
            WHEN delay_days <= 3 THEN 1
            WHEN delay_days <= 7 THEN 2
            WHEN delay_days <= 14 THEN 3
            ELSE 4
        END AS group_order
    FROM orders
    WHERE eligible_for_lateness = TRUE
      AND delay_days IS NOT NULL
)
SELECT
    delay_group,
    COUNT(*) AS total_orders,
    COUNT(review_score) AS reviewed_orders,
    ROUND(AVG(review_score), 2) AS average_score,
    ROUND(
        100.0 * SUM(
            CASE WHEN review_score <= 2 THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(review_score), 0), 2
    ) AS low_rating_pct
FROM delay_groups
GROUP BY delay_group, group_order
ORDER BY group_order;

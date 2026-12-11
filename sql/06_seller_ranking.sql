WITH single_seller_map AS (
    SELECT
        order_id,
        MIN(seller_id) AS seller_id
    FROM order_items
    GROUP BY order_id
    HAVING COUNT(DISTINCT seller_id) = 1
),
seller_orders AS (
    SELECT
        o.order_id,
        o.is_late,
        s.seller_id
    FROM orders AS o
    INNER JOIN single_seller_map AS s
        ON o.order_id = s.order_id
    WHERE o.eligible_for_lateness = TRUE
)
SELECT
    seller_id,
    COUNT(*) AS eligible_orders,
    SUM(CASE WHEN is_late THEN 1 ELSE 0 END) AS late_orders,
    ROUND(
        100.0 * SUM(CASE WHEN is_late THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS late_rate_pct
FROM seller_orders
GROUP BY seller_id
HAVING COUNT(*) >= 100
ORDER BY late_orders DESC, late_rate_pct DESC, seller_id
LIMIT 10;

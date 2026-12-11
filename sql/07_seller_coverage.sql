WITH seller_counts AS (
    SELECT
        order_id,
        COUNT(DISTINCT seller_id) AS seller_count
    FROM order_items
    GROUP BY order_id
),
classified_orders AS (
    SELECT
        o.order_id,
        o.eligible_for_lateness,
        CASE
            WHEN s.order_id IS NULL THEN 'No item records'
            WHEN s.seller_count = 1 THEN 'Single seller'
            ELSE 'Multiple sellers'
        END AS seller_category
    FROM orders AS o
    LEFT JOIN seller_counts AS s
        ON o.order_id = s.order_id
)
SELECT
    seller_category,
    COUNT(*) AS total_orders,
    SUM(
        CASE WHEN eligible_for_lateness THEN 1 ELSE 0 END
    ) AS eligible_orders
FROM classified_orders
GROUP BY seller_category
ORDER BY total_orders DESC;

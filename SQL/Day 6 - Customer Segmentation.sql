
-- How many customers fall into High, Medium, and Low Value segments based on their total spending?

WITH customer_spend AS (
    SELECT
        c.customer_id,
        c.customer_name,
        c.city,
        c.state,
        SUM(oi.quantity * oi.unit_price) AS total_spend
    FROM dbo.customers c
    JOIN dbo.orders o
        ON c.customer_id = o.customer_id
    JOIN dbo.order_items oi
        ON o.order_id = oi.order_id
    WHERE o.status <> 'Cancelled'
    GROUP BY
        c.customer_id,
        c.customer_name,
        c.city,
        c.state
)

SELECT
    customer_id,
    customer_name,
    city,
    state,
    total_spend,
    CASE
        WHEN total_spend >= 100000 THEN 'High Value'
        WHEN total_spend >= 50000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM customer_spend
ORDER BY total_spend DESC;

-- Which product categories generate more than ₹10 million in revenue?

SELECT
    c.category_id,
    c.category_name,
    SUM(oi.quantity * oi.unit_price) AS revenue,
    SUM(oi.quantity) AS units_sold
FROM dbo.order_items oi
JOIN dbo.products p
    ON oi.product_id = p.product_id
JOIN dbo.categories c
    ON p.category_id = c.category_id
JOIN dbo.orders o
    ON oi.order_id = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY
    c.category_id,
    c.category_name
HAVING SUM(oi.quantity * oi.unit_price) > 10000000
ORDER BY revenue DESC;
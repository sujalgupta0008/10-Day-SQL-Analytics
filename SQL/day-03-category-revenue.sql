
-- Which product categories are driving the most revenue for our e-commerce business?

SELECT
    TOP 10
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
ORDER BY revenue DESC;
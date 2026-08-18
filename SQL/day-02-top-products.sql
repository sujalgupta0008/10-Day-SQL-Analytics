

-- Is the best-selling product actually the product making the most money?

SELECT TOP 10
    p.product_name,
    p.product_id,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM dbo.order_items oi
JOIN dbo.products p
    ON oi.product_id = p.product_id
JOIN dbo.orders o
    ON oi.order_id = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY
    p.product_id,
    p.product_name
ORDER BY revenue DESC;
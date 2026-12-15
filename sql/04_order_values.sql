-- average order value
SELECT COUNT(*) AS total_orders,
       ROUND(AVG(o.quantity * p.unit_price), 2) AS avg_order_value
FROM orders o
JOIN products p ON o.product_id = p.product_id;

-- unusually large orders (more than 15x the average)
SELECT o.order_id, o.order_date, c.customer_name, p.product_name, o.quantity,
       o.quantity * p.unit_price AS order_value
FROM orders o
JOIN products p ON o.product_id = p.product_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.quantity * p.unit_price > 15 * (
    SELECT AVG(o2.quantity * p2.unit_price)
    FROM orders o2 JOIN products p2 ON o2.product_id = p2.product_id)
ORDER BY order_value DESC;


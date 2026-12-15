SELECT strftime('%Y-%m', o.order_date) AS month,
       COUNT(*) AS orders,
       ROUND(SUM(o.quantity * p.unit_price), 2) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY month
ORDER BY month;

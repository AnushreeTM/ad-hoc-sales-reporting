SELECT c.city,
       COUNT(*) AS orders,
       ROUND(SUM(o.quantity * p.unit_price), 2) AS revenue,
       ROUND(100.0 * SUM(o.quantity * p.unit_price) /
             (SELECT SUM(o2.quantity * p2.unit_price)
              FROM orders o2 JOIN products p2 ON o2.product_id = p2.product_id), 1) AS pct_of_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.city
ORDER BY revenue DESC;

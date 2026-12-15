WITH customer_revenue AS (
    SELECT c.customer_name, c.segment, c.city,
           COUNT(*) AS orders,
           SUM(o.quantity * p.unit_price) AS revenue
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    JOIN products p ON o.product_id = p.product_id
    GROUP BY c.customer_id, c.customer_name, c.segment, c.city
)
SELECT customer_name, segment, city, orders,
       ROUND(revenue, 2) AS revenue,
       ROUND(100.0 * revenue / SUM(revenue) OVER (), 1) AS pct_of_total
FROM customer_revenue
ORDER BY revenue DESC
LIMIT 10;

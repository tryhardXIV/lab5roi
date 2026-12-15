CREATE VIEW view_orders_summary AS
SELECT o.id AS order_id, c.full_name AS customer, o.order_date, o.status,
       SUM(oi.quantity * oi.unit_price) AS total_price
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id, c.full_name, o.order_date, o.status;
SELECT * FROM view_orders_summary;

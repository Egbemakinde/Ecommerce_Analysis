SELECT customer_name, country, COUNT(orders.order_id) AS total_orders
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
GROUP BY customer_name;


SELECT category, SUM(price * order_items.quantity) AS total_sales
FROM products
JOIN order_items ON products.product_id = order_items.product_id
GROUP BY category;


SELECT payment_method, COUNT(payment_method) AS frequency
FROM orders
GROUP BY payment_method
ORDER BY frequency DESC
LIMIT 1;



SELECT customer_name, SUM(order_items.quantity * products.price) AS total_spent
FROM customers
JOIN orders on customers.customer_id = orders.customer_id
JOIN order_items ON orders.order_id = order_items.order_id
JOIN products ON order_items.product_id = products.product_id
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 5;
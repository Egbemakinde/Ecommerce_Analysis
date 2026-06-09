SELECT customer_name, SUM(order_items.quantity * products.price) AS total_spent
FROM customers
JOIN orders on customers.customer_id = orders.customer_id
JOIN order_items ON orders.order_id = order_items.order_id
JOIN products ON order_items.product_id = products.product_id
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 5;






SELECT MONTH(order_date) AS Month, sum(order_items.quantity * products.price) AS  total_sales
FROM orders
JOIN order_items on orders.order_id = order_items.order_id
JOIN products ON order_items.product_id = products.product_id
GROUP BY Month;



SELECT product_name, SUM(order_items.quantity) AS Qty_sold
FROM products
JOIN order_items ON products.product_id = order_items.product_id
GROUP BY product_name
ORDER BY Qty_sold
LIMIT 3;


SELECT country, SUM(order_items.quantity * products.price) AS total_revenue
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
JOIN order_items ON orders.order_id = order_items.order_id
JOIN products ON order_items.product_id = products.product_id
GROUP BY country;


SELECT AVG(order_total) AS Avg_total_order
FROM (
SELECT order_items.order_id, SUM(products.price * order_items.quantity) AS order_total
FROM order_items
JOIN products ON order_items.product_id = products.product_id
GROUP BY order_items.order_id)
AS summary;


SELECT customer_name,country, COUNT(orders.order_id) AS count_of_orders
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
GROUP BY customer_name
ORDER BY count_of_orders DESC;


SELECT products.product_name, (products.price * order_items.quantity) AS Revenue
FROM  products
JOIN order_items ON products.product_id = order_items.product_id
GROUP BY products.product_name
ORDER BY Revenue DESC
LIMIT 1;



SELECT customers.customer_name
FROM customers
LEFT JOIN orders ON customers.customer_id = orders.customer_id
WHERE orders.order_id IS NULL;



SELECT products.category, SUM(order_items.quantity) AS total_qty
FROM products
JOIN order_items ON products.product_id = order_items.product_id
GROUP BY products.category;


SELECT (orders.order_date), SUM(products.price * order_items.quantity) AS total_sales
FROM orders
JOIN order_items ON orders.order_id = order_items.order_id
JOIN products ON order_items.product_id = products.product_id
GROUP BY orders.order_date
ORDER BY orders.order_date;

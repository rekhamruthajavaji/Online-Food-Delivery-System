-- Top 5 Restaurants by Revenue
SELECT
r.restaurant_id,
r.restaurant_name,
SUM(o.total_amount) AS revenue
FROM Restaurants r
JOIN Orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name
ORDER BY revenue DESC
LIMIT 5;

-- Top 5 Customers by Order Count
SELECT
c.customer_id,
c.customer_name,
COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC
LIMIT 5;

-- Daily Order Report
SELECT
order_date,
COUNT(order_id) AS total_orders,
SUM(total_amount) AS revenue
FROM Orders
GROUP BY order_date;

-- Monthly Order Report
SELECT
MONTH(order_date) AS month,
COUNT(order_id) AS total_orders,
SUM(total_amount) AS revenue
FROM Orders
GROUP BY MONTH(order_date);

-- View Performance
SELECT * FROM Restaurant_Performance;
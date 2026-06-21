CREATE VIEW Restaurant_Performance AS
SELECT
r.restaurant_name,
COUNT(o.order_id) AS total_orders,
SUM(o.total_amount) AS revenue
FROM Restaurants r
JOIN Orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name;
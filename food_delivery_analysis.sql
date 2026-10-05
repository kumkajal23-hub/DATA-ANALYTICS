-- Food Delivery Data Analysis
-- Table assumed: food_delivery_orders

SELECT COUNT(*) AS total_orders,
       SUM(Net_Revenue) AS net_revenue,
       AVG(Order_Value) AS avg_order_value,
       AVG(Delivery_Time_Min) AS avg_delivery_time
FROM food_delivery_orders;

SELECT Restaurant,
       COUNT(*) AS orders,
       SUM(Net_Revenue) AS revenue,
       AVG(Order_Value) AS avg_order_value,
       AVG(Delivery_Time_Min) AS avg_delivery_time,
       AVG(Rating) AS avg_rating
FROM food_delivery_orders
GROUP BY Restaurant
ORDER BY revenue DESC;

SELECT City,
       COUNT(*) AS orders,
       SUM(Net_Revenue) AS revenue,
       AVG(Delivery_Time_Min) AS avg_delivery_time,
       SUM(CASE WHEN Order_Status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders
FROM food_delivery_orders
GROUP BY City
ORDER BY revenue DESC;

SELECT Category,
       COUNT(*) AS orders,
       AVG(Order_Value) AS avg_order_value,
       AVG(Rating) AS avg_rating
FROM food_delivery_orders
GROUP BY Category
ORDER BY orders DESC;

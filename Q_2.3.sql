-- What is the average time between two consecutive orders for the same customer Region-wise ?

SELECT r.RegionName, round(AVG(DATEDIFF(o.OrderDate, o.prev_date))) AS avg_days_between_orders
FROM (
SELECT CustomerID, OrderDate,
LAG(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate) AS prev_date
FROM Orders
) o
LEFT JOIN Customers c ON o.CustomerID = c.CustomerID
LEFT JOIN Regions r ON c.RegionID = r.RegionID
WHERE o.prev_date IS NOT NULL
GROUP BY r.RegionName;   
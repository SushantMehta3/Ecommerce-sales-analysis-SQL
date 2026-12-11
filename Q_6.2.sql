-- 	What is the overall return rate by region?

SELECT r.RegionName,
SUM(od.quantity) AS total_units_sold,
SUM(CASE WHEN o.IsReturned = 1 THEN od.quantity ELSE 0 END) AS returned_units,
ROUND((SUM(CASE WHEN o.IsReturned = 1 THEN od.quantity ELSE 0 END) * 1.0 / SUM(od.quantity)) * 100, 2) AS return_rate_percent
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Regions r ON c.RegionID = r.RegionID
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY r.RegionName
ORDER BY return_rate_percent DESC;
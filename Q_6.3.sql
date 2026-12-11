-- Which customers are making frequent returns ?

SELECT c.CustomerID, c.CustomerName, c.Email,
SUM(od.quantity) AS total_units_bought,
SUM(CASE WHEN o.IsReturned = 1 THEN od.quantity ELSE 0 END) AS units_returned,
ROUND((SUM(CASE WHEN o.IsReturned = 1 THEN od.quantity ELSE 0 END) * 1.0 / SUM(od.quantity)) * 100, 2) AS unit_return_rate
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY c.CustomerID, c.CustomerName, c.Email
ORDER BY unit_return_rate DESC;
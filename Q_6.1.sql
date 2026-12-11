-- What is the overall return rate by product category?

SELECT p.category,
SUM(od.quantity) AS total_units_sold,
SUM(CASE WHEN o.IsReturned = 1 THEN od.quantity ELSE 0 END) AS returned_units,
ROUND((SUM(CASE WHEN o.IsReturned = 1 THEN od.quantity ELSE 0 END) / SUM(od.quantity)) * 100, 2) AS return_rate_percent
FROM OrderDetails od
JOIN Products p ON od.productid = p.ProductID
JOIN Orders o ON od.orderid = o.OrderID
GROUP BY p.category
ORDER BY return_rate_percent DESC;
#What is the customer lifetime value (CLV)? Total lifetime revenue of a customer with the business !

SELECT c.CustomerID, c.CustomerName, SUM(od.Quantity * p.Price) AS CLV
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
JOIN Orderdetails od
ON o.OrderID = od.OrderID
JOIN Products p
ON od.ProductID = p.ProductID
WHERE o.IsReturned = 0
GROUP BY c.CustomerID, c.CustomerName
ORDER BY CLV DESC;
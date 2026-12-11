-- 1.5.	What is the average order value (AOV) across all orders?

SELECT AVG(OrderValue) AS AverageOrder_Value
FROM ( SELECT o.OrderID, SUM(p.Price * od.Quantity) AS OrderValue
FROM Orders AS o INNER JOIN Orderdetails AS od
ON o.OrderID = od.OrderID
INNER JOIN Products AS p
ON od.ProductID = p.ProductID
GROUP BY o.OrderID) AS OrderSummary;
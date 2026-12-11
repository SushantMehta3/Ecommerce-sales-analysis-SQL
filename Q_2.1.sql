 -- 2.1.	Who are the top 10 customers by total revenue spent?
SELECT c.CustomerID, c.CustomerName, 
coalesce(sum(p.Price * od.Quantity), 0) AS TotalSpent
FROM customers c 
LEFT JOIN orders o ON c.CustomerID = o.CustomerID 
LEFT JOIN orderdetails od ON o.OrderID = od.OrderID 
LEFT JOIN products p ON od.ProductID = p.ProductID 
GROUP BY c.CustomerID, c.CustomerName
order by TotalSpent DESC 
LIMIT 10;   
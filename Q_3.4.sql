-- Return Rate by Category ?
-- Return rate = (returns ÷ total sales) × 100

SELECT p.Category,
COUNT(o.OrderID) as Total_Orders,
SUM(CASE when o.IsReturned =1 THEN 1 Else 0 END) AS returned_orders ,
ROUND((SUM(CASE WHEN o.IsReturned = 1 THEN 1 ELSE 0 END) * 100.0) / NULLIF(COUNT(o.OrderID), 0), 2) AS Return_Rate
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
JOIN Orders o ON od.OrderID = o.OrderID
GROUP BY p.Category;
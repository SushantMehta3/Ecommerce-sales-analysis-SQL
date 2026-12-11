-- Which products have the highest return rate?
-- Return rate = (returns ÷ total sales) × 100

SELECT p.ProductID, p.ProductName, 
COUNT(o.OrderID) as Total_Orders,
SUM(CASE when o.IsReturned =1 THEN 1 Else 0 END) AS returned_orders ,
ROUND((SUM(CASE when o.IsReturned =1 THEN 1 Else 0 END) / COUNT(o.OrderID)) * 100, 2) AS  Return_rate

FROM products p
JOIN  orderdetails od ON p.ProductID = od.ProductID
JOIN orders o ON od.OrderID = o.OrderID
Group by  p.ProductID, p.ProductName
order by Return_rate DESC
 

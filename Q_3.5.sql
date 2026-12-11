-- What is the average price of products per region?

SELECT r.RegionName , AVG(p.price) AS Avg_product_Price

FROM Products p 
INNER JOIN orderdetails od  ON p.ProductID = od.ProductID
INNER JOIN orders o ON od.OrderID = o.OrderID
INNER JOIN customers c ON o.CustomerID = c.CustomerID
INNER JOIN regions r ON c.RegionID = r.RegionID 

Group by r. RegionName
Order by Avg_product_Price DESC



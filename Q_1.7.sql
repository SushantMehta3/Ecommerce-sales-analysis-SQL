-- What is the average order size by region?
SELECT r.RegionId, r.RegionName , round(avg(sub.order_size),3) AS AverageOrderSize
FROM (
SELECT od.orderid, SUM(p.Price * od.Quantity) as order_size
from orderdetails od inner join products p ON p.productid = od.ProductID
group by od.OrderID
) sub

JOIN Orders o ON sub.OrderID = o.OrderID
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Regions r ON c.RegionID = r.RegionID
GROUP BY r.RegionId, r.RegionName
ORDER BY AverageOrderSize DESC ;
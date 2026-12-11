-- Which regions have the highest order volume and which have the lowest?
-- order volume = the total number of orders placed
SELECT r.RegionName, COUNT(o.OrderID) AS OrderVolume
FROM Orders o
LEFT JOIN Customers c ON o.CustomerID = c.CustomerID
LEFT JOIN Regions r ON c.RegionID = r.RegionID
GROUP BY r.RegionName
ORDER BY OrderVolume DESC; 
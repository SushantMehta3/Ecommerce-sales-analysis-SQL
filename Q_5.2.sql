-- What is the revenue per region and how does it compare across different regions?
WITH RegionRanking AS (
SELECT r.RegionName,
SUM(od.Quantity * p.Price) AS TotalRevenue,
RANK() OVER (ORDER BY SUM(od.Quantity * p.Price) DESC) AS RevenueRank
FROM Regions r
JOIN Customers c ON r.RegionID = c.RegionID
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE o.IsReturned = 0
GROUP BY r.RegionName
)
SELECT RegionName, TotalRevenue, RevenueRank,
LAG(TotalRevenue) OVER (ORDER BY RevenueRank) AS PreviousRegionRevenue,
-- Calculating the difference between total revenue of 1st region - 2nd region  
TotalRevenue - LAG(TotalRevenue) OVER (ORDER BY RevenueRank) AS RevenueGap,
-- Calculating the gap percentage
ROUND(((TotalRevenue - LAG(TotalRevenue) OVER (ORDER BY RevenueRank)) / 
LAG(TotalRevenue) OVER (ORDER BY RevenueRank)) * 100, 2) AS RevenueGapPercentage
FROM RegionRanking
ORDER BY RevenueRank;
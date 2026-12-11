-- -- How does the average order value (AOV) change by month or week?

WITH MonthlyAOV AS (
SELECT DATE_FORMAT(o.OrderDate, '%Y-%m') AS SalesMonth,
COUNT(o.OrderId) AS OrderCount,
SUM(od.quantity * p.price) AS TotalRevenue,
ROUND(SUM(od.quantity * p.price) / COUNT(o.OrderId), 2) AS AverageOrderValue
FROM Orders o
INNER JOIN OrderDetails od ON o.OrderId = od.OrderId
INNER JOIN Products p ON od.ProductId = p.ProductId
WHERE o.IsReturned = 0
GROUP BY DATE_FORMAT(o.OrderDate, '%Y-%m')
)
SELECT SalesMonth,OrderCount,TotalRevenue,AverageOrderValue,
COALESCE(LAG(AverageOrderValue) OVER (ORDER BY SalesMonth), 0) AS PreviousMonthAOV,
ROUND(AverageOrderValue - COALESCE(LAG(AverageOrderValue) OVER (ORDER BY SalesMonth),0), 2) AS ChangeFromPreviousMonth,
ROUND(((AverageOrderValue - LAG(AverageOrderValue) OVER (ORDER BY SalesMonth)) / LAG(AverageOrderValue) OVER (ORDER BY SalesMonth)) * 100, 2 ) AS PercentChange
FROM MonthlyAOV
ORDER BY SalesMonth ASC;
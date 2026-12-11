-- 1.6.	AOV per Year / Month

SELECT OrderYear,MonthNumber,MonthName,ROUND(AVG(OrderValue),3) AS AOV
FROM ( SELECT o.OrderID, YEAR(o.OrderDate) AS OrderYear,
MONTH(o.OrderDate) AS MonthNumber, MONTHNAME(o.OrderDate) AS MonthName,
SUM(p.Price * od.Quantity) AS OrderValue
FROM Orders AS o
INNER JOIN Orderdetails AS od
ON o.OrderID = od.OrderID
INNER JOIN Products AS p
ON od.ProductID = p.ProductID
GROUP BY o.OrderID, YEAR(o.OrderDate),MONTH(o.OrderDate),MONTHNAME(o.OrderDate)
) AS OrderSummary
GROUP BY OrderYear,MonthNumber,MonthName
ORDER BY OrderYear,MonthNumber;
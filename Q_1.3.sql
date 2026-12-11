-- Total Revenue per Year
SELECT Year(or1.OrderDate) AS TotalRev_Year, sum(p.Price * o.Quantity) as RevenueExReturns from products as p
LEFT JOIN orderdetails as o 
ON p.ProductID = o.ProductID 
LEFT JOIN orders or1
On o.OrderID = or1.OrderID
WHERE or1.IsReturned = 0
Group By TotalRev_Year

-- Total Revenue per Year with per Month
SELECT Year(or1.OrderDate) AS TotalRev_Year, monthname(or1.OrderDate) as Month_name, month(or1.OrderDate) AS MonthNumber, sum(p.Price * o.Quantity) as RevenueExReturns from products as p
LEFT JOIN orderdetails as o 
ON p.ProductID = o.ProductID 
LEFT JOIN orders or1
On o.OrderID = or1.OrderID
WHERE or1.IsReturned = 0
Group By TotalRev_Year,MonthNumber, Month_name
ORDER BY TotalRev_Year,MonthNumber
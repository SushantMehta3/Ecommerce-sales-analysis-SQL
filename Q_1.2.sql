-- 1.2.	Revenue Excluding Returned Orders

SELECT sum(p.Price * o.Quantity) as RevenueExReturns from products as p
LEFT JOIN orderdetails as o 
ON p.ProductID = o.ProductID 
LEFT JOIN orders or1
On o.OrderID = or1.OrderID
WHERE or1.IsReturned = 0 
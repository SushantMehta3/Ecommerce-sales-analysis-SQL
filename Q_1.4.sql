-- 1.4.	Revenue by Product / Category
-- (including returned orders)
SELECT  p.Category,p.ProductName, sum(p.Price * o.Quantity) as RevenueProd_category from products as p
LEFT JOIN orderdetails as o 
ON p.ProductID = o.ProductID 
group by p.Category, p.ProductName
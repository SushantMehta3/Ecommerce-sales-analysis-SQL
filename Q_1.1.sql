-- 1.1.	What is the total revenue generated over the entire period?
SELECT sum(p.Price * od.Quantity) as TotalRevenue from products as p
INNER JOIN orderdetails as od 
ON p.ProductID = od.ProductID

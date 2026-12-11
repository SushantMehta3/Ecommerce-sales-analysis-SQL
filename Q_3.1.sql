-- What are the top 10 most sold products (by quantity)?

SELECT p.ProductName, p.ProductID, SUM(o.Quantity) AS total_quantity_sold
FROM products p
JOIN  orderdetails o ON o.ProductID = p.ProductID
GROUP BY p.ProductName, p.ProductID
ORDER BY total_quantity_sold DESC
LIMIT 10
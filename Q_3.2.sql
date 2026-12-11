-- What are the top 10 most sold products (by revenue)?

SELECT p.ProductName, p.ProductID, SUM(p.Price * o.Quantity) as revenue, SUM(o.Quantity) AS total_quantity_sold

FROM products p JOIN orderdetails o
ON p.productID = o.productID
Group by p.ProductID, p.ProductName
order by revenue desc
LIMIT 10

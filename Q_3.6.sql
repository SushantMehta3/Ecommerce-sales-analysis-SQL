-- What is the sales trend for each product category?
 
SELECT p.category,
year(o.orderdate) as sales_year,
monthname(o.OrderDate) AS sales_month,
SUM(od.quantity * p.price) AS total_sales
FROM Products p
JOIN Orderdetails od ON p.Productid = od.productid
JOIN Orders o ON od.orderid = o.Orderid
GROUP BY p.category, year(o.orderdate), monthname(o.OrderDate) 
ORDER BY sales_year, sales_month, total_sales DESC;
 
/* SELECT p.category,
monthname(o.OrderDate) as Sales_month,
SUM(p.price * od.quantity) as total_sales 
FROM Products p
INNER JOIN orderdetails od ON p.ProductID = od.ProductID
INNER JOIN orders o ON od.OrderID = o.OrderID
GROUP BY p.category, monthname(o.OrderDate)
ORDER BY p.category, Sales_month */

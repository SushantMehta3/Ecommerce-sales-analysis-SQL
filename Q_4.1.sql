-- What are the monthly sales trends over the past year
-- OVER THE PAST YEAR ( for last 12 months )

WITH Monthly_change AS (
SELECT 
DATE_FORMAT(o.OrderDate, '%Y-%m') AS sales_period,
SUM(od.quantity * p.price) AS monthly_total_sales
FROM Products p
JOIN Orderdetails od ON p.Productid = od.productid
JOIN Orders o ON od.orderid = o.Orderid
GROUP BY DATE_FORMAT(o.OrderDate, '%Y-%m')
ORDER BY sales_period DESC
LIMIT 12
)
SELECT sales_period,monthly_total_sales,
LAG(monthly_total_sales) OVER (ORDER BY sales_period) AS previous_month_sales,
monthly_total_sales - LAG(monthly_total_sales) OVER (ORDER BY sales_period)AS ChangeFromPreviousMonth,
ROUND(((monthly_total_sales - LAG(monthly_total_sales) OVER (ORDER BY sales_period)) / LAG(monthly_total_sales) OVER (ORDER BY sales_period)) * 100, 2 ) AS PercentChange
FROM Monthly_change
ORDER BY sales_period ;
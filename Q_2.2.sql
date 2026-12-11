-- 2.2.	What is the repeat customer rate?

SELECT COUNT(distinct CustomerID) AS TotalCustomers,
-- COUNT(CASE WHEN order_count > 1 THEN 1 END) AS RepeatCustomers,
COUNT(CASE WHEN order_count > 1 THEN 1 END) * 100.0 / COUNT(distinct CustomerID) AS RepeatCustomerRate

FROM (
SELECT c.CustomerID,c.CustomerName, count(o.OrderID) as order_count
FROM customers c 
LEFT JOIN orders o ON c.CustomerID = o.CustomerID 
GROUP BY c.customerID , c.customerName
) sub ;
-- Repeat Customer Rate = (Number of customers who purchased more than once ÷ Total unique customers) × 100 
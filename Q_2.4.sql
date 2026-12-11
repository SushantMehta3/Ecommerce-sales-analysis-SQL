-- 2.4.	Customer Segment (based on total spend) Platinum: Total Spend > 1500,Gold: 1000–1500,Silver: 500–999,Bronze: < 500

SELECT CustomerID, CustomerName, TotalSpent,
    CASE
        WHEN TotalSpent > 1500 THEN 'Platinum'
        WHEN TotalSpent BETWEEN 1000 AND 1500 THEN 'Gold'
        WHEN TotalSpent BETWEEN 500 AND 999 THEN 'Silver'
        ELSE 'Bronze'
    END AS Customer_Segment
FROM (
    SELECT c.CustomerID, c.CustomerName, COALESCE(SUM(p.Price * od.Quantity), 0) AS TotalSpent
    FROM customers c 
    LEFT JOIN orders o ON c.CustomerID = o.CustomerID 
    LEFT JOIN orderdetails od ON o.OrderID = od.OrderID 
    LEFT JOIN products p ON od.ProductID = p.ProductID 
    GROUP BY c.CustomerID, c.CustomerName
) sub
-- ORDER BY TotalSpent DESC;   
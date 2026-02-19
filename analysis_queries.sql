SELECT 
    FORMAT(order_date, 'yyyy-MM') AS Month,
    SUM(revenue) AS Total_Revenue
FROM [dbo].[orders (1)]
GROUP BY FORMAT(order_date, 'yyyy-MM')
ORDER BY Month;
SELECT TOP 5
    p.product_name,
    SUM(o.revenue) AS Total_Revenue
FROM [dbo].[orders (1)] o
JOIN [dbo].[products (1)] p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY Total_Revenue DESC;
SELECT 
    c.customer_id,
    c.customer_name
FROM [dbo].[customers (1)] c
LEFT JOIN [dbo].[orders (1)] o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
SELECT 
    AVG(revenue) AS Avg_Revenue_Per_Order
FROM [dbo].[orders (1)];
SELECT 
    c.region,
    SUM(o.revenue) AS Total_Revenue
FROM  [dbo].[orders (1)] o
JOIN [dbo].[customers (1)] c ON o.customer_id = c.customer_id
GROUP BY c.region
ORDER BY Total_Revenue DESC;
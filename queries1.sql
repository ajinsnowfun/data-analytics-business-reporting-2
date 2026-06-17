-- Query 1: INNER JOIN
SELECT 
  o.Order_ID,
  o.Order_Date,
  c.Customer_Name,
  c.Region,
  o.Category,
  o.Sales,
  o.Profit
FROM orders o
INNER JOIN customer c
ON o.Customer_ID = c.Customer_ID
LIMIT 10;

-- Query 2: Total Sales by Region
SELECT 
  c.Region,
  ROUND(SUM(o.Sales), 2) AS Total_Sales
FROM orders o
JOIN customer c
ON o.Customer_ID = c.Customer_ID
GROUP BY c.Region
ORDER BY Total_Sales DESC;

-- Query 3: Profit Margin by Category
SELECT 
  Category,
  ROUND(SUM(Profit)/SUM(Sales)*100, 2) 
  AS Profit_Margin_Percent
FROM orders
GROUP BY Category;

-- Query 4: Monthly Sales Trend
SELECT 
  substr(Order_Date, 4, 2) AS Month,
  ROUND(SUM(Sales), 2) AS Monthly_Sales
FROM orders
GROUP BY Month
ORDER BY Month;

-- Query 5: Top 5 Customers by Revenue
SELECT 
  c.Customer_Name,
  ROUND(SUM(o.Sales), 2) AS Total_Revenue
FROM orders o
JOIN customer c
ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_Name
ORDER BY Total_Revenue
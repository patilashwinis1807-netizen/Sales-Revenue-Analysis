-- Sales & Revenue Analysis Project
CREATE DATABASE IF NOT EXISTS sales_analytics;
USE sales_analytics;

-- Import sales_dataset.csv into a table named sales_data using MySQL Workbench Table Data Import Wizard.
-- Example table structure:
CREATE TABLE IF NOT EXISTS sales_data (
  Order_ID VARCHAR(20) PRIMARY KEY,
  Order_Date DATE,
  Customer_ID VARCHAR(20),
  Region VARCHAR(30),
  State VARCHAR(50),
  City VARCHAR(50),
  Category VARCHAR(40),
  Product VARCHAR(50),
  Quantity INT,
  Unit_Price DECIMAL(12,2),
  Discount DECIMAL(5,2),
  Sales DECIMAL(14,2),
  Cost DECIMAL(14,2),
  Profit DECIMAL(14,2),
  Year INT,
  Month VARCHAR(10),
  Year_Month VARCHAR(7),
  Profit_Margin DECIMAL(10,4)
);

-- 1. Overall KPIs
SELECT SUM(Sales) AS Total_Sales, SUM(Profit) AS Total_Profit,
       COUNT(DISTINCT Order_ID) AS Total_Orders,
       COUNT(DISTINCT Customer_ID) AS Total_Customers,
       SUM(Profit)/NULLIF(SUM(Sales),0) AS Profit_Margin
FROM sales_data;

-- 2. Monthly sales and profit trend
SELECT Year_Month, SUM(Sales) AS Monthly_Sales, SUM(Profit) AS Monthly_Profit
FROM sales_data GROUP BY Year_Month ORDER BY Year_Month;

-- 3. Sales by region
SELECT Region, SUM(Sales) AS Total_Sales, SUM(Profit) AS Total_Profit
FROM sales_data GROUP BY Region ORDER BY Total_Sales DESC;

-- 4. Top 10 products by revenue
SELECT Product, SUM(Sales) AS Revenue
FROM sales_data GROUP BY Product ORDER BY Revenue DESC LIMIT 10;

-- 5. Category profitability
SELECT Category, SUM(Sales) AS Sales, SUM(Profit) AS Profit,
       ROUND(SUM(Profit)/NULLIF(SUM(Sales),0)*100,2) AS Profit_Margin_Percent
FROM sales_data GROUP BY Category ORDER BY Profit DESC;

-- 6. Top 10 cities by sales
SELECT City, SUM(Sales) AS Sales
FROM sales_data GROUP BY City ORDER BY Sales DESC LIMIT 10;

-- 7. Average order value
SELECT SUM(Sales)/NULLIF(COUNT(DISTINCT Order_ID),0) AS Average_Order_Value
FROM sales_data;

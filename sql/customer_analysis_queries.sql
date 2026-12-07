/*
PROJECT: Customer Segmentation and Behaviour Analysis
DATABASE: customer_analysis
PURPOSE: Database setup, data loading, validation, customer analysis,
         advanced SQL practice, business challenges, and JOIN practice.

IMPORTANT NOTES
1. Run the database/table creation and data-loading sections only when setting
   up the database or reloading the dataset.
2. The CSV path in LOAD DATA LOCAL INFILE is specific to the original computer.
   Change it if the file is stored in a different location.
3. The staging table is used to preserve missing values and safely insert
   customer records into the main table.
4. The duplicate LOAD DATA command from the original file has been removed.
   Loading the same CSV twice into the staging table can cause duplicate-key
   errors because ID is the primary key.
5. The education_targets table and its sample targets are for the JOIN exercise.
*/

-- ============================================================
-- SECTION 1: DATABASE SETUP
-- ============================================================

-- Create the project database.
CREATE DATABASE IF NOT EXISTS customer_analysis;

-- Select the project database.
USE customer_analysis;

-- Check which database is currently selected.
SELECT DATABASE();


-- ============================================================
-- SECTION 2: MAIN CUSTOMER TABLE CREATION
-- ============================================================

-- Create the main customer table with the imported and engineered columns.
CREATE TABLE IF NOT EXISTS customers (
    ID INT PRIMARY KEY,
    Year_Birth INT,
    Education VARCHAR(50),
    Marital_Status VARCHAR(50),
    Income DECIMAL(12,2),
    Kidhome INT,
    Teenhome INT,
    Recency INT,
    MntWines INT,
    MntFruits INT,
    MntMeatProducts INT,
    MntFishProducts INT,
    MntSweetProducts INT,
    MntGoldProds INT,
    NumDealsPurchases INT,
    NumWebPurchases INT,
    NumCatalogPurchases INT,
    NumStorePurchases INT,
    NumWebVisitsMonth INT,
    Age INT,
    Age_Cleaned DECIMAL(5,2),
    Income_Cleaned DECIMAL(12,2),
    Total_Spending DECIMAL(12,2),
    Total_Purchases INT,
    Total_Children INT,
    Total_Campaigns_Accepted INT,
    Response INT,
    Cluster INT,
    Segment VARCHAR(100),
    Purchase_Cluster INT,
    Purchase_Segment VARCHAR(100)
);

-- Display all tables in the selected database.
SHOW TABLES;

-- Inspect the structure and data types of the customer table.
DESCRIBE customers;


-- ============================================================
-- SECTION 3: STAGING TABLE AND CSV DATA IMPORT
-- ============================================================

-- Create a staging table with the same structure as the main table.
CREATE TABLE IF NOT EXISTS customers_staging LIKE customers;

-- Check whether local file loading is enabled on the MySQL server.
SHOW VARIABLES LIKE 'local_infile';

-- Enable local file loading for the current MySQL server runtime.
-- This may require administrator privileges and may reset after a restart.
SET GLOBAL local_infile = 1;

-- Confirm that local file loading is enabled.
SHOW VARIABLES LIKE 'local_infile';

-- Select the project database before importing data.
USE customer_analysis;

-- Empty the staging table before a fresh import.
-- Run this only when you intend to reload the staging data.
TRUNCATE TABLE customers_staging;

-- Import the prepared CSV file into the staging table.
-- Update this file path if the CSV is stored elsewhere.
LOAD DATA LOCAL INFILE
'C:/Users/mubas/OneDrive/Documents/Customer_Segmentation_Analysis/notebooks/customer_segmentation_sql_fixed.csv'
INTO TABLE customers_staging
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    ID, Year_Birth, Education, Marital_Status, Income,
    Kidhome, Teenhome, Recency, MntWines, MntFruits,
    MntMeatProducts, MntFishProducts, MntSweetProducts,
    MntGoldProds, NumDealsPurchases, NumWebPurchases,
    NumCatalogPurchases, NumStorePurchases, NumWebVisitsMonth,
    Age, Age_Cleaned, Income_Cleaned, Total_Spending,
    Total_Purchases, Total_Children, Total_Campaigns_Accepted,
    Response, Cluster, Segment, Purchase_Cluster, Purchase_Segment
);

-- Verify the number of rows imported into the staging table.
SELECT COUNT(*) AS total_staging_records
FROM customers_staging;

-- Check unique customer IDs and missing values in important columns.
SELECT
    COUNT(DISTINCT ID) AS unique_customers,
    COUNT(*) - COUNT(Income) AS missing_income,
    COUNT(*) - COUNT(Age_Cleaned) AS missing_cleaned_age,
    COUNT(*) - COUNT(Income_Cleaned) AS missing_cleaned_income
FROM customers_staging;


-- ============================================================
-- SECTION 4: INSERT STAGING DATA INTO THE MAIN TABLE
-- ============================================================

-- Insert only customer IDs that do not already exist in the main table.
-- This avoids duplicate primary-key errors if some records are already present.
START TRANSACTION;

INSERT INTO customers
SELECT s.*
FROM customers_staging s
LEFT JOIN customers c
    ON s.ID = c.ID
WHERE c.ID IS NULL;

-- Verify total and unique customer counts before committing.
SELECT
    COUNT(*) AS total_customers,
    COUNT(DISTINCT ID) AS unique_customers
FROM customers;

-- Commit the insert after checking the result.
COMMIT;

-- Confirm the final number of records in the main customer table.
SELECT COUNT(*) AS total_customers
FROM customers;


-- ============================================================
-- SECTION 5: INITIAL DATA VALIDATION AND INSPECTION
-- ============================================================

-- Inspect the structure of the final customer table.
DESCRIBE customers;

-- Preview the first 10 customer records.
SELECT *
FROM customers
LIMIT 10;

-- Count all customer records.
SELECT COUNT(*) AS total_customers
FROM customers;

-- Display all customer records in customer ID order.
SELECT *
FROM customers
ORDER BY ID;

-- Check the first ID, last ID, and number of unique customer IDs.
SELECT
    MIN(ID) AS first_customer_id,
    MAX(ID) AS last_customer_id,
    COUNT(DISTINCT ID) AS unique_customers
FROM customers;


-- ============================================================
-- SECTION 6: BASIC SQL AND CUSTOMER DEMOGRAPHIC ANALYSIS
-- ============================================================

-- Find customers with income greater than 70,000.
-- Concepts: SELECT, WHERE, ORDER BY.
SELECT
    ID,
    Education,
    Marital_Status,
    Income,
    Total_Spending
FROM customers
WHERE Income > 70000
ORDER BY Income DESC;

-- Count customers in each education category.
-- Concepts: COUNT, GROUP BY, ORDER BY.
SELECT
    Education,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY Education
ORDER BY Customer_Count DESC;

-- Calculate average spending for each education category.
-- Concepts: AVG, ROUND, GROUP BY.
SELECT
    Education,
    COUNT(*) AS Customer_Count,
    ROUND(AVG(Total_Spending), 2) AS Average_Spending
FROM customers
GROUP BY Education
ORDER BY Average_Spending DESC;

-- Compare customer count, average spending, and total spending by marital status.
-- Concepts: COUNT, AVG, SUM, GROUP BY.
SELECT
    Marital_Status,
    COUNT(*) AS Customer_Count,
    ROUND(AVG(Total_Spending), 2) AS Average_Spending,
    ROUND(SUM(Total_Spending), 2) AS Total_Spending
FROM customers
GROUP BY Marital_Status
ORDER BY Average_Spending DESC;

-- Find customers with total spending above 1,000.
-- Concepts: WHERE, ORDER BY.
SELECT
    ID,
    Income,
    Total_Spending,
    Purchase_Segment
FROM customers
WHERE Total_Spending > 1000
ORDER BY Total_Spending DESC;

-- Count customers who accepted at least one marketing campaign.
-- Concepts: COUNT, WHERE.
SELECT COUNT(*) AS Accepted_Customers
FROM customers
WHERE Total_Campaigns_Accepted > 0;

-- Count customers whose original income value is missing.
-- Concepts: IS NULL, COUNT.
SELECT COUNT(*) AS Missing_Income_Customers
FROM customers
WHERE Income IS NULL;


-- ============================================================
-- SECTION 7: CUSTOMER PURCHASING BEHAVIOUR ANALYSIS
-- ============================================================

-- Task 113: Compare the two purchase-based customer segments.
-- Concepts: GROUP BY, COUNT, AVG, SUM.
SELECT
    Purchase_Segment,
    COUNT(*) AS Customer_Count,
    ROUND(AVG(Total_Purchases), 2) AS Average_Purchases,
    ROUND(AVG(Total_Spending), 2) AS Average_Spending,
    SUM(Total_Spending) AS Total_Spending
FROM customers
GROUP BY Purchase_Segment
ORDER BY Average_Spending DESC;

-- Task 114: Analyse campaign acceptance by education category.
-- Concepts: GROUP BY, SUM, AVG.
SELECT
    Education,
    COUNT(*) AS Total_Customers,
    SUM(Total_Campaigns_Accepted) AS Total_Campaign_Acceptances,
    ROUND(AVG(Total_Campaigns_Accepted), 2) AS Average_Acceptances
FROM customers
GROUP BY Education
ORDER BY Average_Acceptances DESC;

-- Task 115: Find the 10 customers with the highest total spending.
-- Concepts: ORDER BY, LIMIT.
SELECT
    ID,
    Education,
    Marital_Status,
    Income,
    Total_Spending,
    Total_Purchases
FROM customers
ORDER BY Total_Spending DESC
LIMIT 10;

-- Task 116: Categorise customers by income and compare their average spending.
-- Concepts: CASE WHEN, GROUP BY.
SELECT
    CASE
        WHEN Income < 30000 THEN 'Low Income'
        WHEN Income < 60000 THEN 'Middle Income'
        WHEN Income >= 60000 THEN 'High Income'
        ELSE 'Unknown'
    END AS Income_Category,
    COUNT(*) AS Customer_Count,
    ROUND(AVG(Total_Spending), 2) AS Average_Spending
FROM customers
GROUP BY Income_Category
ORDER BY Average_Spending DESC;


-- ============================================================
-- SECTION 8: ADVANCED SQL ANALYSIS
-- ============================================================

-- Task 117: Find customers whose spending is above the overall average.
-- Concept: Scalar subquery.
SELECT
    ID,
    Income,
    Total_Spending
FROM customers
WHERE Total_Spending >
    (SELECT AVG(Total_Spending) FROM customers)
ORDER BY Total_Spending DESC;

-- Task 118: Use a CTE to calculate customer segment performance.
-- Concept: Common Table Expression (CTE).
WITH Segment_Summary AS (
    SELECT
        Purchase_Segment,
        COUNT(*) AS Customer_Count,
        AVG(Total_Spending) AS Average_Spending
    FROM customers
    GROUP BY Purchase_Segment
)
SELECT
    Purchase_Segment,
    Customer_Count,
    ROUND(Average_Spending, 2) AS Average_Spending
FROM Segment_Summary
ORDER BY Average_Spending DESC;

-- Task 119: Rank the top 20 customers by total spending.
-- Concept: RANK window function.
SELECT
    ID,
    Total_Spending,
    RANK() OVER (
        ORDER BY Total_Spending DESC
    ) AS Spending_Rank
FROM customers
LIMIT 20;

-- Task 120: Rank purchase segments by average spending.
-- Concepts: CTE, DENSE_RANK window function.
WITH Segment_Summary AS (
    SELECT
        Purchase_Segment,
        AVG(Total_Spending) AS Average_Spending
    FROM customers
    GROUP BY Purchase_Segment
)
SELECT
    Purchase_Segment,
    ROUND(Average_Spending, 2) AS Average_Spending,
    DENSE_RANK() OVER (
        ORDER BY Average_Spending DESC
    ) AS Segment_Rank
FROM Segment_Summary;

-- Task 121: Compare each customer's spending with their own segment average.
-- Concept: AVG window function with PARTITION BY.
SELECT
    ID,
    Purchase_Segment,
    Total_Spending,
    ROUND(
        AVG(Total_Spending) OVER (
            PARTITION BY Purchase_Segment
        ), 2
    ) AS Segment_Average
FROM customers
LIMIT 20;


-- ============================================================
-- SECTION 9: BUSINESS ANALYSIS CHALLENGES
-- ============================================================

-- Task 122: Identify the education group contributing the highest total spending.
-- Concepts: GROUP BY, SUM, ORDER BY.
SELECT
    Education,
    COUNT(*) AS Customer_Count,
    SUM(Total_Spending) AS Total_Spending
FROM customers
GROUP BY Education
ORDER BY Total_Spending DESC;

-- Task 123: Find the marital status with the most high-frequency,
-- high-spending customers.
-- Concepts: WHERE, GROUP BY, COUNT.
SELECT
    Marital_Status,
    COUNT(*) AS Customer_Count
FROM customers
WHERE Purchase_Segment = 'High-Frequency, High-Spending Customers'
GROUP BY Marital_Status
ORDER BY Customer_Count DESC;

-- Task 124: Calculate the percentage of customers who accepted at least one campaign.
-- Concepts: CASE WHEN, SUM, aggregate calculation.
SELECT
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Total_Campaigns_Accepted > 0 THEN 1
        ELSE 0
    END) AS Accepted_Customers,
    ROUND(
        SUM(CASE
            WHEN Total_Campaigns_Accepted > 0 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Acceptance_Percentage
FROM customers;

-- Task 125: Find high-spending customers with low purchasing frequency.
-- Concepts: multiple WHERE conditions, AND, ORDER BY.
SELECT
    ID,
    Income,
    Total_Spending,
    Total_Purchases,
    Purchase_Segment
FROM customers
WHERE Total_Spending > 1000
  AND Total_Purchases < 10
ORDER BY Total_Spending DESC;


-- ============================================================
-- SECTION 10: JOIN PRACTICE
-- ============================================================

-- Create a small reference table containing example spending targets by education.
-- This table is used only for the JOIN exercise.
CREATE TABLE IF NOT EXISTS education_targets (
    Education VARCHAR(50) PRIMARY KEY,
    Target_Spending DECIMAL(10,2)
);

-- Insert or update the example spending targets.
-- ON DUPLICATE KEY UPDATE makes this statement safe to run more than once.
INSERT INTO education_targets (Education, Target_Spending) VALUES
('Graduation', 600),
('PhD', 650),
('Master', 600),
('2n Cycle', 500),
('Basic', 100)
ON DUPLICATE KEY UPDATE
    Target_Spending = VALUES(Target_Spending);

-- Task 126: Join customer data with the education spending targets.
-- Concepts: INNER JOIN, table aliases, GROUP BY.
SELECT
    c.Education,
    COUNT(*) AS Customer_Count,
    ROUND(AVG(c.Total_Spending), 2) AS Average_Spending,
    t.Target_Spending
FROM customers c
INNER JOIN education_targets t
    ON c.Education = t.Education
GROUP BY c.Education, t.Target_Spending
ORDER BY Average_Spending DESC;


-- ============================================================
-- END OF CUSTOMER SEGMENTATION AND BEHAVIOUR ANALYSIS SQL FILE
-- ============================================================

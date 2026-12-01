-- Step 6: Flattened view of the star schema for Power BI, exported to CSV with a header row.
-- Field names match the BI Report walkthrough (DollarsSold, UnitsSold, Employee, Customer, SaleDate, SaleQtr, ...).
USE adv_bikes_2014_analytical;

CREATE OR REPLACE
    VIEW `Adventure_Bikes_Analytics_2014`
    AS
    SELECT
        c.DayOfYr AS SaleDate,
        c.Years AS SaleYear,
        c.Quarter AS SaleQtr,
        c.Month AS SaleMonth,
        MONTHNAME(c.DayOfYr) AS Month,
        cu.CustomerName AS Customer,
        cu.CustomerCity,
        cu.CustomerState AS StateProvince_Name,
        CONCAT(e.EmployeeFirstName, ' ', e.EmployeeLastName) AS Employee,
        p.ProductName,
        SUBSTRING_INDEX(REPLACE(p.ProductCategory, CHAR(13), ''), CHAR(10), 1) AS ProductCategory,  -- segment 12 has several names joined by line breaks; keep the first
        s.UnitsSold,
        s.DollarSold AS DollarsSold
    FROM Sales_Facts s
    INNER JOIN Calendar_Dimensions c ON s.FullDate = c.FullDate
    INNER JOIN Customer_Dimensions cu ON s.CustomerID = cu.CustomerID
    INNER JOIN Employee_Dimensions e ON s.EmployeeID = e.EmployeeID
    INNER JOIN Product_Dimensions p ON s.ProductID = p.ProductID;

-- Header row + data. Writes to MySQL's secure_file_priv directory.
SELECT 'SaleDate','SaleYear','SaleQtr','SaleMonth','Month','Customer','CustomerCity','StateProvince_Name',
       'Employee','ProductName','ProductCategory','UnitsSold','DollarsSold'
UNION ALL
SELECT SaleDate, SaleYear, SaleQtr, SaleMonth, Month, Customer, CustomerCity, StateProvince_Name,
       Employee, ProductName, ProductCategory, UnitsSold, DollarsSold
FROM Adventure_Bikes_Analytics_2014
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Adventure_Bikes_Analytics_2014_csv.csv'
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n';

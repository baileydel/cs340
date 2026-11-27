-- Step 1: Create dimension and fact views in the operational DB (cs340_delkerb)
USE cs340_delkerb;

CREATE OR REPLACE
    VIEW `Customer_Dimensions`
    AS
    SELECT
        customerId,
        customer_Name AS CustomerName,
        City AS CustomerCity,
        StateProvince_Name AS CustomerState
    FROM
        cs340_delkerb.customers;

CREATE OR REPLACE
    VIEW `Product_Dimensions`
    AS
    SELECT
        products.ProductNumber AS ProductID,
        products.ProductName,
        products.ListPrice AS ProductPrice,
        segments.CategoryName AS ProductCategory
    FROM cs340_delkerb.products
    INNER JOIN cs340_delkerb.segments
    ON cs340_delkerb.products.SegmentID = cs340_delkerb.segments.SegmentID;

CREATE OR REPLACE
    VIEW `Employee_Dimensions`
    AS
    SELECT
        cs340_delkerb.employees.EmployeeID,
        cs340_delkerb.employees.FirstName AS EmployeeFirstName,
        cs340_delkerb.employees.LastName AS EmployeeLastName
    FROM
        cs340_delkerb.employees
    INNER JOIN
        cs340_delkerb.salesinvoices
    ON
        cs340_delkerb.employees.EmployeeID = cs340_delkerb.salesinvoices.SalesEmployeeID
    GROUP BY
        cs340_delkerb.employees.EmployeeID,
        cs340_delkerb.employees.FirstName,
        cs340_delkerb.employees.LastName
    HAVING
        (SUM(cs340_delkerb.salesinvoices.TotalDue) <> 0)
    ORDER BY
        cs340_delkerb.employees.EmployeeID;

CREATE OR REPLACE
    VIEW `Calendar_Dimensions`
    AS
    SELECT
        DISTINCT
        CONVERT(CONVERT(InvoiceDate, DATETIME), CHAR(23)) AS FullDate,
        DATE(InvoiceDate) AS DayOfYr,
        MONTH(InvoiceDate) AS Month,
        DAY(InvoiceDate) AS Day,
        QUARTER(InvoiceDate) AS Quarter,
        YEAR(InvoiceDate) AS Years
    FROM
        cs340_delkerb.salesinvoices
    WHERE
        YEAR(InvoiceDate) >= 2014
    ORDER BY
        DayOfYr;

CREATE OR REPLACE
    VIEW `Sales_Facts`
    AS
    SELECT
        CONVERT(CONVERT(cs340_delkerb.salesinvoices.InvoiceDate, DATETIME), CHAR(23)) AS FullDate,
        cs340_delkerb.salesinvoices.CustomerID,
        cs340_delkerb.salesinvoices.SalesEmployeeID AS EmployeeID,
        cs340_delkerb.salesinvoicedetails.ProductNumber AS ProductID,
        cs340_delkerb.salesinvoicedetails.OrderQty AS UnitsSold,
        cs340_delkerb.salesinvoicedetails.LineTotal AS DollarSold
    FROM
        cs340_delkerb.salesinvoicedetails
    INNER JOIN
        cs340_delkerb.salesinvoices
    ON
        cs340_delkerb.salesinvoicedetails.SalesInvoiceID = cs340_delkerb.salesinvoices.SalesInvoiceID
    WHERE
        (YEAR(cs340_delkerb.salesinvoices.InvoiceDate) >= 2014)
    ORDER BY
        FullDate;

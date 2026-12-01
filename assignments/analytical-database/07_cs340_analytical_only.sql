-- Step 7: Make cs340_delkerb hold ONLY the analytical (star schema) tables, then import the data.
-- The operational tables can be restored from adventurebikes2014.sql if needed.
USE cs340_delkerb;

-- 7a. Remove the dimension/fact views (their names collide with the tables we are about to create)
DROP VIEW IF EXISTS Sales_Facts, Calendar_Dimensions, Customer_Dimensions, Employee_Dimensions, Product_Dimensions;

-- 7b. Remove the operational tables
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS salesinvoicedetails, salesinvoices, customers, employees, employeeclassifications,
                     products, segments, shipmethods, termscodes, vendors;
SET FOREIGN_KEY_CHECKS = 1;

-- 7c. Create the analytical tables (same columns/types as adv_bikes_2014_analytical)
CREATE TABLE Calendar_Dimensions LIKE adv_bikes_2014_analytical.Calendar_Dimensions;
CREATE TABLE Customer_Dimensions LIKE adv_bikes_2014_analytical.Customer_Dimensions;
CREATE TABLE Employee_Dimensions LIKE adv_bikes_2014_analytical.Employee_Dimensions;
CREATE TABLE Product_Dimensions  LIKE adv_bikes_2014_analytical.Product_Dimensions;
CREATE TABLE Sales_Facts         LIKE adv_bikes_2014_analytical.Sales_Facts;

-- 7d. Import the data from the CSV exports (step 3 output)
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Calendar_Dimensions.csv'
INTO TABLE Calendar_Dimensions FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Customer_Dimensions.csv'
INTO TABLE Customer_Dimensions FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Employee_Dimensions.csv'
INTO TABLE Employee_Dimensions FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Product_Dimensions.csv'
INTO TABLE Product_Dimensions FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Sales_Facts.csv'
INTO TABLE Sales_Facts FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n';

-- 7e. Foreign keys (PKs were copied by CREATE TABLE ... LIKE; FKs are not, so add them)
ALTER TABLE Sales_Facts
    ADD FOREIGN KEY (ProductID)  REFERENCES Product_Dimensions(ProductID)   ON DELETE NO ACTION ON UPDATE NO ACTION,
    ADD FOREIGN KEY (CustomerID) REFERENCES Customer_Dimensions(CustomerID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    ADD FOREIGN KEY (EmployeeID) REFERENCES Employee_Dimensions(EmployeeID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    ADD FOREIGN KEY (FullDate)   REFERENCES Calendar_Dimensions(FullDate)   ON DELETE NO ACTION ON UPDATE NO ACTION;

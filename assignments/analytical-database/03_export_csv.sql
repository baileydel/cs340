-- Step 3: Export each view's data to CSV
-- Path is MySQL's secure_file_priv directory (INTO OUTFILE can only write there).
-- INTO OUTFILE fails if the file already exists, so delete old CSVs before re-running.
USE cs340_delkerb;

SELECT * FROM Calendar_Dimensions
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Calendar_Dimensions.csv'
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n';

SELECT * FROM Customer_Dimensions
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Customer_Dimensions.csv'
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n';

SELECT * FROM Employee_Dimensions
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Employee_Dimensions.csv'
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n';

SELECT * FROM Product_Dimensions
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Product_Dimensions.csv'
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n';

SELECT * FROM Sales_Facts
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Sales_Facts.csv'
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n';

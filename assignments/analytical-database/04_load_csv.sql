-- Step 4: Load CSV data into the analytical tables
-- Uses server-side LOAD DATA INFILE (local_infile is disabled on this server, so LOCAL won't work).
USE adv_bikes_2014_analytical;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Calendar_Dimensions.csv'
INTO TABLE Calendar_Dimensions
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Customer_Dimensions.csv'
INTO TABLE Customer_Dimensions
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Employee_Dimensions.csv'
INTO TABLE Employee_Dimensions
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Product_Dimensions.csv'
INTO TABLE Product_Dimensions
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Sales_Facts.csv'
INTO TABLE Sales_Facts
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n';

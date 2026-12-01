-- Step 2: Create the analytical DB and empty tables from the view definitions
-- (CLI alternative to phpMyAdmin "Export views as tables")
CREATE DATABASE IF NOT EXISTS adv_bikes_2014_analytical;
USE adv_bikes_2014_analytical;

DROP TABLE IF EXISTS Sales_Facts;
DROP TABLE IF EXISTS Calendar_Dimensions;
CREATE TABLE Calendar_Dimensions AS
SELECT * FROM cs340_delkerb.Calendar_Dimensions WHERE 1=0;

DROP TABLE IF EXISTS Customer_Dimensions;
CREATE TABLE Customer_Dimensions AS
SELECT * FROM cs340_delkerb.Customer_Dimensions WHERE 1=0;

DROP TABLE IF EXISTS Employee_Dimensions;
CREATE TABLE Employee_Dimensions AS
SELECT * FROM cs340_delkerb.Employee_Dimensions WHERE 1=0;

DROP TABLE IF EXISTS Product_Dimensions;
CREATE TABLE Product_Dimensions AS
SELECT * FROM cs340_delkerb.Product_Dimensions WHERE 1=0;

CREATE TABLE Sales_Facts AS
SELECT * FROM cs340_delkerb.Sales_Facts WHERE 1=0;

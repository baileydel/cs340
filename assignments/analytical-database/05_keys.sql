-- Step 5: Primary keys, foreign keys, and relationships
USE adv_bikes_2014_analytical;

ALTER TABLE `Calendar_Dimensions` ADD PRIMARY KEY(`FullDate`);
ALTER TABLE `Product_Dimensions` ADD PRIMARY KEY(`ProductID`);
ALTER TABLE `Employee_Dimensions` ADD PRIMARY KEY(`EmployeeID`);
ALTER TABLE `Customer_Dimensions` ADD PRIMARY KEY(`CustomerID`);

ALTER TABLE `Sales_Facts`
    ADD FOREIGN KEY(ProductID) REFERENCES `Product_Dimensions`(ProductID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    ADD FOREIGN KEY(CustomerID) REFERENCES `Customer_Dimensions`(CustomerID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    ADD FOREIGN KEY(EmployeeID) REFERENCES `Employee_Dimensions`(EmployeeID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    ADD FOREIGN KEY(FullDate) REFERENCES `Calendar_Dimensions`(FullDate) ON DELETE NO ACTION ON UPDATE NO ACTION;

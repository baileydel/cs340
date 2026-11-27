DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers (
    CustomerID int NOT NULL AUTO_INCREMENT,
    CustomerName varchar(50),
    AddressLine1 varchar(50),
    AddressLine2 varchar(50),
    City varchar(50),
    State varchar(50),
    PostalCode varchar(50),
    YTDPurchases decimal(19, 2),
    PRIMARY KEY (CustomerID)
);

INSERT INTO Customers (CustomerName, AddressLine1, AddressLine2, City, State, PostalCode, YTDPurchases)
VALUES 
    ('Bike World', '60025 Bollinger Canyon Road', NULL, 'San Ramon', 'California', '94583', NULL),
    ('Metro Sports', '482505 Warm Springs Blvd.', NULL, 'Fremont', 'California', '94536', NULL),
    ('Your Customer*', 'Your Address*', NULL, 'Your City*', 'Your State*', 'Your Zip*', NULL);

SELECT CustomerID, CustomerName FROM Customers WHERE PostalCode = '94536';

DROP TABLE IF EXISTS TermsCode;
CREATE TABLE TermsCode (
    TermsCodeID varchar(50) NOT NULL,
    Description varchar(50),
    PRIMARY Key (TermsCodeID)
);

INSERT INTO TermsCode (TermsCodeID, Description)
VALUES
    ('NET30', 'Payment due in 30 days.'),
    ('NET15', 'Payment due in 15 days.'),
    ('210NET30', '2% discount in 10 days Net 30');

DROP TABLE IF EXISTS Invoices;
CREATE TABLE Invoices (
    InvoiceID int NOT NULL AUTO_INCREMENT,
    CustomerID int,
    InvoiceDate datetime,
    TermsCodeID varchar(50),
    TotalDue decimal(19,2),
    PRIMARY KEY (InvoiceID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (TermsCodeID) REFERENCES TermsCode(TermsCodeID)
);

INSERT INTO Invoices (CustomerID, InvoiceDate, TotalDue, TermsCodeID)
VALUES
    (2, '2014-02-07', 2388.98, 'NET30'),
    (1, '2014-02-02', 2443.35, '210NET30'),
    (1, '2014-02-09', 8752.32, 'NET30');
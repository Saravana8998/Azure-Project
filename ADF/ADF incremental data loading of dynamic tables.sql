-- Step 1: Create tables and insert the values

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATETIME NOT NULL,
    TotalAmount DECIMAL(10, 2) NOT NULL,
    OrderStatus NVARCHAR(50) NOT NULL,
    ModifiedDate DATETIME NOT NULL, -- Used as a watermark column
);

CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY,
    OrderID INT NOT NULL,
    PaymentMethod NVARCHAR(50) NOT NULL,
    PaymentStatus NVARCHAR(50) NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    PaymentDateTime DATETIME NOT NULL, -- Used as a watermark column
);


CREATE TABLE Shipment (
    ShipmentID INT PRIMARY KEY,
    OrderID INT NOT NULL,
    DeliveryStatus NVARCHAR(50) NOT NULL,
    Carrier NVARCHAR(50),
    TrackingNumber NVARCHAR(100),
    CreatedDateTime DATETIME NOT NULL, -- Used as a watermark column
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

INSERT INTO Orders (OrderID, CustomerID, OrderDate, ModifiedDate, TotalAmount, OrderStatus)
VALUES 
(1, 101, '2025-01-01 10:00:00', '2025-01-01 12:00:00', 150.00, 'Completed'),
(2, 102, '2025-01-02 11:30:00', '2025-01-02 13:00:00', 200.00, 'Pending'),
(3, 103, '2025-01-03 15:45:00', '2025-01-03 16:00:00', 300.00, 'Completed'),
(4, 104, '2025-01-04 09:15:00', '2025-01-04 10:00:00', 400.00, 'Cancelled');


INSERT INTO Payments (PaymentID, OrderID, PaymentMethod, PaymentDateTime, PaymentStatus, Amount)
VALUES 
(1, 1, 'Credit Card', '2025-01-01 12:15:00', 'Completed', 150.00),
(2, 2, 'PayPal', '2025-01-02 13:30:00', 'Pending', 200.00),
(3, 3, 'Bank Transfer', '2025-01-03 16:15:00', 'Completed', 300.00),
(4, 4, 'Credit Card', '2025-01-04 10:30:00', 'Failed', 0.00);


INSERT INTO Shipment (ShipmentID, OrderID, CreatedDateTime, DeliveryStatus, Carrier, TrackingNumber)
VALUES 
(1, 1, '2025-01-02 09:00:00', 'Delivered', 'FedEx', 'TRK123456789'),
(2, 2, '2025-01-03 11:00:00', 'Shipped', 'UPS', 'TRK987654321'),
(3, 3, '2025-01-04 14:00:00', 'In Transit', 'DHL', 'TRK456789123');


-- Step 2: Create a table ListofTables and insert the watermark column names

CREATE TABLE ListOfTables (
    TableName NVARCHAR(100), 
    WatermarkColumn NVARCHAR(100) NOT NULL 
);

INSERT INTO ListOfTables (TableName, WatermarkColumn)
VALUES 
('Orders', 'ModifiedDate'),  
('Payments', 'PaymentDateTime'),  
('Shipment', 'CreatedDateTime');


-- Step 3: Create a Watermarktable and insert the default values


create table watermarktable
(
TableName varchar(255),
WatermarkValue datetime,
);

INSERT INTO watermarktable (TableName,WatermarkValue)
 VALUES
 ('orders','1/1/1900 12:00:00 AM'),
 ('shipment','1/1/1900 12:00:00 AM'),
 ('payments','1/1/1900 12:00:00 AM');


 -- create a custom log table

CREATE TABLE adf_pipeline_log (
    log_id        INT IDENTITY(1,1) PRIMARY KEY,
    pipeline_name VARCHAR(100),
    table_name    VARCHAR(100),
    run_id        VARCHAR(100),
    start_time    DATETIME,
    end_time      DATETIME,
    rows_copied   INT,
    status        VARCHAR(20),
    error_message VARCHAR(MAX)
);


 -- Step 4: Create a stored Procedure

CREATE PROCEDURE update_watermarkvalue 
@TableName varchar(50),
@LastModifiedtime datetime
AS

BEGIN
UPDATE watermarktable
SET WatermarkValue = @LastModifiedtime
WHERE TableName = @TableName

END;


-- Step 5: Create a Dataset for the source and sink


-- Step 6: Create a Lookup activity for list of tables


-- Step 7: Create a For each activity


-- Step 8: Lookup activity last watermark and new watermark


-- Step 9: Copy activity


-- Step 10: Stored procedure


-- Step 11: Incremental data

INSERT INTO Orders (OrderID, CustomerID, OrderDate, ModifiedDate, TotalAmount, OrderStatus)
VALUES 
(5, 105, '2025-01-05 10:00:00', '2025-01-05 12:00:00', 500.00, 'Completed'),
(6, 106, '2025-01-06 14:30:00', '2025-01-06 15:00:00', 250.00, 'Pending');  

INSERT INTO Payments (PaymentID, OrderID, PaymentMethod, PaymentDateTime, PaymentStatus, Amount)
VALUES 
(5, 5, 'Credit Card', '2025-01-05 12:15:00', 'Completed', 500.00),
(6, 6, 'PayPal', '2025-01-06 15:30:00', 'Pending', 250.00);

INSERT INTO Shipment (ShipmentID, OrderID, CreatedDateTime, DeliveryStatus, Carrier, TrackingNumber)
VALUES 
(4, 5, '2025-01-06 09:00:00', 'Shipped', 'FedEx', 'TRK654321789'),
(5, 6, '2025-01-07 11:00:00', 'In Transit', 'UPS', 'TRK321987654');

update Shipment
set DeliveryStatus='Delivered' , CreatedDateTime='2025-01-06 09:00:00.000'
where ShipmentID=2;

select * from watermarktable;

select * from adf_pipeline_log;

truncate table Orders;

drop table Orders;
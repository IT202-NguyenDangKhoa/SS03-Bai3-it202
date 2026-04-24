CREATE DATABASE baitap04_SS04
USE baitap04_SS04

CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20), 
    IsDeleted TINYINT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) 
VALUES ('Nguyễn Văn A', '2023-01-10', 500000, 'Completed');

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) 
VALUES ('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled');

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) 
VALUES ('Trần Thị B', '2023-05-20', 300000, 'Canceled');

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) 
VALUES ('Lê Văn C', '2024-01-05', 850000, 'Completed');

UPDATE ORDERS 
SET IsDeleted = 1 
WHERE Status = 'Canceled';

SELECT * FROM ORDERS 
WHERE IsDeleted = 0;

SELECT * FROM ORDERS 
WHERE Status = 'Canceled';

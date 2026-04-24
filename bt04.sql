CREATE DATABASE ss03_bt04;
USE ss03_bt04;

CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    Status VARCHAR(20),
    IsDeleted BIT DEFAULT 0
);

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status)
VALUES
('Nguyen Van A', '2023-10-10', 500000, 'Completed'),
('Tran Thi B', '2023-09-15', 300000, 'Canceled'),
('Le Van C', '2023-08-20', 700000, 'Canceled'),
('Pham Van D', '2023-07-05', 450000, 'Completed');

UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';

SELECT * 
FROM ORDERS
WHERE IsDeleted = 0;
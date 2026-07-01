-- Create database
create database DB_HomeFurniture
Use DB_HomeFurniture;
go
-------Table1 category
create table category(
CategoryID int identity(1,1) primary key,
CategoryName varchar(100) NOT NULL);
 
 -----Table 2 furniture
create table furniture(
FurnitureID int identity(1,1) primary key,
FurnitureName varchar(100) NOT NULL,
CategoryID int NOT NULL,
Price decimal(10,2),
Quantity int,
Description varchar(255),

FOREIGN KEY (CategoryID)
REFERENCES Category(CategoryID) );

-----Table3 Customer
Create table Customer (
CustomerID int identity(1,1) primary key,
CustomerName varchar(100) NOT NULL,
Phone varchar(20),
Address varchar(150) );

-------Table4 orders
create table orders(
OrderID int identity(1,1) primary key,
CustomerID int NOT NULL,
OrderDate DATE,
TotalAmount decimal(10, 2),

FOREIGN KEY (CustomerID)
REFERENCES Customer(CustomerID) );


----Table5 orderDetails
create table orderDetails (
DetailID int identity(1,1) primary key,
OrderID int NOT NULL,
FurnitureID int NOT NULL,
Quantiry int,
Price decimal(10,2),

FOREIGN KEY (OrderID)
REFERENCES orders(OrderID),

FOREIGN KEY (FurnitureID)
REFERENCES furniture(FurnitureID) );




INSERT INTO orderDetails (  OrderID, FurnitureID, Quantiry, Price)
VALUES
(1, 1, 1, 500.00),
(2, 2, 2, 120.00),
(3, 3, 3, 300.00);


INSERT INTO category(CategoryName)
VALUES
('Sofe'),
('Kuraas'),
('Miisas'),
('Sariiro'),
('Wardrobe');

INSERT INTO Customer(CustomerName, Phone, Address)
VALUES
('Ahmed Ali', '615555555', 'Mogadishu'),
('Asha Hassan', '617777777', 'Hargeisa'),
('Hassan Mohamed', '618888888', 'Bosaso');

INSERT INTO Orders(CustomerID, OrderDate, TotalAmount)
VALUES
(1, '2026-06-15', 620),
(2, '2026-06-15', 800),
(3, '2026-06-15', 300);

INSERT INTO Furniture(FurnitureName, CategoryID, Price, Quantity, Description)
VALUES
('Sofada Casriga ah', 1, 500, 10, 'Sofa raaxo leh oo guriga loogu talagalay'),
('Kursi Xafiis Raaxo', 2, 120, 20, 'Kursi xafiis oo raaxo leh'),
('Miis Cunto Qoys', 3, 300, 8, 'Miis alwaax ah oo qoyska loogu talagalay'),
('Sariir Laba Jibbaaran', 4, 800, 5, 'Sariir weyn oo raaxo leh'),
('Wardrobe Alwaax ah', 5, 450, 6, 'Wardrobe dhar lagu keydiyo');

CREATE TABLE Users
(
    UserId INT PRIMARY KEY,
    Fullname NVARCHAR(100),
    Email NVARCHAR(100),
    Password NVARCHAR(100),
    Role NVARCHAR(50)
);

INSERT INTO Users
VALUES
(12,'Anisa Salad','anisa@gmail.com','1234','Admin');

SELECT * FROM Users


select * from category

select * from furniture

select * from Customer

select * from orders

select * from orderDetails
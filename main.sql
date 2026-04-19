CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(255)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(255),
    CategoryID INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    ProductID INT,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(255)
);

CREATE TABLE OrderItems (
    OrderItemID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO Categories (CategoryID, CategoryName)
VALUES (1, 'Electronics'),
       (2, 'Clothing'),
       (3, 'Home Goods');

INSERT INTO Products (ProductID, ProductName, CategoryID)
VALUES (1, 'Smartphone', 1),
       (2, 'Laptop', 1),
       (3, 'T-Shirt', 2),
       (4, 'Coffee Table', 3),
       (5, 'TV', 1);

INSERT INTO Customers (CustomerID, CustomerName)
VALUES (1, 'John Doe'),
       (2, 'Jane Doe'),
       (3, 'Bob Smith');

INSERT INTO Orders (OrderID, CustomerID, OrderDate, ProductID)
VALUES (1, 1, '2022-01-01', 1),
       (2, 1, '2022-01-15', 2),
       (3, 2, '2022-02-01', 3),
       (4, 3, '2022-03-01', 4),
       (5, 1, '2022-04-01', 5);

INSERT INTO OrderItems (OrderItemID, OrderID, ProductID, Quantity)
VALUES (1, 1, 1, 2),
       (2, 2, 2, 1),
       (3, 3, 3, 3),
       (4, 4, 4, 1),
       (5, 5, 5, 1);

DELETE FROM Categories WHERE CategoryID = 1;

SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderItems;
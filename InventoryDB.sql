CREATE DATABASE InventoryDB;

USE InventoryDB;

CREATE TABLE Customers (
    CustomerId INT PRIMARY KEY IDENTITY(1,1) CLUSTERED,
    FirstName NVARCHAR(50) NOT NULL,
    MiddleName NVARCHAR(50) NULL,
    LastName NVARCHAR(50) NOT NULL,
    BirthDate DATE NOT NULL,
    Address NVARCHAR(100) NOT NULL,
    ContactNumber NVARCHAR(20) NOT NULL,
    EmailAddress NVARCHAR(50) NOT NULL UNIQUE CHECK (EmailAddress LIKE '%_@_%._%'),
	CreatedDate DATETIME DEFAULT GETDATE(),
	ModifiedDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE ProductCategories (
    ProductCategoryId INT PRIMARY KEY IDENTITY(1,1) CLUSTERED,
    ProductCategoryName NVARCHAR(100) NOT NULL,
	CreatedDate DATETIME DEFAULT GETDATE(),
	ModifiedDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE Products (
    ProductId INT PRIMARY KEY IDENTITY(1,1) CLUSTERED,
    ProductName NVARCHAR(100) NOT NULL,
    ProductPrice DECIMAL(18,2) NOT NULL CHECK (ProductPrice > 0),
    Stock INT NOT NULL,
    ProductCategoryId INT NOT NULL NONCLUSTERED,
    FOREIGN KEY (ProductCategoryId) REFERENCES ProductCategories(ProductCategoryId),
	CreatedDate DATETIME DEFAULT GETDATE(),
	ModifiedDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE Orders (
    OrderId INT PRIMARY KEY IDENTITY(1,1) CLUSTERED,
    OrderDate DATETIME NOT NULL,
    OrderTotal DECIMAL(18,2) NOT NULL,
    Status NVARCHAR(50) NOT NULL,
    CustomerId INT NOT NULL NONCLUSTERED,
    FOREIGN KEY (CustomerId) REFERENCES Customers(CustomerId),
	CreatedDate DATETIME DEFAULT GETDATE(),
	ModifiedDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE OrderItems (
    OrderItemId INT PRIMARY KEY IDENTITY(1,1) CLUSTERED,
    OrderId INT NOT NULL,
    ProductId INT NOT NULL,
    ProductQuantity INT NOT NULL,
    UnitPrice DECIMAL(18,2) NOT NULL,
    FOREIGN KEY (OrderId) REFERENCES Orders(OrderId),
    FOREIGN KEY (ProductId) REFERENCES Products(ProductId)
);

CREATE TABLE AuditLogs (
    AuditLogId INT PRIMARY KEY IDENTITY(1,1) CLUSTERED,
    TableName NVARCHAR(100),
    Action NVARCHAR(50),
    UserId INT,
    ActionDate DATETIME DEFAULT GETDATE()
);

-- NON-CLUSTERED INDEXES --

CREATE NONCLUSTERED INDEX IX_Customers_EmailAddress
ON Customers (EmailAddress)

CREATE NONCLUSTERED INDEX IX_Products_ProductCategoryId 
ON Products (ProductCategoryId);

CREATE NONCLUSTERED INDEX IX_Products_ProductName
ON Products (ProductName);

CREATE NONCLUSTERED INDEX IX_Orders_CustomerId 
ON Orders (CustomerId);

CREATE NONCLUSTERED INDEX IX_OrderItems_OrderId
ON OrderItems (OrderId);

CREATE NONCLUSTERED INDEX IX_OrderItems_ProductId
ON OrderItems (ProductId);

-- TRIGGERS --

CREATE TRIGGER trg_Customers_Insert
ON Customers
AFTER INSERT
AS
BEGIN
		INSERT INTO AuditLogs(TableName, Action, UserId)
		SELECT 'Customers', 'INSERT', 1
		FROM inserted;
END;

CREATE TRIGGER trg_Customers_Update
ON Customers
AFTER UPDATE
AS
BEGIN
		INSERT INTO AuditLogs(TableName, Action, UserId)
		SELECT 'Customers', 'UPDATE', 1
		FROM inserted;
END;

CREATE TRIGGER trg_Products_Insert
ON Products
AFTER INSERT
AS
BEGIN
		INSERT INTO AuditLogs(TableName, Action, UserId)
		SELECT 'Products', 'INSERT', 1
		FROM inserted;
END;

CREATE TRIGGER trg_Products_Update
ON Products
AFTER UPDATE
AS
BEGIN
		INSERT INTO AuditLogs(TableName, Action, UserId)
		SELECT 'Products', 'UPDATE', 1
		FROM inserted;
END;

CREATE TRIGGER trg_ProductCategories_Insert
ON ProductCategories
AFTER INSERT
AS
BEGIN
		INSERT INTO AuditLogs(TableName, Action, UserId)
		SELECT 'ProductCategories', 'INSERT', 1
		FROM inserted;
END;

CREATE TRIGGER trg_ProductCategories_Update
ON ProductCategories
AFTER UPDATE
AS
BEGIN
		INSERT INTO AuditLogs(TableName, Action, UserId)
		SELECT 'ProductCategories', 'UPDATE', 1
		FROM inserted;
END;

CREATE TRIGGER trg_Orders_Insert
ON Orders
AFTER INSERT
AS
BEGIN
		INSERT INTO AuditLogs(TableName, Action, UserId)
		SELECT 'Orders', 'INSERT', 1
		FROM inserted;
END;

CREATE TRIGGER trg_Orders_Update
ON Orders
AFTER UPDATE
AS
BEGIN
		INSERT INTO AuditLogs(TableName, Action, UserId)
		SELECT 'Orders', 'UPDATE', 1
		FROM inserted;
END;
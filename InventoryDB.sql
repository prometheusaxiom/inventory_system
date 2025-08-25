CREATE DATABASE InventoryDB;

USE InventoryDB;

CREATE TABLE Customers (
    CustomerId INT IDENTITY(1,1) PRIMARY KEY CLUSTERED,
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
    ProductCategoryId INT IDENTITY(1,1) PRIMARY KEY CLUSTERED,
    ProductCategoryName NVARCHAR(100) NOT NULL,
	CreatedDate DATETIME DEFAULT GETDATE(),
	ModifiedDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE Products (
    ProductId INT IDENTITY(1,1) PRIMARY KEY CLUSTERED,
    ProductName NVARCHAR(100) NOT NULL,
    ProductPrice DECIMAL(18,2) NOT NULL CHECK (ProductPrice > 0),
    Stock INT NOT NULL,
    ProductCategoryId INT NOT NULL,
    FOREIGN KEY (ProductCategoryId) REFERENCES ProductCategories(ProductCategoryId),
	CreatedDate DATETIME DEFAULT GETDATE(),
	ModifiedDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE Orders (
    OrderId INT IDENTITY(1,1) PRIMARY KEY CLUSTERED,
    OrderDate DATETIME NOT NULL,
    OrderTotal DECIMAL(18,2) NOT NULL,
    Status NVARCHAR(50) NOT NULL,
    CustomerId INT NOT NULL,
    FOREIGN KEY (CustomerId) REFERENCES Customers(CustomerId),
	CreatedDate DATETIME DEFAULT GETDATE(),
	ModifiedDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE OrderItems (
    OrderItemId INT IDENTITY(1,1) PRIMARY KEY CLUSTERED,
    OrderId INT NOT NULL,
    ProductId INT NOT NULL,
    ProductQuantity INT NOT NULL,
    UnitPrice DECIMAL(18,2) NOT NULL,
    FOREIGN KEY (OrderId) REFERENCES Orders(OrderId),
    FOREIGN KEY (ProductId) REFERENCES Products(ProductId)
);

CREATE TABLE AuditLogs (
    AuditLogId INT IDENTITY(1,1) PRIMARY KEY CLUSTERED,
    TableName NVARCHAR(100),
    Action NVARCHAR(50),
    UserId INT,
    ActionDate DATETIME DEFAULT GETDATE()
);
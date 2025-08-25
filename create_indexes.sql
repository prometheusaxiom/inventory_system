USE InventoryDB;
GO

CREATE NONCLUSTERED INDEX IX_Customers_EmailAddress
ON Customers (EmailAddress);
GO

CREATE NONCLUSTERED INDEX IX_Products_ProductCategoryId 
ON Products (ProductCategoryId);
GO

CREATE NONCLUSTERED INDEX IX_Products_ProductName
ON Products (ProductName);
GO

CREATE NONCLUSTERED INDEX IX_Orders_CustomerId 
ON Orders (CustomerId);
GO

CREATE NONCLUSTERED INDEX IX_OrderItems_OrderId
ON OrderItems (OrderId);
GO

CREATE NONCLUSTERED INDEX IX_OrderItems_ProductId
ON OrderItems (ProductId);
GO
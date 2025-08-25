USE InventoryDB
GO

CREATE TRIGGER trg_Customers_Insert
ON Customers
AFTER INSERT
AS
BEGIN
		SET NOCOUNT ON;

		INSERT INTO AuditLogs(TableName, Action, UserId)
		SELECT 'Customers', 'INSERT', 1
		FROM inserted;
END;
GO


CREATE TRIGGER trg_Customers_Update
ON Customers
AFTER UPDATE
AS
BEGIN
		SET NOCOUNT ON;

		INSERT INTO AuditLogs(TableName, Action, UserId)
		SELECT 'Customers', 'UPDATE', 1
		FROM inserted;
END;
GO

CREATE TRIGGER trg_Products_Insert
ON Products
AFTER INSERT
AS
BEGIN
		SET NOCOUNT ON;

		INSERT INTO AuditLogs(TableName, Action, UserId)
		SELECT 'Products', 'INSERT', 1
		FROM inserted;
END;
GO

CREATE TRIGGER trg_Products_Update
ON Products
AFTER UPDATE
AS
BEGIN
		SET NOCOUNT ON;

		INSERT INTO AuditLogs(TableName, Action, UserId)
		SELECT 'Products', 'UPDATE', 1
		FROM inserted;
END;
GO

CREATE TRIGGER trg_ProductCategories_Insert
ON ProductCategories
AFTER INSERT
AS
BEGIN
		SET NOCOUNT ON;

		INSERT INTO AuditLogs(TableName, Action, UserId)
		SELECT 'ProductCategories', 'INSERT', 1
		FROM inserted;
END;
GO

CREATE TRIGGER trg_ProductCategories_Update
ON ProductCategories
AFTER UPDATE
AS
BEGIN
		SET NOCOUNT ON;

		INSERT INTO AuditLogs(TableName, Action, UserId)
		SELECT 'ProductCategories', 'UPDATE', 1
		FROM inserted;
END;
GO

CREATE TRIGGER trg_Orders_Insert
ON Orders
AFTER INSERT
AS
BEGIN
		SET NOCOUNT ON;

		INSERT INTO AuditLogs(TableName, Action, UserId)
		SELECT 'Orders', 'INSERT', 1
		FROM inserted;
END;
GO

CREATE TRIGGER trg_Orders_Update
ON Orders
AFTER UPDATE
AS
BEGIN
		SET NOCOUNT ON;

		INSERT INTO AuditLogs(TableName, Action, UserId)
		SELECT 'Orders', 'UPDATE', 1
		FROM inserted;
END;
GO
USE InventoryDB
Go

CREATE PROCEDURE ValidateCustomerEmail
	@UserId INT,
    @EmailAddress NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    
    IF EXISTS (SELECT 1 FROM UserDetails WHERE EmailAddress = @EmailAddress AND UserId = @UserId)
    BEGIN
        RETURN 1;
    END
    ELSE
    BEGIN
        RETURN 0;
    END
END
Go

DECLARE @ReturnValue INT;
EXEC @ReturnValue = ValidateCustomerEmail @EmailAddress = 'markraydenm@gmail.com';
SELECT @ReturnValue as EmailExists;
Go
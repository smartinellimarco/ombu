CREATE PROCEDURE p AS
BEGIN
    IF @a = 1
        SELECT 1;
    IF @a = 1
    BEGIN
        SELECT 1;
    END
    ELSE
    BEGIN
        SELECT 2;
    END
    WHILE @a < 2
    BEGIN
        SET @a = 1;
    END
    BEGIN TRY
        SELECT 1;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END
GO

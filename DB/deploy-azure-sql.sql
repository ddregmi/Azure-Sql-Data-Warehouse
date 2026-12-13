SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO
SET XACT_ABORT ON;
GO

IF OBJECT_ID(N'dbo.Customers', N'U') IS NULL
BEGIN
	CREATE TABLE dbo.Customers
	(
		CustomerID int IDENTITY(1,1) NOT NULL,
		[Name] nvarchar(100) NOT NULL,
		Email nvarchar(255) NOT NULL,
		CONSTRAINT PK_Customers PRIMARY KEY CLUSTERED (CustomerID),
		CONSTRAINT UQ_Customers_Email UNIQUE (Email)
	);
END;
GO

;MERGE dbo.Customers WITH (HOLDLOCK) AS target
USING (VALUES
	(N'Alice Johnson', N'alice@example.com'),
	(N'Bob Smith', N'bob@example.com'),
	(N'Carol Martinez', N'carol@example.com'),
	(N'David Kim', N'david@example.com')
) AS source ([Name], Email)
ON target.Email = source.Email
WHEN NOT MATCHED THEN
	INSERT ([Name], Email)
	VALUES (source.[Name], source.Email);
GO

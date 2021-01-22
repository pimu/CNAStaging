USE PandoraProd12
GO

IF  NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'CNAStageUser')
CREATE USER [CNAStageUser] FOR LOGIN [CNAStageUser]

ALTER USER [CNAStageUser] WITH DEFAULT_SCHEMA=[obs]

EXEC sp_addrolemember N'db_accessadmin', N'CNAStageUser'

EXEC sp_addrolemember N'db_datareader', N'CNAStageUser'

EXEC sp_addrolemember N'db_datawriter', N'CNAStageUser'

EXEC sp_addrolemember N'db_ddladmin', N'CNAStageUser'

EXEC sp_addrolemember N'db_owner', N'CNAStageUser'
GO


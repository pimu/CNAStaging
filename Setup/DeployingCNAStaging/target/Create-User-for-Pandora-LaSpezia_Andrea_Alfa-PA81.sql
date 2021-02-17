USE PandoraAlfa81_Andrea
GO

IF  NOT EXISTS (SELECT * FROM sys.syslogins WHERE name = N'CNAStageUser')
CREATE LOGIN [CNAStageUser] WITH PASSWORD=N'Pandora.Staging.dbpwd', DEFAULT_DATABASE=[master], DEFAULT_LANGUAGE=[us_english], CHECK_EXPIRATION=OFF, CHECK_POLICY=OFF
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


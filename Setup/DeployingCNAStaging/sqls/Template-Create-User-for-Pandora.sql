USE {Pandora.dbname}
GO

IF  NOT EXISTS (SELECT * FROM sys.syslogins WHERE name = N'{Pandora.Staging.dbuser}')
CREATE LOGIN [CNAStageUser] WITH PASSWORD=N'Pandora.Staging.dbpwd', DEFAULT_DATABASE=[master], DEFAULT_LANGUAGE=[us_english], CHECK_EXPIRATION=OFF, CHECK_POLICY=OFF
GO

IF  NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'{Pandora.Staging.dbuser}')
CREATE USER [{Pandora.Staging.dbuser}] FOR LOGIN [{Pandora.Staging.dbuser}]

ALTER USER [{Pandora.Staging.dbuser}] WITH DEFAULT_SCHEMA=[obs]

EXEC sp_addrolemember N'db_accessadmin', N'{Pandora.Staging.dbuser}'

EXEC sp_addrolemember N'db_datareader', N'{Pandora.Staging.dbuser}'

EXEC sp_addrolemember N'db_datawriter', N'{Pandora.Staging.dbuser}'

EXEC sp_addrolemember N'db_ddladmin', N'{Pandora.Staging.dbuser}'

EXEC sp_addrolemember N'db_owner', N'{Pandora.Staging.dbuser}'
GO


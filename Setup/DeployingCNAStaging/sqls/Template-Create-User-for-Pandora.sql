USE {Pandora.dbname}
GO

IF  NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'{Pandora.dbuser}')
CREATE USER [{Pandora.dbuser}] FOR LOGIN [{Pandora.dbuser}]

ALTER USER [{Pandora.dbuser}] WITH DEFAULT_SCHEMA=[obs]

EXEC sp_addrolemember N'db_accessadmin', N'{Pandora.dbuser}'

EXEC sp_addrolemember N'db_datareader', N'{Pandora.dbuser}'

EXEC sp_addrolemember N'db_datawriter', N'{Pandora.dbuser}'

EXEC sp_addrolemember N'db_ddladmin', N'{Pandora.dbuser}'

EXEC sp_addrolemember N'db_owner', N'{Pandora.dbuser}'
GO


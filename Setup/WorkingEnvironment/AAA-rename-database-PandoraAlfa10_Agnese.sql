/* 
   preso a piene mani da  "Steps to Rename a SQL Server Database" by Ashish Kumar Mehta  [https://www.mssqltips.com/sqlservertip/1891/steps-to-rename-a-sql-server-database/]

*/

-- step 1 - rename db

USE master
GO

ALTER DATABASE PandoraAlfa10_Agnese 
SET SINGLE_USER 
WITH ROLLBACK IMMEDIATE
GO

EXEC master..sp_renamedb 'PandoraAlfa10_Agnese','PandoraAlfa10_AgneseOLD'
GO

ALTER DATABASE PandoraAlfa10_AgneseOLD
SET MULTI_USER 
GO

-- step 2 -look for filenames
USE master
GO

/* Identify Database File Names */
SELECT 
name AS [Logical Name], 
physical_name AS [DB File Path],
type_desc AS [File Type],
state_desc AS [State] 
FROM sys.master_files
WHERE database_id = DB_ID(N'PandoraAlfa10_AgneseOLD')


-- step 3 - modifiy logical names [skipped]

/* Set Database as a Single User */
ALTER DATABASE PandoraAlfa10_AgneseOLD SET SINGLE_USER WITH ROLLBACK IMMEDIATE
GO

--/* Change Logical File Names */
--ALTER DATABASE [PandoraAlfa10_AgneseOLD] MODIFY FILE (NAME=N'CoreDB', NEWNAME=N'ProductsDB')
--GO
--ALTER DATABASE [ProductsDB] MODIFY FILE (NAME=N'CoreDB_log', NEWNAME=N'ProductsDB_log')
--GO

-- step 4.1 - detach 
USE [master]
GO

--EXEC master.dbo.sp_detach_db @dbname = N'PandoraAlfa10_AgneseOLD'
--GO

ALTER DATABASE [PandoraAlfa10_AgneseOLD] SET OFFLINE
GO

USE master
GO

-- step 4.2 - detach 
/* 0 = Disabled , 1 = Enabled */
sp_configure 'show advanced options', 1
RECONFIGURE WITH OVERRIDE
GO

/* 0 = Disabled , 1 = Enabled */
sp_configure 'xp_cmdshell', 1
RECONFIGURE WITH OVERRIDE
GO

--M:\sql\PandoraAlfa10_Agnese.mdf
--T:\sql\PandoraAlfa10_Agnese_1.ldf

-- step 4.3 - rename file

/* Rename Physical Files */
USE [master]
GO

EXEC xp_cmdshell 'RENAME "M:\sql\PandoraAlfa10_Agnese.mdf" "PandoraAlfa10_AgneseOLD.mdf"'
GO

EXEC xp_cmdshell 'RENAME "T:\sql\PandoraAlfa10_Agnese_1.ldf" "PandoraAlfa10_AgneseOLD.ldf"'
GO

ALTER DATABASE [PandoraAlfa10_AgneseOLD] MODIFY FILE (NAME=N'pandora', FILENAME =N'M:\sql\PandoraAlfa10_AgneseOLD.mdf')
ALTER DATABASE [PandoraAlfa10_AgneseOLD] MODIFY FILE (NAME=N'pandora_log', FILENAME=N'T:\sql\PandoraAlfa10_AgneseOLD.ldf')


-- step 4.4 - disable xp_cmdshell
USE master
GO

/* 0 = Disabled , 1 = Enabled */
sp_configure 'xp_cmdshell', 0
RECONFIGURE WITH OVERRIDE
GO

/* 0 = Disabled , 1 = Enabled */
sp_configure 'show advanced options', 0
RECONFIGURE WITH OVERRIDE
GO


-- step 4.5 - online db and multiuser
USE [master]
GO

--CREATE DATABASE PandoraAlfa10_AgneseOLD ON 
--( FILENAME = N'M:\sql\PandoraAlfa10_Agnese.mdf' ),
--( FILENAME = N'T:\sql\PandoraAlfa10_Agnese_1.ldf' )
--FOR ATTACH
--GO

ALTER DATABASE [PandoraAlfa10_AgneseOLD] SET ONLINE
GO


ALTER DATABASE PandoraAlfa10_AgneseOLD SET MULTI_USER 
GO


-- step 4.4 - verify new filenames

USE master
GO

/* Identify Database File Names */
SELECT 
name AS [Logical Name], 
physical_name AS [DB File Path],
type_desc AS [File Type],
state_desc AS [State] 
FROM sys.master_files
WHERE database_id = DB_ID(N'PandoraAlfa10_AgneseOLD')
GO
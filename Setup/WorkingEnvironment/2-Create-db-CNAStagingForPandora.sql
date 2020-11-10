USE [master]
GO

---- su AssociativiTest
--/****** Object:  Database [CNAStagingForPandora]    Script Date: 22/01/2020 16:41:08 ******/
--CREATE DATABASE [CNAStagingForPandora]
-- CONTAINMENT = NONE
-- ON  PRIMARY 
--( NAME = N'CNAStaging', FILENAME = N'M:\SQL\CNAStagingForPandora.mdf' , SIZE = 1048576KB , MAXSIZE = UNLIMITED, FILEGROWTH = 10240KB )
-- LOG ON 
--( NAME = N'CNAStaging_log', FILENAME = N'T:\SQL\CNAStagingForPandora.ldf' , SIZE = 102400KB , MAXSIZE = 33554432KB , FILEGROWTH = 10%)
--GO

-- su SIXDB1
CREATE DATABASE [CNAStagingForPandora]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'CNAStaging', FILENAME = N'M:\CNAStaging\CNAStagingForPandora.mdf' , SIZE = 1048576KB , MAXSIZE = UNLIMITED, FILEGROWTH = 10240KB )
 LOG ON 
( NAME = N'CNAStaging_log', FILENAME = N'T:\CNAStaging\CNAStagingForPandora.ldf' , SIZE = 102400KB , MAXSIZE = 33554432KB , FILEGROWTH = 10%)
GO

IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [CNAStagingForPandora].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO

ALTER DATABASE [CNAStagingForPandora] SET ANSI_NULL_DEFAULT OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET ANSI_NULLS OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET ANSI_PADDING OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET ANSI_WARNINGS OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET ARITHABORT OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET AUTO_CLOSE OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET AUTO_SHRINK OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET AUTO_UPDATE_STATISTICS ON 
GO

ALTER DATABASE [CNAStagingForPandora] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET CURSOR_DEFAULT  GLOBAL 
GO

ALTER DATABASE [CNAStagingForPandora] SET CONCAT_NULL_YIELDS_NULL OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET NUMERIC_ROUNDABORT OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET QUOTED_IDENTIFIER OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET RECURSIVE_TRIGGERS OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET  DISABLE_BROKER 
GO

ALTER DATABASE [CNAStagingForPandora] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET TRUSTWORTHY OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET PARAMETERIZATION SIMPLE 
GO

ALTER DATABASE [CNAStagingForPandora] SET READ_COMMITTED_SNAPSHOT OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET HONOR_BROKER_PRIORITY OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET RECOVERY SIMPLE 
GO

ALTER DATABASE [CNAStagingForPandora] SET  MULTI_USER 
GO

ALTER DATABASE [CNAStagingForPandora] SET PAGE_VERIFY CHECKSUM  
GO

ALTER DATABASE [CNAStagingForPandora] SET DB_CHAINING OFF 
GO

ALTER DATABASE [CNAStagingForPandora] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO

ALTER DATABASE [CNAStagingForPandora] SET TARGET_RECOVERY_TIME = 0 SECONDS 
GO

ALTER DATABASE [CNAStagingForPandora] SET DELAYED_DURABILITY = DISABLED 
GO

ALTER DATABASE [CNAStagingForPandora] SET  READ_WRITE 
GO



USE [CNAStagingForPandora]
GO
/****** Object:  User [SIAER\esbuser]    Script Date: 22/01/2020 16:39:49 ******/
CREATE USER [SIAER\esbuser] FOR LOGIN [SIAER\esbuser] WITH DEFAULT_SCHEMA=[dbo]
GO
--/****** Object:  User [testuser]    Script Date: 22/01/2020 16:39:50 ******/
--CREATE USER [testuser] FOR LOGIN [testuser] WITH DEFAULT_SCHEMA=[dbo]
--GO
ALTER ROLE [db_datareader] ADD MEMBER [SIAER\esbuser]
GO
ALTER ROLE [db_datawriter] ADD MEMBER [SIAER\esbuser]
GO

--ALTER ROLE [db_owner] ADD MEMBER [testuser]
--GO

/****** Object:  UserDefinedFunction [dbo].[FromNameListToPositionList]    Script Date: 22/01/2020 16:39:50 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [dbo].[FromNameListToPositionList](@CLASSE varchar(64), @colupd_nomi varchar(MAX))
RETURNS varchar(2000)
AS
begin

IF (@colupd_nomi is NULL) RETURN NULL

declare @result varchar(2000)
set @result =''
--declare @colupd_nomiparam varchar(MAX)
--set @colupd_nomiparam = '''' + REPLACE(@colupd_nomi,';',''',''') + ''''

SELECT @result = @result + cast(C.Colid-1 as varchar(12)) + ',' FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME =@CLASSE
AND C.NAME IN (SELECT [Value] FROM [dbo].[inline_split_me_with_index](@colupd_nomi,';'))
order by C.Colid

RETURN substring(@result,1,LEN(@result)-1)  

END
GO
/****** Object:  UserDefinedFunction [dbo].[inline_split_me_with_index]    Script Date: 22/01/2020 16:39:50 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Function [dbo].[inline_split_me_with_index] (@String nvarchar(MAX),@Delimiter varchar(1))
Returns @Results Table ([pos] int identity(1,1), [Value] nvarchar(MAX))
As
Begin
	--Declare @Delimiter char(1)
	--Set @Delimiter =','

	Declare @Index int
	Declare @Slice nvarchar(4000) 

	Set @Index = 1
	If @String Is NULL Return 

	While @Index != 0 Begin
		Select @Index = CharIndex(@Delimiter, @String)
		If (@Index != 0) 
		Begin
			Select @Slice = left(@String, @Index - 1)
		End else Begin
			Select @Slice = @String
		End
		Insert into @Results([Value]) Values (@Slice)
		Select @String = right(@String, Len(@String) - @Index) 

		If Len(@String) = 0 break
	End
	Return
End

GO

if (not(exists(select * from sys.sql_logins where name = 'CNAStageUser')))
CREATE LOGIN [CNAStageUser] WITH PASSWORD=N'pCNAStageUser', DEFAULT_DATABASE=[master], DEFAULT_LANGUAGE=[us_english], CHECK_EXPIRATION=OFF, CHECK_POLICY=OFF
GO


USE [CNAStagingForPandora]
GO

if (not(exists(select * from sys.sysusers where name = 'CNAStageUser')))
CREATE USER [CNAStageUser] FOR LOGIN [CNAStageUser] WITH DEFAULT_SCHEMA=[dbo]
GO


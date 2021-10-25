SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[PanTP44_GA_staging]    Script Date: 08/06/2012 16:11:12 ******/
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[PanTP44_GA_staging]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[PanTP44_GA_staging](
	[oid] [bigint] IDENTITY(1,1) NOT NULL,
	[provincia] [varchar](5) NULL,
	[ambiente] [varchar](5) NULL,
	[eventoid] [int] NULL,
	[producer] [varchar](128) NULL,
	[data_creazione] [datetime] NULL,
	[consumer] [varchar](128) NULL,
	[data_trattamento] [datetime] NULL,
	[stato] [int] NULL,
	[blob] [xml] NULL,
	[nomeevento] [varchar](32) NULL,
	[tipooperazione] [char](1) NULL,
	[data_completamento] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[oid] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]

END
GO
SET ANSI_PADDING OFF
GO

/****** Object:  Table [dbo].[PanTP44_GA_staging_pacchi]    Script Date: 08/06/2012 16:09:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[PanTP44_GA_staging_pacchi]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[PanTP44_GA_staging_pacchi](
	[OID] [bigint] NOT NULL,
	[PACCO] [varchar](6) NOT NULL,
	[DESCRIZIONE] [varchar](256) NULL,
	[STMT] [varchar](max) NULL,
	[DESCRIZIONEQUERY] [varchar](256) NULL,
	[NOMEPACCO] [varchar](32) NULL,
 CONSTRAINT [pk_oid_PanTP44_GA_staging_pacchi] PRIMARY KEY CLUSTERED 
(
	[OID] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
GO
SET ANSI_PADDING OFF
GO

/****** Object:  Table [dbo].[PanTP44_GA_staging_condizioni]    Script Date: 08/06/2012 16:09:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[PanTP44_GA_staging_condizioni]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[PanTP44_GA_staging_condizioni](
	[CLASSE] [varchar](64) NOT NULL,
	[TIPO_OPER] [char](1) NOT NULL,
	[CONDIZIONE] [varchar](max) NOT NULL
) ON [PRIMARY]
END
GO
SET ANSI_PADDING OFF
GO
/****** Object:  UserDefinedFunction [dbo].[inline_split_me_with_index]    Script Date: 08/06/2012 16:09:19 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[inline_split_me_with_index]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'
CREATE Function [dbo].[inline_split_me_with_index] (@String nvarchar(MAX),@Delimiter varchar(1))
Returns @Results Table ([pos] int identity(1,1), [Value] nvarchar(MAX))
As
Begin
	--Declare @Delimiter char(1)
	--Set @Delimiter ='',''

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

' 
END
GO
/****** Object:  UserDefinedFunction [dbo].[FromNameListToPositionList]    Script Date: 08/06/2012 16:09:19 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[FromNameListToPositionList]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'CREATE FUNCTION [dbo].[FromNameListToPositionList](@CLASSE varchar(64), @colupd_nomi varchar(MAX))
RETURNS varchar(2000)
AS
begin

IF (@colupd_nomi is NULL) RETURN NULL

declare @result varchar(2000)
set @result =''''
--declare @colupd_nomiparam varchar(MAX)
--set @colupd_nomiparam = '''''''' + REPLACE(@colupd_nomi,'';'','''''','''''') + ''''''''

SELECT @result = @result + cast(C.Colid-1 as varchar(12)) + '','' FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME =@CLASSE
AND C.NAME IN (SELECT [Value] FROM [dbo].[inline_split_me_with_index](@colupd_nomi,'';''))
order by C.Colid

RETURN substring(@result,1,LEN(@result)-1)  

END
' 
END
GO
/****** Object:  Table [dbo].[PanTP44_GA_staging_dipendenze]    Script Date: 08/06/2012 16:09:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[PanTP44_GA_staging_dipendenze]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[PanTP44_GA_staging_dipendenze](
	[OID] [bigint] IDENTITY(1,1) NOT NULL,
	[PACCO] [varchar](6) NOT NULL,
	[CLASSE] [varchar](64) NOT NULL,
	[TIPO_OPER] [char](1) NOT NULL,
	[KNR] [char](1) NOT NULL,
	[KEYQUERY] [varchar](max) NULL,
	[COLUPD_NOMI] [varchar](max) NULL,
	[COLUPD] [varchar](2000) NULL,
 CONSTRAINT [pk_oid_PanTP44_GA_staging_dipendenze] PRIMARY KEY CLUSTERED 
(
	[OID] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
GO
SET ANSI_PADDING OFF
GO

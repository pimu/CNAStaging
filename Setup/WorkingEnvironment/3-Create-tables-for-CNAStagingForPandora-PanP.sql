USE [CNAStagingForPandora]
GO

/****** Object:  Table [dbo].[PA04_staging_pacchi]    Script Date: 29/01/2020 19:03:45 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[PanP10_staging_pacchi](
	[OID] [bigint] NOT NULL,
	[PACCO] [varchar](6) NOT NULL,
	[DESCRIZIONE] [varchar](256) NULL,
	[STMT] [varchar](max) NULL,
	[DESCRIZIONEQUERY] [varchar](256) NULL,
	[NOMEPACCO] [varchar](32) NULL,
 CONSTRAINT [pk_oid_PanP10_staging_pacchi] PRIMARY KEY CLUSTERED 
(
	[OID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY],
 CONSTRAINT [unique_pacco_PanP10_staging_pacchi] UNIQUE NONCLUSTERED 
(
	[PACCO] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO


--alter table [PanP10_staging_pacchi] DROP CONSTRAINT NoDuplicateForPacco
--GO

alter table [PanP10_staging_pacchi] ADD CONSTRAINT NoDuplicateForPaccoPanP10 UNIQUE ([PACCO])
GO

CREATE TABLE [dbo].[PanP10_staging_dipendenze](
	[OID] [bigint] IDENTITY(1,1) NOT NULL,
	[PACCO] [varchar](6) NOT NULL,
	[CLASSE] [varchar](64) NOT NULL,
	[TIPO_OPER] [char](1) NOT NULL,
	[KNR] [char](1) NOT NULL,
	[KEYQUERY] [varchar](max) NULL,
	[COLUPD_NOMI] [varchar](max) NULL,
	[COLUPD] [varchar](2000) NULL,
 CONSTRAINT [pk_oid_PanP10_staging_dipendenze] PRIMARY KEY CLUSTERED 
(
	[OID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

ALTER TABLE [dbo].[PanP10_staging_dipendenze]  WITH CHECK ADD  CONSTRAINT [fk_pacco_PanP10_staging_dipendenze_PanP10_staging_pacchi] FOREIGN KEY([PACCO])
REFERENCES [dbo].[PanP10_staging_pacchi] ([PACCO])
GO

ALTER TABLE [dbo].[PanP10_staging_dipendenze] CHECK CONSTRAINT [fk_pacco_PanP10_staging_dipendenze_PanP10_staging_pacchi]
GO

--alter table [PanP10_staging_dipendenze] DROP CONSTRAINT NoDuplicateForPaccoClasse 
--GO
alter table [PanP10_staging_dipendenze] ADD CONSTRAINT NoDuplicateForPaccoClassePanP10 UNIQUE ([PACCO], [CLASSE], [TIPO_OPER], [KNR]) 
GO

CREATE TABLE [dbo].[PanP10_staging_condizioni](
	[CLASSE] [varchar](64) NOT NULL,
	[TIPO_OPER] [char](1) NOT NULL,
	[CONDIZIONE] [varchar](max) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO


CREATE TABLE [dbo].[PanP10_staging](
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
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO


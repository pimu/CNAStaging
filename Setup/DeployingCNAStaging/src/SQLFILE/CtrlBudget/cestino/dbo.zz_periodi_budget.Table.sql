USE [PandoraProd10]
GO
/****** Object:  Table [dbo].[zz_periodi_budget]    Script Date: 17/02/2023 08:41:08 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[zz_periodi_budget](
	[card_periodi] [int] NOT NULL,
	[PeriodoNr] [int] NOT NULL,
	[mese_dal] [int] NOT NULL,
	[mese_al] [int] NOT NULL,
	[PeriodoConfig] [int] NULL,
	[PeriodoConfigDesc] [varchar](20) NULL,
 CONSTRAINT [zz_periodi_budget_pk] PRIMARY KEY CLUSTERED 
(
	[card_periodi] ASC,
	[PeriodoNr] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (1, 1, 1, 12, 0, N'Annuale')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (2, 1, 1, 6, 41, N'1° Semestre')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (2, 2, 7, 12, 42, N'2° Semestre')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (3, 1, 1, 4, NULL, NULL)
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (3, 2, 5, 8, NULL, NULL)
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (3, 3, 9, 12, NULL, NULL)
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (4, 1, 1, 3, 31, N'1° Trimestre')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (4, 2, 4, 6, 32, N'2° Trimestre')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (4, 3, 7, 9, 33, N'3° Trimestre')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (4, 4, 10, 12, 34, N'4° Trimestre')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (6, 1, 1, 2, 21, N'1° Bimestre')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (6, 2, 3, 4, 22, N'2° Bimestre')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (6, 3, 5, 6, 23, N'3° Bimestre')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (6, 4, 7, 8, 24, N'4° Bimestre')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (6, 5, 9, 10, 25, N'5° Bimestre')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (6, 6, 11, 12, 26, N'6° Bimestre')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (12, 1, 1, 1, 1, N'Gennaio')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (12, 2, 2, 2, 2, N'Febbraio')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (12, 3, 3, 3, 3, N'Marzo')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (12, 4, 4, 4, 4, N'Aprile')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (12, 5, 5, 5, 5, N'Maggio')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (12, 6, 6, 6, 6, N'Giugno')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (12, 7, 7, 7, 7, N'Luglio')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (12, 8, 8, 8, 8, N'Agosto')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (12, 9, 9, 9, 9, N'Settembre')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (12, 10, 10, 10, 10, N'Ottobre')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (12, 11, 11, 11, 11, N'Novembre')
INSERT [dbo].[zz_periodi_budget] ([card_periodi], [PeriodoNr], [mese_dal], [mese_al], [PeriodoConfig], [PeriodoConfigDesc]) VALUES (12, 12, 12, 12, 12, N'Dicembre')
GO

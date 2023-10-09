USE [PandoraProd10]
GO
/****** Object:  Table [dbo].[stampe_ctrlbudget_aziende]    Script Date: 17/02/2023 08:39:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[stampe_ctrlbudget_aziende](
	[codice_azienda] [varchar](30) NOT NULL,
	[id_sb] [numeric](12, 0) NOT NULL,
	[codice_azienda_sel] [varchar](30) NOT NULL,
 CONSTRAINT [scba_pk] PRIMARY KEY CLUSTERED 
(
	[codice_azienda] ASC,
	[id_sb] ASC,
	[codice_azienda_sel] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_aziende]  WITH CHECK ADD  CONSTRAINT [scba_azie_sel_fk] FOREIGN KEY([codice_azienda_sel])
REFERENCES [dbo].[aziende] ([codice_azienda])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_aziende] CHECK CONSTRAINT [scba_azie_sel_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_aziende]  WITH CHECK ADD  CONSTRAINT [scba_stcb_fk] FOREIGN KEY([codice_azienda], [id_sb])
REFERENCES [dbo].[stampe_ctrlbudget] ([codice_azienda], [id_sb])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_aziende] CHECK CONSTRAINT [scba_stcb_fk]
GO

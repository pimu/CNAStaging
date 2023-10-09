USE [PandoraProd10]
GO
/****** Object:  Table [dbo].[stampe_ctrlbudget_val_mag]    Script Date: 17/02/2023 08:39:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[stampe_ctrlbudget_val_mag](
	[codice_azienda] [varchar](30) NOT NULL,
	[id_sb] [numeric](12, 0) NOT NULL,
	[codice_cat_comm] [varchar](30) NOT NULL,
	[valore] [numeric](16, 2) NOT NULL,
 CONSTRAINT [scbm_pk] PRIMARY KEY CLUSTERED 
(
	[codice_azienda] ASC,
	[id_sb] ASC,
	[codice_cat_comm] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_val_mag]  WITH CHECK ADD  CONSTRAINT [scbm_ctco_fk] FOREIGN KEY([codice_azienda], [codice_cat_comm])
REFERENCES [dbo].[categorie_commerciali] ([codice_azienda], [codice_cat_comm])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_val_mag] CHECK CONSTRAINT [scbm_ctco_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_val_mag]  WITH CHECK ADD  CONSTRAINT [scbm_stcb_fk] FOREIGN KEY([codice_azienda], [id_sb])
REFERENCES [dbo].[stampe_ctrlbudget] ([codice_azienda], [id_sb])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_val_mag] CHECK CONSTRAINT [scbm_stcb_fk]
GO

USE [PandoraProd10]
GO
/****** Object:  Table [dbo].[stampe_ctrlbudget_divisioni]    Script Date: 17/02/2023 08:39:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[stampe_ctrlbudget_divisioni](
	[codice_azienda] [varchar](30) NOT NULL,
	[id_sb] [numeric](12, 0) NOT NULL,
	[id_divisione] [numeric](12, 0) NOT NULL,
 CONSTRAINT [scbd_pk] PRIMARY KEY CLUSTERED 
(
	[codice_azienda] ASC,
	[id_sb] ASC,
	[id_divisione] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_divisioni]  WITH CHECK ADD  CONSTRAINT [scbd_divi_fk] FOREIGN KEY([codice_azienda], [id_divisione])
REFERENCES [dbo].[divisioni] ([codice_azienda], [id_divisione])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_divisioni] CHECK CONSTRAINT [scbd_divi_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_divisioni]  WITH CHECK ADD  CONSTRAINT [scbd_stcb_fk] FOREIGN KEY([codice_azienda], [id_sb])
REFERENCES [dbo].[stampe_ctrlbudget] ([codice_azienda], [id_sb])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_divisioni] CHECK CONSTRAINT [scbd_stcb_fk]
GO

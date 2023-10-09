USE [PandoraProd10]
GO
/****** Object:  Table [dbo].[stampe_ctrlbudget_righe]    Script Date: 17/02/2023 08:39:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[stampe_ctrlbudget_righe](
	[codice_azienda] [varchar](30) NOT NULL,
	[id_sb] [numeric](12, 0) NOT NULL,
	[tree_path] [varchar](240) NOT NULL,
	[tipo_ctrl] [varchar](6) NOT NULL,
	[tree_path_parent] [varchar](240) NULL,
	[proxy_key] [varchar](240) NULL,
	[tipo_mastro] [varchar](3) NULL,
	[codice] [varchar](30) NOT NULL,
	[descrizione] [varchar](240) NULL,
	[livello] [numeric](2, 0) NOT NULL,
	[segno] [numeric](1, 0) NOT NULL,
	[dare_1] [numeric](16, 2) NOT NULL,
	[avere_1] [numeric](16, 2) NOT NULL,
	[saldo_1] [numeric](16, 2) NOT NULL,
	[dare_2] [numeric](16, 2) NOT NULL,
	[avere_2] [numeric](16, 2) NOT NULL,
	[saldo_2] [numeric](16, 2) NOT NULL,
	[dare_3] [numeric](16, 2) NOT NULL,
	[avere_3] [numeric](16, 2) NOT NULL,
	[saldo_3] [numeric](16, 2) NOT NULL,
	[flag_sottoconto] [char](1) NOT NULL,
	[flag_sottoconto_normale] [char](1) NOT NULL,
	[flag_conto] [char](1) NOT NULL,
	[flag_non_ricl_per_segno] [char](1) NOT NULL,
	[seq_order] [varchar](240) NOT NULL,
	[flag_totale] [char](1) NOT NULL,
	[flag_stampa_totali] [char](1) NOT NULL,
	[flag_hide] [char](1) NOT NULL,
	[flag_hide_codice] [char](1) NOT NULL,
	[elenco_aggr] [varchar](240) NULL,
	[conto_riclassificazione_negativa] [varchar](240) NULL,
	[conto_riclassificazione_positiva] [varchar](240) NULL,
	[flag_riclassificatore] [char](1) NOT NULL,
	[tipo_visualizzazione] [varchar](10) NULL,
	[codice_esteso] [varchar](240) NOT NULL,
	[saldo_1_c] [numeric](16, 2) NOT NULL,
	[saldo_1_ec] [numeric](16, 2) NOT NULL,
	[dare_1_c] [numeric](16, 2) NOT NULL,
	[dare_1_ec] [numeric](16, 2) NOT NULL,
	[avere_1_c] [numeric](16, 2) NOT NULL,
	[avere_1_ec] [numeric](16, 2) NOT NULL,
 CONSTRAINT [scbr_pk] PRIMARY KEY CLUSTERED 
(
	[codice_azienda] ASC,
	[id_sb] ASC,
	[tree_path] ASC,
	[tipo_ctrl] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] ADD  DEFAULT ('0') FOR [flag_sottoconto]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] ADD  DEFAULT ('0') FOR [flag_sottoconto_normale]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] ADD  DEFAULT ('0') FOR [flag_conto]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] ADD  DEFAULT ('0') FOR [flag_non_ricl_per_segno]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] ADD  DEFAULT ('0') FOR [flag_totale]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] ADD  DEFAULT ('0') FOR [flag_stampa_totali]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] ADD  DEFAULT ('0') FOR [flag_hide]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] ADD  DEFAULT ('0') FOR [flag_hide_codice]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] ADD  DEFAULT ('0') FOR [flag_riclassificatore]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] ADD  DEFAULT ((0)) FOR [saldo_1_c]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] ADD  DEFAULT ((0)) FOR [saldo_1_ec]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] ADD  DEFAULT ((0)) FOR [dare_1_c]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] ADD  DEFAULT ((0)) FOR [dare_1_ec]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] ADD  DEFAULT ((0)) FOR [avere_1_c]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] ADD  DEFAULT ((0)) FOR [avere_1_ec]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe]  WITH CHECK ADD  CONSTRAINT [scbr_scbr_fk] FOREIGN KEY([codice_azienda], [id_sb], [tree_path_parent], [tipo_ctrl])
REFERENCES [dbo].[stampe_ctrlbudget_righe] ([codice_azienda], [id_sb], [tree_path], [tipo_ctrl])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] CHECK CONSTRAINT [scbr_scbr_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe]  WITH CHECK ADD  CONSTRAINT [scbr_stcb_fk] FOREIGN KEY([codice_azienda], [id_sb])
REFERENCES [dbo].[stampe_ctrlbudget] ([codice_azienda], [id_sb])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_righe] CHECK CONSTRAINT [scbr_stcb_fk]
GO

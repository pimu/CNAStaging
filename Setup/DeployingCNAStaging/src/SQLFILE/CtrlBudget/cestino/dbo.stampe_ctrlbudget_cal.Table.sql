USE [PandoraProd10]
GO
/****** Object:  Table [dbo].[stampe_ctrlbudget_cal]    Script Date: 17/02/2023 08:39:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[stampe_ctrlbudget_cal](
	[codice_azienda] [varchar](30) NOT NULL,
	[id_sbc] [numeric](12, 0) NOT NULL,
	[id_sb] [numeric](12, 0) NOT NULL,
	[tree_path] [varchar](240) NOT NULL,
	[tipo_CtrlBudget] [varchar](6) NOT NULL,
	[codice_part] [varchar](20) NULL,
	[codice_template_fiscale] [varchar](20) NULL,
	[id_pdc] [numeric](12, 0) NULL,
	[prog_riclass1] [numeric](2, 0) NULL,
	[id_centro_riclass1] [numeric](12, 0) NULL,
	[prog_riclass2] [numeric](2, 0) NULL,
	[id_centro_riclass2] [numeric](12, 0) NULL,
	[id_evento] [numeric](12, 0) NULL,
	[id_centro_attivita] [numeric](12, 0) NULL,
	[id_centro_costo] [numeric](12, 0) NULL,
	[id_centro_gest] [numeric](12, 0) NULL,
	[id_Sottoconto] [numeric](12, 0) NULL,
	[id_Conto] [numeric](12, 0) NULL,
	[id_Divisione] [numeric](12, 0) NULL,
	[id_Esercizio_Budget] [numeric](4, 0) NULL,
	[anno] [int] NULL,
	[mese] [int] NULL,
	[data_Riferimento] [datetime] NULL,
	[segno] [int] NULL,
	[importo] [numeric](16, 2) NULL,
	[importoCO] [numeric](16, 2) NULL,
	[importoBU] [numeric](16, 2) NULL,
	[delta] [numeric](16, 2) NULL,
	[tipo_mastro] [varchar](3) NULL,
	[importoCO1PA] [numeric](16, 2) NULL,
	[importoCO2PP] [numeric](16, 2) NULL,
	[importoCO3EC] [numeric](16, 2) NULL,
	[importoCO4ER] [numeric](16, 2) NULL,
	[importoCO_PM] [numeric](16, 2) NULL,
	[importoCO_EM] [numeric](16, 2) NULL,
	[importoBU1PA] [numeric](16, 2) NULL,
	[importoBU2PP] [numeric](16, 2) NULL,
	[importoBU3EC] [numeric](16, 2) NULL,
	[importoBU4ER] [numeric](16, 2) NULL,
	[importoBU_PM] [numeric](16, 2) NULL,
	[importoBU_EM] [numeric](16, 2) NULL,
	[id_reg_analitica] [numeric](12, 0) NULL,
	[documento] [varchar](64) NULL,
 CONSTRAINT [scbc_pk] PRIMARY KEY CLUSTERED 
(
	[codice_azienda] ASC,
	[id_sbc] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [SCBC_CEGE_FK_I]    Script Date: 17/02/2023 08:39:52 ******/
CREATE NONCLUSTERED INDEX [SCBC_CEGE_FK_I] ON [dbo].[stampe_ctrlbudget_cal]
(
	[codice_part] ASC,
	[id_centro_gest] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [SCBC_CERI_FK1_I]    Script Date: 17/02/2023 08:39:52 ******/
CREATE NONCLUSTERED INDEX [SCBC_CERI_FK1_I] ON [dbo].[stampe_ctrlbudget_cal]
(
	[codice_part] ASC,
	[prog_riclass1] ASC,
	[id_centro_riclass1] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [SCBC_CERI_FK2_I]    Script Date: 17/02/2023 08:39:52 ******/
CREATE NONCLUSTERED INDEX [SCBC_CERI_FK2_I] ON [dbo].[stampe_ctrlbudget_cal]
(
	[codice_part] ASC,
	[prog_riclass2] ASC,
	[id_centro_riclass2] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [SCBC_CNTI_FK_I]    Script Date: 17/02/2023 08:39:52 ******/
CREATE NONCLUSTERED INDEX [SCBC_CNTI_FK_I] ON [dbo].[stampe_ctrlbudget_cal]
(
	[codice_part] ASC,
	[codice_template_fiscale] ASC,
	[id_pdc] ASC,
	[id_Conto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [SCBC_SOCO_FK_I]    Script Date: 17/02/2023 08:39:52 ******/
CREATE NONCLUSTERED INDEX [SCBC_SOCO_FK_I] ON [dbo].[stampe_ctrlbudget_cal]
(
	[codice_part] ASC,
	[codice_template_fiscale] ASC,
	[id_pdc] ASC,
	[id_Sottoconto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal]  WITH CHECK ADD  CONSTRAINT [scbc_azie_fk] FOREIGN KEY([codice_azienda])
REFERENCES [dbo].[aziende] ([codice_azienda])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal] CHECK CONSTRAINT [scbc_azie_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal]  WITH CHECK ADD  CONSTRAINT [scbc_ceat_fk] FOREIGN KEY([codice_azienda], [id_centro_attivita])
REFERENCES [dbo].[centri_attivita] ([codice_azienda], [id_centro_attivita])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal] CHECK CONSTRAINT [scbc_ceat_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal]  WITH CHECK ADD  CONSTRAINT [scbc_ceco_fk] FOREIGN KEY([codice_azienda], [id_centro_costo])
REFERENCES [dbo].[centri_costo] ([codice_azienda], [id_centro_costo])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal] CHECK CONSTRAINT [scbc_ceco_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal]  WITH CHECK ADD  CONSTRAINT [scbc_cege_fk] FOREIGN KEY([codice_part], [id_centro_gest])
REFERENCES [dbo].[centri_gestionali] ([codice_part], [id_centro_gest])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal] CHECK CONSTRAINT [scbc_cege_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal]  WITH CHECK ADD  CONSTRAINT [scbc_ceri_fk1] FOREIGN KEY([codice_part], [prog_riclass1], [id_centro_riclass1])
REFERENCES [dbo].[centri_riclass] ([codice_part], [prog_riclass], [id_centro_riclass])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal] CHECK CONSTRAINT [scbc_ceri_fk1]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal]  WITH CHECK ADD  CONSTRAINT [scbc_ceri_fk2] FOREIGN KEY([codice_part], [prog_riclass2], [id_centro_riclass2])
REFERENCES [dbo].[centri_riclass] ([codice_part], [prog_riclass], [id_centro_riclass])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal] CHECK CONSTRAINT [scbc_ceri_fk2]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal]  WITH CHECK ADD  CONSTRAINT [scbc_cnti_fk] FOREIGN KEY([codice_part], [codice_template_fiscale], [id_pdc], [id_Conto])
REFERENCES [dbo].[conti] ([codice_part], [codice_template_fiscale], [id_pdc], [id_conto])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal] CHECK CONSTRAINT [scbc_cnti_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal]  WITH CHECK ADD  CONSTRAINT [scbc_divi_fk] FOREIGN KEY([codice_azienda], [id_Divisione])
REFERENCES [dbo].[divisioni] ([codice_azienda], [id_divisione])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal] CHECK CONSTRAINT [scbc_divi_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal]  WITH CHECK ADD  CONSTRAINT [scbc_esre_fk] FOREIGN KEY([codice_azienda], [id_Divisione], [id_Esercizio_Budget])
REFERENCES [dbo].[esercizi] ([codice_azienda], [id_divisione], [id_esercizio])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal] CHECK CONSTRAINT [scbc_esre_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal]  WITH CHECK ADD  CONSTRAINT [scbc_even_fk] FOREIGN KEY([codice_azienda], [id_evento])
REFERENCES [dbo].[eventi] ([codice_azienda], [id_evento])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal] CHECK CONSTRAINT [scbc_even_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal]  WITH CHECK ADD  CONSTRAINT [scbc_prtz_fk] FOREIGN KEY([codice_part])
REFERENCES [dbo].[partizioni] ([codice_part])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal] CHECK CONSTRAINT [scbc_prtz_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal]  WITH CHECK ADD  CONSTRAINT [scbc_soco_fk] FOREIGN KEY([codice_part], [codice_template_fiscale], [id_pdc], [id_Sottoconto])
REFERENCES [dbo].[sottoconti] ([codice_part], [codice_template_fiscale], [id_pdc], [id_sottoconto])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal] CHECK CONSTRAINT [scbc_soco_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal]  WITH CHECK ADD  CONSTRAINT [scbc_stcb_fk] FOREIGN KEY([codice_azienda], [id_sb])
REFERENCES [dbo].[stampe_ctrlbudget] ([codice_azienda], [id_sb])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[stampe_ctrlbudget_cal] CHECK CONSTRAINT [scbc_stcb_fk]
GO

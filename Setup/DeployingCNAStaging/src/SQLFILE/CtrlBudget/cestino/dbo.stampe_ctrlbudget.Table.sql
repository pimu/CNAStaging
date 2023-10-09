USE [PandoraProd10]
GO
/****** Object:  Table [dbo].[stampe_ctrlbudget]    Script Date: 17/02/2023 08:39:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[stampe_ctrlbudget](
	[codice_azienda] [varchar](30) NOT NULL,
	[id_sb] [numeric](12, 0) NOT NULL,
	[id_divisione] [numeric](12, 0) NULL,
	[id_riclass] [numeric](12, 0) NULL,
	[id_sb_parent] [numeric](12, 0) NULL,
	[id_esercizio] [numeric](4, 0) NULL,
	[data_da] [datetime] NULL,
	[data_a] [datetime] NULL,
	[descrizione] [varchar](240) NULL,
	[tipo] [varchar](1) NOT NULL,
	[tipo_layout] [varchar](3) NULL,
	[periodo_confronto] [numeric](1, 0) NULL,
	[flag_ctrlbudget] [char](1) NOT NULL,
	[flag_mostra_sottoconti] [char](1) NOT NULL,
	[flag_ec] [char](1) NOT NULL,
	[flag_definitivo] [char](1) NOT NULL,
	[codice_part] [varchar](20) NULL,
	[codice_template_fiscale] [varchar](20) NULL,
	[id_pdc] [numeric](12, 0) NULL,
	[id_centro_gest] [numeric](12, 0) NULL,
	[flag_mostra_cli_for] [char](1) NOT NULL,
	[flag_ctrlbudget_statico] [char](1) NOT NULL,
	[risultato_esercizio] [numeric](16, 2) NULL,
	[keys_centri_gest_sel] [varchar](240) NULL,
	[keys_centri_att_sel] [varchar](240) NULL,
	[keys_centri_costo_sel] [varchar](240) NULL,
	[keys_centri_eventi_sel] [varchar](240) NULL,
	[keys_centri_riclass_1_sel] [varchar](240) NULL,
	[keys_centri_riclass_2_sel] [varchar](240) NULL,
	[flag_ammortamenti] [char](1) NOT NULL,
	[flag_stampa_totali_tipo_mastro] [char](1) NOT NULL,
	[id_esercizio_ec] [numeric](4, 0) NULL,
	[flag_saldi_positivi] [char](1) NOT NULL,
	[codice_tassonomia] [varchar](50) NULL,
	[flag_nascondi_conti_non_movimentati] [char](1) NOT NULL,
	[flag_escludi_aperture] [char](1) NOT NULL,
	[id_centro_costo] [numeric](12, 0) NULL,
	[id_evento] [numeric](12, 0) NULL,
	[id_centro_attivita] [numeric](12, 0) NULL,
	[flag_raggruppa_analitica] [char](1) NOT NULL,
	[flag_esponi_aperture] [char](1) NOT NULL,
	[nome_modello] [varchar](30) NULL,
	[nome_cubo] [varchar](40) NULL,
	[nome_utente] [varchar](250) NOT NULL,
	[flag_inverti_segno] [char](1) NOT NULL,
 CONSTRAINT [stcb_pk] PRIMARY KEY CLUSTERED 
(
	[codice_azienda] ASC,
	[id_sb] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [STCB_CEGE_FK_I]    Script Date: 17/02/2023 08:39:52 ******/
CREATE NONCLUSTERED INDEX [STCB_CEGE_FK_I] ON [dbo].[stampe_ctrlbudget]
(
	[codice_part] ASC,
	[id_centro_gest] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [STCB_RICL_FK_I]    Script Date: 17/02/2023 08:39:52 ******/
CREATE NONCLUSTERED INDEX [STCB_RICL_FK_I] ON [dbo].[stampe_ctrlbudget]
(
	[codice_part] ASC,
	[codice_template_fiscale] ASC,
	[id_pdc] ASC,
	[id_riclass] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] ADD  DEFAULT ('0') FOR [flag_mostra_cli_for]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] ADD  DEFAULT ('0') FOR [flag_ctrlbudget_statico]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] ADD  DEFAULT ('0') FOR [flag_ammortamenti]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] ADD  DEFAULT ('0') FOR [flag_stampa_totali_tipo_mastro]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] ADD  DEFAULT ('0') FOR [flag_saldi_positivi]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] ADD  DEFAULT ('0') FOR [flag_nascondi_conti_non_movimentati]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] ADD  DEFAULT ('0') FOR [flag_escludi_aperture]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] ADD  DEFAULT ('0') FOR [flag_raggruppa_analitica]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] ADD  DEFAULT ('0') FOR [flag_esponi_aperture]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] ADD  DEFAULT ('') FOR [nome_utente]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] ADD  DEFAULT ((0)) FOR [flag_inverti_segno]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget]  WITH CHECK ADD  CONSTRAINT [stcb_azie_fk] FOREIGN KEY([codice_azienda])
REFERENCES [dbo].[aziende] ([codice_azienda])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] CHECK CONSTRAINT [stcb_azie_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget]  WITH CHECK ADD  CONSTRAINT [stcb_ceat_fk] FOREIGN KEY([codice_azienda], [id_centro_attivita])
REFERENCES [dbo].[centri_attivita] ([codice_azienda], [id_centro_attivita])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] CHECK CONSTRAINT [stcb_ceat_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget]  WITH CHECK ADD  CONSTRAINT [stcb_ceco_fk] FOREIGN KEY([codice_azienda], [id_centro_costo])
REFERENCES [dbo].[centri_costo] ([codice_azienda], [id_centro_costo])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] CHECK CONSTRAINT [stcb_ceco_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget]  WITH CHECK ADD  CONSTRAINT [stcb_cege_fk] FOREIGN KEY([codice_part], [id_centro_gest])
REFERENCES [dbo].[centri_gestionali] ([codice_part], [id_centro_gest])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] CHECK CONSTRAINT [stcb_cege_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget]  WITH CHECK ADD  CONSTRAINT [stcb_cets_fk] FOREIGN KEY([codice_tassonomia])
REFERENCES [dbo].[cee_tassonomie] ([codice_tassonomia])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] CHECK CONSTRAINT [stcb_cets_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget]  WITH CHECK ADD  CONSTRAINT [stcb_cubo_fk] FOREIGN KEY([codice_azienda], [nome_modello], [nome_cubo])
REFERENCES [dbo].[olap_cubi] ([codice_azienda], [nome_modello], [nome_cubo])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] CHECK CONSTRAINT [stcb_cubo_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget]  WITH CHECK ADD  CONSTRAINT [stcb_divi_fk] FOREIGN KEY([codice_azienda], [id_divisione])
REFERENCES [dbo].[divisioni] ([codice_azienda], [id_divisione])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] CHECK CONSTRAINT [stcb_divi_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget]  WITH CHECK ADD  CONSTRAINT [stcb_eser_ec_fk] FOREIGN KEY([codice_azienda], [id_divisione], [id_esercizio_ec])
REFERENCES [dbo].[esercizi] ([codice_azienda], [id_divisione], [id_esercizio])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] CHECK CONSTRAINT [stcb_eser_ec_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget]  WITH CHECK ADD  CONSTRAINT [stcb_eser_fk] FOREIGN KEY([codice_azienda], [id_divisione], [id_esercizio])
REFERENCES [dbo].[esercizi] ([codice_azienda], [id_divisione], [id_esercizio])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] CHECK CONSTRAINT [stcb_eser_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget]  WITH CHECK ADD  CONSTRAINT [stcb_even_fk] FOREIGN KEY([codice_azienda], [id_evento])
REFERENCES [dbo].[eventi] ([codice_azienda], [id_evento])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] CHECK CONSTRAINT [stcb_even_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget]  WITH CHECK ADD  CONSTRAINT [stcb_modl_fk] FOREIGN KEY([codice_azienda], [nome_modello])
REFERENCES [dbo].[olap_modelli] ([codice_azienda], [nome_modello])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] CHECK CONSTRAINT [stcb_modl_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget]  WITH CHECK ADD  CONSTRAINT [stcb_part_fk] FOREIGN KEY([codice_part])
REFERENCES [dbo].[partizioni] ([codice_part])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] CHECK CONSTRAINT [stcb_part_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget]  WITH CHECK ADD  CONSTRAINT [stcb_pdc_fk] FOREIGN KEY([codice_part], [codice_template_fiscale], [id_pdc])
REFERENCES [dbo].[pdc] ([codice_part], [codice_template_fiscale], [id_pdc])
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] CHECK CONSTRAINT [stcb_pdc_fk]
GO
ALTER TABLE [dbo].[stampe_ctrlbudget]  WITH CHECK ADD  CONSTRAINT [stcb_ricl_fk] FOREIGN KEY([codice_part], [codice_template_fiscale], [id_pdc], [id_riclass])
REFERENCES [dbo].[riclass] ([codice_part], [codice_template_fiscale], [id_pdc], [id_riclass])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[stampe_ctrlbudget] CHECK CONSTRAINT [stcb_ricl_fk]
GO


SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

 

drop table stampe_ctrlbudget_cal;
drop table stampe_ctrlbudget_aziende;
drop table stampe_ctrlbudget_divisioni;
drop table stampe_ctrlbudget_righe;
drop table stampe_ctrlbudget_val_mag;
drop table stampe_ctrlbudget;
drop table zz_periodi_budget;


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
/****** Object:  Table [dbo].[stampe_ctrlbudget_cal]    Script Date: 06/10/2023 18:26:04 ******/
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
	[importoSF1PA] [numeric](16, 2) NULL,
	[importoSF2PP] [numeric](16, 2) NULL,
	[importoSF3EC] [numeric](16, 2) NULL,
	[importoSF4ER] [numeric](16, 2) NULL,
	[importoSF_PM] [numeric](16, 2) NULL,
	[importoSF_EM] [numeric](16, 2) NULL,
 CONSTRAINT [scbc_pk] PRIMARY KEY CLUSTERED 
(
	[codice_azienda] ASC,
	[id_sbc] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[stampe_ctrlbudget_divisioni]    Script Date: 06/10/2023 18:26:04 ******/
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
/****** Object:  Table [dbo].[stampe_ctrlbudget_righe]    Script Date: 06/10/2023 18:26:04 ******/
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
/****** Object:  Table [dbo].[stampe_ctrlbudget_val_mag]    Script Date: 06/10/2023 18:26:04 ******/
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







GO
;

DROP TABLE [dbo].[zz_periodi_budget];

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

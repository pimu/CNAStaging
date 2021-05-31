USE [CNAStagingForPandora]
GO
/****** Object:  Table [dbo].[PanP10_staging_dipendenze]    Script Date: 12/04/2021 17:14:38 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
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
/****** Object:  Table [dbo].[PanP12_staging_dipendenze]    Script Date: 12/04/2021 17:14:39 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PanP12_staging_dipendenze](
	[OID] [bigint] IDENTITY(1,1) NOT NULL,
	[PACCO] [varchar](6) NOT NULL,
	[CLASSE] [varchar](64) NOT NULL,
	[TIPO_OPER] [char](1) NOT NULL,
	[KNR] [char](1) NOT NULL,
	[KEYQUERY] [varchar](max) NULL,
	[COLUPD_NOMI] [varchar](max) NULL,
	[COLUPD] [varchar](2000) NULL,
 CONSTRAINT [pk_oid_PanP12_staging_dipendenze] PRIMARY KEY CLUSTERED 
(
	[OID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[PanP10_staging_dipendenze] ON 
GO
INSERT [dbo].[PanP10_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (2, N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (3, N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName 
from servizi_comprati sc where    dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29')
GO
INSERT [dbo].[PanP10_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (4, N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega', N'5,3,4,7,6')
GO
INSERT [dbo].[PanP10_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (5, N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita', N'45,43,60,50,61,53,11,12,44,42,41
')
GO
INSERT [dbo].[PanP10_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (6, N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63')
GO
INSERT [dbo].[PanP10_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (7, N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP10_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (8, N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0 
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica AND dbo.Get_SeHaServizio ( i.codice_part, i.id_anagrafica ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita', N'45,43,60,50,61,53,11,12,44,42,41')
GO
INSERT [dbo].[PanP10_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (9, N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0 
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica AND dbo.Get_SeHaServizio ( i.codice_part, i.id_anagrafica ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63')
GO
INSERT [dbo].[PanP10_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (10, N'MdPers', N'servizi_comprati', N'*', N'0', N'  select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName 
  from anagrafiche_id ai join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P''  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and sc.id={1} ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29')
GO
SET IDENTITY_INSERT [dbo].[PanP10_staging_dipendenze] OFF
GO
SET IDENTITY_INSERT [dbo].[PanP12_staging_dipendenze] ON 
GO
INSERT [dbo].[PanP12_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (2, N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (3, N'MdEnte', N'servizi_comprati', N'U', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName 
from servizi_comprati sc where    dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine', N'9,21,22,10,7,6,25,26,5,33,32,23,24')
GO
INSERT [dbo].[PanP12_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (4, N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from indipendenti i where exists(select * from  servizi_comprati sc   join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off  join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio where  i.codice_part=sc.codice_part and i.id_anagrafica=sc.id_cliente and so.id_md is not null ) and i.id={1}', N'data_ingresso,data_recesso,carica,posizione,firmato_delega', N'5,3,4,7,6')
GO
INSERT [dbo].[PanP12_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (5, N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND exists ( select * from  servizi_comprati sc join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off 
  join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio 
  where   ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente and so.id_md is not null  ) and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (6, N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where ai.tipo_soggetto=''E'' and  exists(select * from  servizi_comprati sc join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off  join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio where   ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente and so.id_md is not null  ) and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (7, N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' and exists ( select * from servizi_comprati sc join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off  join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio  where ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente  and so.id_md is not null ) and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP12_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (8, N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND ( exists (select * from servizi_comprati sc join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off  join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio where ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente  and so.id_md is not null and sc.id_md is not null ) OR EXISTS (SELECT * FROM indipendenti I join servizi_comprati sc1 on i.id_anagrafica=sc1.id_cliente and i.codice_part=sc1.codice_part join servizi_offerti so1 on so1.codice_part=sc1.codice_part and so1.id_servizio_off=sc1.id_servizio_off  join servizi s1 on s1.codice_part=sc1.codice_part and s1.id_servizio=so1.id_servizio and sc1.id_servizio=s1.id_servizio where i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica aND  so1.id_md is not null and sc1.id_md is not null ) ) and ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (9, N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' and  (exists(select * from  servizi_comprati sc join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio where  ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente and so.id_md is not null) OR EXISTS (SELECT * FROM indipendenti I join servizi_comprati sc1 on i.id_anagrafica=sc1.id_cliente and i.codice_part=sc1.codice_part join servizi_offerti so1 on so1.codice_part=sc1.codice_part and so1.id_servizio_off=sc1.id_servizio_off  join servizi s1 on s1.codice_part=sc1.codice_part and s1.id_servizio=so1.id_servizio and sc1.id_servizio=s1.id_servizio WHERE i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica  aND  so1.id_md is not null and sc1.id_md is not null) ) and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (10, N'MdPers', N'servizi_comprati', N'*', N'0', N'  select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName 
  from anagrafiche_id ai join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P''  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and sc.id={1} ', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (12, N'MdEnte', N'servizi_comprati', N'I', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName 
from servizi_comprati sc where    dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0     and sc.id={1}', NULL, NULL)
GO
SET IDENTITY_INSERT [dbo].[PanP12_staging_dipendenze] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [NoDuplicateForPaccoClassePanP10]    Script Date: 12/04/2021 17:14:41 ******/
ALTER TABLE [dbo].[PanP10_staging_dipendenze] ADD  CONSTRAINT [NoDuplicateForPaccoClassePanP10] UNIQUE NONCLUSTERED 
(
	[PACCO] ASC,
	[CLASSE] ASC,
	[TIPO_OPER] ASC,
	[KNR] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [NoDuplicateForPaccoClassePanP12]    Script Date: 12/04/2021 17:14:41 ******/
ALTER TABLE [dbo].[PanP12_staging_dipendenze] ADD  CONSTRAINT [NoDuplicateForPaccoClassePanP12] UNIQUE NONCLUSTERED 
(
	[PACCO] ASC,
	[CLASSE] ASC,
	[TIPO_OPER] ASC,
	[KNR] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
ALTER TABLE [dbo].[PanP10_staging_dipendenze]  WITH CHECK ADD  CONSTRAINT [fk_pacco_PanP10_staging_dipendenze_PanP10_staging_pacchi] FOREIGN KEY([PACCO])
REFERENCES [dbo].[PanP10_staging_pacchi] ([PACCO])
GO
ALTER TABLE [dbo].[PanP10_staging_dipendenze] CHECK CONSTRAINT [fk_pacco_PanP10_staging_dipendenze_PanP10_staging_pacchi]
GO
ALTER TABLE [dbo].[PanP12_staging_dipendenze]  WITH CHECK ADD  CONSTRAINT [fk_pacco_PanP12_staging_dipendenze_PanP12_staging_pacchi] FOREIGN KEY([PACCO])
REFERENCES [dbo].[PanP12_staging_pacchi] ([PACCO])
GO
ALTER TABLE [dbo].[PanP12_staging_dipendenze] CHECK CONSTRAINT [fk_pacco_PanP12_staging_dipendenze_PanP12_staging_pacchi]
GO

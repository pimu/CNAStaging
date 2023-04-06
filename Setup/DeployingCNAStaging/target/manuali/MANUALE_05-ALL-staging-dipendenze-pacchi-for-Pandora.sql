
USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA60_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA60_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP60_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP60_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA33_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA33_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP33_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP33_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA92_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA92_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP92_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP92_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA41_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA41_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP41_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP41_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA42_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA42_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP42_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP42_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA12_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA12_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP12_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP12_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA80_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA80_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP80_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP80_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA78_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA78_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP78_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP78_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA43_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA43_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP43_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP43_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA81_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA81_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP81_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP81_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA71_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA71_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP71_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP71_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA79_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA79_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP79_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP79_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA51_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA51_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP51_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP51_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA74_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA74_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP74_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP74_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA44_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA44_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanTP44_GA_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanTP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanTP44_GA_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP44_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP44_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA52_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA52_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP52_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP52_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA72_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA72_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP72_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP72_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA48_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA48_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP48_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP48_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA45_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA45_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP45_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP45_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA10_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA10_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP10_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP10_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanA04_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA04_staging_dipendenze] dd

 
*/
 

USE [CNAStagingForPandora]
GO


delete from [dbo].[PanP04_staging_dipendenze] where pacco in ('ANAGID','MdEnte','MdPers')
go



INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'ANAGID', N'Anagrafiche_id', N'Z', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc where    dbo.Get_SeHaServizioAgentMd( sc.codice_part,sc.id_cliente,''{6}'' ) >0     and sc.id={1}', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'indipendenti', N'*', N'0', N'select i.codice_part as ''@codice_part'',i.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  
from indipendenti i where (dbo.Get_SeHaServizio( i.codice_part,i.id_anagrafica ) >0 or dbo.Get_SeHaServizio( i.codice_part,i.id_indipendente ) >0 ) and i.id={1}', N'data_ingresso, data_recesso , carica ,posizione, id_firmato_delega,titolare_per_delega,soggetto_inc_controllo,tipologia_associato,assicurazione_inail,data_inizio_inail,data_fine_inail,gruppo_voce_inail,id_carica', N'5,3,4,7,6,15,16,17,18,19,20,21,22')
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77')
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr 
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile,var_st_civile_aaaamm,inizio_trasf_soc,fine_trasf_soc,inizio_liquidazione,fine_liquidazione,cod_ditta_div_trasf_soc,tipo_div_trasf_soc,cod_ditta_div_liquidazione,tipo_div_liquidazione,alias_trasf_soc,alias_liquidazione,inizio_piccola_impresa,fine_piccola_impresa,cod_ufficio_principale,codice_ateco_sec,data_domanda_iscr_aa,codice_ateco_ter,codice_ateco_quarta,cod_attiv_sind_sec,codice_lingua,id_motivo_cessaz_cciaa,id_altra_organizzazione,abilit_legge_46,id_motivo_cessaz_aa,id_motivo_cessaz_sep,classificazione_mestiere_aa,id_compagnia_petrolifera_comm,cod_attiv_sind_prev,email_fatturazione,codice_ateco_ter,codice_ateco_quarta ', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,94,95,100,101,108,109,110,111,112,113,96,97,116,117,114,118,119,120,44,123,124,122,125,121,126,102,42,118,119')
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', N'telefono,fax,cellulare,email,telefono2,cellulare2,email2', N'9,11,7,5,6,10,12')
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_id', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName  
  from anagrafiche_id ai where tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (    dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND  dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  ai.id={1}', N'nascita_data, nascita_luogo , sigla ,sesso, cognome, nome, fine_iva, data_cessazione, comune_nascita, data_inizio_iva, codice_nazionalita,inizio_cliente,data_decesso,nota1,nota2,nota3,nota_persona', N'45,43,60,50,61,53,11,12,44,42,41,69,73,75,76,77,78')
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_vr', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica and ai.prog_vr_corr=av.prog_vr where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (   dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', N'ragione_sociale,denominazione,partita_iva,codice_fiscale,codice_nazione,codice_comune,comune,cap,localita,indirizzo,numero_iscrizione_albo,numero_cciaa,dati_identificativi,data_cessazione_servizi,tipo_contabilita,tipo_contabilita_ap,data_iscrizione_cciaa,data_inizio_attiv_cciaa,stato_attiv_cciaa,data_cessazione_cciaa,data_iscrizione_albo_aa,data_delibera_albo_aa,data_cessazione_albo_aa,data_inizio_commerciale,data_fine_commerciale,tipo_impresa,numero_iscrizione_albo_sep,data_iscrizione_albo_sep,data_delibera_albo_sep,data_cessazione_albo_sep,codice_ateco,codice_natura_giuridica,id_motivo_adesione,id_motivo_chiusura,stato_civile, var_st_civile_aaaamm,cod_ufficio_principale,forzatura_cf,codice_lingua,email_fatturazione,data_fine_validita', N'18,68,16,12,86,13,17,60,67,57,43,59,66,62,55,61,58,65,54,41,7,89,90,20,19,25,24,64,11,3,56,51,52,63,99,103,116,98,44,42,34')
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join servizi_comprati sc on ai.codice_part=sc.codice_part and ai.id_anagrafica=sc.id_cliente
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )     and sc.id={1}  ', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine,codice_segmento,id_raggruppamento_fatture,riferimento_commerciale,produzione_elaborati_fine_anno,id_anagrafica_ft,email,tipo_compenso,a_cura_di_back,stato_servizio,presentatore_alternativo', N'9,21,22,10,12,7,6,25,26,5,33,32,23,24,29,31,33,19,34,20,36,35,40')
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'attivita_fiscale_2007', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from anagrafiche_id ai 
  join attivita_fiscale_2007 c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''E'' 
  and dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0 and c.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'dati_indirizzi', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0  ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'dati_indirizzi', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join dati_indirizzi av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'anagrafiche_inf', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  ) 
  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'anagrafiche_inf', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join anagrafiche_inf av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'contatti', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?'' as DummyName from anagrafiche_id ai 
  join contatti c on ai.codice_part=c.codice_part and ai.id_anagrafica=c.id_anagrafica where tipo_soggetto=''P'' 
  and (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and c.id={1}', N'telefono,fax,cellulare,email', N'9,11,7,5')
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inail', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inail av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join inps av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'inps', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'divisione_art36', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join divisione_art36 av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join pec av on ai.codice_part=av.codice_part and ai.id_anagrafica = av.id_anagrafica  
  where ai.tipo_soggetto=''P''   AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  av.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'pec', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''P''  AND (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'U', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
    from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'I', N'0', N'  select ai.codice_part as ''@codice_part'',av.id_altro_ente as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join trasformazioni av on ai.codice_part=av.codice_part and (ai.id_anagrafica = av.id_anagrafica )
						 join anagrafiche_id aa on ai.codice_part=aa.codice_part and (aa.id_anagrafica = av.id_altro_ente)
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  AND dbo.Get_SeHaServizio ( ai.codice_part,av.id_altro_ente ) >0 and  av.id={1}  ', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'trasformazioni', N'D', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName  from anagrafiche_id ai 
  where tipo_soggetto=''E''  AND dbo.Get_SeHaServizio( ai.codice_part,ai.id_anagrafica ) >0  and  ai.id={1}', NULL, NULL)
GO

INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdPers', N'privacy', N'*', N'0', N'select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!PERSONA_TABLE?''  as DummyName from anagrafiche_id ai 
  join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where  tipo_soggetto=''P'' AND TIPO_ENTE=''P'' 
  and  (  dbo.Get_SeHaServizioAgentMd ( ai.codice_part, ai.id_anagrafica,''{6}'' ) >0
  OR EXISTS (SELECT 1 FROM indipendenti I    WHERE   i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica 
  AND dbo.Get_SeHaServizioAgentMd ( i.codice_part, i.id_anagrafica,''{6}'' ) >0 ) 
  )   and  xx.id={1}', NULL, NULL)
GO
INSERT [dbo].[PanP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'MdEnte', N'privacy', N'*', N'0', N'  select ai.codice_part as ''@codice_part'',ai.id_anagrafica as ''@id_anagrafica'',''!ENTE_TABLE?''  as DummyName 
  from anagrafiche_id ai join privacy xx on ai.codice_part=xx.codice_part and ai.id_anagrafica = xx.id_anagrafica  
  where ai.tipo_soggetto=''E''   AND dbo.Get_SeHaServizio ( ai.codice_part,ai.id_anagrafica ) >0  and  xx.id={1}', NULL, NULL)
GO

 




/*

SELECT  cast(C.Colid-1 as varchar(12)) as colupd , C.Name
FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME ='anagrafiche_vr' order by C.Colid
email_fatturazione
codice_ateco_sec


update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP04_staging_dipendenze] dd

 
*/
 

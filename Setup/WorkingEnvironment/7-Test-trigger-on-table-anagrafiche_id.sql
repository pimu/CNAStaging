USE [PandoraAlfa10_Agnese]

--/****** Script for SelectTopNRows command from SSMS  ******/
--SELECT [codice_part],count(*)   FROM [PandoraAlfa10_Agnese].[dbo].[anagrafiche_id] group by [codice_part]

---- toOID([codice_part],[id_anagrafica]) == OID
--SELECT (cast([codice_part] as int)*1000000 + cast([id_anagrafica] as int)) FROM [PandoraAlfa10_Agnese].[dbo].[anagrafiche_id] 

--select cast(10064940/1000000 as varchar(20)) as quoziente, cast(10064940%1000000 as numeric(12,0)) as resto

---- fromOID(OID) == ([codice_part],[id_anagrafica])
--SELECT cast([codice_part] as int)*1000000 + cast([id_anagrafica] as int) FROM [PandoraAlfa10_Agnese].[dbo].[anagrafiche_id] 

--SELECT * FROM [PandoraAlfa10_Agnese].[dbo].[anagrafiche_id] 
--where codice_part <> cast((cast([codice_part] as int)*1000000 + cast([id_anagrafica] as int))/1000000 as varchar(20)) and id_anagrafica <> cast((cast([codice_part] as int)*1000000 + cast([id_anagrafica] as int))%1000000 as numeric(12,0))



SELECT TOP (10) [codice_part]
      ,[id_anagrafica]
      ,[codice]
      ,[flag_ereditato]
      ,[flag_identita_contabile]
      ,[flag_piva_md]
      ,[codice_esterno]
      ,[id_valuta]
      ,[id_sede_legale]
      ,[id_anagrafica_principale]
      ,[id_spedizione_fattura]
      ,[nascita_data]
      ,[nascita_luogo]
      ,[data_ins]
      ,[ute_ins]
      ,[prog_vr_corr]
      ,[tipo_soggetto]
      ,[tipo_ente]
      ,[id_domicilio_fiscale]
      ,[sigla]
      ,[sesso]
      ,[cognome]
      ,[nome]
      ,[codice_nazionalita]
      ,[id_anagrafica_contabile]
      ,[id_anagrafica_ft]
      ,[nascita_provincia]
      ,[data_cessazione]
      ,[flag_mct_id_udc_auto]
      ,[mct_mod_ft_staz]
      ,[fine_iva]
      ,[fido_assicurazione]
      ,[fido_agenzia]
      ,[rating_agenzia]
      ,[tipo_regime_split_payment]
      ,[id_anag_rif_incasso]
      ,[usa_codice_ipa_sped_fatt]
  FROM [PandoraAlfa10_Agnese].[dbo].[anagrafiche_id]
  order by id_anagrafica

ALTER TABLE [dbo].[anagrafiche_id] ENABLE TRIGGER [anagrafiche_id_2Golem_iud_trg]
GO

select * from obs.ops_log_all

if(1=0)
update [anagrafiche_id] set codice_esterno=codice_esterno where codice_part = '10' and id_anagrafica in (14518,14519,14520)

if(1=0)
update [anagrafiche_id] set codice_esterno=codice_esterno where codice_part = '10' and id_anagrafica in (14518)

select * from obs.ops_log_all

--delete from obs.ops_log_all


--use CNAStagingForPandora

--INSERT [dbo].[PanA10_staging_pacchi] ([OID], [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES 
--(101, N'ANAGID', N'pacco per test Anagrafiche_Id', N'select cast ((SELECT ''@PARAM1'' as PARAM1, @PARAM3 as OIDx FROM @PARAM2 WHERE OID=@PARAM3  FOR XML AUTO,ELEMENTS XSINIL) as XML)', N'query zero', N'ANAGRAFICHE_ID');

--INSERT [dbo].[PanA10_staging_dipendenze] ([PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (N'ANAGID', N'Anagrafiche_id', N'*', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE obs.ToOID(Anagrafiche_id.codice_part,Anagrafiche_id.id_anagrafica)={1}', NULL, NULL);

--- TODO
-- sostituire OID con udf create

select * from obs.ops_log_all

select * from obs.subs_log

select * from obs.subscription

select * from [anagrafiche_id] where oid=10014518

select * from CNAStagingForPandora.dbo.PanA10_staging


select * from [anagrafiche_id] where oid=10014518 for xml auto,ELEMENTS XSINIL

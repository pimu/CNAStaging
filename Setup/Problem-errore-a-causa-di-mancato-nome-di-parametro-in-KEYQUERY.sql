select * from CNAStagingForPandora.dbo.PanA10_staging_pacchi p inner join CNAStagingForPandora.dbo.PanA10_staging_dipendenze d on p.PACCO=d.PACCO order by p.PACCO,d.CLASSE

----select case when KEYQUERY = replace(KEYQUERY,'!ENTE_TABLE?''','!ENTE_TABLE?'' as aaa') then 0 else 1 end as s from CNAStagingForPandora.dbo.PanA10_staging_dipendenze
----select id_servizio_comp as '@id_serv_comp' ,sc.codice_part as '@codice_part',sc.id_cliente as '@id_anagrafica','!ENTE_TABLE  ?'  from servizi_comprati sc join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off   join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio   where so.id_md is not null and sc.codice_part=[dbo].[FromOIDTocodice_part]({1}) and sc.id_servizio_comp = [dbo].[FromOIDToid_anagrafica]({1})


--select replace(
--'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE  ?''  from servizi_comprati sc join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off   join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio   where so.id_md is not null and sc.codice_part=[dbo].[FromOIDTocodice_part]({1}) and sc.id_servizio_comp = [dbo].[FromOIDToid_anagrafica]({1})',
--',''!ENTE_TABLE  ?''',
--',''!ENTE_TABLE  ?'' as BOH1'
--) 


select * from CNAStagingForPandora.dbo.PanA10_staging

select * from obs.ops_log_all


--select OID, 
--id_servizio_comp as '@id_serv_comp', [dbo].[FromOIDToid_anagrafica](OID),
--sc.codice_part as '@codice_part', [dbo].[FromOIDTocodice_part](OID), 
--sc.id_cliente as '@id_anagrafica','!ENTE_TABLE  ?'  
--from servizi_comprati sc 
--join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off   
--join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio   
--where so.id_md is not null 
----and (
----(sc.codice_part=[dbo].[FromOIDTocodice_part](10000003) and sc.id_servizio_comp = [dbo].[FromOIDToid_anagrafica](10000003))
----or
----(sc.codice_part=[dbo].[FromOIDTocodice_part](10065226) and sc.id_servizio_comp = [dbo].[FromOIDToid_anagrafica](10065226))
----or
----(sc.codice_part=[dbo].[FromOIDTocodice_part](10043886) and sc.id_servizio_comp = [dbo].[FromOIDToid_anagrafica](10043886))
----)
--order by OID
----10000003
----10065226
----10043886

---- per ripetere gli eventi..
--insert into obs.ops_log_all (table_name,table_oid,operation,record_oid,record_pkey,cols_upd,status,data_cre,ente_oid,persona_oid )
--select table_name,table_oid,operation,record_oid,record_pkey,cols_upd,status,getdate(),ente_oid,persona_oid from obs.ops_log_all where table_name='servizi_comprati'

-- come erano le definizioni anche se KEYQUERY era spezzata con carriage return ...
--USE [CNAStagingForPandora]
--GO
--SET IDENTITY_INSERT [dbo].[PanA10_staging_dipendenze] ON 
--GO
--INSERT [dbo].[PanA10_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (3, N'ANAGID', N'Anagrafiche_id', N'*', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL)
--GO
--INSERT [dbo].[PanA10_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) 
--VALUES (
--4, N'MdEnte', N'servizi_comprati', N'*', N'0', N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?''  from servizi_comprati sc join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio where so.id_md is not null and sc.codice_part=[dbo].[FromOIDTocodice_part]({1}) and sc.id_servizio_comp = [dbo].[FromOIDToid_anagrafica]({1})', N'Data_inizio_validita,Data_fine_validita,a_cura_di,id_centro_gest,codice_sede,campo_prov,campo_prov_2,nota_prov,nota_prov_2,dec_prov,dec_prov_2,id_motivo_inizio,id_motivo_fine', N'9,21,22,10,7,6,25,26,5,33,32,23,24')
--GO
--SET IDENTITY_INSERT [dbo].[PanA10_staging_dipendenze] OFF
--GO

--- cosa fatto pwer sistemare: aggiunta di nome al parametro (costante) !ENTE_TABLE? - prima c'era <<!ENTE_TABLE?>> ora <<!ENTE_TABLE? as DummyName>> ...
if(1=0)
begin
use CNAStagingForPandora
update [dbo].[PanA10_staging_dipendenze] set [KEYQUERY] = N'select id_servizio_comp as ''@id_serv_comp'' ,sc.codice_part as ''@codice_part'',sc.id_cliente as ''@id_anagrafica'',''!ENTE_TABLE?'' as DummyName from servizi_comprati sc join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio where so.id_md is not null and sc.codice_part=[dbo].[FromOIDTocodice_part]({1}) and sc.id_servizio_comp = [dbo].[FromOIDToid_anagrafica]({1})' where oid=4
end

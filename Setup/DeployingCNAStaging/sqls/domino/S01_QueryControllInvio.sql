



--- prendiamo tutte le anagrafiche interessanti (da servizi comprati di Pandora) 
--- per ogni anagrafica, faccio una update finta in modo da far scattare il trigger. 

begin transaction
update anagrafiche_vr set ragione_sociale=ragione_sociale ,data_upd = getdate(),ute_upd='dbauser' where id_anagrafica in
(
select  ai.id_anagrafica from  siaerdbpand.PandoraProd10.dbo.anagrafiche_id ai 
 join siaerdbpand.PandoraProd10.dbo.anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
join siaerdbpand.PandoraProd10.dbo.servizi_comprati sc on  sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
 join siaerdbpand.PandoraProd10.dbo.servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off and so.id_md is not null
 join siaerdbpand.PandoraProd10.dbo.servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
left join sixdb1.md_pp10.dbo.ente e  on e.cod=ai.codice collate SQL_Latin1_General_CP1_CI_AS
where e.cod is null)
commit
rollback




 /*
--begin transaction
--update anagrafiche_vr set ragione_sociale=ragione_sociale where id_anagrafica=65991
--commit



-- select * from obs.ops_log_all order by oid desc

select api.* from indipendenti i join anagrafiche_id api  on api.id_anagrafica=i.id_indipendente and api.tipo_soggetto='P' and i.codice_part=api.codice_part
join anagrafiche_vr avp on avp.codice_part=api.codice_part and avp.id_anagrafica=api.id_anagrafica and avp.prog_vr=api.prog_vr_corr 
where i.id_anagrafica=32915

	( select codice_comune from comuni where comuni.descrizione=api.nascita_luogo) as 'pers/comune_nascita'

	BARLETTA
	110002

	select top 1 * from comuni where descrizione='BARLETTA' order by data_fine_validita desc
	select * from province where codice_provincia in ('072','110')

	select * from nazioni where descrizione like 'kas%'

*/






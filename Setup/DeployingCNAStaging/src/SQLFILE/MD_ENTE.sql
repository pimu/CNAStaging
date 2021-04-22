select cast(coalesce((
--select (
select ai.codice as 'ente/cod'
,av.codice_natura_giuridica as 'ente/natura_giuridica'
,ai.sigla as 'ente/sigla'
,ai.fine_iva as 'ente/data_fine_attiv_iva'
,ai.tipo_ente as 'ente/tipo_anagrafica'
,replicate('0', 16 - len(av.codice_fiscale)) +av.codice_fiscale as 'ente/cod_fiscale'
,rtrim(av.partita_iva) as 'ente/partita_iva'
,case
	when av.ragione_sociale is not null then av.ragione_sociale 
	else av.dati_identificativi
end as 'ente/ragione_sociale'
,av.omo_codice as 'ente/omo_codice'
,rtrim(av.codice_ateco) as 'ente/cod_attiv_istat_2007'
,cc.telefono as 'ente/telefono'
,cc.fax as 'ente/fax'
,cc.cellulare as 'ente/cellulare'
,cc.email as 'ente/email'

, isnull((select top 1 sc.codice_sede  from servizi_comprati sc
 join servizi s on s.id_servizio=sc.id_servizio and s.codice like 'cli%' 
 where  sc.id_cliente=av.id_anagrafica ORDER BY SC.DATA_FINE_VALIDITA DESC),'000' ) as 'ente/cliente_cna/cod_ufficio'

, isnull((select top 1 sc.data_inizio_validita  from servizi_comprati sc
 join servizi s on s.id_servizio=sc.id_servizio and s.codice like 'cli%' 
 where  sc.id_cliente=av.id_anagrafica ORDER BY SC.data_inizio_validita DESC), CAST('1888-11-11' as datetime) ) as 'ente/cliente_cna/ini_cliente'

,case 
	when av.stato_giuridico='0' then '1'
	when av.stato_giuridico=1 then 2
	when av.stato_giuridico=2 then 3
	when av.stato_giuridico=5 then 4 

end as 'ente/cliente_cna/stato_giuridico'
,av.tipo_contabilita as 'ente/cliente_cna/tipo_contabilita'
,av.tipo_contabilita_ap as 'ente/cliente_cna/tipo_contabilita_ap'
--,av.data_inizio_validita as 'ente/cliente_cna/ini_cliente'
,av.data_fine_validita as 'ente/cliente_cna/fine_amministrazione'
,av.data_cessazione_servizi as 'ente/cliente_cna/fine_cliente'
,av.numero_cciaa as 'ente/impresa/num_prov_cciaa'
,av.data_iscrizione_cciaa as 'ente/impresa/data_iscrizione_cciaa'
,av.data_inizio_attiv_cciaa as 'ente/impresa/data_ini_attiv'
,av.stato_attiv_cciaa as 'ente/impresa/stato_attivita'
,av.data_cessazione_cciaa as 'ente/impresa/data_cessaz_cciaa'
,av.numero_iscrizione_albo as 'ente/impresa/artigiana/num_aa'
,av.data_iscrizione_albo_aa as 'ente/impresa/artigiana/data_ini_attiv_aa'
,av.data_delibera_albo_aa as 'ente/impresa/artigiana/data_delibera_aa'
,av.data_cessazione_albo_aa as 'ente/impresa/artigiana/data_cessaz_aa'
,av.numero_iscrizione_albo_sep as 'ente/impresa/sepsez/num_ss'
,av.data_iscrizione_albo_sep as 'ente/impresa/sepsez/DATA_INI_ATTIV_SS'
,av.data_delibera_albo_sep as 'ente/impresa/sepsez/DATA_DELIBERA_SS'
,av.data_cessazione_albo_sep as 'ente/impresa/sepsez/data_cessaz_ss'
,av.data_inizio_commerciale as 'ente/impresa/commerciale/INI_COM'
,av.data_fine_commerciale as 'ente/impresa/commerciale/fine_com'
---sede 
,(select
	'SL' as 'tipo'
	,'1' as 'cod_insed'
	,av.data_inizio_validita as 'inizio'
	,av.data_fine_validita as 'fine'
	,case 
		when av.codice_comune is not null then av.codice_comune 
		else '999999'
		end as 'cod_comune'
	,av.indirizzo as 'indirizzo_comp'
	,av.localita as 'localita'
	,case when av.cap is null then '00000'
		else av.cap
	 end as 'cap'	
for xml path('dati_sedi'),elements,Type) as 'ente/sedi_md'

--- indipendenti
,(select 
	api.codice as 'pers/codice' 
	,avp.codice_fiscale as 'pers/cod_fiscale'
	,api.cognome as 'pers/cognome'
	,api.nome as 'pers/nome'
	,api.nascita_data as 'pers/data_nascita'
	,isnull(( select top 1  codice_comune from comuni where comuni.descrizione=api.nascita_luogo order by data_fine_validita
		--select codice_comune from comuni where comuni.descrizione=api.nascita_luogo
	),'999999') as 'pers/comune_nascita'
	,api.sesso as 'pers/sesso'
	,i.cod_persona as 'indip/cod_persona'
	,i.data_ingresso as 'indip/data_ingresso'
	,i.data_recesso as 'indip/data_recesso'
	,i.carica as 'indip/carica'
	,i.posizione as 'indip/posizione'
	,'RE' as 'dati_ind/tipo'
	,'1' as 'dati_ind/cod_indirizzo'
	, avp.codice_nazione as 'dati_ind/nazione'
	,case 
		when avp.codice_comune is not null then avp.codice_comune
		else '999999'
	end as 'dati_ind/cod_comune'
	,avp.indirizzo as 'dati_ind/indirizzo'
	,avp.localita as 'dati_ind/localita' 
	,case when avp.cap is null then '00000'
		else avp.cap
	end as 'dati_ind/cap'
	 from indipendenti i  join anagrafiche_id api  on api.id_anagrafica=i.id_indipendente and api.tipo_soggetto='P' and i.codice_part=api.codice_part
join anagrafiche_vr avp on avp.codice_part=api.codice_part and avp.id_anagrafica=api.id_anagrafica and avp.prog_vr=api.prog_vr_corr
where i.id_anagrafica=ai.id_anagrafica and i.codice_part=ai.codice_part 
for xml path('dati_indipendenti'),elements,Type) as 'ente/indipendenti'

,(select 
	s1.codice as 'codice_servizio' 
	,so1.id_md as 'id_servizio_offerto'
	,sc1.id_md as 'id_servizio_comprato'
	,sc1.data_inizio_validita as 'inizio_servizio'
	,sc1.data_fine_validita as 'fine_servizio'
	,sc1.codice_sede as 'coduff_servcomp'

	,case when sc1.id_motivo_inizio is not null then (select lv.codice from lista_valori lv where nome_campo='sc_motivo_inizio' and id_lista_valori=sc1.id_motivo_inizio)
		else null
	end  as 'sc_motivo_inizio'
	,case when sc1.id_motivo_inizio is not null then (select lv.codice from lista_valori lv where nome_campo='sc_motivo_fine' and id_lista_valori=sc1.id_motivo_inizio)
		else null
	end  as 'sc_motivo_fine'
	,sc1.campo_prov as 'campo_prov'
	,sc1.campo_prov_2 as 'campo_prov_2'
	, sc1.nota_prov as 'nota_prov'
	,sc1.nota_prov_2 as 'nota_prov_2'
	,sc1.dec_prov  as 'prov_dec1'
	,sc1.dec_prov_2 as 'prov_dec2' 
	,sc1.codice_segmento as 'tipo_servizio'
	,sc1.tipo_compenso as 'tipo_compenso'
	,RF.codice as 'codice_raggr_fatt'
	,RF.descrizione as 'descr_raggr_fatt'
	,case when tcd.descrizione is not null then tcd.descrizione		  else sc1.a_cura_di end as 'a_cura_di_sc'
	,sc1.riferimento_commerciale as 'riferimento_commerciale'
	
	from servizi_comprati sc1
	join servizi_offerti so1 on so1.codice_part=sc1.codice_part and so1.id_servizio_off=sc1.id_servizio_off and so1.id_md > '000000'-- i servizi di default hanno id_md = '000000'   
	join servizi s1 on s1.codice_part=sc1.codice_part and s1.id_servizio=so1.id_servizio and sc1.id_servizio=s1.id_servizio
	left join centri_gestionali CG on sc1.codice_part=cg.codice_part and sc1.id_centro_gest=cg.id_centro_gest
	left join [tab_cura_di] tcd on tcd.codice_part=sc1.codice_part and sc1.codice_cura_di=tcd.[codice_cura_di]
	left JOIN raggruppamenti_fatture RF ON sc1.id_raggruppamento_fatture=RF.id_raggruppamento 
	   AND sc1.codice_azienda_erogante=RF.codice_azienda 	AND sc1.codice_part=RF.codice_part

where  sc1.codice_part=ai.codice_part and sc1.id_cliente=ai.id_anagrafica and sc1.id_md is not null
for xml path('dati_servizio_comprato'),elements,Type) as 'ente/servizi_comprati'

 from  anagrafiche_id ai join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 left join contatti cc on cc.codice_part=ai.codice_part and cc.id_anagrafica=ai.id_anagrafica
 where ai.tipo_soggetto='E' -- and so.id_md is not null
 --and ai.id_anagrafica=38136
 and ai.id_anagrafica=@id_anagrafica and  ai.codice_part=@codice_part
 and exists (select 1 from servizi_comprati sc
	left join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off -- and so.id_md is not null
	left join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
	where   sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica  --and  sc.id_md is not null
 )
 

 	for xml path(''), elements ),(
--select 38136 as 'anagrafiche_id/oid' for xml path(''), elements xsinil
select @id_anagrafica as 'ente/oid',@codice_part as 'ente/codice_part' for xml path(''), elements xsinil
)) as xml)


-- 38136  21480   26866  32915 31319

/*
select * 
from  anagrafiche_ID ai 
	join SERVIZI_COMPRATI av	on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_CLIENTE
	join SERVIZI_OFFERTI SO  	on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_CLIENTE

	where ai.tipo_soggetto='P' -- and so.id_md is not null
	and ai.tipo_ente='P'

select * from servizi_comprati sc
 LEFT join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off and so.id_md is not null
 LEFT join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 LEFT join anagrafiche_id ai on sc.codice_part = ai.codice_part and sc.id_cliente = ai.id_anagrafica
 where   ai.tipo_soggetto='P' and    sc.id_md is not null



*/
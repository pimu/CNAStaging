select cast(coalesce((
select 
	ai.codice as 'pers/codice' 
	,av.codice_fiscale as 'pers/cod_fiscale'
	,ai.cognome as 'pers/cognome'
	,ai.nome as 'pers/nome'
	,ai.nascita_data as 'pers/data_nascita'
	,isnull(( select top 1  codice_comune from comuni where comuni.descrizione=ai.nascita_luogo order by data_fine_validita
		--select codice_comune from comuni where comuni.descrizione=api.nascita_luogo
		),'999999') as 'pers/comune_nascita'
	,ai.sesso as 'pers/sesso'	
	,ai.codice_nazionalita as 'pers/nazionalita'

	, (select top 1 sc.codice_sede  from servizi_comprati sc
 join servizi s on s.id_servizio=sc.id_servizio and s.codice like 'cli%' 
 where  sc.id_cliente=av.id_anagrafica ORDER BY SC.DATA_FINE_VALIDITA DESC ) as 'pers/clientep/cod_ufficio'
	
, (select top 1 sc.data_inizio_validita  from servizi_comprati sc
 join servizi s on s.id_servizio=sc.id_servizio and s.codice like 'cli%' 
 where  sc.id_cliente=av.id_anagrafica ORDER BY SC.data_inizio_validita DESC ) as 'pers/clientep/ini_cliente'

-- dati indirizzo
,(select
	'RE' as 'tipo'
	,'1' as 'cod_indirizzo'
	,av.data_inizio_validita as 'inizio'
	, av.codice_nazione as 'nazione'
	,case 
		when av.codice_comune is not null then av.codice_comune 
		else '999999'
		end as 'cod_comune'
	,av.indirizzo as 'indirizzo'
	,av.localita as 'localita'
	,case when av.cap is null then '00000'
		else av.cap
	end	as 'cap'
	
for xml path('dati_sedi'),elements,Type) as 'pers/sedi_md'
	-- servizi comprati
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
	,sc1.nota_prov as 'nota_prov'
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
	join servizi_offerti so1 on so1.codice_part=sc1.codice_part and so1.id_servizio_off=sc1.id_servizio_off and  so1.id_md > '000000'-- i servizi di default hanno id_md = '000000'   
	join servizi s1 on s1.codice_part=sc1.codice_part and s1.id_servizio=so1.id_servizio and sc1.id_servizio=s1.id_servizio
	left join centri_gestionali CG on sc1.codice_part=cg.codice_part and sc1.id_centro_gest=cg.id_centro_gest
	left join [tab_cura_di] tcd on tcd.codice_part=sc1.codice_part and sc1.codice_cura_di=tcd.[codice_cura_di]
	left JOIN raggruppamenti_fatture RF ON sc1.id_raggruppamento_fatture=RF.id_raggruppamento 
	AND sc1.codice_azienda_erogante=RF.codice_azienda 	AND sc1.codice_part=RF.codice_part

	where  sc1.codice_part=ai.codice_part and sc1.id_cliente=ai.id_anagrafica and sc1.id_md is not null 
	for xml path('dati_servizio_comprato'),elements ,Type) as 'pers/servizi_comprati'


	from  anagrafiche_id ai join anagrafiche_vr av
	on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
	left join contatti cc on cc.codice_part=ai.codice_part and cc.id_anagrafica=ai.id_anagrafica

	where ai.tipo_soggetto='P' -- and so.id_md is not null
	and ai.tipo_ente='P'

	--and ai.id_anagrafica = 43448
	and  ai.id_anagrafica=@id_anagrafica and  ai.codice_part=@codice_part
	for xml path(''), elements ),(
	select @id_anagrafica as 'ente/oid',@codice_part as 'ente/codice_part' for xml path(''), elements xsinil
	--select 43448 as 'pers/oid',10 as 'pers/codice_part' for xml path(''), elements xsinil
)) as xml)


-- 20515   43446   43447   43448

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
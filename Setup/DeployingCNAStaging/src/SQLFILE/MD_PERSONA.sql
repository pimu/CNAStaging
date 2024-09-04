select cast(coalesce((
select 
	 ai.codice as 'pers/codice'  
	,'2023.03.13' as 'pers/ver_mdpand'
	,av.codice_fiscale as 'pers/cod_fiscale'
	,ai.cognome as 'pers/cognome'
	,ai.nome as 'pers/nome'
	,ai.nascita_data as 'pers/data_nascita'
	,isnull(ai.comune_nascita,'999999') as 'pers/comune_nascita'
	--,isnull(( select top 1  codice_comune from comuni where comuni.descrizione=ai.nascita_luogo order by data_fine_validita
		--select codice_comune from comuni where comuni.descrizione=api.nascita_luogo
		--),'999999') as 'pers/comune_nascita'
	,ai.sesso as 'pers/sesso'
	,ai.cas_prev_cod_fiscale_incaricato as 'pers/cod_fiscale_incaricato' -- gestire la tabella cassetto_prevvidenziale legata alla persona in relazione uno a uno
	,ai.cas_prev_data_firma_delega as 'pers/data_firma_delega'
	,ai.cas_prev_data_ritiro_delega as 'pers/data_ritiro_delega' -- fine cassetto prevvidenziale
	,ainf.desc_attiv_complessiva as 'pers/desc_attiv_complessiva' -- inizio documento di riconoscimento
	,ainf.doc_ric_tipo as 'pers/tipo_doc_riconoscimento'
	,rtrim(ainf.doc_ric_numero) as 'pers/numero_doc_riconoscimento'
	,ainf.doc_ric_data_rilascio as 'pers/dt_rilascio_doc_riconoscimento'
	,ainf.doc_ric_data_scadenza as 'pers/dt_fine_doc_riconoscimento'
	,ainf.doc_ric_localita_nascita as 'pers/localita_nascita'
	,ainf.doc_ric_ente_rilascio as 'pers/ente_doc_riconoscimento'
	,ainf.doc_ric_comune_ente as 'pers/comune_ente_doc_riconoscimento'
	,ainf.doc_ric_localita_ente as 'pers/localita_ente_doc_riconoscimento' --fine documenti riconoscimento
    ,ai.data_decesso as 'pers/data_decesso'
	,case when (coalesce(av.codice_lingua,'IT') = 'IT') then 'I' else case when coalesce(av.codice_lingua,'IT') = 'DE' then 'T' else null end end as 'pers/codice_lingua' --- GESTIRE LA CASISTICA I che sbianca a null su MD


	,av.forzatura_cf as 'pers/forzatura_cf'
	,rtrim(av.stato_civile) as 'pers/stato_civile' -- valore ultimo dello stato civile, sull onpostStatoCivile di persona se pOld <> pNew e pOld diverso da null -> creo personaSto 
	,av.var_st_civile_aaaamm as 'pers/var_st_civile_aaaamm' -- per lo stato civile
	,av.data_inizio_validita as 'pers/data_inizio_validita' -- per lo stato civile
	, ai.id_anagrafica as 'pers/ai_oid'
	,cc.telefono as 'pers/telefono'
	,cc.cellulare as 'pers/cellulare'
	,cc.email as 'pers/email'

	,ainf.titolo_studio as 'pers/titolo_studio'
	,ainf.comune_nazionalita as 'pers/comune_nazionalita'
	,(select top 1 codice_istat from nazioni nn where nn.codice_nazione=ainf.comune_nazionalita) as 'pers/comune_nazionalita_istat'
	,ainf.data_scad_permesso_soggiorno as 'pers/data_scad_permesso_soggiorno'
    ,ai.nota_persona as 'pers/nota_persona'
    ,(select top 1 codice from lista_valori lv where lv.id_lista_valori=ainf.id_invio_posta and lv.nome_campo='invio_posta' and lv.codice_part=av.codice_part) as 'pers/invio_posta'
	, left(ai.nota1,80) as 'pers/clientep/nota1'
    , left(ai.nota2,80) as 'pers/clientep/nota2'
	, left(ai.nota3,80) as 'pers/clientep/nota3'
	,av.data_fine_validita as 'pers/clientep/fine_amministrazione'
    ,av.data_cessazione_servizi as  'pers/clientep/fine_cliente_p'
    ,case when ai.inizio_cliente is not null then ainf.cas_fisc_delega end as 'pers/clientep/delega_cassetto_fiscale'
	--ainf.cas_fisc_delega as 'pers/clientep/delega_cassetto_fiscale'
    ,ainf.cas_fisc_data_attivazione as 'pers/clientep/data_attivazione_cassetto_fisc'
    ,ainf.cas_fisc_data_revoca as 'pers/clientep/data_revoca_cassetto_fiscale'
	,case when ainf.a_cura_di is not null and len(ainf.a_cura_di) > 35 then substring(ainf.a_cura_di,1,35) 
		  when ainf.a_cura_di is not null and len(ainf.a_cura_di) < 35 	then ainf.a_cura_di 
		  else ainf.a_cura_di
	 end as 'pers/clientep/a_cura_di'

	,isnull(av.cod_ufficio_principale ,(select top 1 sc.codice_sede  from servizi_comprati sc
 join servizi s on s.id_servizio=sc.id_servizio and s.codice like 'cli%' 
 where  sc.id_cliente=av.id_anagrafica ORDER BY SC.DATA_FINE_VALIDITA DESC )) as 'pers/clientep/cod_ufficio'
	
 

 , case when ai.inizio_cliente is not null then ai.inizio_cliente 
		when (select count(*)  from servizi_comprati sc  join servizi s on s.id_servizio=sc.id_servizio and s.codice like 'cli%' 
		where  sc.id_cliente=av.id_anagrafica ) > 0 then isnull(ai.inizio_cliente, CAST('1888-11-11' as datetime) ) 
	end as 'pers/clientep/ini_cliente'
 --isnull(ai.inizio_cliente, CAST('1888-11-11' as datetime) ) as 'pers/clientep/ini_cliente'

-- dati indirizzo
	,(select 
		     id_insed as 'tipo'
			,codice_part
			,id_anagrafica
			,prog_vr
			,id_insed as 'cod_indirizzo'
			,drp.toponimo as 'toponimo'
			,drp.indirizzo as 'indirizzo'
			,rtrim(num_civico) as 'num_civico'
			,	case 
			when codice_comune is not null then codice_comune
			else '999999'
			end  as 'cod_comune'
			,drp.localita as 'localita'
			,drp.localita_estera as 'localita_estera'
			,case when isnull(cod_localita,'')='' then '00' else cod_localita end  as 'cod_localita'
			,drp.cap as 'cap'
			,drp.codice_nazione as 'nazione'
 			,drp.flag_trasformazione as 'flag_trasformazione'
			,case when drp.inizio_sl_re is not null then inizio_sl_re
				  when drp.inizio_df is not null then inizio_df
					else inizio_rp
			end  as 'data_var_indirizzo'	
            ,drp.telefono
			,drp.fax
			,drp.cellulare
			,drp.email
			, sl_re as flgre
			,df  as flgdf			
			,rp  as flgrp
			  
	--select 'RE' as tipo, av.codice_part,av.id_anagrafica,av.prog_vr,id_insed,toponimo,dre.indirizzo,num_civico,dre.codice_comune,dre.localita,localita_estera,dre.cap,dre.codice_nazione,inizio_sl_re  as data_var_indirizzo,dre.flag_trasformazione ,dre.Telefono,dre.fax,dre.cellulare,dre.email
	--, lzq1.cod_localita 
	--from anagrafiche_vr av   join dati_indirizzi dre on av.codice_part=dre.codice_part and av.id_anagrafica=dre.id_anagrafica	and dre.id_insed=av.id_sl_re 
	--	left join localita lzq1 on dre.codice_comune=lzq1.cod_comune_riferimento and dre.localita=lzq1.denominazione and  dre.localita is not null 
	--union all
	--select 'DF' as tipo, av.codice_part,av.id_anagrafica,av.prog_vr,id_insed,toponimo,ddf.indirizzo,num_civico,ddf.codice_comune,ddf.localita,localita_estera,ddf.cap,ddf.codice_nazione, inizio_df   as data_var_indirizzo,ddf.flag_trasformazione ,ddf.Telefono,ddf.fax,ddf.cellulare,ddf.email
	--, lzq2.cod_localita 
	--from anagrafiche_vr av  join dati_indirizzi ddf on av.codice_part=ddf.codice_part and av.id_anagrafica=ddf.id_anagrafica	and ddf.id_insed=av.id_df
	--	left join localita lzq2 on ddf.codice_comune=lzq2.cod_comune_riferimento and ddf.localita=lzq2.denominazione and  ddf.localita is not null 
	--union all
	--select 'RP' as tipo, av.codice_part,av.id_anagrafica,av.prog_vr,id_insed,toponimo,drp.indirizzo,num_civico,drp.codice_comune,drp.localita,localita_estera
	--,drp.cap,drp.codice_nazione, inizio_rp  as data_var_indirizzo,drp.flag_trasformazione ,drp.Telefono,drp.fax,drp.cellulare,drp.email
	--, lzq3.cod_localita 
	from  dati_indirizzi drp 
left join localita lzq3 on drp.codice_comune=lzq3.cod_comune_riferimento and drp.localita=lzq3.denominazione and  drp.localita is not null 
	where drp.codice_part=av.codice_part and drp.id_anagrafica=av.id_anagrafica -- and g.prog_vr=av.prog_vr
	  for xml path('indirizzo_i'), Type, elements) as 'pers/indirizzi'
	  
	  	-- servizi comprati
,(select 
	s1.codice as 'codice_servizio' 
	,so1.id_md as 'id_servizio_offerto'
    ,substring(sc1.id_md,2,6) as 'id_servizio_comprato'
    --,sc1.id_md as 'id_servizio_comprato'
	,sc1.data_inizio_validita as 'inizio_servizio'
	,sc1.data_fine_validita as 'fine_servizio'
	 ,coalesce(cg.codice,sc1.codice_sede) as 'coduff_servcomp'
	,case when sc1.id_motivo_inizio is not null then (select lv.codice from lista_valori lv where nome_campo='sc_motivo_inizio' and id_lista_valori=sc1.id_motivo_inizio and lv.codice_part=av.codice_part)
		else null
	end  as 'sc_motivo_inizio'
	,case when sc1.id_motivo_fine is not null then (select lv.codice from lista_valori lv where nome_campo='sc_motivo_fine' and id_lista_valori=sc1.id_motivo_fine and lv.codice_part=av.codice_part)
		else null
	end  as 'sc_motivo_fine'
	,left(sc1.campo_prov,20) as 'campo_prov'
	,left(sc1.campo_prov_2,40) as 'campo_prov_2'
	,left(sc1.nota_prov,150) as 'nota_prov'
	,left(sc1.nota_prov_2,256) as 'nota_prov_2'
	,sc1.dec_prov  as 'prov_dec1'
	,sc1.dec_prov_2 as 'prov_dec2' 
	,sc1.codice_segmento as 'tipo_servizio'
	,sc1.codice_azienda_erogante as 'codice_azienda_erogante'
	,sc1.tipo_compenso as 'tipo_compenso'
	,RF.codice as 'codice_raggr_fatt'
	,RF.descrizione as 'descr_raggr_fatt'
	,sc1.email as 'email'
	,sc1.stato_servizio as 'stato_servizio'
	,sc1.presentatore_alternativo as 'presentatore_alternativo'
	,case when tcd.descrizione is not null then tcd.descrizione
		   else case 
		  			when sc1.a_cura_di is  null then sc1.a_cura_di
		  			when sc1.a_cura_di is not null and len(sc1.a_cura_di) <= 35 then sc1.a_cura_di
		  			else substring(sc1.a_cura_di,1,35)
		  		end 
	end as 'a_cura_di_sc'
	,case when tcdb.descrizione is not null then tcdb.descrizione
		  else sc1.a_cura_di_back end as 'a_cura_di_sc_back'
	--,(select codice from lista_valori lv where lv.id_lista_valori=sc1.id_motivo_inizio) as 'motivo_inizio_servizio'
	--,(select codice from lista_valori lv where lv.id_lista_valori=sc1.id_motivo_fine) as 'motivo_fine_servizio'
	,sc1.riferimento_commerciale as 'riferimento_commerciale'
	,case when id_anagrafica_ft is not null then (select top 1 codice from anagrafiche_id where id_anagrafica= sc1.id_anagrafica_ft)
		   else null
	end as 'cod_impresa_rifer'
	,sc1.produzione_elaborati_fine_anno as 'produzione_elaborati_fine_anno'
	,case 
		when (select valore_iniziale from configurazioni where chiave='anagrafiche.gestoreAnagrafico.dataPerAntiricGestionePandora') = 1 then sc1.data_incarico_antiriciclaggio
	end as 'data_incarico_antiriciclaggio' -- work in progress
	from servizi_comprati sc1
	join servizi_offerti so1 on so1.codice_part=sc1.codice_part and so1.id_servizio_off=sc1.id_servizio_off  and so1.id_md > '000000'-- i servizi di default hanno id_md = '000000'   
	join servizi s1 on s1.codice_part=sc1.codice_part and s1.id_servizio=so1.id_servizio and sc1.id_servizio=s1.id_servizio
	left join centri_gestionali CG on sc1.codice_part=cg.codice_part and sc1.id_centro_gest=cg.id_centro_gest
	left join [tab_cura_di] tcd on tcd.codice_part=sc1.codice_part and sc1.codice_cura_di=tcd.[codice_cura_di]
	left join [tab_cura_di] tcdb on tcdb.codice_part=sc1.codice_part and sc1.codice_cura_di_back=tcdb.[codice_cura_di]
	left JOIN raggruppamenti_fatture RF ON sc1.id_raggruppamento_fatture=RF.id_raggruppamento 
	   AND sc1.codice_azienda_erogante=RF.codice_azienda 	AND sc1.codice_part=RF.codice_part
	   AND NOT(sc1.codice_part ='45' and sc1.codice_azienda_erogante ='G1014502')

where  sc1.codice_part=ai.codice_part and sc1.id_cliente=ai.id_anagrafica  and sc1.id_md is not null
for xml path('dati_servizio_comprato'),elements ,Type) as 'pers/servizi_comprati'
	

--privacy
,(
	SELECT 
		codice_azienda
	,inizio
	,fine
	,(select top 1 codice from lista_valori lv where lv.id_lista_valori=py.id_consenso and lv.nome_campo='consenso' and lv.codice_part=py.codice_part) as 'consenso'
	,md_flag_trattamento_196
	,md_flag_mkt
	,md_flag_diffusione_internet
	,md_flag_comunic_altri_soci
	--,(select top 1 codice from lista_valori lv where lv.id_lista_valori=py.informativa and lv.nome_campo='informativa' and lv.codice_part=py.codice_part) as 'informativa'
	,informativa 
	,id_pandora

	FROM privacy py
	where ai.codice_part = py.codice_part and ai.id_anagrafica = py.id_anagrafica  --and  ai.codice = py.codice_azienda
for xml path('dati_privacy_persona_md'), elements,Type) as 'pers/privacy'


,(
	select distinct  t1.codice_cura_di as id_cura_di, t1.codice_cura_di, t1.descrizione,t1.inizio,t1.fine,t1.uff,t1.cod  from (
	select codice_cura_di ,a_cura_di,'SERVIZI_COMPRATI' as origine from servizi_comprati  where codice_part=ai.codice_part and id_cliente=ai.id_anagrafica
	union all
	select codice_cura_di_back ,a_cura_di_back,'SERVIZI_COMPRATI' as xorigine from servizi_comprati  where codice_part=ai.codice_part and id_cliente=ai.id_anagrafica
	union all
	select codice_cura_di ,a_cura_di,'ANAGRAFICHE_INF' as origine from anagrafiche_inf  where codice_part=ai.codice_part and id_anagrafica=ai.id_anagrafica
	)aaa_curadi
	left join tab_cura_di t1 on aaa_curadi.codice_cura_di = t1.codice_cura_di 
	where t1.codice_part is not null
for xml path('dati_tab_cura_di_blb'),elements,Type) as 'pers/tab_cura_di_blb'

--pec
 ,(
	SELECT 
	   id as id_pandora
      ,nome
      ,data_richiesta
      ,data_attivazione
      ,id_rilasciata_da
	  ,lv.codice as rilasciata_da
      ,pubblicata_su_registro_imprese
      ,anno_promozione
      ,data_ultimo_rinnovo
      ,data_disdetta
      ,nota
      ,invio_informazioni
      ,firma_digitale
      ,tipo_casella
      ,data_scadenza
      ,procura
      ,canone_omaggio
      ,pubblicazione_ri_omaggio
	  from pec  p
	  left join ( select * from lista_valori where nome_campo = 'rilasciata_da' and codice_part= ai.codice_part ) lv 
	  		on p.codice_part = lv.codice_part and p.id_rilasciata_da = lv.id_lista_valori
	 where ai.codice_part = p.codice_part and ai.id_anagrafica = p.id_anagrafica  

for xml path('dati_pec_md'),elements,Type) as 'pers/pec_md'


--pensionati
 ,(
	SELECT 
	  cod_ufficio
	  ,data_adesione_fnap
	  ,pen.inizio
	  ,pen.fine
	  ,lv.codice as adesione_da	
	  from pensionati  pen
	  left join ( select * from lista_valori where nome_campo = 'adesione_da' and codice_part= ai.codice_part ) lv 
	  		on pen.codice_part = lv.codice_part and pen.id_adesione_da = lv.id_lista_valori
	 where ai.codice_part = pen.codice_part and ai.id_anagrafica = pen.id_anagrafica  
for xml path('dati_pensionati'),elements,Type) as 'pers/pens'


 from  anagrafiche_id ai join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 join anagrafiche_inf ainf on ainf.codice_part=ai.codice_part and ainf.id_anagrafica =ai.id_anagrafica
  left join ( select cc2.*, row_number() over (partition by id_anagrafica  order by flag_default desc ) as rncc2   from contatti cc2 ) cc on cc.codice_part=ai.codice_part and cc.id_anagrafica=ai.id_anagrafica and rncc2 =1
  
  where ai.tipo_soggetto='P' and ai.tipo_ente='P' -- and so.id_md is not null
-- and ai.id_anagrafica = 99255
--and ai.id_anagrafica in (61018)
 and ai.id_anagrafica=@id_anagrafica and  ai.codice_part='@codice_part'
 


--and ai.id_anagrafica=99255
	for xml path(''), elements ),(
--select 99255 as 'anagrafiche_id/oid',10 as 'anagrafiche_id/codice_part' for xml path(''), elements xsinil
select @id_anagrafica as 'anagrafiche_id/oid','@codice_part' as 'anagrafiche_id/codice_part' for xml path(''), elements xsinil
)) as xml)







 

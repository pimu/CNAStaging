select cast(coalesce((
--select (
select ai.codice as 'ente/cod'
,av.codice_natura_giuridica as 'ente/natura_giuridica'
,ai.sigla as 'ente/sigla'
,ai.data_inizio_iva as 'ente/data_ini_attiv_iva'
,ai.fine_iva as 'ente/data_fine_attiv_iva'
,ai.tipo_ente as 'ente/tipo_anagrafica'
,replicate('0', 16 - len(av.codice_fiscale)) +av.codice_fiscale as 'ente/cod_fiscale'
,av.partita_iva as 'ente/partita_iva'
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
,inf.sezione as 'ente/sezione'
,inf.tipo_ini_attiv  as 'ente/tipo_ini_attiv'
,inf.start_up  as 'ente/start_up'
,inf.solo_iscritto_cciaa  as 'ente/solo_iscritto_cciaa'
,inf.no_impresa  as 'ente/no_impresa'
,inf.pmi  as 'ente/pmi'   
,inf.pratiche_iscr_in_cna as 'ente/pratiche_iscr_in_cna'
,inf.data_adesione_consorzio as 'ente/data_adesione_consorzio'
--,(select top 1 codice from lista_valori lv where lv.id_lista_valori=inf.ditte_no_profit and lv.nome_campo='ditte_no_profit' and lv.codice_part=av.codice_part) as 'ente/ditte_no_profit'
--,inf.ditte_no_profit   as 'ente/ditte_no_profit'
,inf.societa_stato  as 'ente/stato_societa'
,inf.societa_situazione as 'ente/situazione_societa'
,inf.societa_data_costituzione as 'ente/data_costituzione_societa'
,inf.societa_comune_costituzione as 'ente/comune_costituzione_societa'
,inf.societa_data_scadenza as 'ente/data_scadenza_societa'
,inf.desc_attiv_complessiva  as 'ente/desc_attiv_complessiva' 
 -- da [doc_ric_tipo] fibo a [doc_ric_localita_ente] sono di persona e non vanno presi
--      ,doc_ric_tipo  ,doc_ric_numero  ,doc_ric_data_rilascio  ,doc_ric_data_scadenza  ,doc_ric_localita_nascita  ,doc_ric_ente_rilascio ,doc_ric_comune_ente  ,doc_ric_localita_ente
,inf.inps_data_num_dip as 'ente/data_num_dip_inps'  
,inf.inps_num_dip as 'ente/num_dip_inps' 

, isnull((select top 1 sc.codice_sede  from servizi_comprati sc
 join servizi s on s.id_servizio=sc.id_servizio and s.codice like 'cli%' 
 where  sc.id_cliente=av.id_anagrafica ORDER BY SC.DATA_FINE_VALIDITA DESC),'000' ) as 'ente/cliente_cna/cod_ufficio'
	
--, isnull((select top 1 sc.data_inizio_validita  from servizi_comprati sc
-- join servizi s on s.id_servizio=sc.id_servizio and s.codice like 'cli%' 
-- where  sc.id_cliente=av.id_anagrafica ORDER BY SC.data_inizio_validita DESC), CAST('1888-11-11' as datetime) ) as 'ente/cliente_cna/ini_cliente'

, isnull(ai.inizio_cliente, CAST('1888-11-11' as datetime) ) as 'ente/cliente_cna/ini_cliente'

,av.tipo_contabilita as 'ente/cliente_cna/tipo_contabilita'
,av.tipo_contabilita_ap as 'ente/cliente_cna/tipo_contabilita_ap'
--,av.data_inizio_validita as 'ente/cliente_cna/ini_cliente' ------ -- DA CONTROLLARE
,av.data_fine_validita as 'ente/cliente_cna/fine_amministrazione'
,av.data_cessazione_servizi as 'ente/cliente_cna/fine_cliente' ------ -- DA CONTROLLARE

,(select top 1 codice from lista_valori lv where lv.id_lista_valori=av.id_motivo_adesione and lv.nome_campo='motivo_adesione' and lv.codice_part=av.codice_part) as 'ente/cliente_cna/motivo_adesione'
,(select top 1 codice from lista_valori lv where lv.id_lista_valori=av.id_motivo_chiusura and lv.nome_campo='motivo_chiusura' and lv.codice_part=av.codice_part) as 'ente/cliente_cna/motivo_chiusura'
,ai.note as 'ente/cliente_cna/nota_1_2_3' 
,av.data_inizio_validita as 'ente/cliente_cna/data_inizio_validita' ------ -- DA CONTROLLARE
,av.data_fine_validita as 'ente/cliente_cna/data_fine_validita' ------ -- DA CONTROLLARE

,av.inizio_trasf_soc as 'ente/cliente_cna/inizio_divisione_trasformazione'
,av.fine_trasf_soc as 'ente/cliente_cna/fine_divisione_trasformazione'

,inf.righe_presunte as 'ente/cliente_cna/righe_presunte'
,inf.volume_affari_presunto as 'ente/cliente_cna/volume_affari_presunto'
,inf.cas_fisc_delega as 'ente/cliente_cna/delega_cassetto_fiscale'
,inf.cas_fisc_data_attivazione as 'ente/cliente_cna/data_attivazione_cassetto_fisc'
,inf.cas_fisc_data_revoca as 'ente/cliente_cna/data_revoca_cassetto_fiscale'
,inf.fat_elet_delega as 'ente/cliente_cna/delega_fatture_elettroniche'  
,inf.fat_elet_data_attivazione  as 'ente/cliente_cna/data_attivazione_fatture_elettro' 
,inf.fat_elet_data_revoca as 'ente/cliente_cna/data_revoca_fatture_elettroniche'
,inf.fat_elet_data_conf_delega as 'ente/cliente_cna/data_conf_delega_fe'
,inf.fat_elet_progressivo as 'ente/cliente_cna/progressivo_fe'
,inf.conai_iscrizione as 'ente/cliente_cna/conai_iscrizione'
,inf.conai_data_iscrizione as 'ente/cliente_cna/conai_data_iscrizione'
,inf.conai_importo_iscr_versato as 'ente/cliente_cna/conai_importo_iscr_versato'
,inf.conai_codice_socio as 'ente/cliente_cna/conai_codice_socio'
,inf.conai_descrizione as 'ente/cliente_cna/conai_descrizione'
,inf.conai_importatore as 'ente/cliente_cna/conai_importatore'
,inf.conai_esportatore as 'ente/cliente_cna/conai_esportatore'
,inf.conai_produttore as 'ente/cliente_cna/conai_produttore'
,inf.conai_utilizzatore as 'ente/cliente_cna/conai_utilizzatore'
--impresa

,inf.albo_coop_num_iscriz as 'ente/impresa/num_iscriz_albo_coop'
,inf.albo_coop_sezione_iscriz as 'ente/impresa/sezione_iscriz_albo_coop'
,av.numero_cciaa as 'ente/impresa/num_prov_cciaa'
,av.data_iscrizione_cciaa as 'ente/impresa/data_iscrizione_cciaa'
,av.data_inizio_attiv_cciaa as 'ente/impresa/data_ini_attiv'
,av.data_cessazione_cciaa as 'ente/impresa/data_cessaz_cciaa'
--,av.stato_attiv_cciaa as 'ente/impresa/stato_attivita'  -- ####################################### AGNESE:  DOPO AVER SISTEMATO PANDORA E' PIU CORRETTO MANDARE QUESTO
-- ,case 
	-- when av.stato_giuridico='0' then '1'
	-- when av.stato_giuridico=1 then 2
	-- when av.stato_giuridico=2 then 3
	-- when av.stato_giuridico=5 then 4 
-- end as 'ente/impresa/stato_attivita'
,av.stato_giuridico as 'ente/impresa/stato_attivita'
--ente/impresa/autotrasportatore
-- da [doc_ric_tipo] fibo a [doc_ric_localita_ente] sono di persona e non vanno presi
,inf.autotrasp_inizio  as 'ente/impresa/autotrasportatore/ini_autotrasp'
,inf.autotrasp_fine as 'ente/impresa/autotrasportatore/fine_autotrasp'
,inf.autotrasp_prov as 'ente/impresa/autotrasportatore/prov_autotrasp'
,inf.autotrasp_num as 'ente/impresa/autotrasportatore/num_autotrasp'
,inf.autotrasp_portata_carrozz_prev as 'ente/impresa/autotrasportatore/portata_carroz_prev'
,inf.autotrasp_portata_carrozz_sec as 'ente/impresa/autotrasportatore/portata_carroz_sec'
,inf.autotrasp_totale_portata as 'ente/impresa/autotrasportatore/totale_portata'
,inf.autotrasp_trasporti_internazionali as 'ente/impresa/autotrasportatore/trasporti_internazionali'
,inf.autotrasp_tipo_carrozzeria_prev as 'ente/impresa/autotrasportatore/tipo_carrozzeria_prev'
,inf.autotrasp_tipo_carrozzeria_sec as 'ente/impresa/autotrasportatore/tipo_carrozzeria_sec'
,inf.autotrasp_rinnovo_iscriz_albo as 'ente/impresa/autotrasportatore/rinnovo_iscriz_albo'


,av.numero_iscrizione_albo as 'ente/impresa/artigiana/num_aa'
,av.data_iscrizione_albo_aa as 'ente/impresa/artigiana/data_ini_attiv_aa'
,av.data_delibera_albo_aa as 'ente/impresa/artigiana/data_delibera_aa'
,av.data_cessazione_albo_aa as 'ente/impresa/artigiana/data_cessaz_aa'

,av.numero_iscrizione_albo_sep as 'ente/impresa/sepsez/num_ss'
,av.data_iscrizione_albo_sep as 'ente/impresa/sepsez/data_ini_attiv_ss'
,av.data_delibera_albo_sep as 'ente/impresa/sepsez/data_delibera_ss'
,av.data_cessazione_albo_sep as 'ente/impresa/sepsez/data_cessaz_ss'

,av.data_inizio_commerciale as 'ente/impresa/commerciale/ini_com'
,av.data_fine_commerciale as 'ente/impresa/commerciale/fine_com'

,av.inizio_piccola_impresa as 'ente/impresa/pi/ini_pi'
,av.fine_piccola_impresa as 'ente/impresa/pi/fine_pi'

--ragione_sociale
--natura_giuridica  -- gestione trasformazione
,av.cod_ditta_div_trasf_soc as 'ente/divisione_trasf/cod_ditta_div_trasf_soc'
,av.tipo_div_trasf_soc as 'ente/divisione_trasf/tipo_div_trasf_soc'
,av.inizio_trasf_soc as 'ente/divisione_trasf/inizio_trasf_soc'
,av.fine_trasf_soc as 'ente/divisione_trasf/fine_trasf_soc'
,av.alias_trasf_soc as 'ente/divisione_trasf/alias_trasf_soc'

--ragione_sociale
--natura_giuridica -- gestione liquidazione
,av.cod_ditta_div_liquidazione as 'ente/divisione_liq/cod_ditta_div_liquidazione'
,av.tipo_div_liquidazione as 'ente/divisione_liq/tipo_div_liquidazione'
,av.inizio_liquidazione as 'ente/divisione_liq/inizio_liquidazione'
,av.fine_liquidazione as 'ente/divisione_liq/fine_liquidazione'
,av.alias_liquidazione as 'ente/divisione_liq/alias_liquidazione'


,ina.sede_inail_comp as 'ente/cliente_inail_md/sede_inail_comp'
,ina.numero_rate as 'ente/cliente_inail_md/numero_rate'
,ina.mese_decor_autoliq as 'ente/cliente_inail_md/mese_decor_autoliq'
,ina.codice_cliente as 'ente/cliente_inail_md/codice_cliente'
,ina.controcodice_cliente as 'ente/cliente_inail_md/controcodice_cliente'
,ina.codice_pin as 'ente/cliente_inail_md/codice_pin'
,ina.acconto_sul_versamento as 'ente/cliente_inail_md/acconto_sul_versamento'
,ina.inizio_servizio as 'ente/cliente_inail_md/inizio_servizio'
,ina.ritiro_servizio as 'ente/cliente_inail_md/ritiro_servizio'
,ina.dt_stampa_delega as 'ente/cliente_inail_md/dt_stampa_delega'
,ina.dt_stampa_revoca as 'ente/cliente_inail_md/dt_stampa_revoca'
,ina.data_cessazione_inail as 'ente/cliente_inail_md/data_cessazione_inail'
,ina.codice_cura_di as 'ente/cliente_inail_md/codice_cura_di'
,ina.a_cura_di as 'ente/cliente_inail_md/a_cura_di'
,ina.autoriz_vidimazione_mono as 'ente/cliente_inail_md/autoriz_vidimazione_mono'
,ina.numero_autorizzazione_mono as 'ente/cliente_inail_md/numero_autorizzazione_mono'
,ina.data_autorizzazione_mono as 'ente/cliente_inail_md/data_autorizzazione_mono'

---sede 
-- IN INSERT:
-- 1) se il record non esiste bisogna inserire applicando i dati dell'indirizzo presenti e i flag cosi come sono. 
--2) Per la data di inizio prenderei la data minore fra quelle presenti nel blocco. Se la data di inizio � uguale a 1-1-1900 trasformare in 11-11-1888
--3) per la data di fine se esiste una o piu date di fine compilate prenderei quella maggiore, se non ce ne sono di compilate 01-04-2044
-- FASE DI UPDATE: HO TROVATO UN RECORD DI SEDE PER QUELLA DITTA CON LO STESSO VALORE DI CON_INSED DI PANROA
-- 1) in fase di update l'inizio non si tocca
-- CORREZZIONE se un flag pandora � diverso da md ma non c'� una data di fine compilata vuol dire che hanno corretto il dato in pandora non si storicizzaq ma si applica il valore di pandora e la data di inizio non viene usata
-- STORICIZZAZZIONE: mi accorgo che un flag � stato storicizzato perch� � compilata la sua data di fine
 
-- 2) ho un record pandora con sl compilato e fine compilata  arrivo in md e la sl � compilata  allora credo che si debba storicizzare . La regola per decidere se storicizzare potrebeb essere , del mio record prendo la fine maggiore ( se c'�) e verifico se in sede_sto esiste un record con lo stesso valore in sto_fine. Se esiste vbuol dire che avevo gi� storicizzato � al massimo verifico la coerenza tra iflag di pandora e dell'md e correggo di conseguenza. Se non esiste inserisco
-- Si potrebbe leggere Sto_sede della ditta ordinato per sto_inizio decrescente, 
	--	a) in sede_sto non esiste neanche un record di sotricizzazione - devo inserire il primo. Significa creare un record in sede_sto con tutti i flag dell'md (prima di fare l'update) , refoid � l�'oid della sede che sto aggiornando ,sto_inizio :11-11-1888 e sto_fine � uguale alla data di fine del flag. Su sede tolgo quel flag e in realt� generalizzando toglieri tutti i flag che hanno la data di fine compilata.
	-- b) se esiste un altro record di sede_sto per quella sede che sto trattando: sto_inizio = sto_fine+1 ( del record piu recente) e sto_fine=data di finedelflag di pandora.

,(

select 
 dre.id_insed as 'cod_insed'
,dre.toponimo as 'toponimo'
,dre.indirizzo as 'indirizzo'
,dre.num_civico as 'num_civico'
, case when dre.codice_comune is not null then dre.codice_comune else '999999' end as 'cod_comune'
,dre.localita as 'localita'
,dre.localita_estera as 'localita_estera'
,dre.cap as 'cap'
,dre.codice_nazione as 'nazione'
,dre.recapito_dmag as 'recapito_dmag'
,dre.sede_fondo_dmag as 'sede_fondo_dmag'
,dre.sl_re as 'sl'
,dre.inizio_sl_re as 'inizio_sl'
,dre.fine_sl_re as 'fine_sl'

,dre.df as 'df'
,dre.inizio_df as 'inizio_df'
,dre.inizio_df as 'fine_df'

,dre.ue as 'ue'
,dre.inizio_ue as 'inizio_ue'
,dre.fine_ue as 'fine_ue'

,dre.rp as 'rp'
,dre.inizio_rp as 'inizio_rp'
,dre.fine_rp as 'fine_rp'

,dre.ul as 'ul'
,dre.inizio_ul as 'inizio_ul'
,dre.fine_ul as 'fine_ul'

,dre.up as 'up'
,dre.inizio_up as 'inizio_up'
,dre.fine_up as 'fine_up'

, case when av.id_sl_re = dre.id_insed then 1 else 0 end as sl_attuale
, case when av.id_df = dre.id_insed then 1 else 0 end as df_attuale
, case when av.id_ue = dre.id_insed then 1 else 0 end as ue_attuale
, case when av.id_rp = dre.id_insed then 1 else 0 end as rp_attuale


from anagrafiche_vr av   
--join anagrafiche_id id on id.id_anagrafica=av.id_anagrafica and id.prog_vr_corr=av.prog_vr and av.codice_part=id.codice_part
join dati_indirizzi dre on av.codice_part=dre.codice_part and av.id_anagrafica=dre.id_anagrafica
where ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr

	for xml path('dati_sedi'),elements,Type) as 'ente/sedi_md'

--- attivita_fiscale_2007
,(

SELECT
       id
      ,tipo_attivita
      ,codice
      ,inizio as data_inizio
      ,fine as data_fine
	  ,descrizione_attivita1 
	  ,descrizione_attivita2

from attivita_fiscale_2007 atf
 where ai.codice_part = atf.codice_part and ai.id_anagrafica = atf.id_anagrafica  

for xml path('attivita_fiscale_2007_md'),elements,Type) as 'ente/attivita_fiscale_md'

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
	,api.cas_prev_cod_fiscale_incaricato as 'pers/cod_fiscale_incaricato' -- gestire la tabella cassetto_prevvidenziale legata alla persona in relazione uno a uno
	,api.cas_prev_data_firma_delega as 'pers/data_firma_delega'
	,api.cas_prev_data_ritiro_delega as 'pers/data_ritiro_delega' -- fine cassetto prevvidenziale
	,aip.desc_attiv_complessiva as 'pers/desc_attiv_complessiva' -- inizio documento di riconoscimento
	,aip.doc_ric_tipo as 'pers/tipo_doc_riconoscimento'
	,aip.doc_ric_numero as 'pers/numero_doc_riconoscimento'
	,aip.doc_ric_data_rilascio as 'pers/dt_rilascio_doc_riconoscimento'
	,aip.doc_ric_data_scadenza as 'pers/dt_fine_doc_riconoscimento'
	,aip.doc_ric_localita_nascita as 'pers/localita_nascita'
	,aip.doc_ric_ente_rilascio as 'pers/ente_doc_riconoscimento'
	,aip.doc_ric_comune_ente as 'pers/comune_ente_doc_riconoscimento'
	,aip.doc_ric_localita_ente as 'pers/localita_ente_doc_riconoscimento' --fine documenti riconoscimento
	,avp.forzatura_cf as 'pers/forzatura_cf'
	,rtrim(avp.stato_civile) as 'pers/stato_civile' -- valore ultimo dello stato civile, sull onpostStatoCivile di persona se pOld <> pNew e pOld diverso da null -> creo personaSto 

	-- 1) Se leggi tutte le personaSto ordinate per sto_inizio decrescente e se c'e' prendi la prima. Se non c'e' per quella persona non esiste -> new con sto_inizo='1888' e sto_fine = getdate-1 e stato_civile=pOld + update statocivile di persona
	-- 2) Se esiste almeno una va in insert e metti come sto_inizio la fine della precedente+1 sto_fine = getdate() e stato civile =pOld

	,i.cod_persona as 'indip/cod_persona'
	,i.data_ingresso as 'indip/data_ingresso'
	,i.data_recesso as 'indip/data_recesso'
	,i.carica as 'indip/carica'
	,i.posizione as 'indip/posizione'
	,i.agricolo as 'indip/agricolo'
	,i.titolare_per_delega as 'indip/titolare_per_delega'
	,i.soggetto_inc_controllo as 'indip/soggetto_inc_controllo'
	,i.tipologia_associato as 'indip/tipologia_associato'
	,i.assicurazione_inail as 'indip/assicurazione_inail'
	,i.data_inizio_inail as 'indip/data_inizio_inail'
	,i.data_fine_inail as 'indip/data_fine_inail'
	,i.gruppo_voce_inail as 'indip/gruppo_voce_inail'

	,(select tipo as 'tipo'
			,codice_part
			,id_anagrafica
			,prog_vr
			,id_insed as 'cod_indirizzo'
			,toponimo as 'toponimo'
			,indirizzo as 'indirizzo'
			,num_civico as 'num_civico'
			,case when codice_comune is not null then codice_comune else '999999' end as 'cod_comune'
			,localita as 'localita'
			,localita_estera as 'localita_estera'
			,cap as 'cap'
			,codice_nazione as 'nazione'
			 
			,data_var_indirizzo as 'data_var_indirizzo'			
			  from (
	select 'RE' as tipo, av.codice_part,av.id_anagrafica,av.prog_vr,id_insed,toponimo,dre.indirizzo,num_civico,dre.codice_comune,dre.localita,localita_estera,dre.cap,dre.codice_nazione,inizio_sl_re as data_var_indirizzo 
	from anagrafiche_vr av   join dati_indirizzi dre on av.codice_part=dre.codice_part and av.id_anagrafica=dre.id_anagrafica
	and dre.id_insed=av.id_sl_re 
	union all
	select 'DF' as tipo, av.codice_part,av.id_anagrafica,av.prog_vr,id_insed,toponimo,ddf.indirizzo,num_civico,ddf.codice_comune,ddf.localita,localita_estera,ddf.cap,ddf.codice_nazione, inizio_df  as data_var_indirizzo 
	from anagrafiche_vr av  join dati_indirizzi ddf on av.codice_part=ddf.codice_part and av.id_anagrafica=ddf.id_anagrafica
	and ddf.id_insed=av.id_df
	) as g where g.codice_part=avp.codice_part and g.id_anagrafica=avp.id_anagrafica and g.prog_vr=avp.prog_vr
	  for xml path('indirizzo_i'), Type, elements)
	--,'RE' as 'dati_ind/tipo'
	--,'1' as 'dati_ind/cod_indirizzo'
	--, avp.codice_nazione as 'dati_ind/nazione'
	--,case 
	--	when avp.codice_comune is not null then avp.codice_comune
	--	else '999999'
	--end as 'dati_ind/cod_comune'
	--,avp.indirizzo as 'dati_ind/indirizzo'
	--,avp.localita as 'dati_ind/localita' 
	--,avp.cap as 'dati_ind/cap'
	 from indipendenti i  join anagrafiche_id api  on api.id_anagrafica=i.id_indipendente and api.tipo_soggetto='P' and i.codice_part=api.codice_part
join anagrafiche_vr avp on avp.codice_part=api.codice_part and avp.id_anagrafica=api.id_anagrafica and avp.prog_vr=api.prog_vr_corr
left join anagrafiche_inf aip on aip.codice_part=api.codice_part and aip.id_anagrafica=api.id_anagrafica
where i.id_anagrafica=ai.id_anagrafica and i.codice_part=ai.codice_part 
for xml path('dati_indipendenti'),elements,Type) as 'ente/indipendenti'

,(select 
	s1.codice as 'codice_servizio' 
	,so1.id_md as 'id_servizio_offerto'
	,substring(sc1.id_md,2,6) as 'id_servizio_comprato'
	,sc1.data_inizio_validita as 'inizio_servizio'
	,sc1.data_fine_validita as 'fine_servizio'
	,sc1.codice_sede as 'coduff_servcomp'
	,case when sc1.id_motivo_inizio is not null then (select lv.codice from lista_valori lv where nome_campo='sc_motivo_inizio' and id_lista_valori=sc1.id_motivo_inizio)
		else null
	end  as 'sc_motivo_inizio'
	,case when sc1.id_motivo_fine is not null then (select lv.codice from lista_valori lv where nome_campo='sc_motivo_fine' and id_lista_valori=sc1.id_motivo_fine)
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
	,case when tcd.descrizione is not null then tcd.descrizione
		  else sc1.a_cura_di end as 'a_cura_di_sc'
	--,(select codice from lista_valori lv where lv.id_lista_valori=sc1.id_motivo_inizio) as 'motivo_inizio_servizio'
	--,(select codice from lista_valori lv where lv.id_lista_valori=sc1.id_motivo_fine) as 'motivo_fine_servizio'
	,sc1.riferimento_commerciale as 'riferimento_commerciale'
	from servizi_comprati sc1
	join servizi_offerti so1 on so1.codice_part=sc1.codice_part and so1.id_servizio_off=sc1.id_servizio_off  and so1.id_md > '000000'-- i servizi di default hanno id_md = '000000'   
	join servizi s1 on s1.codice_part=sc1.codice_part and s1.id_servizio=so1.id_servizio and sc1.id_servizio=s1.id_servizio
	left join centri_gestionali CG on sc1.codice_part=cg.codice_part and sc1.id_centro_gest=cg.id_centro_gest
	left join [tab_cura_di] tcd on tcd.codice_part=sc1.codice_part and sc1.codice_cura_di=tcd.[codice_cura_di]
	left JOIN raggruppamenti_fatture RF ON sc1.id_raggruppamento_fatture=RF.id_raggruppamento 
	   AND sc1.codice_azienda_erogante=RF.codice_azienda 	AND sc1.codice_part=RF.codice_part

where  sc1.codice_part=ai.codice_part and sc1.id_cliente=ai.id_anagrafica and sc1.id_md is not null
for xml path('dati_servizio_comprato'),elements,Type) as 'ente/servizi_comprati'

,( 
select distinct 
 AE.ragione_sociale as  ragione_sociale_altro_ente
,AE.codice as codice_altro_ente
,AEI.cognome as cognome_altro_ente
,AEI.nome as nome_altro_ente
,AEII.carica
,EEI.codice as codice_ente
,EEI.cognome
,EEI.nome
,EE.ragione_sociale
,EE.partita_iva 
from anagrafiche_id AEI
join anagrafiche_vr AE on AEI.id_anagrafica=AE.id_anagrafica and AEI.[prog_vr_corr]=AE.prog_vr
join indipendenti AEII on AEII.id_anagrafica=AEI.id_anagrafica
join anagrafiche_id EEI on EEI.id_anagrafica=AEII.id_indipendente and AEI.codice_part=EEI.codice_part
join anagrafiche_vr EE on EEI.id_anagrafica=EE.id_anagrafica and EEI.[prog_vr_corr]=EE.prog_vr
where AEI.tipo_soggetto='e' and EEI.tipo_soggetto='e' 
  and AEI.codice_part=ai.codice_part 
  and AEI.id_anagrafica=ai.id_anagrafica 
  --and   (  AEI.id_anagrafica=ai.id_anagrafica  OR  EEI.id_anagrafica=ai.id_anagrafica ) # QUESTA RIGA SERVE PER FAR VEDERE LO SCHEMINO ANCHE QUANDO VIENE INTERROGATA LA AZIENDA MADRE (EE IN QUESTO CASO)
for xml path('dati_societa_socia'),elements,Type) as 'ente/societa_socie_md'

--- inps
,(
	SELECT 
 	  posizione
      ,data_apertura    
      ,data_chiusura
      ,motivo_chiusura
      ,matricola
      ,csc
      ,cod_autorizzazione
      ,zona
      ,cod_attivita
      ,id_cod_attivita
      ,cod_particolarita
      ,cod_fiscalizzazione
      ,tipo_azienda
      ,num_apprendisti
      ,num_impiegati
      ,num_operai
      ,cod_settore
      ,cod_settore_aa_prec
      ,no_supporto_magnetico_01M
      ,elaborazione_01M
      ,no_supporto_magnetico_dm
      ,cida
      ,zona_tariffaria
      ,tipologia_agricola
      ,contribuzione_agricola
      ,artigianato_indotto
      ,inibisci_cigs
      ,inibisce_sgravio_edilizia
      ,id_sedi_inps
  FROM inps i
 where ai.codice_part = i.codice_part and ai.id_anagrafica = i.id_anagrafica  

for xml path('dati_inps_md'),elements,Type) as 'ente/inps_md'
 

,(
	SELECT 
 	   codice_ditta_divisione
      , tipo_divisione
      , alias
      , codice_attivita
  FROM divisione_art36 i
 where ai.codice_part = i.codice_part and ai.id_anagrafica = i.id_anagrafica  

for xml path('dati_art36_md'),elements,Type) as 'ente/divisioni_art36_md'
 
--pec
 ,(
	SELECT 
	  id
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

for xml path('dati_pec_md'),elements,Type) as 'ente/pec_md'

 
 


,'2.210929' as 'ente/ver_mdpand'

 from  anagrafiche_id ai join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 join anagrafiche_inf inf on inf.codice_part=ai.codice_part and inf.id_anagrafica =ai.id_anagrafica
 left join contatti cc on cc.codice_part=ai.codice_part and cc.id_anagrafica=ai.id_anagrafica
  left join inail ina on ina.codice_part=ai.codice_part and ina.id_anagrafica=ai.id_anagrafica
 where ai.tipo_soggetto='E' -- and so.id_md is not null
-- and ai.id_anagrafica=99267
 and ai.id_anagrafica=@id_anagrafica and  ai.codice_part=@codice_part
 and exists (select 1 from servizi_comprati sc
  	left join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off --and so.id_md is not null
 	left join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where   sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica -- and  sc.id_md is not null
 )
 

 	for xml path(''), elements ),(
--select 99267 as 'anagrafiche_id/oid' for xml path(''), elements xsinil -- 22436
select @id_anagrafica as 'ente/oid',@codice_part as 'ente/codice_part' for xml path(''), elements xsinil
)) as xml)



/*


select vr.ragione_sociale,vr.codice as codicediAltroEnte,i.carica,aii.codice as CodiceEnte,aii.cognome,aii.nome,avv.partita_iva from anagrafiche_id ai
join anagrafiche_vr vr on ai.id_anagrafica=vr.id_anagrafica and ai.[prog_vr_corr]=vr.prog_vr
join indipendenti i on i.id_anagrafica=ai.id_anagrafica
join anagrafiche_id aii on aii.id_anagrafica=i.id_indipendente
join anagrafiche_vr avv on aii.id_anagrafica=avv.id_anagrafica and aii.[prog_vr_corr]=avv.prog_vr
where ai.tipo_soggetto='e' and aii.tipo_soggetto='e'


select ai.* from anagrafiche_id ai where ai.codice = 'AP005760'




select * from dati_indirizzi where inizio_sl_re = fine_sl_re

*/

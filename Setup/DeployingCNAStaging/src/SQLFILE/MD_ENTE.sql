select cast(coalesce(( 
--select (
select ai.codice as 'ente/cod'
,'2023.08.01' as 'ente/ver_mdpand'
,av.codice_natura_giuridica as 'ente/natura_giuridica'
,ai.sigla as 'ente/sigla'
,ai.data_inizio_iva as 'ente/data_ini_attiv_iva'
,ai.fine_iva as 'ente/data_fine_attiv_iva'
,ai.tipo_ente as 'ente/tipo_anagrafica'
,replicate('0', 16 - len(av.codice_fiscale)) +av.codice_fiscale as 'ente/cod_fiscale'
,av.partita_iva as 'ente/partita_iva'
,av.codice_mestiere as 'ente/codice_mestiere'
,coalesce(av.ragione_sociale,av.dati_identificativi) as 'ente/ragione_sociale'
,av.omo_codice as 'ente/omo_codice'
,rtrim(av.codice_ateco) as 'ente/cod_attiv_istat_2007'
,rtrim(av.codice_ateco_sec) as 'ente/cod_attiv_istat_2007_sec'
,rtrim(av.cod_attiv_sind_prev) as 'ente/cod_attiv_sind_prev'
,cc.telefono as 'ente/telefono'
,cc.fax as 'ente/fax'
,cc.cellulare as 'ente/cellulare'
,cc.email as 'ente/email'
,cc.telefono2 as 'ente/telefono_sec'
,cc.cellulare2 as 'ente/cellulare_sec'
,cc.email2 as 'ente/email_sec'
,cc.sito_internet as 'ente/sito_internet'
,inf.sezione as 'ente/sezione'
,inf.tipo_ini_attiv  as 'ente/tipo_ini_attiv'
,inf.start_up  as 'ente/start_up'
,case when inf.solo_iscritto_cciaa = '1' then 'S' else inf.solo_iscritto_cciaa end  as 'ente/solo_iscritto_cciaa'
,inf.no_impresa  as 'ente/no_impresa'
--,inf.pmi  as 'ente/pmi'   
,(select top 1 codice from lista_valori lv where lv.id_lista_valori=inf.id_pmi and lv.nome_campo='pmi' and lv.codice_part=av.codice_part) as 'ente/pmi'
,inf.pratiche_iscr_in_cna as 'ente/pratiche_iscr_in_cna'
,inf.data_adesione_consorzio as 'ente/data_adesione_consorzio'
,(select top 1 codice from lista_valori lv where lv.id_lista_valori=inf.id_ditte_no_profit and lv.nome_campo='ditte_no_profit' and lv.codice_part=av.codice_part) as 'ente/ditte_no_profit'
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
,inf.inps_anno_mese_dm as 'ente/anno_mese_dm'

,(select top 1 codice from lista_valori lv where lv.id_lista_valori=inf.id_invio_posta and lv.nome_campo='invio_posta' and lv.codice_part=av.codice_part) as 'ente/invio_posta'
,(select top 1 codice from lista_valori lv where lv.id_lista_valori=inf.id_invio_newsletter and lv.nome_campo='inv_newsletter' and lv.codice_part=av.codice_part) as 'ente/inv_newsletter'
,(select top 1 codice from lista_valori lv where lv.id_lista_valori=inf.id_adesione_consorzio and lv.nome_campo='adesione_consorzio' and lv.codice_part=av.codice_part) as 'ente/adesione_consorzio'
,inf.data_fine_consorzio as 'ente/data_fine_consorzio'
,rtrim(av.codice_ateco_ter) as 'ente/cod_attiv_istat_2007_ter'
,rtrim(av.codice_ateco_quarta) as 'ente/cod_attiv_istat_2007_quarta'
,rtrim(av.cod_attiv_sind_sec) as 'ente/cod_attiv_sind_sec'
,rtrim(av.cod_attiv_sind_ter) as 'ente/cod_attiv_sind_ter'
,rtrim(av.cod_attiv_sind_quarta ) as 'ente/cod_attiv_sind_quarta'
,case when (coalesce(av.codice_lingua,'IT') = 'IT') then 'I' else case when av.codice_lingua = 'DE' then 'T' else null end end as 'ente/codice_lingua' --- GESTIRE LA CASISTICA I che sbianca a null su MD

,isnull(av.cod_ufficio_principale,
 isnull((select top 1 sc.codice_sede  from servizi_comprati sc
 join servizi s on s.id_servizio=sc.id_servizio and s.codice like 'cli%' 
 where  sc.id_cliente=av.id_anagrafica ORDER BY SC.DATA_FINE_VALIDITA DESC),
 '000' )) as 'ente/cliente_cna/cod_ufficio'
	

, isnull(ai.inizio_cliente, CAST('1888-11-11' as datetime) ) as 'ente/cliente_cna/ini_cliente'

,av.tipo_contabilita as 'ente/cliente_cna/tipo_contabilita'
,av.tipo_contabilita_ap as 'ente/cliente_cna/tipo_contabilita_ap'
--,av.data_inizio_validita as 'ente/cliente_cna/ini_cliente' ------ -- DA CONTROLLARE
,av.data_fine_validita as 'ente/cliente_cna/fine_amministrazione'
,av.data_cessazione_servizi as 'ente/cliente_cna/fine_cliente' ------ -- DA CONTROLLARE

,(select top 1 codice from lista_valori lv where lv.id_lista_valori=av.id_motivo_adesione and lv.nome_campo='motivo_adesione' and lv.codice_part=av.codice_part) as 'ente/cliente_cna/motivo_adesione'
,(select top 1 codice from lista_valori lv where lv.id_lista_valori=av.id_motivo_chiusura and lv.nome_campo='sc_motivo_fine' and lv.codice_part=av.codice_part) as 'ente/cliente_cna/motivo_chiusura'

,inf.codice_cura_di as 'ente/cliente_cna/codice_cura_di'
,inf.a_cura_di as 'ente/cliente_cna/a_cura_di'
--,ai.note as 'ente/cliente_cna/nota_1_2_3'  -- dovra' essere rimosso
,left(ai.nota1,80) as 'ente/cliente_cna/nota1' 
,left(ai.nota2,80) as 'ente/cliente_cna/nota2' 
,left(ai.nota3,80) as 'ente/cliente_cna/nota3' 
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
,left(av.email_fatturazione,60) as 'ente/cliente_cna/email_fatturazione'
,(select top 1 codice from lista_valori lv where lv.id_lista_valori=inf.id_settore_adesione and lv.nome_campo='settore_adesione' and lv.codice_part=av.codice_part) as 'ente/cliente_cna/settore_adesione'
,(select top 1 codice from lista_valori lv where lv.id_lista_valori=inf.id_canale_informativo and lv.nome_campo='canale_informativo' and lv.codice_part=av.codice_part) as 'ente/cliente_cna/canale_informativo'
,case 
	when (select valore_iniziale from configurazioni where chiave='anagrafiche.gestoreAnagrafico.fdGestionePandora') = 1 then (select top 1 codice from lista_valori lv where lv.id_lista_valori=inf.id_fd and lv.nome_campo='fDel' and lv.codice_part=av.codice_part)
end as 'ente/cliente_cna/fd'
--impresa

,inf.albo_coop_num_iscriz as 'ente/impresa/num_iscriz_albo_coop'
,inf.albo_coop_sezione_iscriz as 'ente/impresa/sezione_iscriz_albo_coop'
,av.numero_cciaa as 'ente/impresa/num_prov_cciaa'
,av.data_iscrizione_cciaa as 'ente/impresa/data_iscrizione_cciaa'
,av.data_inizio_attiv_cciaa as 'ente/impresa/data_ini_attiv'
,av.data_cessazione_cciaa as 'ente/impresa/data_cessaz_cciaa'
,(select top 1 codice from lista_valori lv where lv.id_lista_valori=av.id_motivo_cessaz_cciaa and lv.nome_campo='motivo_cessaz_cciaa' and lv.codice_part=av.codice_part) as 'ente/impresa/motivo_cessaz_cciaa'
,(select top 1 codice from lista_valori lv where lv.id_lista_valori=av.id_altra_organizzazione and lv.nome_campo='altra_org_impresa' and lv.codice_part=av.codice_part) as 'ente/impresa/altra_organizzazione'
, av.abilit_legge_46 as 'ente/impresa/abilit_legge_46'


,av.stato_attiv_cciaa as 'ente/impresa/stato_attivita'
--ente/impresa/autotrasportatore
-- da [doc_ric_tipo] fibo a [doc_ric_localita_ente] sono di persona e non vanno presi
,inf.autotrasp_inizio  as 'ente/impresa/autotrasportatore/ini_autotrasp'
,inf.autotrasp_fine as 'ente/impresa/autotrasportatore/fine_autotrasp'
,inf.autotrasp_prov as 'ente/impresa/autotrasportatore/prov_autotrasp'
,inf.autotrasp_num as 'ente/impresa/autotrasportatore/num_autotrasp'
,inf.autotrasp_portata_carrozz_prev as 'ente/impresa/autotrasportatore/portata_carroz_prev'
,inf.autotrasp_portata_carrozz_sec as 'ente/impresa/autotrasportatore/portata_carroz_sec'
,inf.autotrasp_totale_portata as 'ente/impresa/autotrasportatore/totale_portata'
,case when av.numero_cciaa is null and inf.autotrasp_inizio is null then null else inf.autotrasp_trasporti_internazionali end as 'ente/impresa/autotrasportatore/trasporti_internazionali'
--,inf.autotrasp_trasporti_internazionali as 'ente/impresa/autotrasportatore/trasporti_internazionali'
,inf.autotrasp_tipo_carrozzeria_prev as 'ente/impresa/autotrasportatore/tipo_carrozzeria_prev'
,inf.autotrasp_tipo_carrozzeria_sec as 'ente/impresa/autotrasportatore/tipo_carrozzeria_sec'
,inf.autotrasp_rinnovo_iscriz_albo as 'ente/impresa/autotrasportatore/rinnovo_iscriz_albo'


,av.numero_iscrizione_albo as 'ente/impresa/artigiana/num_aa'
,av.data_iscrizione_albo_aa as 'ente/impresa/artigiana/data_ini_attiv_aa'
,av.data_delibera_albo_aa as 'ente/impresa/artigiana/data_delibera_aa'
,av.data_cessazione_albo_aa as 'ente/impresa/artigiana/data_cessaz_aa'
,av.data_delibera_cessaz_albo_aa as 'ente/impresa/artigiana/data_delibera_cessaz_albo_aa'
,av.data_domanda_iscr_aa as 'ente/impresa/artigiana/data_domanda_iscr_aa'
,av.classificazione_mestiere_aa as 'ente/impresa/artigiana/classificazione_mestiere'
,(select top 1 codice from lista_valori lv where lv.id_lista_valori=av.id_motivo_cessaz_aa and lv.nome_campo='motivo_cessaz_aa_ss' and lv.codice_part=av.codice_part) as 'ente/impresa/artigiana/motivo_cessaz_aa'

,av.numero_iscrizione_albo_sep as 'ente/impresa/sepsez/num_ss'
,av.data_iscrizione_albo_sep as 'ente/impresa/sepsez/data_ini_attiv_ss'
,av.data_delibera_albo_sep as 'ente/impresa/sepsez/data_delibera_ss'
,av.data_cessazione_albo_sep as 'ente/impresa/sepsez/data_cessaz_ss'
,av.data_domanda_albo_sep as 'ente/impresa/sepsez/data_domanda_ss'
,(select top 1 codice from lista_valori lv where lv.id_lista_valori=av.id_motivo_cessaz_sep and lv.nome_campo='motivo_cessaz_aa_ss' and lv.codice_part=av.codice_part) as 'ente/impresa/sepsez/motivo_cessaz_ss'

,av.data_inizio_commerciale as 'ente/impresa/commerciale/ini_com'
,av.data_fine_commerciale as 'ente/impresa/commerciale/fine_com'
,(select top 1 codice from lista_valori lv where lv.id_lista_valori=av.id_compagnia_petrolifera_comm and lv.nome_campo='compagnia_petrolifera' and lv.codice_part=av.codice_part) as 'ente/impresa/commerciale/compagnia_petrolifera'

,av.inizio_piccola_impresa as 'ente/impresa/pi/ini_pi'
,av.fine_piccola_impresa as 'ente/impresa/pi/fine_pi'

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
,(select top 1 cod from  tab_cura_di tcd3 where  tcd3.codice_part=ina.codice_part and ina.codice_cura_di=tcd3.codice_cura_di) as 'ente/cliente_inail_md/cod_cura_di'
,ina.a_cura_di as 'ente/cliente_inail_md/a_cura_di'
,ina.autoriz_vidimazione_mono as 'ente/cliente_inail_md/autoriz_vidimazione_mono'
,ina.numero_autorizzazione_mono as 'ente/cliente_inail_md/numero_autorizzazione_mono'
,ina.data_autorizzazione_mono as 'ente/cliente_inail_md/data_autorizzazione_mono'

,(
select 
 dre.id_insed as 'cod_insed'
,dre.toponimo as 'toponimo'
,dre.indirizzo as 'indirizzo'
,rtrim(dre.num_civico) as 'num_civico'
, case when dre.codice_comune is not null then dre.codice_comune else '999999' end as 'cod_comune'
,dre.localita as 'localita'
,dre.localita_estera as 'localita_estera'



,dre.cap as 'cap'
,dre.codice_nazione as 'nazione'
,dre.recapito_dmag as 'recapito_dmag'
,dre.sede_fondo_dmag as 'sede_fondo_dmag'
,dre.telefono
,dre.fax
,dre.cellulare
,dre.email
,dre.circoscrizione as 'circoscrizione'
,case when za1vo.id_sl_re = dre.id_insed then dre.sl_re else 0 end  as 'sl'
,case when za1vo.id_sl_re = dre.id_insed then dre.inizio_sl_re else null end as 'inizio_sl'
,case when za1vo.id_sl_re = dre.id_insed then  dre.fine_sl_re  else null end as 'fine_sl'

,case when za1vo.id_df = dre.id_insed then dre.df else 0 end  as 'df'
,case when za1vo.id_df = dre.id_insed then dre.inizio_df else null end    as 'inizio_df'
,case when za1vo.id_df = dre.id_insed then dre.fine_df else null end     as 'fine_df'

,case when za1vo.id_ue = dre.id_insed then dre.ue else 0 end   as 'ue'
,case when za1vo.id_ue = dre.id_insed then dre.inizio_ue  else null end   as 'inizio_ue'
,case when za1vo.id_ue = dre.id_insed then dre.fine_ue else null end   as 'fine_ue'

,case when za1vo.id_rp = dre.id_insed then dre.rp else 0 end      as 'rp'
,case when za1vo.id_rp = dre.id_insed then dre.inizio_rp else null end    as 'inizio_rp'
,case when za1vo.id_rp = dre.id_insed then dre.fine_rp else null end     as 'fine_rp'

--,case when dre.fine_ul is null then dre.ul else 0 end      as 'ul'
,  dre.ul      as 'ul'
,dre.inizio_ul as 'inizio_ul'
,dre.fine_ul as 'fine_ul'

--,case when dre.fine_up is null then dre.up else 0 end      as 'up'
,  dre.up       as 'up'
,dre.inizio_up as 'inizio_up'
,dre.fine_up as 'fine_up'

--,case when dre.fine_sc is null then dre.sc else 0 end      as 'sc'
,  dre.sc       as 'sc'
,dre.inizio_sc as 'inizio_sc'
,dre.fine_sc as 'fine_sc'


, (select min(iis) from (select dre.inizio_sl_re  as iis union select dre.inizio_df union select dre.inizio_ue union select dre.inizio_rp union select dre.inizio_ul union select dre.inizio_up union select dre.inizio_sc) as q1) as 'sede_chiusa_inizio'
, (select max(iiq) from (select dre.fine_sl_re  as iiq union select dre.fine_df union select dre.fine_ue union select dre.fine_rp union select dre.fine_ul union select dre.fine_up union select dre.fine_sc) as q2) as 'sede_chiusa_fine'

, case when za1vo.id_sl_re = dre.id_insed then 1 else 0 end as sl_attuale
, case when za1vo.id_df = dre.id_insed then 1 else 0 end as df_attuale
, case when za1vo.id_ue = dre.id_insed then 1 else 0 end as ue_attuale
, case when za1vo.id_rp = dre.id_insed then 1 else 0 end as rp_attuale

 
,dre.flag_trasformazione  as 'flag_trasformazione'
,case when isnull(lza1.cod_localita,'')='' then '00' else lza1.cod_localita end  as 'cod_localita'

from 
dati_indirizzi dre      join anagrafiche_id za1i on   za1i.codice_part=dre.codice_part and za1i.id_anagrafica=dre.id_anagrafica 
						join anagrafiche_vr za1vo on  za1vo.codice_part=dre.codice_part and za1vo.id_anagrafica=dre.id_anagrafica  and za1vo.prog_vr = za1i.prog_vr_corr
 						left join localita lza1 on dre.codice_comune=lza1.cod_comune_riferimento and dre.localita=lza1.denominazione and  dre.localita is not null 
where
  dre.id_anagrafica = ai.id_anagrafica and  dre.codice_part =  ai.codice_part

	for xml path('dati_attuali_sedi'),elements,Type) as 'ente/sedi_attuali_md'


,(
select 
 dresto.id_insed as 'cod_insed'
,dresto.toponimo as 'toponimo'
,dresto.indirizzo as 'indirizzo'
,rtrim(dresto.num_civico) as 'num_civico'
, case when dresto.codice_comune is not null then dresto.codice_comune else '999999' end as 'cod_comune'
,dresto.localita as 'localita'
,dresto.localita_estera as 'localita_estera'
,dresto.cap as 'cap'
,dresto.codice_nazione as 'nazione'
,dresto.recapito_dmag as 'recapito_dmag'
,dresto.sede_fondo_dmag as 'sede_fondo_dmag'
,dresto.telefono
,dresto.fax
,dresto.cellulare
,dresto.email

,ssxmd.inizio_sede as 'inizio_sede'
,ssxmd.fine_sede as 'fine_sede'

,ssxmd.sl as 'sl'
,ssxmd.ue as 'ue'
,ssxmd.df as 'df'
,ssxmd.rp as 'rp'
,ssxmd.ul as 'ul'
,ssxmd.up as 'up'
,ssxmd.sc as 'sc'

, ai.prog_vr_corr as prog_vr
,(coalesce(dresto.data_ins,dresto.data_upd)) as data_ins
, 0 as sl_attuale
, 0 as df_attuale
, 0 as ue_attuale
, 0 as rp_attuale
,dresto.flag_trasformazione  as 'flag_trasformazione'

 from AUNICA_SEDI_STORICHE_PER_MD (ai.codice_part, ai.id_anagrafica ) as ssxmd
	join dati_indirizzi as dresto on ai.codice_part=dresto.codice_part and ai.id_anagrafica=dresto.id_anagrafica and ssxmd.id_insed = dresto.id_insed


	for xml path('dati_sedisto'),elements,Type) as 'ente/sedisto_md'

--- attivita_fiscale_2007
,(

SELECT
       id
      ,tipo_attivita
      ,codice
	  ,cod_sistemi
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
	,isnull(api.comune_nascita,'999999') as 'pers/comune_nascita'
	--,isnull(( select top 1  codice_comune from comuni where comuni.descrizione=api.nascita_luogo order by data_fine_validita
		--select codice_comune from comuni where comuni.descrizione=api.nascita_luogo
		--),'999999') as 'pers/comune_nascita'
	,api.sesso as 'pers/sesso'
	,api.cas_prev_cod_fiscale_incaricato as 'pers/cod_fiscale_incaricato' -- gestire la tabella cassetto_prevvidenziale legata alla persona in relazione uno a uno
	,api.cas_prev_data_firma_delega as 'pers/data_firma_delega'
	,api.cas_prev_data_ritiro_delega as 'pers/data_ritiro_delega' -- fine cassetto prevvidenziale
	,aip.desc_attiv_complessiva as 'pers/desc_attiv_complessiva' -- inizio documento di riconoscimento
	,aip.doc_ric_tipo as 'pers/tipo_doc_riconoscimento'
	,rtrim(aip.doc_ric_numero) as 'pers/numero_doc_riconoscimento'
	,aip.doc_ric_data_rilascio as 'pers/dt_rilascio_doc_riconoscimento'
	,aip.doc_ric_data_scadenza as 'pers/dt_fine_doc_riconoscimento'
	,aip.doc_ric_localita_nascita as 'pers/localita_nascita'
	,aip.doc_ric_ente_rilascio as 'pers/ente_doc_riconoscimento'
	,aip.doc_ric_comune_ente as 'pers/comune_ente_doc_riconoscimento'
	,aip.doc_ric_localita_ente as 'pers/localita_ente_doc_riconoscimento' --fine documenti riconoscimento
	,avp.forzatura_cf as 'pers/forzatura_cf'
	,api.data_decesso as 'pers/data_decesso'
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
	,(select top 1 codice from lista_valori lv where lv.id_lista_valori=i.id_firmato_delega and lv.nome_campo='firmato_delega_indip' and lv.codice_part=i.codice_part) as 'indip/firmato_delega'


 
 

	,(select id_insed as 'tipo'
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
			 
	-- select 'RE' as tipo, av.codice_part,av.id_anagrafica,av.prog_vr,id_insed,toponimo,dreq.indirizzo,num_civico,dreq.codice_comune,dreq.localita,localita_estera,dreq.cap,dreq.codice_nazione,inizio_sl_re  as data_var_indirizzo,dreq.flag_trasformazione ,dreq.Telefono,dreq.fax,dreq.cellulare,dreq.email
	-- , lzq1.cod_localita 
	-- from anagrafiche_vr av   join dati_indirizzi dreq on av.codice_part=dreq.codice_part and av.id_anagrafica=dreq.id_anagrafica and dreq.id_insed=av.id_sl_re 
		-- left join localita lzq1 on dreq.codice_comune=lzq1.cod_comune_riferimento and dreq.localita=lzq1.denominazione and  dreq.localita is not null 

	-- union all
	-- select 'DF' as tipo, av.codice_part,av.id_anagrafica,av.prog_vr,id_insed,toponimo,ddf.indirizzo,num_civico,ddf.codice_comune,ddf.localita,localita_estera,ddf.cap,ddf.codice_nazione, inizio_df   as data_var_indirizzo,ddf.flag_trasformazione ,ddf.Telefono,ddf.fax,ddf.cellulare,ddf.email
	-- , lzq2.cod_localita 
	-- from anagrafiche_vr av  join dati_indirizzi ddf on av.codice_part=ddf.codice_part and av.id_anagrafica=ddf.id_anagrafica and ddf.id_insed=av.id_df
		-- left join localita lzq2 on ddf.codice_comune=lzq2.cod_comune_riferimento and ddf.localita=lzq2.denominazione and  ddf.localita is not null 

	-- union all
	-- select 'RP' as tipo, av.codice_part,av.id_anagrafica,av.prog_vr,id_insed,toponimo,drp.indirizzo,num_civico,drp.codice_comune,drp.localita,localita_estera,drp.cap,drp.codice_nazione, inizio_rp  as data_var_indirizzo,drp.flag_trasformazione ,drp.Telefono,drp.fax,drp.cellulare,drp.email
	-- ,lzq3.cod_localita 
	from  dati_indirizzi drp 
		left join localita lzq3 on drp.codice_comune=lzq3.cod_comune_riferimento and drp.localita=lzq3.denominazione and  drp.localita is not null 
        where drp.codice_part=avp.codice_part and drp.id_anagrafica=avp.id_anagrafica -- and g.prog_vr=av.prog_vr
	 --where g.codice_part=avp.codice_part and g.id_anagrafica=avp.id_anagrafica 
	  for xml path('indirizzo_i'), Type, elements)

	 from indipendenti i  join anagrafiche_id api  on api.id_anagrafica=i.id_indipendente and api.tipo_soggetto='P' and i.codice_part=api.codice_part
join anagrafiche_vr avp on avp.codice_part=api.codice_part and avp.id_anagrafica=api.id_anagrafica and avp.prog_vr=api.prog_vr_corr
left join anagrafiche_inf aip on aip.codice_part=api.codice_part and aip.id_anagrafica=api.id_anagrafica
left join anagrafiche_id aid on aid.codice_part=api.codice_part and aid.id_anagrafica=api.id_anagrafica
where i.id_anagrafica=ai.id_anagrafica and i.codice_part=ai.codice_part and aid.id_anagrafica_principale is null

for xml path('dati_indipendenti'),elements,Type) as 'ente/indipendenti'

,(select 
	s1.codice as 'codice_servizio' 
	,so1.id_md as 'id_servizio_offerto'
	,substring(sc1.id_md,2,6) as 'id_servizio_comprato'
	,sc1.data_inizio_validita as 'inizio_servizio'
	,sc1.data_fine_validita as 'fine_servizio'
	,coalesce(cg.codice,sc1.codice_sede) as 'coduff_servcomp'
	,case when sc1.id_motivo_inizio is not null then (select lv.codice from lista_valori lv where nome_campo='sc_motivo_inizio' and id_lista_valori=sc1.id_motivo_inizio and   lv.codice_part=av.codice_part)
		else null
	end  as 'sc_motivo_inizio'
	,case when sc1.id_motivo_fine is not null then (select lv.codice from lista_valori lv where nome_campo='sc_motivo_fine' and id_lista_valori=sc1.id_motivo_fine and   lv.codice_part=av.codice_part)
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
	   

where  sc1.codice_part=ai.codice_part and sc1.id_cliente=ai.id_anagrafica and sc1.id_md is not null
		AND NOT(sc1.codice_part ='45' and sc1.codice_azienda_erogante ='G1014502')	
for xml path('dati_servizio_comprato'),elements,Type) as 'ente/servizi_comprati'

,( 
select distinct 
 coalesce(AE.ragione_sociale,AE.dati_identificativi) as  ragione_sociale_altro_ente
,AE.codice as codice_altro_ente
,AEI.cognome as cognome_altro_ente
,AEI.nome as nome_altro_ente
,AEII.carica
,EEI.codice as codice_ente
,EEI.cognome
,EEI.nome
,coalesce(EE.ragione_sociale,EE.dati_identificativi) as ragione_sociale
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
 and not exists (
	select 1 from servizi_comprati sc8 join servizi s8 on sc8.id_servizio = s8.id_servizio and s8.codice_part = sc8.codice_part 
	where s8.codice = 'P01000'	and sc8.id_cliente = ai.id_anagrafica  and sc8.codice_part = ai.codice_part  and sc8.data_fine_validita is null
 )

for xml path('dati_inps_md'),elements,Type) as 'ente/inps_md'
 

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
for xml path('dati_privacy_ente_md'), elements,Type) as 'ente/privacy'


--art36
,(
	SELECT 
 	   codice_ditta_divisione
      , tipo_divisione
      , alias
      , codice_attivita
      ,data_inizio
      ,data_fine
  FROM divisione_art36 i
 where ai.codice_part = i.codice_part and ai.id_anagrafica = i.id_anagrafica  

for xml path('dati_art36_md'),elements,Type) as 'ente/divisioni_art36_md'
 



--div_trasf
,(
	select DISTINCT
	  left(LAST_VALUE(coalesce(iii.ragione_sociale,iii.dati_identificativi)) over (partition by iii.cod_ditta_div_trasf_soc order by iii.prog_vr),50) as ragione_sociale
	,LAST_VALUE(iii.codice_natura_giuridica) over (partition by iii.cod_ditta_div_trasf_soc order by iii.prog_vr) as codice_natura_giuridica
	,iii.cod_ditta_div_trasf_soc 
	,iii.tipo_div_trasf_soc  
	,iii.inizio_trasf_soc 
	,iii.fine_trasf_soc  
	,iii.alias_trasf_soc  
	from anagrafiche_vr iii where cod_ditta_div_trasf_soc is not null
	and ai.codice_part = iii.codice_part and ai.id_anagrafica = iii.id_anagrafica  
for xml path('dati_divTrasf_md'),elements,Type) as 'ente/divTrasf_md'

--div_liq
,(
	select DISTINCT
	 left(LAST_VALUE(coalesce(iii.ragione_sociale,iii.dati_identificativi)) over (partition by iii.cod_ditta_div_liquidazione order by iii.prog_vr),50) as ragione_sociale
	,LAST_VALUE(iii.codice_natura_giuridica) over (partition by iii.cod_ditta_div_liquidazione order by iii.prog_vr) as codice_natura_giuridica
	,iii.cod_ditta_div_liquidazione 
	,iii.tipo_div_liquidazione
	,iii.inizio_liquidazione
	,iii.fine_liquidazione 
	,iii.alias_liquidazione 
	from anagrafiche_vr iii where cod_ditta_div_liquidazione is not null
	and ai.codice_part = iii.codice_part and ai.id_anagrafica = iii.id_anagrafica  
for xml path('dati_divLiq_md'),elements,Type) as 'ente/divLiq_md'

--trasformazioni
,(
	select DISTINCT
	 ai1.codice as ente
	,ai2.codice as altro_ente
	,coalesce(tra.data_ins, tra.data_upd) as data_ins	
	,tra.aaaa_riferimento
	,tra.data_trasformazione
	,tra.estinzione
	from trasformazioni tra
	join anagrafiche_id ai1 on  tra.codice_part = ai1.codice_part and tra.id_anagrafica = ai1.id_anagrafica  
	join anagrafiche_id ai2 on  tra.codice_part = ai2.codice_part and tra.id_altro_ente = ai2.id_anagrafica 
	where ai.codice_part = tra.codice_part and( ( ai.id_anagrafica = tra.id_anagrafica ) or   ( ai.id_anagrafica = tra.id_altro_ente ))
for xml path('dati_trasformazioni_md'),elements,Type) as 'ente/trasformazioni_md'

--tab_a_cura_di



,(
	select   t1.codice_cura_di as id_cura_di, t1.codice_cura_di, t1.descrizione,t1.inizio,t1.fine,t1.uff,t1.cod , max(xorigine)as origine from (
	select codice_cura_di ,a_cura_di,'INAIL' as xorigine from inail  where codice_part=ai.codice_part and id_anagrafica=ai.id_anagrafica
	union all
	select codice_cura_di ,a_cura_di,'' as xorigine from servizi_comprati  where codice_part=ai.codice_part and id_cliente=ai.id_anagrafica
	union all
	select codice_cura_di_back ,a_cura_di_back,'' as xorigine from servizi_comprati  where codice_part=ai.codice_part and id_cliente=ai.id_anagrafica
	union all
	select codice_cura_di ,a_cura_di,'' as xorigine from anagrafiche_inf  where codice_part=ai.codice_part and id_anagrafica=ai.id_anagrafica
	)aaa_curadi
	left join tab_cura_di t1 on aaa_curadi.codice_cura_di = t1.codice_cura_di 
	where t1.codice_part is not null
	group by  t1.codice_cura_di, t1.descrizione,t1.inizio,t1.fine,t1.uff,t1.cod 
for xml path('dati_tab_cura_di_md'),elements,Type) as 'ente/tab_cura_di_md'


--,(	
-- select  codice_azienda, invio_ft_posta, invio_ft_email, invio_ft_elett 
-- from anagrafiche_cli   where codice_part=ai.codice_part and id_anagrafica=ai.id_anagrafica
-- for xml path('dati_invio_fatturazione_md'),elements,Type) as 'ente/invio_fatturazione_md'
 
--pec
 ,(
	SELECT 
	id_pec as id_pandora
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

--medici competenti
 ,(
	SELECT 
	id_pandora as id_pandora
	,cognome
	,nome
	,data_inizio
	,data_fine
	,codice_comune
	,toponimo
	,indirizzo
	,num_civico
	,localita
	,cap
	from medici_competenti  mc		
	where ai.codice_part = mc.codice_part and ai.id_anagrafica = mc.id_anagrafica  
for xml path('dati_medici_comp'),elements,Type) as 'ente/medico_competente_md'

 --ente_sto
,(
select aaa.* , case when natura_giuridica <> natura_giuridica_prec then dfprec end as fine_ng_prec
from
(
select aa.* 
,first_value(aa.ragione_sociale) over (partition by 1 order by aa.prog_vr rows between 1 preceding and 1 preceding) as ragione_sociale_prec
,first_value(aa.natura_giuridica) over (partition by 1 order by aa.prog_vr rows between 1 preceding and 1 preceding) as natura_giuridica_prec
,first_value(aa.sto_fine) over (partition by 1 order by aa.prog_vr rows between 1 preceding and 1 preceding) as dfprec
from
(
select  
iii.id_anagrafica, iii.codice_part
,min(iii.prog_vr) as prog_vr
--,min(coalesce(iii.data_ins,iii.data_upd)) as data_ins
,max(iii.data_fine_validita) as data_ins
,min(iii.data_inizio_validita) as sto_inizio
,max(iii.data_fine_validita) sto_fine
,max(left(isnull(iii.ragione_sociale,'')+isnull(iii.denominazione,''),60)) as ragione_sociale
,iii.codice_natura_giuridica as natura_giuridica
from anagrafiche_vr iii where data_fine_validita is not null
and ai.codice_part = iii.codice_part and ai.id_anagrafica = iii.id_anagrafica 
group by isnull(iii.ragione_sociale,'')+isnull(iii.denominazione,'')
,iii.codice_natura_giuridica
,iii.id_anagrafica, iii.codice_part
)aa)aaa
where isnull(av.ragione_sociale,'')+isnull(av.denominazione,'') <> aaa.ragione_sociale 
	or av.codice_natura_giuridica <> aaa.natura_giuridica
for xml path('dati_ente_sto_md'),elements,Type) as 'ente/ente_sto_md'

 from  anagrafiche_id ai join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 join anagrafiche_inf inf on inf.codice_part=ai.codice_part and inf.id_anagrafica =ai.id_anagrafica
  left join ( select cc2.*, row_number() over (partition by id_anagrafica  order by flag_default desc ) as rncc2   from contatti cc2 ) cc on cc.codice_part=ai.codice_part and cc.id_anagrafica=ai.id_anagrafica and rncc2 =1
  left join inail ina on ina.codice_part=ai.codice_part and ina.id_anagrafica=ai.id_anagrafica
 where ai.tipo_soggetto='E' -- and so.id_md is not null
 --and ai.id_anagrafica=147
 and ai.id_anagrafica=@id_anagrafica and  ai.codice_part='@codice_part'
 and exists (select 1 from servizi_comprati sc
  	left join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off --and so.id_md is not null
 	left join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where   sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica -- and  sc.id_md is not null
 )
 
 	for xml path(''), elements ),(
--select 147 as 'anagrafiche_id/oid' for xml path(''), elements xsinil -- 22436
select @id_anagrafica as 'ente/oid','@codice_part' as 'ente/codice_part' for xml path(''), elements xsinil
)) as xml)
 
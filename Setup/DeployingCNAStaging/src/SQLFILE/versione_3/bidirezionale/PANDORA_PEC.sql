select cast(coalesce((
select 
oid as 'pec/oid'
,e.cod as 'pec/codice_ente'
,inizio as 'pec/data_inizio'
,fine  as 'pec/data_fine'
,data_agg as 'pec/data_agg'
,tipo_mov as 'pec/tipo_mov'
,nome as 'pec/nome'
,data_richiesta as 'pec/data_richiesta'
,data_attivazione as 'pec/data_attivazione'
,rilasciata_da as 'pec/rilasciata_da'
,pubblicata_su_registro_imprese as 'pec/pubblicata_su_registro_imprese'
,anno_promozione as 'pec/anno_promozione'
,data_ultimo_rinnovo as 'pec/data_ultimo_rinnovo'
,data_disdetta as 'pec/data_disdetta'
,nota as 'pec/nota'
,invio_informazioni as 'pec/invio_informazioni'
,cod_ufficio as 'pec/cod_ufficio'
,data_comunic_a_reg_imprese as 'pec/data_comunic_a_reg_imprese'
,data_inizio_contratto as 'pec/data_inizio_contratto'
,data_fine_contratto as 'pec/data_fine_contratto'
,firma_digitale as 'pec/firma_digitale'
,tipo_casella as 'pec/tipo_casella'
,data_scadenza as 'pec/data_scadenza'
,procura as 'pec/procura'
,canone_omaggio as 'pec/canone_omaggio'
,pubblicazione_ri_omaggio as 'pec/pubblicazione_ri_omaggio'
,id_pandora as 'pec/id_pandora'
  from pec p join ente e on p.ente = e.oid
join cliente_cna clcna on ente.oid = clcna.ente
where ente.oid = !ente_oid?
      and clcna.codice is not null 
      and (clcna.fine_amministrazione is null or clcna.fine_amministrazione > getdate())    
for xml path('') --,elements xsinil
),(
select !ente_oid? as 'anagrafiche_id/oid' for xml path('') --, elements xsinil
)) as xml)
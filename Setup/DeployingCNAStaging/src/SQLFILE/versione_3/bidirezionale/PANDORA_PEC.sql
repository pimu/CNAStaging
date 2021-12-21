select cast(coalesce((
select 
oid as 'PDpec/oid'
,e.cod as 'PDpec/codice_ente'
,inizio as 'PDpec/data_inizio'
,fine  as 'PDpec/data_fine'
,data_agg as 'PDpec/data_agg'
,tipo_mov as 'PDpec/tipo_mov'
,nome as 'PDpec/nome'
,data_richiesta as 'PDpec/data_richiesta'
,data_attivazione as 'PDpec/data_attivazione'
,rilasciata_da as 'PDpec/rilasciata_da'
,pubblicata_su_registro_imprese as 'PDpec/pubblicata_su_registro_imprese'
,anno_promozione as 'PDpec/anno_promozione'
,data_ultimo_rinnovo as 'PDpec/data_ultimo_rinnovo'
,data_disdetta as 'PDpec/data_disdetta'
,nota as 'PDpec/nota'
,invio_informazioni as 'PDpec/invio_informazioni'
,cod_ufficio as 'PDpec/cod_ufficio'
,data_comunic_a_reg_imprese as 'PDpec/data_comunic_a_reg_imprese'
,data_inizio_contratto as 'PDpec/data_inizio_contratto'
,data_fine_contratto as 'PDpec/data_fine_contratto'
,firma_digitale as 'PDpec/firma_digitale'
,tipo_casella as 'PDpec/tipo_casella'
,data_scadenza as 'PDpec/data_scadenza'
,procura as 'PDpec/procura'
,canone_omaggio as 'PDpec/canone_omaggio'
,pubblicazione_ri_omaggio as 'PDpec/pubblicazione_ri_omaggio'
,id_pandora as 'PDpec/id_pandora'
  from pec p join ente e on p.ente = e.oid
join cliente_cna clcna on ente.oid = clcna.ente
where ente.oid = !ente_oid?
      and clcna.codice is not null 
      and (clcna.fine_amministrazione is null or clcna.fine_amministrazione > getdate())    
for xml path('') --,elements xsinil
),(
select !ente_oid? as 'anagrafiche_id/oid' for xml path('') --, elements xsinil
)) as xml)
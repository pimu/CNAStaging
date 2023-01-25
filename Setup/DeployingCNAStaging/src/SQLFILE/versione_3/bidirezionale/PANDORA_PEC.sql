select cast(coalesce((
select 
e.oid as 'PDpec/oid'
,e.cod as 'PDpec/codice_ente'
,p.inizio as 'PDpec/data_inizio'
,p.fine  as 'PDpec/data_fine'
,p.data_agg as 'PDpec/data_agg'
,p.tipo_mov as 'PDpec/tipo_mov'
,p.nome as 'PDpec/nome'
,p.data_richiesta as 'PDpec/data_richiesta'
,p.data_attivazione as 'PDpec/data_attivazione'
,p.rilasciata_da as 'PDpec/rilasciata_da'
,p.pubblicata_su_registro_imprese as 'PDpec/pubblicata_su_registro_imprese'
,p.anno_promozione as 'PDpec/anno_promozione'
,p.data_ultimo_rinnovo as 'PDpec/data_ultimo_rinnovo'
,p.data_disdetta as 'PDpec/data_disdetta'
,p.nota as 'PDpec/nota'
,p.invio_informazioni as 'PDpec/invio_informazioni'
,p.cod_ufficio as 'PDpec/cod_ufficio'
,p.data_comunic_a_reg_imprese as 'PDpec/data_comunic_a_reg_imprese'
,p.data_inizio_contratto as 'PDpec/data_inizio_contratto'
,p.data_fine_contratto as 'PDpec/data_fine_contratto'
,p.firma_digitale as 'PDpec/firma_digitale'
,p.tipo_casella as 'PDpec/tipo_casella'
,p.data_scadenza as 'PDpec/data_scadenza'
,p.procura as 'PDpec/procura'
,p.canone_omaggio as 'PDpec/canone_omaggio'
,p.pubblicazione_ri_omaggio as 'PDpec/pubblicazione_ri_omaggio'
,p.id_pandora as 'PDpec/id_pandora'
  from pec p join ente e on p.ente = e.oid
join cliente_cna clcna on e.oid = clcna.ente
where e.oid = @ENTE_OID and p.oid = @PEC_OID
      and clcna.codice is not null 
      and (clcna.fine_amministrazione is null or clcna.fine_amministrazione > getdate())    
for xml path('') --,elements xsinil
),(
select @ENTE_OID as 'anagrafiche_id/oid' for xml path('') --, elements xsinil
)) as xml)
select CAST(coalesce((
SELECT 
OID as 'pec/oid'
,e.COD as 'pec/codice_ente'
,INIZIO as 'pec/codice_ente'
,FINE  as 'pec/codice_ente'
,DATA_AGG as 'pec/codice_ente'
,TIPO_MOV as 'pec/codice_ente'
,NOME as 'pec/codice_ente'
,DATA_RICHIESTA as 'pec/DATA_RICHIESTA'
,DATA_ATTIVAZIONE as 'pec/DATA_ATTIVAZIONE'
,RILASCIATA_DA as 'pec/RILASCIATA_DA'
,PUBBLICATA_SU_REGISTRO_IMPRESE as 'pec/PUBBLICATA_SU_REGISTRO_IMPRESE'
,ANNO_PROMOZIONE as 'pec/ANNO_PROMOZIONE'
,DATA_ULTIMO_RINNOVO as 'pec/DATA_ULTIMO_RINNOVO'
,DATA_DISDETTA as 'pec/DATA_DISDETTA'
,NOTA as 'pec/NOTA'
,INVIO_INFORMAZIONI as 'pec/INVIO_INFORMAZIONI'
,COD_UFFICIO as 'pec/COD_UFFICIO'
,DATA_COMUNIC_A_REG_IMPRESE as 'pec/DATA_COMUNIC_A_REG_IMPRESE'
,DATA_INIZIO_CONTRATTO as 'pec/DATA_INIZIO_CONTRATTO'
,DATA_FINE_CONTRATTO as 'pec/DATA_FINE_CONTRATTO'
,FIRMA_DIGITALE as 'pec/FIRMA_DIGITALE'
,TIPO_CASELLA as 'pec/TIPO_CASELLA'
,DATA_SCADENZA as 'pec/DATA_SCADENZA'
,PROCURA as 'pec/PROCURA'
,CANONE_OMAGGIO as 'pec/CANONE_OMAGGIO'
,PUBBLICAZIONE_RI_OMAGGIO as 'pec/PUBBLICAZIONE_RI_OMAGGIO'
,ID_PANDORA as 'pec/ID_PANDORA'
  FROM PEC p join ente e on p.ENTE = e.OID
join CLIENTE_CNA clcna On ente.OID = clcna.ENTE
Where ente.OID = !ENTE_OID?
      and clcna.CODICE is not NULL 
      and (clcna.FINE_AMMINISTRAZIONE is null or clcna.FINE_AMMINISTRAZIONE > getdate())    
for xml path('') --,elements xsinil
),(
SELECT !ENTE_OID? as 'anagrafiche_id/oid' for xml path('') --, elements xsinil
)) as xml)
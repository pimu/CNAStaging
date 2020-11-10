select CAST(coalesce((
Select
  ist.OID AS 'DatiIn/oid_istanza',
  ist.INIZIO AS 'DatiIn/inizio',
  ist.FINE AS 'DatiIn/fine',
  ist.DATA_AGG AS 'DatiIn/data_agg',
  ist.TIPO_MOV AS 'DatiIn/tipo_mov',
  ist.PROVINCIA AS 'DatiIn/provincia',
  ist.ZONA AS 'DatiIn/zona',
  ist.PLURISEDE AS 'DatiIn/plurisede',
  ist.SEDE_TERRIT AS 'DatiIn/sede_territ',
  ist.DESCRIZIONE AS 'DatiIn/descrizione',
  ist.UFF_RIF AS 'DatiIn/uff_rif',
  ist.TIPO AS 'DatiIn/tipo',
  ist.NODO AS 'DatiIn/nodo',
  ist.TIPO_UFFICIO_MD AS 'DatiIn/tipo_ufficio_md',
  '' AS 'DatiIn/cod_ufficio_backoffice',
  ist.CPS_FISCALE AS 'DatiIn/cps_fiscale',
  ist.CPS_PAGHE AS 'DatiIn/cps_paghe'
From
  ISTANZA ist 
Where ist.OID = @ISTANZA_OID 
for xml path(''), elements xsinil),(
SELECT @ISTANZA_OID as 'DatiIn/oid_istanza' for xml path(''), elements xsinil
)) as xml)

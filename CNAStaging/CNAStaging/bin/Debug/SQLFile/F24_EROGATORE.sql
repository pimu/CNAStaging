select CAST(coalesce((
Select
  cnasis.OID AS 'DatiIn/oid_cna_sis',
  ente.PRO AS 'DatiIn/cod_provincia',
  cnasis.ENTE AS 'DatiIn/ente',
  ente.COD AS 'DatiIn/codice',
  cnasis.PROVINCIA AS 'DatiIn/provincia',
  ente.RAGIONE_SOCIALE AS 'DatiIn/ragione_sociale',
  ente.COD_FISCALE AS 'DatiIn/cod_fiscale',
  clcna.C_CONTO_CORRENTE AS 'DatiIn/conto_corrente',
  cnasis.ABI_PROPONENTE AS 'DatiIn/abi_proponente',
  cnasis.CAB_PROPONENTE AS 'DatiIn/cab_proponente',
  cnasis.SIA_TELEMATICO_CBI AS 'DatiIn/sia_telematico_cbi',
  cnasis.PRESENTATORE_F24 AS 'DatiIn/presentatore_f24', 
  -- INDIRIZZO - SL (1 a 1)
 (Select 
    RTrim(coalesce(sl.TOPONIMO_S + ' ','') + coalesce(sl.INDIRIZZO_S + ' ' ,'') + coalesce(RTrim(sl.NUM_CIVICO_S+'') + ' ','')) + ' ' + RTrim(coalesce(sl.LOCALITA_S + ' ','')) as 'sl_indirizzo',
    sl.CAP_S AS 'sl_cap',
    com.C_COMUNE AS 'sl_comune'
  From
    SEDE sl Inner Join
    COMUNI com On sl.COD_COMUNE = com.C_COMUNE
  Where
    sl.SL = '1' And
    sl.ENTE = ente.OID And 
    (sl.FINE is null or sl.FINE > getdate()) 
  for xml path(''), elements, Type) as 'DatiIn',
  -- INDIRIZZO - DF (1 a 1)
 (Select 
    RTrim(coalesce(df.TOPONIMO_S + ' ','') + coalesce(df.INDIRIZZO_S + ' ' ,'') + coalesce(RTrim(df.NUM_CIVICO_S+'') + ' ','')) + ' ' + RTrim(coalesce(df.LOCALITA_S + ' ','')) as 'df_indirizzo',
    df.CAP_S AS 'df_cap',
    com.C_COMUNE AS 'df_comune'
  From
    SEDE df Inner Join
    COMUNI com On df.COD_COMUNE = com.C_COMUNE
  Where
    df.DF = '1' And
    df.ENTE = ente.OID And 
    (df.FINE is null or df.FINE > getdate()) 
  for xml path(''), elements, Type) as 'DatiIn',
  -- Dati Persona da Indipendenti (caso ditta individuale)
 (select 
	pers.COGNOME as 'cognome',
	pers.NOME as 'nome',
	pers.DATA_NASCITA as 'data_nascita',
	pers.SESSO as 'sesso',
	case when pers.COMUNE_NASCITA not like '000%' then (select pers.COMUNE_NASCITA from COMUNI where C_COMUNE=pers.COMUNE_NASCITA) else NULL end as 'comune_nascita' 
  from INDIPENDENTE indip inner join PERSONA pers on pers.OID = indip.PERSONA 
  where 
    indip.ENTE = ente.OID and
    indip.FINE = (select max(FINE) from INDIPENDENTE where ENTE = ente.OID) and 
    indip.CARICA = '1'
  for xml path(''),Type) as 'DatiIn'  
From
  CNA_SISTEMA cnasis 
  join ENTE ente On cnasis.ENTE = ente.OID 
  join CLIENTE_CNA clcna On ente.OID = clcna.ENTE 
Where cnasis.OID = @CNA_SISTEMA_OID 
      and ente.COD is not NULL     
for xml path(''), elements xsinil),(
SELECT @CNA_SISTEMA_OID as 'DatiIn/oid' for xml path(''), elements xsinil
)) as xml)
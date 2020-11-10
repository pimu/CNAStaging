select CAST(coalesce((
Select 
  ente.OID AS 'DatiIn/oid_ep',
  'E' AS 'DatiIn/tipo_ep',
  clcna.COD_PROVINCIA AS 'DatiIn/cod_provincia',
  clcna.CODICE AS 'DatiIn/codice',
  ente.COD_FISCALE AS 'DatiIn/cod_fiscale',
  ente.RAGIONE_SOCIALE AS 'DatiIn/ragione_sociale',
  ente.NUM_CELLULARE AS 'DatiIn/num_cellulare',
  ente.NATURA_GIURIDICA AS 'DatiIn/natura_giuridica',  
  ente.GGMM_FINE_ESERCIZIO AS 'DatiIn/ggmm_fine_esercizio',
  clcna.PRODUZIONE_DELEGA_UNIFICATA AS 'DatiIn/produzione_delega_unificata',
  clcna.F24_WEB AS 'DatiIn/f24_web',
  clcna.CODICE_ENTE_EROGATORE_F24 AS 'DatiIn/codice_ente_erogatore_f24',
  clcna.PUBBLICAZIONE_ANTICIPATA AS 'DatiIn/pubblicazione_anticipata',
  clcna.TIPO_INVIO_F24 AS 'DatiIn/tipo_invio_f24',
  clcna.E_MAIL_F24 AS 'DatiIn/e_mail_f24',
  clcna.INVIO_AVVISO_F24 AS 'DatiIn/invio_avviso_f24',
  clcna.INVIO_AVVISO_Q4 AS 'DatiIn/invio_avviso_q4',
  clcna.UFFICIO_PRODUZIONE_DELEGA AS 'DatiIn/ufficio_produzione_delega',
  clcna.SISTEMA_INCASSO AS 'DatiIn/sistema_incasso',
  -- INDIRIZZO - SL (1 a 1)
 (Select 
    RTrim(coalesce(sl.TOPONIMO_S + ' ','') + coalesce(sl.INDIRIZZO_S + ' ' ,'') + coalesce(RTrim(sl.NUM_CIVICO_S+'') + ' ','')) + ' ' + RTrim(coalesce(sl.LOCALITA_S + ' ','')) as 'localita_domfisc',
    sl.CAP_S AS 'cap_domfisc',
    com.COMUNE AS 'comune_domfisc',
	case when sl.COD_COMUNE not like '000%' then com.PROV else 'EE' end as 'prov_domfisc' 
  From
    SEDE sl Inner Join
    COMUNI com On sl.COD_COMUNE = com.C_COMUNE
  Where
    sl.SL = '1' And
    sl.ENTE = ente.OID And 
    (sl.FINE is null or sl.FINE > getdate()) 
  for xml path(''), elements, Type) as 'DatiIn',
  -- INAIL (1 a 1)
 (Select 
    clinail.SEDE_INAIL_COMP AS 'sede_inail_comp',
    Right(RTrim('000000000' + Cast(Cast(clinail.CODICE_CLIENTE As int) As varchar)), 9) AS 'codice_cliente',
    clinail.CONTROCODICE_CLIENTE AS 'controcodice_cliente',
    clinail.DATE_UPD AS 'date_upd' 
  From
    CLIENTE_INAIL clinail
  Where
    clinail.ENTE = ente.OID 
  for xml path('cli'), elements, Type) as 'DatiIn/inail',
  -- INPS (1 a molti)
  (Select 
    clinps.POSIZIONE AS 'posizione',
    SubString(clinps.MATRICOLA, 1, 2) + IsNull(clinps.ZONA, '00') AS 'sede',
    clinps.ZONA AS 'zona',
    clinps.MATRICOLA AS 'matricola',
    clinps.DATE_UPD AS 'date_upd'
  From
    INPS clinps
  Where
    clinps.ENTE = ente.OID And clinps.FINE > getdate() 
  for xml path('dip'), elements, Type) as 'DatiIn/inps',
  -- DIVISIONE + DIVISIONE_TRASFORMAZIONE + DIVISIONE_LIQUIDAZIONE (1 a molti)
 (Select * From 
 (Select
    div.CODICE_DITTA_DIVISIONE AS 'codice_ditta_divisione',
    'D' AS 'provenienza',
    div.TIPO_DIVISIONE AS 'tipo_divisione',
    div.DATA_INIZIO AS 'data_inizio',
    div.DATA_FINE AS 'data_fine'
  From
    DIVISIONE div
  Where
    div.ENTE = ente.OID
  UNION  
  Select
    div.CODICE_DITTA_DIVISIONE AS 'codice_ditta_divisione',
    'T' AS 'provenienza',
    div.TIPO_DIVISIONE AS 'tipo_divisione',
    div.DATA_INIZIO AS 'data_inizio',
    div.DATA_FINE AS 'data_fine'
  From
    DIVISIONE_TRASFORMAZIONE div
  Where
    div.ENTE = ente.OID
  UNION  
  Select
    div.CODICE_DITTA_DIVISIONE AS 'codice_ditta_divisione',
    'L' AS 'provenienza',
    div.TIPO_DIVISIONE AS 'tipo_divisione',
    div.DATA_INIZIO AS 'data_inizio',
    div.DATA_FINE AS 'data_fine'
  From
    DIVISIONE_LIQUIDAZIONE div
  Where
    div.ENTE = ente.OID) DivAll  
  for xml path('cod'), elements, Type) as 'DatiIn/divisione',
  -- SERVIZIO_COMPRATO_OFFERTO (1 a molti)
 (select 
	ser.CODICE As 'cod_servizio',
	szc.INIZIO as 'inizio',
	szc.FINE as 'fine',
	szc.A_CURA_DI as 'a_cura_di',
	szc.COD_UFFICIO as 'cod_ufficio',
	szc.INIZIO_SERVIZIO as 'inizio_servizio',
	szc.FINE_SERVIZIO as 'fine_servizio',
	szo.CODICE_ENTE_EROGATORE as 'codice_ente_erogatore',
	case when ser.CODICE = 'D01300' then cc.CODICE else null end as 'm770_cod_ditta', 
	case when ser.CODICE = 'D01300' then szc.PRODUZIONE_ELABORATI_FINE_ANNO else null end as 'm770_produzione_elaborati_fine_anno',
	case when ser.CODICE = 'D01300' then szc.E_MAIL else null end as 'm770_email'	 
  from 
    SERVIZIO_COMPRATO szc Join SERVIZIO_OFFERTO szo On szc.SERVIZIO_OFFERTO = szo.OID Inner Join SERVIZIO ser On szc.SERVIZIO = ser.OID 
						  Join CLIENTE_CNA cc On szc.ENTE = cc.ENTE 
  where 
	szc.ENTE = ente.OID       
  for xml path('servizio'), elements, Type) as 'DatiIn/servizi',
  -- Dati Legale Rappresentante ds Indipendenti
 (select 
	indip.TITOLARE_PER_DELEGA as 'titolare_per_delega',
	pers.COD_FISCALE as 'lr_cod_fiscale',
	pers.COGNOME as 'lr_cognome',
	pers.NOME as 'lr_nome',
	pers.DATA_NASCITA as 'lr_data_nascita',
	pers.SESSO as 'lr_sesso',
	case when pers.COMUNE_NASCITA not like '000%' then (select COMUNE from COMUNI where C_COMUNE=pers.COMUNE_NASCITA) else (select DENOMINAZIONE from NAZIONI where C_STATO=pers.COMUNE_NASCITA) end as 'lr_comune_nascita',  
	case when pers.COMUNE_NASCITA not like '000%' then (select PROV from COMUNI where C_COMUNE=pers.COMUNE_NASCITA) else 'EE' end as 'lr_prov_nascita',  
	(select top 1 
	   indir.CAP as 'lr_cap',
	   RTrim(coalesce(indir.TOPONIMO + ' ','') + coalesce(indir.INDIRIZZO+ ' ' ,'') + coalesce(RTrim(indir.NUM_CIVICO+''),'')) + ' ' + RTrim(coalesce(indir.LOCALITA,'')) as 'lr_localita',
	   case when indir.COD_COMUNE not like '000%' then (select COMUNE from COMUNI where C_COMUNE=indir.COD_COMUNE) else (select DENOMINAZIONE from NAZIONI where C_STATO=indir.COD_COMUNE) end as 'lr_comune_residenza',
	   case when indir.COD_COMUNE not like '000%' then (select PROV from COMUNI where C_COMUNE=indir.COD_COMUNE) else 'EE' end as 'lr_prov_residenza'   
 	 from DATI_INDIRIZZO indir 
	 where 
	   indir.PERSONA = pers.OID and 
	   indir.DF = '1' and 
	   indir.DATA_VAR_INDIRIZZO = (select max(DATA_VAR_INDIRIZZO) from DATI_INDIRIZZO 
		                           where PERSONA = pers.OID and DF = '1')
     for xml path(''), Type, elements)   
  from INDIPENDENTE indip inner join PERSONA pers on pers.OID = indip.PERSONA 
  where 
    indip.ENTE = ente.OID and
    indip.FINE = (select max(FINE) from INDIPENDENTE where ENTE = ente.OID) and 
    indip.CARICA = '1'
  for xml path(''),Type) as 'DatiIn', 
  -- aziende_find 
  ente.RAGIONE_SOCIALE as 'DatiIn/find/ragionesociale',  
  ente.OID as 'DatiIn/find/oidanagrafica', 
  ente.COD_FISCALE as 'DatiIn/find/codfiscale',
  clcna.CODICE as 'DatiIn/find/codice',
  clcna.UFFICIO_PRODUZIONE_DELEGA as 'DatiIn/find/ufficio', 
  'E' as 'DatiIn/find/tipoep' 
From
  ENTE ente 
  join CLIENTE_CNA clcna On ente.OID = clcna.ENTE
Where ente.OID = @ENTE_OID 
      and clcna.CODICE is not NULL 
      and (clcna.FINE_AMMINISTRAZIONE is null or clcna.FINE_AMMINISTRAZIONE > getdate())    
for xml path(''), elements xsinil),(
SELECT @ENTE_OID as 'DatiIn/oid' for xml path(''), elements xsinil
)) as xml)

select CAST(coalesce((
Select
  pers.OID AS 'DatiIn/oid_ep',
  'P' AS 'DatiIn/tipo_ep',
  clp.COD_PROVINCIA AS 'DatiIn/cod_provincia',
  pers.CODICE AS 'DatiIn/codice',
  pers.COD_FISCALE AS 'DatiIn/cod_fiscale',
  pers.COGNOME AS 'DatiIn/cognome',
  pers.NOME AS 'DatiIn/nome',
  pers.NUM_CELLULARE AS 'DatiIn/num_cellulare',
  pers.DATA_NASCITA AS 'DatiIn/data_nascita',
  pers.SESSO AS 'DatiIn/sesso',
  pers.E_MAIL AS 'DatiIn/e_mail',
  (Select top 1 
		case when indip.FINE > getdate() then 1 else 0 end as 'titolare_per_delega'     		   
    From INDIPENDENTE indip Inner Join CLIENTE_CNA clicna On indip.ENTE = clicna.ENTE 
	Where indip.CARICA = '5' And indip.TITOLARE_PER_DELEGA = 1 And  indip.PERSONA = pers.OID for xml path(''), elements, Type) As 'DatiIn',
  case when pers.COMUNE_NASCITA not like '000%' then (select COMUNE from COMUNI where C_COMUNE=pers.COMUNE_NASCITA) else (select DENOMINAZIONE from NAZIONI where C_STATO=pers.COMUNE_NASCITA) end as 'DatiIn/comune_nascita',  
  case when pers.COMUNE_NASCITA not like '000%' then (select PROV from COMUNI where C_COMUNE=pers.COMUNE_NASCITA) else 'EE' end as 'DatiIn/prov_nascita',   
  (select top 1 
	indir.CAP as 'cap_residenza',
	coalesce(indir.TOPONIMO + ' ','') + 
	coalesce(indir.INDIRIZZO + ' ','') + 
	coalesce(Rtrim(indir.NUM_CIVICO+'') + ' ','') +
	coalesce(indir.LOCALITA,'') as 'localita_residenza',
	case when indir.COD_COMUNE not like '000%' then (select COMUNE from COMUNI where C_COMUNE=indir.COD_COMUNE) else (select DENOMINAZIONE from NAZIONI where C_STATO=indir.COD_COMUNE) end as 'comune_residenza',
	case when indir.COD_COMUNE not like '000%' then (select PROV from COMUNI where C_COMUNE=indir.COD_COMUNE) else 'EE' end as 'prov_residenza' 
	from DATI_INDIRIZZO indir
		where indir.PERSONA = pers.OID and
			 ((indir.DF = '1' and 
			   indir.DATA_VAR_INDIRIZZO = (select max(DATA_VAR_INDIRIZZO) 
													 from DATI_INDIRIZZO 
													  where DATI_INDIRIZZO.PERSONA = pers.OID and 
													        DATI_INDIRIZZO.DF = '1'))
			   or
			  (indir.RP = '1' and indir.DF is null and
			   indir.DATA_VAR_INDIRIZZO = (select MAX(DATA_VAR_INDIRIZZO) 
													 from DATI_INDIRIZZO 
													  where DATI_INDIRIZZO.PERSONA = pers.OID and 
													        DATI_INDIRIZZO.RP = '1' and 
													        DATI_INDIRIZZO.DF is null)))
		order by indir.DF desc 
	 for xml path(''), elements, Type) as 'DatiIn',
  pers.CITTADINANZA_ESTERA AS 'DatiIn/cittadinanza_estera',
  
  case when RTRIM(ISNULL(clp.UFFICIO_PRODUZIONE_DELEGA, '')) LIKE '' Or 1=1 then  -- Deve prendere sempre i datai da clientecna, il fatto che abbia uffproddelega su clientep è residuale...
		(Select 
			  clicna.PRODUZIONE_DELEGA_UNIFICATA AS 'produzione_delega_unificata', 			  
			  clicna.F24_WEB AS 'f24_web', 
			  clicna.CODICE_ENTE_EROGATORE_F24 AS 'codice_ente_erogatore_f24',
			  clicna.PUBBLICAZIONE_ANTICIPATA AS 'pubblicazione_anticipata',
			  clicna.INVIO_AVVISO_F24 AS 'invio_avviso_f24',
			  clicna.TIPO_INVIO_F24 AS 'tipo_invio_f24',
			  clicna.INVIO_AVVISO_Q4 AS 'invio_avviso_q4',
			  clicna.SISTEMA_INCASSO AS 'sistema_incasso',
			  clicna.E_MAIL_F24 AS 'e_mail_f24',
			  clicna.UFFICIO_PRODUZIONE_DELEGA AS 'ufficio_produzione_delega'  		   
		From INDIPENDENTE indip Inner Join CLIENTE_CNA clicna On indip.ENTE = clicna.ENTE 
								Inner Join ENTE ente_p on ente_p.oid = clicna.ENTE
		Where indip.CARICA = '5' And indip.TITOLARE_PER_DELEGA = 1 And indip.PERSONA = pers.OID And
              ente_p.data_fine_attiv_iva is null And ente_p.natura_giuridica in ('013','014','015') 
		for xml path(''), elements, Type) 
   else 
		(select 
			  clp.PRODUZIONE_DELEGA_UNIFICATA AS 'produzione_delega_unificata',
			  clp.F24_WEB AS 'f24_web',
			  clp.INVIO_AVVISO_F24 AS 'invio_avviso_f24',
			  clp.UFFICIO_PRODUZIONE_DELEGA AS 'ufficio_produzione_delega', 
			  pers.E_MAIL AS 'e_mail_f24'
		  for xml path(''), elements, Type)   
  end as 'DatiIn',
   -- INAIL (1 a 1)
 (Select 
    clinail.SEDE_INAIL_COMP AS 'sede_inail_comp',
    Right(RTrim('000000000' + Cast(Cast(clinail.CODICE_CLIENTE As int) As varchar)), 9) AS 'codice_cliente',
    clinail.CONTROCODICE_CLIENTE AS 'controcodice_cliente',
    clinail.DATE_UPD AS 'date_upd' 
  From    
    INDIPENDENTE ind Join
    CLIENTE_INAIL clinail On ind.ENTE = clinail.ENTE
  Where
    ind.PERSONA = pers.OID and ind.CARICA = '5' And ind.TITOLARE_PER_DELEGA = 1  
  for xml path('cli'), elements, Type) as 'DatiIn/inail',
  -- INPS (1 a molti)
  (Select 
    clinps.POSIZIONE AS 'posizione',
    SubString(clinps.MATRICOLA, 1, 2) + IsNull(clinps.ZONA, '00') AS 'sede',
    clinps.ZONA AS 'zona',
    clinps.MATRICOLA AS 'matricola',
    clinps.DATE_UPD AS 'date_upd'
  From
    INDIPENDENTE ind Join
    INPS clinps On ind.ENTE = clinps.ENTE
  Where
    ind.PERSONA = pers.OID and ind.CARICA = '5' And ind.TITOLARE_PER_DELEGA = 1 And clinps.FINE > getdate() 
  for xml path('dip'), elements, Type) as 'DatiIn/inps',
  -- DIVISIONE (1 a molti)
 --(Select
 --   div.CODICE_DITTA_DIVISIONE AS 'codice_ditta_divisione',
 --   div.TIPO_DIVISIONE AS 'tipo_divisione',
 --   div.DATA_INIZIO AS 'data_inizio',
 --   div.DATA_FINE AS 'data_fine'
 -- From    
 --   INDIPENDENTE ind Join
 --   DIVISIONE div On ind.ENTE = div.ENTE
 -- Where
 --   ind.PERSONA = pers.OID and ind.CARICA = '5' And ind.TITOLARE_PER_DELEGA = 1 
 -- for xml path('cod'), elements, Type) as 'DatiIn/divisione', 
   -- DIVISIONE + DIVISIONE_TRASFORMAZIONE + DIVISIONE_LIQUIDAZIONE (1 a molti)
 (Select * From 
	 (Select
		div.CODICE_DITTA_DIVISIONE AS 'codice_ditta_divisione',
		'D' AS 'provenienza',
		div.TIPO_DIVISIONE AS 'tipo_divisione',
		div.DATA_INIZIO AS 'data_inizio',
		div.DATA_FINE AS 'data_fine'
	  From    
		INDIPENDENTE ind Join
		DIVISIONE div On ind.ENTE = div.ENTE
	  Where
		ind.PERSONA = pers.OID and ind.CARICA = '5' And ind.TITOLARE_PER_DELEGA = 1
	  UNION  
	  Select
		div.CODICE_DITTA_DIVISIONE AS 'codice_ditta_divisione',
		'T' AS 'provenienza',
		div.TIPO_DIVISIONE AS 'tipo_divisione',
		div.DATA_INIZIO AS 'data_inizio',
		div.DATA_FINE AS 'data_fine'
	  From    
		INDIPENDENTE ind Join
		DIVISIONE_TRASFORMAZIONE div On ind.ENTE = div.ENTE
	  Where
		ind.PERSONA = pers.OID and ind.CARICA = '5' And ind.TITOLARE_PER_DELEGA = 1
	  UNION  
	  Select
		div.CODICE_DITTA_DIVISIONE AS 'codice_ditta_divisione',
		'L' AS 'provenienza',
		div.TIPO_DIVISIONE AS 'tipo_divisione',
		div.DATA_INIZIO AS 'data_inizio',
		div.DATA_FINE AS 'data_fine'
	  From    
		INDIPENDENTE ind Join
		DIVISIONE_LIQUIDAZIONE div On ind.ENTE = div.ENTE
	  Where
		ind.PERSONA = pers.OID and ind.CARICA = '5' And ind.TITOLARE_PER_DELEGA = 1) DivAll   
  for xml path('cod'), elements, Type) as 'DatiIn/divisione',
  -- SERVIZIO_COMPRATO_OFFERTO (1 a molti)
  --(select 
  --ser.CODICE As 'cod_servizio',
  --szc.INIZIO as 'inizio',
  --szc.FINE as 'fine',
  --szc.A_CURA_DI as 'a_cura_di',
  --szc.COD_UFFICIO as 'cod_ufficio',
  --szc.INIZIO_SERVIZIO as 'inizio_servizio',
  --szc.FINE_SERVIZIO as 'fine_servizio',
  --szo.CODICE_ENTE_EROGATORE as 'codice_ente_erogatore' 
  -- from 
  --   SERVIZIO_COMPRATO_P szc Join SERVIZIO_OFFERTO szo On szc.SERVIZIO_OFFERTO = szo.OID Inner Join SERVIZIO ser On szc.SERVIZIO = ser.OID 
  -- where 
  --szc.PERSONA = pers.OID       
  -- for xml path('servizio'), elements, Type) as 'DatiIn/servizi',
 (Select * From 
	 (select 
		ser.CODICE As 'cod_servizio',
		szc.INIZIO as 'inizio',
		szc.FINE as 'fine',
		szc.A_CURA_DI as 'a_cura_di',
		szc.COD_UFFICIO as 'cod_ufficio',
		szc.INIZIO_SERVIZIO as 'inizio_servizio',
		szc.FINE_SERVIZIO as 'fine_servizio',
		szo.CODICE_ENTE_EROGATORE as 'codice_ente_erogatore',
		null as 'm770_cod_ditta', 
		null as 'm770_produzione_elaborati_fine_anno',
		null as 'm770_email'  
	  from SERVIZIO_COMPRATO_P szc Join SERVIZIO_OFFERTO szo On szc.SERVIZIO_OFFERTO = szo.OID Inner Join SERVIZIO ser On szc.SERVIZIO = ser.OID 
	  where szc.PERSONA = pers.OID  
  UNION  
	  select 
		ser.CODICE As 'cod_servizio',
		szc.INIZIO as 'inizio',
		szc.FINE as 'fine',
		szc.A_CURA_DI as 'a_cura_di',
		szc.COD_UFFICIO as 'cod_ufficio',
		szc.INIZIO_SERVIZIO as 'inizio_servizio',
		szc.FINE_SERVIZIO as 'fine_servizio',
		szo.CODICE_ENTE_EROGATORE as 'codice_ente_erogatore',
		case when ser.CODICE = 'D01300' and indip.data_recesso is null then cc.CODICE else null end as 'm770_cod_ditta', 
		case when ser.CODICE = 'D01300' and indip.data_recesso is null then szc.PRODUZIONE_ELABORATI_FINE_ANNO else null end as 'm770_produzione_elaborati_fine_anno',
		case when ser.CODICE = 'D01300' and indip.data_recesso is null then szc.E_MAIL else null end as 'm770_email'	  
	  from SERVIZIO_COMPRATO szc Join SERVIZIO_OFFERTO szo On szc.SERVIZIO_OFFERTO = szo.OID Inner Join SERVIZIO ser On szc.SERVIZIO = ser.OID 
		   Inner Join INDIPENDENTE indip On indip.ENTE = szc.ENTE 
		   Join CLIENTE_CNA cc On szc.ENTE = cc.ENTE 
      where indip.CARICA = '5' And indip.TITOLARE_PER_DELEGA = 1 And indip.PERSONA = pers.OID) ServAll 
    for xml path('servizio'), elements, Type) as 'DatiIn/servizi',

 -- Dati Legale Rappresentante da Indipendenti
 (select 
	--indip.TITOLARE_PER_DELEGA as 'titolare_per_delega',
	perslr.COD_FISCALE as 'lr_cod_fiscale',
	perslr.COGNOME as 'lr_cognome',
	perslr.NOME as 'lr_nome',
	perslr.DATA_NASCITA as 'lr_data_nascita',
	perslr.SESSO as 'lr_sesso',
	case when perslr.COMUNE_NASCITA not like '000%' then (select COMUNE from COMUNI where C_COMUNE=perslr.COMUNE_NASCITA) else (select DENOMINAZIONE from NAZIONI where C_STATO=perslr.COMUNE_NASCITA) end as 'lr_comune_nascita',  
	case when perslr.COMUNE_NASCITA not like '000%' then (select PROV from COMUNI where C_COMUNE=perslr.COMUNE_NASCITA) else 'EE' end as 'lr_prov_nascita',  
	(select top 1 
	   indir.CAP as 'lr_cap',
	   RTrim(coalesce(indir.TOPONIMO + ' ','') + coalesce(indir.INDIRIZZO+ ' ' ,'') + coalesce(indir.NUM_CIVICO,'')) + ' ' + RTrim(coalesce(indir.LOCALITA,'')) as 'lr_localita',
	   case when indir.COD_COMUNE not like '000%' then (select COMUNE from COMUNI where C_COMUNE=indir.COD_COMUNE) else (select DENOMINAZIONE from NAZIONI where C_STATO=indir.COD_COMUNE) end as 'lr_comune_residenza',
	   case when indir.COD_COMUNE not like '000%' then (select PROV from COMUNI where C_COMUNE=indir.COD_COMUNE) else 'EE' end as 'lr_prov_residenza'   
 	 from DATI_INDIRIZZO indir 
	 where 
	   indir.PERSONA = perslr.OID and 
	   indir.DF = '1' and 
	   indir.DATA_VAR_INDIRIZZO = (select max(DATA_VAR_INDIRIZZO) from DATI_INDIRIZZO 
		                           where PERSONA = perslr.OID and DF = '1')
     for xml path(''), Type, elements)   
  from INDIPENDENTE indip inner join PERSONA perslr on perslr.OID = indip.PERSONA 
  where 
    indip.PERSONA = pers.OID and
    indip.FINE = (select max(FINE) from INDIPENDENTE where PERSONA = pers.OID) and 
    indip.CARICA = '1'
  for xml path(''),Type) as 'DatiIn', 
  -- aziende_find 
  (select
	  pers.COGNOME as 'cognome',  
	  pers.NOME as 'nome', 
	  pers.OID as 'oidanagrafica', 
	  pers.COD_FISCALE as 'codfiscale',
	  pers.CODICE as 'codice',
	  case when RTRIM(ISNULL(clp.UFFICIO_PRODUZIONE_DELEGA, '')) LIKE '' then 
			(Select clicna.UFFICIO_PRODUZIONE_DELEGA AS 'ufficio'   		   
			 From INDIPENDENTE indip Inner Join CLIENTE_CNA clicna On indip.ENTE = clicna.ENTE 
			 Where indip.CARICA = '5' And indip.TITOLARE_PER_DELEGA = 1 And indip.PERSONA = pers.OID 
			 for xml path(''), elements, Type) 
	   else 
			(select clp.UFFICIO_PRODUZIONE_DELEGA AS 'ufficio' 
			 for xml path(''), elements, Type)  end,
	  'P' as 'tipoep'
   for xml path(''), elements, Type) as 'DatiIn/find' 
   
From
  PERSONA pers 
  join CLIENTE_P clp On pers.OID = clp.PERSONA
Where pers.OID = @PERSONA_OID 
      and pers.CODICE is not NULL  
for xml path(''), elements xsinil),(
SELECT @PERSONA_OID as 'DatiIn/oid' for xml path(''), elements xsinil
)) as xml)

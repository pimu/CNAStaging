--
--  Estrazione Xml per colleghi - SIP
--
--SELECT
--'PROD' as 'collblob/@ambiente',
--'COLLEGA' as 'collblob/@classe',
--getdate() as 'collblob/@data_creazione',
--'45' as 'collblob/@provincia',
--'anagrafiche_col' as 'collblob/@rootpacco',
--'B' as 'collblob/@tipoevento',
--'Pandora.COLLEGA' as 'collblob/@tipoxml',
--'CNAStagingBatch' as 'collblob/@utente',
select CAST(coalesce((
SELECT
e.COD AS 'anagrafiche_id/codice_azienda',
e.RAGIONE_SOCIALE AS 'anagrafiche_id/rs_azienda',
ppp.OID AS 'anagrafiche_id/oid',
'P' as 'anagrafiche_id/tipo_soggetto',
'P' as 'anagrafiche_id/tipo_ente',
ppp.CODICE AS 'anagrafiche_id/codice',
ppp.COGNOME AS 'anagrafiche_id/cognome',
ppp.NOME as 'anagrafiche_id/nome',
ppp.DATA_NASCITA as 'anagrafiche_id/data_nascita',
ppp.COD_FISCALE as 'anagrafiche_id/varianti/codice_fiscale',
ppp.OMO_CODICE as 'anagrafiche_id/varianti/omo_codice',
dpn.COD_MECCANOGRAFICO as 'anagrafiche_id/varianti/cod_meccanografico',
dpn.DATA_ASS as 'anagrafiche_id/varianti/data_assunzione',
dpn.DATA_LIC as 'anagrafiche_id/varianti/data_licenziamento',
(select 
	coalesce(ddii.DF,'0') as '@DF',
	coalesce(ddii.RP,'0') as '@RP',
	coalesce(ddii.RE,'0') as '@RE',
	ddii.DATA_VAR_INDIRIZZO as '@inizio',
	case when ddii.FINE > '2044-01-01' then null else ddii.FINE end as '@fine',
	ddii.OID as 'id',
	ddii.CAP as 'cap',
	case when ddii.COD_COMUNE not like '000%' then ddii.COD_COMUNE else NULL end as 'codice_comune',
	coalesce(ddii.TOPONIMO + ' ','') + 
	coalesce(ddii.INDIRIZZO+ ' ' ,'') + 
	coalesce(ddii.NUM_CIVICO,'') as 'indirizzo',
	coalesce(ddii.LOCALITA,'') as 'localita',
	case when ddii.COD_COMUNE not like '000%' then (select COMUNE from COMUNI where C_COMUNE=ddii.COD_COMUNE) else NULL end as 'comune',
	case when ddii.COD_COMUNE not like '000%' then substring(ddii.COD_COMUNE,1,3) else NULL end as 'codice_provincia', -- ## decode
	case when ddii.COD_COMUNE not like '000%' then (select PROV from COMUNI where C_COMUNE=ddii.COD_COMUNE) else NULL end as 'provincia',
	case when ddii.COD_COMUNE like '000%' then (select NAZIONE_CHAR3 from COMUNI where C_COMUNE=ddii.COD_COMUNE) else NULL end as 'codice_nazione' 
    from DATI_INDIRIZZO ddii
		where ddii.PERSONA = ppp.OID and
			 ((ddii.DF = '1' and 
			   ddii.DATA_VAR_INDIRIZZO = (select max(DATA_VAR_INDIRIZZO) 
													 from DATI_INDIRIZZO 
													  where DATI_INDIRIZZO.PERSONA = ppp.OID and 
													        DATI_INDIRIZZO.DF = '1'))
			   or
			  (ddii.RP = '1' and ddii.DF is null and
			   ddii.DATA_VAR_INDIRIZZO = (select MAX(DATA_VAR_INDIRIZZO) 
													 from DATI_INDIRIZZO 
													  where DATI_INDIRIZZO.PERSONA = ppp.OID and 
													        DATI_INDIRIZZO.RP = '1' and 
													        DATI_INDIRIZZO.DF is null)))
	 for xml path('sede'), elements, Type) as 'anagrafiche_id/varianti/sedi',

ppp.PRE_TELEFONO + ppp.num_telefono as 'anagrafiche_id/contatti/telefono',
ppp.NUM_CELLULARE as 'anagrafiche_id/contatti/cellulare',
ppp.E_MAIL as 'anagrafiche_id/contatti/email'
--select top 20 codice
from PERSONA ppp 
	   join DIPENDENTE dpn on dpn.PERSONA = ppp.OID 
	   join ENTE e on e.OID = dpn.ENTE
	   join CNA_SISTEMA cs on cs.ENTE = e.OID and cs.GESTIONALE = 'P'
where ppp.OID = @PERSONA_OID and cs.oid=@CNA_SISTEMA_OID and dpn.OID=@DIPENDENTE_OID
  and isnull(dpn.DATA_LIC,GETDATE()) >= cast(YEAR(GETDATE())-10 as char(4))+'-01-01' 
for xml path(''), elements xsinil),(
SELECT @PERSONA_OID as 'anagrafiche_id/oid' for xml path(''), elements xsinil
)) as xml)
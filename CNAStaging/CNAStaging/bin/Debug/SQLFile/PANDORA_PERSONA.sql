select CONVERT(xml,coalesce((
select 
ppp.OID AS 'anagrafiche_id/oid',
'P' as 'anagrafiche_id/tipo_soggetto',
'P' as 'anagrafiche_id/tipo_ente',
ppp.CODICE AS 'anagrafiche_id/codice',
ppp.COGNOME AS 'anagrafiche_id/cognome',
ppp.NOME as 'anagrafiche_id/nome',
ppp.DATA_NASCITA as 'anagrafiche_id/data_nascita',
(select COMUNE from COMUNI where C_COMUNE=ppp.COMUNE_NASCITA) as 'anagrafiche_id/luogo_nascita',
(select PROV from COMUNI where C_COMUNE=ppp.COMUNE_NASCITA) as 'anagrafiche_id/prov_nascita',
case when ppp.LINGUA  = 'T' then 'DE' else 'IT' end as 'anagrafiche_id/lingua',
ppp.COD_FISCALE as 'anagrafiche_id/varianti/codice_fiscale',
ppp.OMO_CODICE as 'anagrafiche_id/varianti/omo_codice',
ccpp.COD_UFFICIO as 'anagrafiche_id/varianti/codice_ufficio',
ccpp.INI_CLIENTE_P as 'anagrafiche_id/varianti/data_inizio_validita',
ccpp.FINE_CLIENTE_P as 'anagrafiche_id/varianti/data_fine_servizi',
case when  ccpp.FINE_AMMINISTRAZIONE > '20440101' then null else  ccpp.FINE_AMMINISTRAZIONE end as 'anagrafiche_id/varianti/data_fine_validita',
coalesce((select UFF_RIF from ISTANZA where SEDE_TERRIT =  ccpp.COD_UFFICIO), ccpp.COD_UFFICIO) as 'anagrafiche_id/varianti/codice_sede',
-- SEDI
(select 
	(select top 1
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
				  ddii.DF = '1' and 
				  ddii.DATA_VAR_INDIRIZZO = (select max(DATA_VAR_INDIRIZZO) 
														 from DATI_INDIRIZZO 
														  where PERSONA = ppp.OID and DF = '1')
		 for xml path('sede'), elements, Type),

	(select top 1
		'0' as '@DF',
		coalesce(ddii.RP,'0') as '@RP',
		'0' as '@RE',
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
				  ddii.RP = '1' and
				  ddii.DATA_VAR_INDIRIZZO = (select MAX(DATA_VAR_INDIRIZZO) 
														 from DATI_INDIRIZZO 
														  where PERSONA = ppp.OID and RP = '1')
				  and ddii.OID not in (select OID from DATI_INDIRIZZO where PERSONA = ppp.OID and
									DF = '1' and 
									DATA_VAR_INDIRIZZO = (select max(DATA_VAR_INDIRIZZO) 
														 from DATI_INDIRIZZO 
														  where PERSONA = ppp.OID and DF = '1'))
		 for xml path('sede'), elements, Type) 
 for xml path('sedi'), elements, Type) as 'anagrafiche_id/varianti',
ppp.PRE_TELEFONO + ppp.num_telefono as 'anagrafiche_id/contatti/telefono',
ppp.NUM_CELLULARE as 'anagrafiche_id/contatti/cellulare',
ppp.E_MAIL as 'anagrafiche_id/contatti/email',
-- Estrazione servizi
(select 
		sss.CODICE as 'codice_servizio',
		sss.DESCRIZIONE as 'descrizione_servizio',
		'P'+sspp.ID_SERVIZIO_COMPRATO_P as 'OID_servizio_comprato',
		sspp.TIPO_SERVIZIO as 'segmento',
		RTRIM(sspp.TIPO_COMPENSO) as 'tipo_compenso',
		sspp.INIZIO_SERVIZIO as 'data_inizio_validita',
		case when sspp.FINE_SERVIZIO > '20440101' then null else sspp.FINE_SERVIZIO end as 'data_fine_validita',
        case when sspp.COD_IMPRESA_RIFER is not null 
			then sspp.COD_IMPRESA_RIFER 
			else case when sss.CODICE = 'D01100' and sspp.TIPO_SERVIZIO = '40' 
				then ccpp.COD_IMPRESA_RIFER
				else null
				end
			end         as 'cliente_riferimento',
		sspp.A_CURA_DI as 'a_cura_di',
		(case when  ccpp.COD_PROVINCIA = '49' AND sspp.COD_UFFICIO IN ('080','081') THEN  ccpp.COD_UFFICIO ELSE sspp.COD_UFFICIO END) as 'codice_ufficio',
		(case when  ccpp.COD_PROVINCIA = '49' AND sspp.COD_UFFICIO IN ('080','081') 
				then COALESCE((select UFF_RIF from ISTANZA where SEDE_TERRIT =  ccpp.COD_UFFICIO), ccpp.COD_UFFICIO) 
				else COALESCE((select UFF_RIF from ISTANZA where SEDE_TERRIT = sspp.COD_UFFICIO),sspp.COD_UFFICIO) end) as 'codice_sede',
		ssoo.ID_SERVIZIO as 'OID_servizio_offerto',
	    sspp.CAMPO_PROV as 'campo_prov',
	    sspp.CAMPO_PROV_2 as 'campo_prov_2',
	    sspp.NOTA_PROV as 'nota_prov',
	    sspp.NOTA_PROV_2 as 'nota_prov_2',
	    sspp.PROV_DEC1 as 'dec_prov',
	    sspp.PROV_DEC2 as 'dec_prov_2'
	from SERVIZIO_COMPRATO_P sspp join SERVIZIO sss on sspp.SERVIZIO = sss.OID
                                  join SERVIZIO_OFFERTO ssoo on sspp.SERVIZIO_OFFERTO = ssoo.OID
								  join ENTE ecs on ecs.COD = ssoo.CODICE_ENTE_EROGATORE
								  join CNA_SISTEMA sst on sst.ENTE = ecs.OID and sst.GESTIONALE = 'P'
	where sspp.PERSONA = ppp.OID 
	for xml path('servizio_comprato'), elements, Type) as 'anagrafiche_id/servizi'
from PERSONA ppp
inner join CLIENTE_P ccpp on ccpp.PERSONA = ppp.OID 
where ppp.OID= !PERSONA_OID? 
      and ppp.CODICE is not NULL 
			and isnull(ccpp.FINE_AMMINISTRAZIONE,getdate()) >= DATEADD(year,-1,GETDATE())
for xml path(''), elements xsinil),(
SELECT !PERSONA_OID? as 'anagrafiche_id/oid' for xml path(''), elements xsinil
)),1)
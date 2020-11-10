select cast(coalesce((
select

eee.OID aS 'anagrafiche_id/OID_ente',
eee.COD AS 'anagrafiche_id/cod',
eee.SIGLA as 'anagrafiche_id/sigla',
eee.STATO_SOCIETA as 'anagrafiche_id/stato',
'E' as 'anagrafiche_id/tipo_soggetto',
case 
	when eee.TIPO_ANAGRAFICA = 'D' 
		then  'F' 
		else  case when eee.NATURA_GIURIDICA = '051' then 'C'
						   when eee.NATURA_GIURIDICA in ('008','009','011','012','016','017','027','C13','C15') then 'A'
				  else 'G' 
				  end
		end  as 'anagrafiche_id/tipo_ente',
case when iii.FINE > '20440101' then null else iii.FINE end as 'anagrafiche_id/fine_impresa',
case when eee.DATA_FINE_ATTIV_IVA > '20440101' then null else eee.DATA_FINE_ATTIV_IVA end as 'anagrafiche_id/fine_iva',
case when eee.LINGUA = 'T' then 'DE' else 'IT' end as 'anagrafiche_id/lingua',
case when eee.TIPO_ANAGRAFICA = 'D' 
		 then '1'
		 else case when eee.NATURA_GIURIDICA in ('051','008','009','011','012','016','017','027','C13','C15') 
               then '0'
				       else '1' 
				       end
		 end  as 'anagrafiche_id/partIvaObbl',

-- Indipendenti
(select 
		pp.OID as 'id_persona',
		pp.CODICE as 'codice',
		pp.COD_FISCALE as 'codice_fiscale',
		coalesce(dd.DATA_INGRESSO,iii.DATA_INI_ATTIV,eee.DATA_INI_ATTIV_IVA,'1900-01-01') as 'data_ingresso',
		dd.DATA_RECESSO as 'data_recesso',
		dd.CARICA as 'carica',
		dd.POSIZIONE as 'posizione',
		pp.COGNOME as 'cognome',
		pp.NOME as 'nome',
		pp.DATA_NASCITA as 'nascita_data',
--		pp.COMUNE_NASCITA as 'nascita_luogo',
       (select COMUNE from COMUNI where C_COMUNE=pp.COMUNE_NASCITA) as 'nascita_luogo',
        (select PROV from COMUNI where C_COMUNE=pp.COMUNE_NASCITA) as 'nascita_prov',
		pp.SESSO as 'sesso',
		(select top 1 
				coalesce(ddz.DF,'0') as '@DF',
				coalesce(ddz.RE,'0') as '@RE',
				ddz.DATA_VAR_INDIRIZZO as '@inizio',
				case when ddz.FINE > '2044-01-01' then null else ddz.FINE end as '@fine',
				ddz.OID as 'id',
				ddz.CAP as 'cap',
				case when ddz.COD_COMUNE not like '000%' then ddz.COD_COMUNE else NULL end as 'codice_comune',
				coalesce(ddz.TOPONIMO + ' ','') + coalesce(ddz.INDIRIZZO+ ' ' ,'') + coalesce(ddz.NUM_CIVICO,'') as 'indirizzo',
				coalesce(ddz.LOCALITA,'') as 'localita',
				case when ddz.COD_COMUNE not like '000%' then (select COMUNE from COMUNI where C_COMUNE=ddz.COD_COMUNE) else NULL end as 'comune',
				case when ddz.COD_COMUNE not like '000%' then substring(ddz.COD_COMUNE,1,3) else NULL end as 'codice_provincia', -- ## decode
				case when ddz.COD_COMUNE not like '000%' then (select PROV from COMUNI where C_COMUNE=ddz.COD_COMUNE) else NULL end as 'provincia',
				case when ddz.COD_COMUNE like '000%' then (select NAZIONE_CHAR3 from COMUNI where C_COMUNE=ddz.COD_COMUNE) else NULL end as 'codice_nazione' 
				from DATI_INDIRIZZO ddz 
			  where ddz.PERSONA = pp.OID
				and ddz.DF = '1' and 
					 ddz.DATA_VAR_INDIRIZZO = (select max(DATA_VAR_INDIRIZZO) from DATI_INDIRIZZO 
												where PERSONA = pp.OID and DF = '1')
			  for xml path('sede'), Type, elements)
		from INDIPENDENTE dd inner join PERSONA pp on pp.OID = dd.PERSONA 
	  where dd.ENTE = eee.OID and
		  dd.FINE = (select max(FINE) from INDIPENDENTE where ENTE = eee.OID and PERSONA = dd.PERSONA)
  for xml path('indipendente'),Type) as 'anagrafiche_id/indipendenti',

case when eee.COD_FISCALE like '00000%' or eee.COD_FISCALE like '     %'
		then substring(eee.COD_FISCALE,6,11)
        else 
			 case when eee.COD_FISCALE like '%     ' 
				    then substring(eee.COD_FISCALE,1,11)
				    else eee.COD_FISCALE
				    end
        end                            as 'anagrafiche_id/varianti/codice_fiscale',
eee.OMO_CODICE as 'anagrafiche_id/varianti/omo_codice',
coalesce((select top 1 STO_FINE+1 from ente_sto es 
	where es.REFOID = eee.OID and es.RAGIONE_SOCIALE <> eee.RAGIONE_SOCIALE 
	order by es.STO_FINE desc ), ccc.inizio) as 'anagrafiche_id/varianti/data_inizio_validita',
case when ccc.FINE_AMMINISTRAZIONE > '20440101' then null else ccc.FINE_AMMINISTRAZIONE end
                                                                as 'anagrafiche_id/varianti/data_fine_validita',
case when ccc.FINE > '20440101' then null else ccc.FINE end as 'anagrafiche_id/varianti/data_fine_servizi',

iii.PROV_ISCRIZIONE_CCIAA + cast(iii.NUM_CCIAA as varchar(12)) as 'anagrafiche_id/varianti/numero_cciaa',
aaa.PROV_ISCRIZIONE_AA + cast(aaa.num_aa as varchar(12))  as 'anagrafiche_id/varianti/numero_iscrizione_albo_aa',
sep.PROV_ISCRIZIONE_SS + cast(SEP.num_ss as varchar(12))  as 'anagrafiche_id/varianti/numero_iscrizione_albo_sep',
-- aggiunta per gestione Libro Soci
iii.DATA_ISCRIZIONE_CCIAA          as 'anagrafiche_id/varianti/data_iscrizione_cciaa',
iii.DATA_INI_ATTIV                 as 'anagrafiche_id/varianti/data_inizio_attivita_cciaa',
iii.STATO_ATTIVITA                 as 'anagrafiche_id/varianti/stato_attivita_cciaa',
iii.DATA_CESSAZ_CCIAA              as 'anagrafiche_id/varianti/data_cessaz_cciaa',
aaa.DATA_INI_ATTIV_AA              as 'anagrafiche_id/varianti/data_iscrizione_albo_aa',
aaa.DATA_DELIBERA_AA               as 'anagrafiche_id/varianti/data_delibera_albo_aa',
aaa.DATA_CESSAZ_AA                 as 'anagrafiche_id/varianti/data_cessaz_albo_aa',
sep.DATA_INI_ATTIV_SS              as 'anagrafiche_id/varianti/data_iscrizione_albo_sep',
sep.DATA_DELIBERA_SS               as 'anagrafiche_id/varianti/data_delibera_albo_sep',
sep.DATA_CESSAZ_SS                 as 'anagrafiche_id/varianti/data_cessaz_albo_sep',
com.INI_COM                        as 'anagrafiche_id/varianti/data_inizio_commerciale',
com.FINE_COM                       as 'anagrafiche_id/varianti/data_fine_commerciale',
case when (aaa.OID is not null and (aaa.DATA_CESSAZ_AA is null or (com.OID is null and pim.OID is null ))) 
	   then 'A' 
	   else case when (sep.OID is not null and (sep.DATA_CESSAZ_SS is null))
				 then 'S' 
				 else case when (com.OID is not null and (com.FINE_COM is null or (aaa.OID is null and pim.OID is null ))) 
	                       then 'C' 
				           else case when (pim.OID is not null and (pim.FINE_PI is null)) 
				                     then 'P'
									 else case when isnull(eee.NO_IMPRESA,'') = '1'
									           then 'N'
											   else 'V'
											   end
									 end 
						   end 
			     end 
	   end                         as 'anagrafiche_id/varianti/tipo_impresa',
-------------------------
eee.PARTITA_IVA as 'anagrafiche_id/varianti/partita_iva',
eee.RAGIONE_SOCIALE as 'anagrafiche_id/varianti/ragione_sociale',
ccc.COD_UFFICIO as 'anagrafiche_id/varianti/codice_ufficio',
ccc.A_CURA_DI as 'anagrafiche_id/varianti/a_cura_di',
ccc.E_MAIL_FATTURAZIONE  as 'anagrafiche_id/varianti/email_fatturazione',
case ccc.INVIO_AVVISO_FATTURAZIONE 
	when 'P' then '1'  
	when 'E' then '2'  
	when 'C' then '3'  
	when 'D' then 'D'  
	else '0' end
			as 'anagrafiche_id/varianti/invio_avviso_fatturazione',
case when ccc.INVIO_AVVISO_FATTURAZIONE = 'C' then ccc.E_MAIL_FATTURAZIONE
	else (select top 1 NOME from PEC where ENTE = eee.OID order by DATA_SCADENZA desc ) end
			as 'anagrafiche_id/varianti/pec',
ccc.TIPO_CONTABILITA as 'anagrafiche_id/varianti/tipo_contabilita',
ccc.TIPO_CONTABILITA_AP as 'anagrafiche_id/varianti/tipo_contabilita_ap',
coalesce((select UFF_RIF from ISTANZA where SEDE_TERRIT = ccc.COD_UFFICIO),ccc.COD_UFFICIO) as 'anagrafiche_id/varianti/codice_sede',
(select
	(select 
		coalesce(sss.SL,'0') as '@SL',
		coalesce(sss.RP,'0') as '@RP',
		coalesce((select top 1 STO_FINE+1 from SEDE_STO ss where ss.REFOID = sss.OID and ss.SL = 1 order by STO_FINE desc),sss.INIZIO) AS '@inizio', 
		case when sss.FINE > '20440101' then null else sss.FINE end as '@fine',		
		sss.OID as 'id',
		sss.CAP_S as 'cap',
		case when sss.COD_COMUNE not like '000%' then sss.COD_COMUNE else NULL end as 'codice_comune',
		coalesce(sss.TOPONIMO_S + ' ','') + coalesce(sss.INDIRIZZO_S + ' ' ,'') + coalesce(sss.NUM_CIVICO_S,'') as 'indirizzo',
		coalesce(sss.LOCALITA_S,'') as 'localita',
		case when sss.COD_COMUNE not like '000%' then (select COMUNE from COMUNI where C_COMUNE=sss.COD_COMUNE) else NULL end as 'comune',
		case when sss.COD_COMUNE not like '000%' then substring(sss.COD_COMUNE,1,3) else NULL end as 'codice_provincia', -- ## decode
		case when sss.COD_COMUNE not like '000%' then (select PROV from COMUNI where C_COMUNE=sss.COD_COMUNE) else NULL end as 'provincia',
	  case when sss.COD_COMUNE like '000%' then (select NAZIONE_CHAR3 from COMUNI where C_COMUNE=sss.COD_COMUNE) else NULL end as 'codice_nazione' 
		from SEDE sss
		where sss.ENTE=eee.OID and sss.SL=1 and (sss.FINE is null or sss.FINE > getdate())
		for xml path('sede'), elements, Type),
	(select top 1
		coalesce(sss.SL,'0') as '@SL',
		coalesce(sss.RP,'0') as '@RP',
		coalesce((select top 1 STO_FINE+1 from SEDE_STO ss where ss.REFOID = sss.OID and ss.RP = 1 order by STO_FINE desc),sss.INIZIO) as '@inizio', 
		case when sss.FINE > '20440101' then null else sss.FINE end as '@fine',		
		sss.OID as 'id',
		sss.CAP_S as 'cap',
		case when sss.COD_COMUNE not like '000%' then sss.COD_COMUNE else NULL end as 'codice_comune',
		coalesce(sss.TOPONIMO_S + ' ','') + coalesce(sss.INDIRIZZO_S + ' ' ,'') + coalesce(sss.NUM_CIVICO_S,'') as 'indirizzo',
		coalesce(sss.LOCALITA_S,'') as 'localita',
		case when sss.COD_COMUNE not like '000%' then (select COMUNE from COMUNI where C_COMUNE=sss.COD_COMUNE) else NULL end as 'comune',
		case when sss.COD_COMUNE not like '000%' then substring(sss.COD_COMUNE,1,3) else NULL end as 'codice_provincia', -- ## decode
		case when sss.COD_COMUNE not like '000%' then (select PROV from COMUNI where C_COMUNE=sss.COD_COMUNE) else NULL end as 'provincia',
	  case when sss.COD_COMUNE like '000%' then (select NAZIONE_CHAR3 from COMUNI where C_COMUNE=sss.COD_COMUNE) else NULL end as 'codice_nazione' 
		from SEDE sss
		where sss.ENTE=eee.OID and sss.RP=1 and (sss.SL is null OR sss.SL <> 1 ) and (sss.FINE is null or sss.FINE > getdate())
    order by sss.FINE desc
		for xml path('sede'), elements, Type)
 for xml path('sedi'), elements, Type) as 'anagrafiche_id/varianti',

eee.PRE_TELEFONO + eee.NUM_TELEFONO as 'anagrafiche_id/contatti/telefono',
eee.PRE_FAX + eee.FAX as 'anagrafiche_id/contatti/fax',
eee.NUM_CELLULARE as 'anagrafiche_id/contatti/cellulare',
eee.E_MAIL as 'anagrafiche_id/contatti/email',

-- Estrazione servizi
(select 
		sz.CODICE as 'codice_servizio',
		sz.DESCRIZIONE as 'descrizione_servizio',
		'E'+szc.ID_SERVIZIO_COMPRATO as 'OID_servizio_comprato',
		szc.TIPO_SERVIZIO as 'segmento',
		case when RTRIM(szc.TIPO_COMPENSO) > ' ' then RTRIM(szc.TIPO_COMPENSO) else null end as 'tipo_compenso',
		szc.INIZIO_SERVIZIO as 'data_inizio_validita',
		case when szc.FINE_SERVIZIO > '20440101' then null else szc.FINE_SERVIZIO end as 'data_fine_validita',
        szc.COD_IMPRESA_RIFER as 'cliente_riferimento',
        szc.A_CURA_DI as 'a_cura_di',
		(case when ccc.COD_PROVINCIA = '49' AND szc.COD_UFFICIO IN ('080','081') then ccc.COD_UFFICIO ELSE szc.COD_UFFICIO end) as 'codice_ufficio',
		(case when ccc.COD_PROVINCIA = '49' AND szc.COD_UFFICIO IN ('080','081') 
				then coalesce((select UFF_RIF from ISTANZA where SEDE_TERRIT = ccc.COD_UFFICIO),ccc.COD_UFFICIO) 
				else coalesce((select UFF_RIF from ISTANZA where SEDE_TERRIT = szc.COD_UFFICIO),szc.COD_UFFICIO) end) as 'codice_sede',
		szo.ID_SERVIZIO as 'OID_servizio_offerto',
		szc.CAMPO_PROV as 'campo_prov',
		szc.CAMPO_PROV_2 as 'campo_prov_2',
		szc.NOTA_PROV as 'nota_prov',
		szc.NOTA_PROV as 'nota_prov_2',
		szc.PROV_DEC1 as 'dec_prov',
		szc.PROV_DEC2 as 'dec_prov_2'
	from SERVIZIO_COMPRATO szc join SERVIZIO sz on szc.SERVIZIO = sz.OID 
						  	   join SERVIZIO_OFFERTO szo on szc.SERVIZIO_OFFERTO = szo.OID
							   join ENTE ecs on ecs.COD = szo.CODICE_ENTE_EROGATORE
							   join CNA_SISTEMA sst on sst.ENTE = ecs.OID and sst.GESTIONALE = 'P'
	where 
		szc.ENTE=eee.OID 
		for xml path('servizio_comprato'), elements, Type) as 'anagrafiche_id/servizi'

from ENTE eee
     inner join CLIENTE_CNA ccc on ccc.ENTE = eee.OID --or ccc.ENTE=99016
left outer join IMPRESA iii on iii.ENTE = eee.OID
left outer join ARTIGIANA aaa on aaa.ENTE = eee.OID
left outer join COMMERCIALE com on com.ENTE = eee.OID
left outer join PICCOLA_IMPRESA pim on pim.ENTE = eee.OID
left outer join SEPARATA_SEZIONE sep on sep.ENTE = eee.OID
where eee.OID=!ENTE_OID? 	    
		  and eee.COD is not NULL 
		  and (isnull(ccc.FINE_AMMINISTRAZIONE,getdate()) >= DATEADD(year,-1,GETDATE())
								or ccc.SER_DEPOSITO_EURO > 0 
								or ccc.ASS_DEPOSITO_EURO > 0) 
	for xml path(''), elements xsinil),(
select !ENTE_OID? as 'anagrafiche_id/oid' for xml path(''), elements xsinil
)) as xml)
select CAST(coalesce((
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
(      select 
            'Md2Pandora' as 'ute_upd'
		   , 0 as 'recapito_dmag'
		   , 0 as 'sede_fondo_dmag'
		   , di.FLAG_TRASFORMAZIONE as 'flag_trasformazione'
		,coalesce(di.DF2,'0') as 'df'
		,coalesce(di.RP2,'0') as 'rp'
		,coalesce(di.RE2,'0') as 're'
		,di.DATA_VAR_INDIRIZZO as 'data_inizio'
		,case when di.FINE > '2044-01-01' then null else di.FINE end as 'data_fine'
		,di.OID as 'oid_dati_indirizzo'
		,case when di.COD_COMUNE like '000%' then '00000' else di.CAP end as 'cap'
		,case when di.COD_COMUNE not like '000%' then di.COD_COMUNE else NULL end as 'codice_comune'
		,coalesce(di.TOPONIMO,'') as 'toponimo'
		,coalesce(di.INDIRIZZO,'') as 'indirizzo'
		,coalesce(di.NUM_CIVICO,'') as 'num_civico'
		,case when di.COD_COMUNE is not null and substring(di.COD_COMUNE,1,3) <> '000' then di.localita else null end as 'localita'
		,case when di.COD_COMUNE is not null and substring(di.COD_COMUNE,1,3) = '000' then di.localita else null end as 'localita_estera'
		,case when di.COD_COMUNE not like '000%' then (select COMUNE from COMUNI where C_COMUNE=di.COD_COMUNE) else NULL end as 'comune'
		,case when di.COD_COMUNE not like '000%' then substring(di.COD_COMUNE,1,3) else NULL end as 'codice_provincia'
		,case when di.COD_COMUNE not like '000%' then (select PROV from COMUNI where C_COMUNE=di.COD_COMUNE) else NULL end as 'provincia'
		--,case when di.COD_COMUNE like '000%' then (select NAZIONE_CHAR3 from COMUNI where C_COMUNE=di.COD_COMUNE) else NULL end as 'codice_nazione' 
		,case when di.COD_COMUNE is not null and substring(di.COD_COMUNE,1,3) <> '000' then 'ITA'
				else  (select top 1 n.NAZIONE_CHAR3 from NAZIONI n where di.NAZIONE=n.NAZIONE) end as 'codice_nazione'
		from 
		(		
			select  AAA.* from (
				select 
				row_number() over (partition by  oid order by AA.data_var_indirizzo desc   ) _rn2 
				,sum( case when _tr = 'RE' then 1 else 0 end) over (partition by  oid order by AA.data_var_indirizzo desc   ) re2
				,sum( case when _tr = 'DF' then 1 else 0 end) over (partition by  oid order by AA.data_var_indirizzo desc   ) df2
				,sum( case when _tr = 'RP' then 1 else 0 end) over (partition by  oid order by AA.data_var_indirizzo desc   ) rp2
				,AA.* from  (
					select 
					row_number() over (partition by  _tr order by A.data_var_indirizzo desc   ) _rn 
					--, first_value(data_var_indirizzo-1) over (partition by  _tr order by A.data_var_indirizzo desc rows between 1 preceding and 1 preceding  ) data_fino_al
					,A.* from (
						select 'RE' as _tr, dre.*  from dati_indirizzo dre where persona =  ppp.OID  and RE=1
						union all
						select 'DF' as _tr, dre.*  from dati_indirizzo dre where persona =  ppp.OID  and DF=1
						union all
						select 'RP' as _tr, dre.*  from dati_indirizzo dre where persona =  ppp.OID  and RP=1
					) A 
				) AA where _rn =1
			) AAA where _rn2= 1
		) di

		 for xml path('sedi'), elements, Type) as 'anagrafiche_id/varianti',
ppp.PRE_TELEFONO + ppp.num_telefono as 'anagrafiche_id/contatti/telefono',
ppp.NUM_CELLULARE as 'anagrafiche_id/contatti/cellulare',
ppp.E_MAIL as 'anagrafiche_id/contatti/email'
-- Estrazione servizi

from PERSONA ppp
inner join CLIENTE_P ccpp on ccpp.PERSONA = ppp.OID 
where ppp.OID= !PERSONA_OID? -- era !PERSONA_OID?
      and ppp.CODICE is not NULL 
			and isnull(ccpp.FINE_AMMINISTRAZIONE,getdate()) >= DATEADD(year,-1,GETDATE())
for xml path('') --,elements xsinil
),(
SELECT !PERSONA_OID?  as 'anagrafiche_id/oid' for xml path('') --, elements xsinil
)) as xml) -- era !PERSONA_OID?
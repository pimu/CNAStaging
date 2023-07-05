select CAST(coalesce((
select 
ppp.OID AS 'PDanagrafiche_id/oid',
'P' as 'PDanagrafiche_id/tipo_soggetto',
'P' as 'PDanagrafiche_id/tipo_ente',
ppp.CODICE AS 'PDanagrafiche_id/codice',
ppp.COGNOME AS 'PDanagrafiche_id/cognome',
ppp.NOME as 'PDanagrafiche_id/nome',
ppp.DATA_NASCITA as 'PDanagrafiche_id/data_nascita',
(select COMUNE from COMUNI where C_COMUNE=ppp.COMUNE_NASCITA) as 'PDanagrafiche_id/luogo_nascita',
(select PROV from COMUNI where C_COMUNE=ppp.COMUNE_NASCITA) as 'PDanagrafiche_id/prov_nascita',
case when ppp.LINGUA  = 'T' then 'DE' else 'IT' end as 'PDanagrafiche_id/lingua',
ccpp.nota_1 as 'PDanagrafiche_id/nota1',
ccpp.nota_2 as 'PDanagrafiche_id/nota2',
ccpp.nota_3 as 'PDanagrafiche_id/nota3',
ppp.nota as 'PDanagrafiche_id/nota',
case when  ccpp.PERSONA is not null then 'C' else 
	case when  exists (select 1 from INDIPENDENTE ind where ind.PERSONA = ppp.OID  )   then 'I'  
	else 'X'
	end   end as 'PDanagrafiche_id/se_cliente_or_indipendente',


  ppp.desc_attiv_complessiva  as 'PDanagrafiche_id/PDinf/desc_attiv_complessiva',
  ppp.tipo_doc_riconoscimento  as 'PDanagrafiche_id/PDinf/tipo_doc_riconoscimento',
  ppp.numero_doc_riconoscimento  as 'PDanagrafiche_id/PDinf/numero_doc_riconoscimento',
  ppp.dt_rilascio_doc_riconoscimento  as 'PDanagrafiche_id/PDinf/dt_rilascio_doc_riconoscimento',
  ppp.dt_fine_doc_riconoscimento  as 'PDanagrafiche_id/PDinf/dt_fine_doc_riconoscimento',
  ppp.ente_doc_riconoscimento  as 'PDanagrafiche_id/PDinf/ente_doc_riconoscimento',
  ppp.comune_ente_doc_riconoscimento  as 'PDanagrafiche_id/PDinf/comune_ente_doc_riconoscimento',
  ppp.localita_ente_doc_riconoscim  as 'PDanagrafiche_id/PDinf/localita_ente_doc_riconoscim',
  
  ppp.forzatura_cod_fiscale  as 'PDanagrafiche_id/PDvarianti/forzatura_cod_fiscale',
  ppp.stato_civile  as 'PDanagrafiche_id/PDvarianti/stato_civile',
  ppp.var_st_civile_aaaamm  as 'PDanagrafiche_id/PDvarianti/var_st_civile_aaaamm',
ppp.COD_FISCALE as 'PDanagrafiche_id/PDvarianti/codice_fiscale',
ppp.OMO_CODICE as 'PDanagrafiche_id/PDvarianti/omo_codice',




ccpp.COD_UFFICIO as 'PDanagrafiche_id/PDvarianti/codice_ufficio',
ccpp.INI_CLIENTE_P as 'PDanagrafiche_id/PDvarianti/data_inizio_validita',
ccpp.FINE_CLIENTE_P as 'PDanagrafiche_id/PDvarianti/data_fine_servizi',
case when  ccpp.FINE_AMMINISTRAZIONE > '20440101' then null else  ccpp.FINE_AMMINISTRAZIONE end as 'PDanagrafiche_id/PDvarianti/data_fine_validita',
coalesce((select UFF_RIF from ISTANZA where SEDE_TERRIT =  ccpp.COD_UFFICIO), ccpp.COD_UFFICIO) as 'PDanagrafiche_id/PDvarianti/codice_sede',
--sedi
(      select 
            'Md2Pandora' as 'ute_upd'
		   , 0 as 'recapito_dmag'
		   , 0 as 'sede_fondo_dmag'
		   , di.FLAG_TRASFORMAZIONE as 'flag_trasformazione'
		   ,di.cod_indirizzo as 'cod_indirizzo'
		,coalesce(di.DF2,'0') as 'df'
		,coalesce(di.RP2,'0') as 'rp'
		,coalesce(di.RE2,'0') as 're'
		,di.TIPO_MOV as 'tipo_mov'
		,di.DATA_VAR_INDIRIZZO as 'data_inizio'
		,case when di.data_fino_al > '2044-01-01' then null else di.data_fino_al end as 'data_fine'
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
				row_number() over (partition by  cod_indirizzo  order by AA.data_var_indirizzo desc   ) _rn2 
				,sum( case when _tr = 'RE' then 1 else 0 end) over (partition by  cod_indirizzo order by AA.data_var_indirizzo desc   ) re2
				,sum( case when _tr = 'DF' then 1 else 0 end) over (partition by  cod_indirizzo order by AA.data_var_indirizzo desc   ) df2
				,sum( case when _tr = 'RP' then 1 else 0 end) over (partition by  cod_indirizzo order by AA.data_var_indirizzo desc   ) rp2
				,AA.* from  (
					select 
					row_number() over (partition by  _tr,tipo_mov order by A.data_var_indirizzo desc   ) _rn 
					,row_number() over (partition by  _tr order by A.data_var_indirizzo desc   ) _rntr
					, first_value(data_var_indirizzo-1) over (partition by  _tr order by A.data_var_indirizzo desc rows between 1 preceding and 1 preceding  ) data_fino_al
					,A.* from (
						select 'RE' as _tr, dre.*  from dati_indirizzo dre where persona = ppp.OID and RE=1
						union all
						select 'DF' as _tr, dre.*  from dati_indirizzo dre where persona = ppp.OID  and DF=1
						union all
						select 'RP' as _tr, dre.*  from dati_indirizzo dre where persona = ppp.OID and RP=1
					) A 
				) AA where _rntr <=1
			) AAA where _rn2= 1
		) di



		 for xml path('PDsede'), elements, Type) as 'PDanagrafiche_id/PDvarianti/PDsedi',
ppp.PRE_TELEFONO + ppp.num_telefono as 'PDanagrafiche_id/PDcontatti/telefono',
ppp.NUM_CELLULARE as 'PDanagrafiche_id/PDcontatti/cellulare',
ppp.E_MAIL as 'PDanagrafiche_id/PDcontatti/email'
-- Estrazione servizi

from PERSONA ppp
left join CLIENTE_P ccpp on ccpp.PERSONA = ppp.OID 
--left join INDIPENDENTE ind on ind.PERSONA = ppp.OID 
where ppp.CODICE is not NULL 
	  and ppp.OID=@PERSONA_OID -- era !PERSONA_OID?
	  --and ppp.OID=39867 -- era !PERSONA_OID?
      and ppp.CODICE is not NULL 
			and (
			(ccpp.PERSONA is not null and isnull(ccpp.FINE_AMMINISTRAZIONE,getdate()) >= DATEADD(year,-1,GETDATE()))
			or
			exists (select 1 from INDIPENDENTE ind where ind.PERSONA = ppp.OID  )
			)
for xml path('') --,elements xsinil
),(
SELECT @PERSONA_OID  as 'PDanagrafiche_id/oid' for xml path('') --, elements xsinil
--SELECT 39867  as 'PDanagrafiche_id/oid' for xml path('') --, elements xsinil
)) as xml) -- era !PERSONA_OID?
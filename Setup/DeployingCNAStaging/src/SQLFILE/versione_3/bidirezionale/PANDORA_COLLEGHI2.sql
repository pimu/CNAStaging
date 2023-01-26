select CAST(coalesce((
select 
e.COD AS 'xanagrafiche_id/codice_azienda',
e.RAGIONE_SOCIALE AS 'xanagrafiche_id/rs_azienda',


ppp.OID AS 'xanagrafiche_id/oid',
'P' as 'xanagrafiche_id/tipo_soggetto',
'P' as 'xanagrafiche_id/tipo_ente',
ppp.CODICE AS 'xanagrafiche_id/codice',
ppp.COGNOME AS 'xanagrafiche_id/cognome',
ppp.NOME as 'xanagrafiche_id/nome',
ppp.DATA_NASCITA as 'xanagrafiche_id/data_nascita',
(select COMUNE from COMUNI where C_COMUNE=ppp.COMUNE_NASCITA) as 'xanagrafiche_id/luogo_nascita',
(select PROV from COMUNI where C_COMUNE=ppp.COMUNE_NASCITA) as 'xanagrafiche_id/prov_nascita',
case when ppp.LINGUA  = 'T' then 'DE' else 'IT' end as 'xanagrafiche_id/lingua',

  ppp.desc_attiv_complessiva  as 'xanagrafiche_id/inf/desc_attiv_complessiva',
  ppp.tipo_doc_riconoscimento  as 'xanagrafiche_id/inf/tipo_doc_riconoscimento',
  ppp.numero_doc_riconoscimento  as 'xanagrafiche_id/inf/numero_doc_riconoscimento',
  ppp.dt_rilascio_doc_riconoscimento  as 'xanagrafiche_id/inf/dt_rilascio_doc_riconoscimento',
  ppp.dt_fine_doc_riconoscimento  as 'xanagrafiche_id/inf/dt_fine_doc_riconoscimento',
  ppp.ente_doc_riconoscimento  as 'xanagrafiche_id/inf/ente_doc_riconoscimento',
  ppp.comune_ente_doc_riconoscimento  as 'xanagrafiche_id/inf/comune_ente_doc_riconoscimento',
  ppp.localita_ente_doc_riconoscim  as 'xanagrafiche_id/inf/localita_ente_doc_riconoscim',
  
  ppp.forzatura_cod_fiscale  as 'xanagrafiche_id/varianti/forzatura_cod_fiscale',
  ppp.stato_civile  as 'xanagrafiche_id/varianti/stato_civile',
  ppp.var_st_civile_aaaamm  as 'xanagrafiche_id/varianti/var_st_civile_aaaamm',
ppp.COD_FISCALE as 'xanagrafiche_id/varianti/codice_fiscale',
ppp.OMO_CODICE as 'xanagrafiche_id/varianti/omo_codice',

dpn.COD_MECCANOGRAFICO as 'xanagrafiche_id/varianti/cod_meccanografico',
dpn.DATA_ASS as 'xanagrafiche_id/varianti/data_assunzione',
dpn.DATA_LIC as 'xanagrafiche_id/varianti/data_licenziamento',

--ccpp.COD_UFFICIO as 'xanagrafiche_id/varianti/codice_ufficio',
--ccpp.INI_CLIENTE_P as 'xanagrafiche_id/varianti/data_inizio_validita',
--ccpp.FINE_CLIENTE_P as 'xanagrafiche_id/varianti/data_fine_servizi',
--case when  ccpp.FINE_AMMINISTRAZIONE > '20440101' then null else  ccpp.FINE_AMMINISTRAZIONE end as 'xanagrafiche_id/varianti/data_fine_validita',
--coalesce((select UFF_RIF from ISTANZA where SEDE_TERRIT =  ccpp.COD_UFFICIO), ccpp.COD_UFFICIO) as 'xanagrafiche_id/varianti/codice_sede',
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
				) AA where _rn <=1
			) AAA where _rn2= 1
		) di


		 for xml path('xsede'), elements, Type) as 'xanagrafiche_id/varianti/xsedi',
ppp.PRE_TELEFONO + ppp.num_telefono as 'xanagrafiche_id/xcontatti/telefono',
ppp.NUM_CELLULARE as 'xanagrafiche_id/xcontatti/cellulare',
ppp.E_MAIL as 'xanagrafiche_id/xcontatti/email'
-- Estrazione servizi

from PERSONA ppp 
	   join DIPENDENTE dpn on dpn.PERSONA = ppp.OID 
	   join ENTE e on e.OID = dpn.ENTE
	   join CNA_SISTEMA cs on cs.ENTE = e.OID and cs.GESTIONALE = 'P'
	 --  left join CLIENTE_P ccpp on ccpp.PERSONA = ppp.OID 
where ppp.OID = @PERSONA_OID and cs.oid=@CNA_SISTEMA_OID and dpn.OID=@DIPENDENTE_OID
  and isnull(dpn.DATA_LIC,GETDATE()) >= cast(YEAR(GETDATE())-10 as char(4))+'-01-01' 


for xml path('') --,elements xsinil
),(
SELECT @PERSONA_OID  as 'xanagrafiche_id/oid' for xml path('') --, elements xsinil
)) as xml) -- era !PERSONA_OID?

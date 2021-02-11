



-- queste select servono a DOMINO come autofill  di dati
-- in questo modo le anagrafiche non restano su MD ma vengono automaticamente importate


begin transaction
Declare @a int

INSERT INTO TES_INDIPENDENTE(
	CNA_SISTEMA,
	OID,
	DATE_CRE,
	DATE_UPD,
	USER_CRE,
	USER_UPD,
	ENTE,
	PERSONA,
	INDIPENDENTE,
	ISCRITTO, 
	FIRMATO_DELEGA,
	DATA_DELEGA,
	FLAG_STAMPA_TESSERA,
	DATA_STAMPA_TESSERA,
	IVS_ABB,
	IVS_ERR,
	IVS_VAR,
	IVS_TIPO_INVIO,
	IVS_AAAA_MM_INVIO,
	FIRMATO_DOMICILIAZIONE,
	STATO_DOMICILIAZIONE,
	COD_ESAZIONE,
	COD_QUOTA,
	IVS_COD_INPS,
    SEDE_INPS,
    COMUNE_INPS,
    POSIZIONE_INPS,
	SAP,
	SAP_INPS,
	COD_DELEGA,
	ANNO_ABBINAMENTO, 
	ANNO_DIMISSIONI,
	DELEGA_RACCOLTA_DA,
	NOTE
)

select --p.cod_fiscale,
 CNA_SISTEMA as cna_sistema
 
  ,isnull((select MAX(oid) from TES_INDIPENDENTE),0) + ROW_NUMBER() OVER (ORDER BY @a) as oid
 ,getdate() as DATE_CRE, 
 getdate() aS DATE_upd,  --i.DATE_UPD,
 'dbauser', --i.USER_CRE,
 'dbauser',
 enteoid as ente,
 personaoid as persona,
 indoid as indipendente,
 tesIscirttooid as iscritto,
 FIRMATO_DELEGA as firmato_delega,
 DATA_DELEGA as data_delega,
 isnull(FLAG_STAMPA_TESSERA,0) as FLAG_STAMPA_TESSERA,
 NULL as DATA_STAMPA_TESSERA,
 IVS_ABB as ivs_abb,
 IVS_ERR as ivs_err,
 IVS_VAR as ivs_var,
 IVS_TIPO_INVIO as ivs_tipo_invio,
 IVS_AAAA_MM_INVIO as IVS_AAAA_MM_INVIO,
 isnull(FIRMATO_DOMICILIAZIONE,0) as FIRMATO_DOMICILIAZIONE,
 STATO_DOMICILIAZIONE as STATO_DOMICILIAZIONE,
 null as cod_esazione, --case when isnumeric(i.C_ESAZIONE) = 1 then right('00' + i.C_ESAZIONE,2) else i.C_ESAZIONE end ,
 null as cod_quota, --i.CODICE_QUOTA
 null as ivs_cod_inps, -- p.IVS_COD_INPS,
  null as sede_inps, -- case when p.ivs_cod_inps is not null then SUBSTRING(p.IVS_COD_INPS,1,2) else '57' end,
 null as comune_inps, --case when p.ivs_cod_inps is not null then SUBSTRING(p.IVS_COD_INPS,3,3) else NULL end,
 null as POSIZIONE_INPS,-- case when p.ivs_cod_inps is not null then SUBSTRING(p.IVS_COD_INPS,6,10) else NULL end,
 null as sap, --p.SAP,
 null as sap_inps, --p.SAP_INPS,
 null as cod_delega, --d.COD_DELEGA,
 null as ANNO_ABBINAMENTO, -- case when i.IVS_ABB in('A','P') then SUBSTRING(i.IVS_AAAA_MM_INVIO,1,4) end, -- se � abbinato prendo la l'anno invio come anno_abbinamento
 null as ANNO_DIMISSIONI,  -- case when i.IVS_ABB ='E' then SUBSTRING(i.IVS_AAAA_MM_INVIO,1,4) end, -- se � eliminato prendo la l'anno invio come anno_dismissioni
 DELEGA_RACCOLTA_DA as DELEGA_RACCOLTA_DA,
 'creato 9 febbraio 2021  batch' as note
 from
  (select distinct e.oid as enteoid,c.oid aS clienteoid
  --,SC.OID AS oidsc,sc.inizio_servizio,sc.fine_servizio
  ,ti.CNA_SISTEMA,I.OID AS indoid,i.persona as personaoid,ti.oid as tesIscirttooid,i.FIRMATO_DELEGA,i.DATA_DELEGA,
  i.FLAG_STAMPA_TESSERA,i.IVS_ABB,i.ivs_err,ivs_var,i.IVS_AAAA_MM_INVIO,i.FIRMATO_DOMICILIAZIONE,i.STATO_DOMICILIAZIONE,i.DELEGA_RACCOLTA_DA,i.IVS_TIPO_INVIO
    from  indipendente i
		join ente e on e.oid=i.ente 
		join CLIENTE_CNA c on c.ente=e.oid
		join persona p on p.oid=i.PERSONA
		--join SERVIZIO_COMPRATO sc on sc.ente=e.oid AND SC.FINE_SERVIZIO IS NULL
join tes_iscritto ti on  ti.ente=e.oid
--join servizio_offerto so on so.oid=sc.servizio_offerto
--join servizio s on sc.servizio=s.oid  and s.oid=so.servizio
where 
--s.codice='A01000'  
--and so.codice_ente_erogatore='G1000001' 
 not exists (select * from tes_indipendente tind where tind.persona=p.oid and tind.ente=e.oid)

) as f
commit

--select count(*) from teswebabb
--select * from tes_indipendente where cna_sistema=29
-- select e.oid as enteoid,c.oid aS clienteoid,SC.OID AS oidsc,sc.inizio_servizio,sc.fine_servizio
--	  --,so.CNA_SISTEMA
--             from abbinatimi mi  join persona p on mi.codice_fiscale=p.cod_fiscale --1180
--join indipendente i on i.persona=p.oid 
--join ente e on e.oid=i.ente and e.cod_fiscale=replicate('0', 16 - len( mi.codice_fiscale_impresa)) + mi.codice_fiscale_impresa and  coalesce(e.partita_iva,'')=coalesce(mi.partita_iva,'')
--join CLIENTE_CNA c on c.ente=e.oid
--join SERVIZIO_COMPRATO sc on sc.ente=e.oid and sc.cod_ufficio ='130'
--join servizio_offerto so on so.oid=sc.servizio_offerto
--join servizio s on sc.servizio=s.oid  and s.oid=so.servizio
--where s.codice='A01000'  
--and so.codice_ente_erogatore='G1007809' 
--and  not exists (select * from tes_iscritto ti where ti.ente=e.oid)

--select distinct codice_fiscale_impresa,mi.partita_iva,e.partita_iva ,mi.ragione_sociale, e.ragione_sociale, *from abbinatimi mi   join ente e on e.cod_fiscale=replicate('0', 16 - len( mi.codice_fiscale_impresa)) + mi.codice_fiscale_impresa  
----and  coalesce(e.partita_iva,'')=coalesce(mi.partita_iva,'')
--where
-- --e.oid is null
-- coalesce(e.partita_iva,'') <> coalesce(mi.partita_iva,'')

--select piva,e.partita_iva,e.ragione_sociale,* from teswebtmp tw  join ente e on tw.cfmd=e.cod_fiscale
--where coalesce(partita_iva,'')<> coalesce (piva,'')

--select codice_fiscale_impresa,mi.partita_iva,e.partita_iva,e.RAGIONE_SOCIALE,mi.ragione_sociale,* 
--from abbinatimi mi   join ente e on e.cod_fiscale=replicate('0', 16 - len( mi.codice_fiscale_impresa)) + mi.codice_fiscale_impresa --and  coalesce(e.partita_iva,'')=coalesce(mi.partita_iva,'')
--join cliente_cna c on c.ente=e.oid and c.cod_ufficio='130'
--where coalesce(e.partita_iva,'') <> coalesce(mi.partita_iva,'') and e.partita_iva is null


--select * from entidacaricare where codfiscale='SNGGTN64D27E431E'

--begin transaction
--update ente set  date_upd=getdate(),partita_iva=mi.partita_iva from abbinatimi mi   join ente e on e.cod_fiscale=replicate('0', 16 - len( mi.codice_fiscale_impresa)) + mi.codice_fiscale_impresa --and  coalesce(e.partita_iva,'')=coalesce(mi.partita_iva,'')
--join cliente_cna c on c.ente=e.oid and c.cod_ufficio='130'
--where coalesce(e.partita_iva,'') <> coalesce(mi.partita_iva,'') and e.partita_iva is null
--commit
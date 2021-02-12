select top 100 * from anagrafiche_vr
SELECT distinct ragione_sociale,dati_identificativi,av.codice_natura_giuridica,codice_fiscale,partita_iva,i.carica,tipo_ente,tipo_soggetto,ai.codice,* 
from anagrafiche_id AI join anagrafiche_vr AV on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
	
	
	join servizi_comprati SC on sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
	join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off 
	join servizi s on s.codice_part=sc.codice_part and s.id_servizio=sc.id_servizio and s.id_servizio=so.id_servizio
	left join indipendenti i on i.codice_part=ai.codice_part and i.id_anagrafica=ai.id_anagrafica
	where 
	--cli.codice_azienda='G1004752' and ai.codice like 'CB%' AND
	 --s.codice='a01000' 
	   not so.descrizione like 'Cliente%'
	   and av.codice_fiscale is null and tipo_soggetto='E'
	   --7099
	 SELECT distinct tipo_soggetto,tipo_ente,codice_fiscale,partita_iva,ragione_sociale,dati_identificativi,ai.codice_part,ai.id_anagrafica,ai.codice
	 from anagrafiche_id AI join anagrafiche_vr AV on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
	
	
	join servizi_comprati SC on sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
	join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off 
	join servizi s on s.codice_part=sc.codice_part and s.id_servizio=sc.id_servizio and s.id_servizio=so.id_servizio
	left join indipendenti i on i.codice_part=ai.codice_part and i.id_anagrafica=ai.id_anagrafica
	where 
	--cli.codice_azienda='G1004752' and ai.codice like 'CB%' AND
	 --s.codice='a01000' 
	 not so.descrizione like 'Cliente%'
	 and av.codice_fiscale is null and partita_iva is not null
	 and tipo_soggetto='E' --and tipo_ente='G' --7105
	 and not codice_natura_giuridica in ('013','014','015')


	 begin transaction
	 update anagrafiche_vr set data_upd=getdate(),ute_upd='dbauser', 
	 codice_fiscale=av.partita_iva 
	 from anagrafiche_id AI join anagrafiche_vr AV on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
	
	
	join servizi_comprati SC on sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
	join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off 
	join servizi s on s.codice_part=sc.codice_part and s.id_servizio=sc.id_servizio and s.id_servizio=so.id_servizio where 
	--cli.codice_azienda='G1004752' and ai.codice like 'CB%' AND
	 --s.codice='a01000'
	  not so.descrizione like 'Cliente%'
	  and av.codice_fiscale is null and partita_iva is not null and tipo_soggetto='E' --and tipo_ente='G'
	   and not codice_natura_giuridica in ('013','014','015')
	   commit
	 rollback
	 
	 
	 
	 --- ditte individuali
	 SELECT distinct av.ragione_sociale,av.dati_identificativi,av.codice_natura_giuridica,av.codice_fiscale,aip.codice_fiscale,av.partita_iva,i.carica,tipo_ente,tipo_soggetto,ai.codice
	 ,* 
from  anagrafiche_id ai join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 --left join contatti cc on cc.codice_part=ai.codice_part and cc.id_anagrafica=ai.id_anagrafica
 JOIN indipendenti I on i.id_anagrafica=ai.id_anagrafica and i.codice_part=ai.codice_part --and i.carica='5'
 join anagrafiche_vr aip on aip.id_anagrafica=i.id_indipendente 
 where ai.tipo_soggetto='E' -- and so.id_md is not null
-- and ai.id_anagrafica=65293
and AV.CODICE_FISCALE IS NULL and av.codice_natura_giuridica in ('013','014','015')
 and exists (select * from servizi_comprati sc
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off --and so.id_md is not null
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where   sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica -- and  sc.id_md is not null
 --and so.id_md is not null
   --and not so.descrizione like 'Cliente%'
 )


 begin transaction
 update av set codice_fiscale=aip.codice_fiscale from  anagrafiche_id ai join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 --left join contatti cc on cc.codice_part=ai.codice_part and cc.id_anagrafica=ai.id_anagrafica
 JOIN indipendenti I on i.id_anagrafica=ai.id_anagrafica and i.codice_part=ai.codice_part and i.carica='5'
 join anagrafiche_vr aip on aip.id_anagrafica=i.id_indipendente
 where ai.tipo_soggetto='E' -- and so.id_md is not null
-- and ai.id_anagrafica=65293
and AV.CODICE_FISCALE IS NULL and av.codice_natura_giuridica in ('013','014','015')
 and exists (select * from servizi_comprati sc
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off -- and so.id_md is not null
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where   sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica  )
 commit
 rollback
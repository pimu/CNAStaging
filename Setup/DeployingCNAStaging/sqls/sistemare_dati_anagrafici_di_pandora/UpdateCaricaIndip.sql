--- non fatto


USE [PandoraAlfa81_Andrea]
GO

--titolari
 
 select av.codice_natura_giuridica,i.carica,i.data_ingresso,* from anagrafiche_id AI join anagrafiche_vr AV on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
	
	join servizi_comprati SC on sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
	join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off 
	join servizi s on s.codice_part=sc.codice_part and s.id_servizio=sc.id_servizio and s.id_servizio=so.id_servizio
	 join indipendenti i on i.codice_part=ai.codice_part and i.id_anagrafica=ai.id_anagrafica
	-- join anagrafiche_id ai1 on ai1.id_anagrafica=i.id_indipendente and ai1.tipo_ente='P' and ai1.tipo_soggetto='P'
	where 
	--cli.codice_azienda='G1004752' and ai.codice like 'CB%' AND
	 --s.codice='a01000' 
	  not so.descrizione like 'Cliente%' and
	  i.carica is null
	
	 select distinct av.codice_natura_giuridica,i.carica,i.data_ingresso,av.codice_fiscale,av1.codice_fiscale as CodFiscindip,av.*
	 from anagrafiche_id AI join anagrafiche_vr AV on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
	
	
	join servizi_comprati SC on sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
	join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off 
	join servizi s on s.codice_part=sc.codice_part and s.id_servizio=sc.id_servizio and s.id_servizio=so.id_servizio
	 join indipendenti i on i.codice_part=ai.codice_part and i.id_anagrafica=ai.id_anagrafica
	 join anagrafiche_id ai1 on ai1.id_anagrafica=i.id_indipendente and ai1.tipo_ente='P' and ai1.tipo_soggetto='P'
	 join anagrafiche_vr av1 on av1.codice_part=ai1.codice_part and av1.id_anagrafica=ai1.id_anagrafica
	where 
	--cli.codice_azienda='G1004752' and ai.codice like 'CB%' AND
	 --s.codice='a01000' 
	 	  so.descrizione like 'Cliente%'
	 and i.carica is null and av.codice_natura_giuridica is not null and av.codice_natura_giuridica in ('013','014','015')
and av1.codice_fiscale=av.codice_fiscale

-- legali rappresentanti

	 	 select distinct av.codice_natura_giuridica,i.carica,i.data_ingresso,av.ragione_sociale,av.codice_fiscale,av.* 
		 from anagrafiche_id AI join anagrafiche_vr AV on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
	
	
	join servizi_comprati SC on sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
	join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off 
	join servizi s on s.codice_part=sc.codice_part and s.id_servizio=sc.id_servizio and s.id_servizio=so.id_servizio
	 join indipendenti i on i.codice_part=ai.codice_part and i.id_anagrafica=ai.id_anagrafica
	-- join anagrafiche_id ai1 on ai1.id_anagrafica=i.id_indipendente and ai1.tipo_ente='P' and ai1.tipo_soggetto='P'
	where 
	--cli.codice_azienda='G1004752' and ai.codice like 'CB%' AND
	 --s.codice='a01000' 
	  so.descrizione like 'Cliente%'
	 and i.carica is null and av.codice_natura_giuridica is not null and not av.codice_natura_giuridica in ('013','014','015')

	 begin transaction
	 update 
	 indipendenti set carica='5' from  anagrafiche_id AI join anagrafiche_vr AV on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
	
	
	join servizi_comprati SC on sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
	join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off 
	join servizi s on s.codice_part=sc.codice_part and s.id_servizio=sc.id_servizio and s.id_servizio=so.id_servizio
	 join indipendenti i on i.codice_part=ai.codice_part and i.id_anagrafica=ai.id_anagrafica
	 join anagrafiche_id ai1 on ai1.id_anagrafica=i.id_indipendente and ai1.tipo_ente='P' and ai1.tipo_soggetto='P'
	 join anagrafiche_vr av1 on av1.codice_part=ai1.codice_part and av1.id_anagrafica=ai1.id_anagrafica
	where 
	--cli.codice_azienda='G1004752' and ai.codice like 'CB%' AND
	  so.descrizione like 'Cliente%'
	 and i.carica is null and av.codice_natura_giuridica is not null and av.codice_natura_giuridica in ('013','014','015')
	and av1.codice_fiscale=av.codice_fiscale
	 commit

	
	 begin transaction
	 update 
	 indipendenti set carica='1' from  anagrafiche_id AI join anagrafiche_vr AV on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
	
	
	join servizi_comprati SC on sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
	join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off 
	join servizi s on s.codice_part=sc.codice_part and s.id_servizio=sc.id_servizio and s.id_servizio=so.id_servizio
	 join indipendenti i on i.codice_part=ai.codice_part and i.id_anagrafica=ai.id_anagrafica
	-- join anagrafiche_id ai1 on ai1.id_anagrafica=i.id_indipendente and ai1.tipo_ente='P' and ai1.tipo_soggetto='P'
	where 
	--cli.codice_azienda='G1004752' and ai.codice like 'CB%' AND
	 --s.codice='a01000' 
	   so.descrizione like 'Cliente%'
	 and i.carica is null and av.codice_natura_giuridica is not null and not av.codice_natura_giuridica in ('013','014','015')
	  and ai.tipo_soggetto='E' and tipo_ente <>'F'
	 rollback
	 commit

	 select * from servizi_comprati
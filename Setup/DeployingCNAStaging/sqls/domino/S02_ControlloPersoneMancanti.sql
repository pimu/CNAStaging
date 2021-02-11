


-- vediamo quali anagrafiche PERSONA non sono salite per qualche motivo e strudiamo i risultati 
select avp.codice,avp.codice_fiscale,api.cognome,api.nome,avp.comune,avp.indirizzo,api.nascita_data,av.codice,av.ragione_sociale,av.codice_natura_giuridica,av.id_anagrafica,av.id,sc.data_fine_validita, sc.id_motivo_fine
 from  siaerdbpand.PandoraProd10.dbo.anagrafiche_id ai 
 join siaerdbpand.PandoraProd10.dbo.anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
join siaerdbpand.PandoraProd10.dbo.servizi_comprati sc on  sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
 join siaerdbpand.PandoraProd10.dbo.servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off and so.id_md is not null
 join siaerdbpand.PandoraProd10.dbo.servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
join siaerdbpand.PandoraProd10.dbo.indipendenti i  on i.id_anagrafica=ai.id_anagrafica and i.codice_part=ai.codice_part
join siaerdbpand.PandoraProd10.dbo.anagrafiche_id api  on api.id_anagrafica=i.id_indipendente and api.tipo_soggetto='P' and i.codice_part=api.codice_part
join siaerdbpand.PandoraProd10.dbo.anagrafiche_vr avp on avp.codice_part=api.codice_part and avp.id_anagrafica=api.id_anagrafica and avp.prog_vr=api.prog_vr_corr
left join ente e  on e.cod=ai.codice collate SQL_Latin1_General_CP1_CI_AS
where e.cod is null  order by avp.comune,av.codice_natura_giuridica




-- quanti enti ho?
select count(*) from ente

-- quante anagrafiche ho in pandora?
select count(*) from  siaerdbpand.PandoraProd10.dbo.anagrafiche_id ai 
 join siaerdbpand.PandoraProd10.dbo.anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
join siaerdbpand.PandoraProd10.dbo.servizi_comprati sc on  sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
 join siaerdbpand.PandoraProd10.dbo.servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off and so.id_md is not null
 join siaerdbpand.PandoraProd10.dbo.servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
left join ente e  on e.cod=ai.codice collate SQL_Latin1_General_CP1_CI_AS
where e.cod is null



-- studiamo la validitè dei servizi
select av.codice,av.id,sc.data_fine_validita, sc.id_motivo_fine from  siaerdbpand.PandoraProd10.dbo.anagrafiche_id ai 
 join siaerdbpand.PandoraProd10.dbo.anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
join siaerdbpand.PandoraProd10.dbo.servizi_comprati sc on  sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
 join siaerdbpand.PandoraProd10.dbo.servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off and so.id_md is not null
 join siaerdbpand.PandoraProd10.dbo.servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
left join ente e  on e.cod=ai.codice collate SQL_Latin1_General_CP1_CI_AS
where e.cod is null 



 

/*
select top 10 * from neb.integration_service_log order by log_id desc

<ERROR>


Exception: it.interprise.core.ApplicationError: java.lang.NullPointerException
it.interprise.core.StandardErrorManager.addError(StandardErrorManager.java:233)
it.interprise.core.Session.addError(Session.java:1500)
it.interprise.common.services.StandardProcessor.process(StandardProcessor.java:59)
org.apache.camel.processor.DelegateSyncProcessor.process(DelegateSyncProcessor.java:63)
org.apache.camel.management.InstrumentationProcessor.process(InstrumentationProcessor.java:72)
org.apache.camel.processor.RedeliveryErrorHandler.process(RedeliveryErrorHandler.java:398)
org.apache.camel.processor.CamelInternalProcessor.process(CamelInternalProcessor.java:191)
org.apache.camel.processor.Pipeline.process(Pipeline.java:118)
org.apache.camel.processor.Pipeline.process(Pipeline.java:80)
org.apache.camel.processor.ChoiceProcessor.process(ChoiceProcessor.java:111)

Exception: java.lang.NullPointerException: null
it.sixtema.md.model.Persona.trattaPersona(Persona.java:131)
it.sixtema.md.model.Ente.creaFromPandora(Ente.java:373)
prv.siaer.services.MdFromPandoraProcessor.process(MdFromPandoraProcessor.java:78)
prv.siaer.services.MdFromPandoraProcessor.process(MdFromPandoraProcessor.java:1)
it.interprise.common.services.StandardProcessor.process(StandardProcessor.java:52)
org.apache.camel.processor.DelegateSyncProcessor.process(DelegateSyncProcessor.java:63)
org.apache.camel.management.InstrumentationProcessor.process(InstrumentationProcessor.java:72)
org.apache.camel.processor.RedeliveryErrorHandler.process(RedeliveryErrorHandler.java:398)
org.apache.camel.processor.CamelInternalProcessor.process(CamelInternalProcessor.java:191)
org.apache.camel.processor.Pipeline.process(Pipeline.java:118)
</ERROR>
*/
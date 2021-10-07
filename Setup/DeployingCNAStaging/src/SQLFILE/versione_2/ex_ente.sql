
/*
commento tolto da ente

select vr.ragione_sociale,vr.codice as codicediAltroEnte,i.carica,aii.codice as CodiceEnte,aii.cognome,aii.nome,avv.partita_iva from anagrafiche_id ai
join anagrafiche_vr vr on ai.id_anagrafica=vr.id_anagrafica and ai.[prog_vr_corr]=vr.prog_vr
join indipendenti i on i.id_anagrafica=ai.id_anagrafica
join anagrafiche_id aii on aii.id_anagrafica=i.id_indipendente
join anagrafiche_vr avv on aii.id_anagrafica=avv.id_anagrafica and aii.[prog_vr_corr]=avv.prog_vr
where ai.tipo_soggetto='e' and aii.tipo_soggetto='e'


select ai.* from anagrafiche_id ai where ai.codice = 'AP005760'




select * from dati_indirizzi where inizio_sl_re = fine_sl_re

*/





 /*
commento tolto da persona

 and exists (select * from servizi_comprati sc
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off and so.id_md is not null
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where   sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica  and  sc.id_md is not null)
*/

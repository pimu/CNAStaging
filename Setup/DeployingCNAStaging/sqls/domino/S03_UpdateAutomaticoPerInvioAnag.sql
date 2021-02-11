


-- aggiorniamo tutte le anagrafiche degli iscritti
 begin transaction
 update anagrafiche_vr set ragione_sociale=ragione_sociale,data_upd = getdate(),ute_upd='dbauser' from  anagrafiche_id ai join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
join servizi_comprati sc on  sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off and so.id_md is not null
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where s.codice='A01000'  
 rollback
 commit

-- la select  dentro alla update
 select av.codice,av.*
from  anagrafiche_id ai join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
join servizi_comprati sc on  sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off and so.id_md is not null
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where s.codice='A01000'  


/*
 select * from obs.ops_log_all where data_cre >='2021-02-09 09:59' order by oid desc
 select * from obs.subscription
 G0000370
 22367 

--11778
--539
*/

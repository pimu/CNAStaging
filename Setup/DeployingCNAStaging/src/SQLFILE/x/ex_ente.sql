
/*


--,av.stato_attiv_cciaa as 'ente/impresa/stato_attivita'  -- ####################################### AGNESE:  DOPO AVER SISTEMATO PANDORA E' PIU CORRETTO MANDARE QUESTO
-- ,case 
	-- when av.stato_giuridico='0' then '1'
	-- when av.stato_giuridico=1 then 2
	-- when av.stato_giuridico=2 then 3
	-- when av.stato_giuridico=5 then 4 
-- end as 'ente/impresa/stato_attivita'

---sede 
-- IN INSERT:
-- 1) se il record non esiste bisogna inserire applicando i dati dell'indirizzo presenti e i flag cosi come sono. 
--2) Per la data di inizio prenderei la data minore fra quelle presenti nel blocco. Se la data di inizio � uguale a 1-1-1900 trasformare in 11-11-1888
--3) per la data di fine se esiste una o piu date di fine compilate prenderei quella maggiore, se non ce ne sono di compilate 01-04-2044
-- FASE DI UPDATE: HO TROVATO UN RECORD DI SEDE PER QUELLA DITTA CON LO STESSO VALORE DI CON_INSED DI PANROA
-- 1) in fase di update l'inizio non si tocca
-- CORREZZIONE se un flag pandora � diverso da md ma non c'� una data di fine compilata vuol dire che hanno corretto il dato in pandora non si storicizzaq ma si applica il valore di pandora e la data di inizio non viene usata
-- STORICIZZAZZIONE: mi accorgo che un flag � stato storicizzato perch� � compilata la sua data di fine
 
-- 2) ho un record pandora con sl compilato e fine compilata  arrivo in md e la sl � compilata  allora credo che si debba storicizzare . La regola per decidere se storicizzare potrebeb essere , del mio record prendo la fine maggiore ( se c'�) e verifico se in sede_sto esiste un record con lo stesso valore in sto_fine. Se esiste vbuol dire che avevo gi� storicizzato � al massimo verifico la coerenza tra iflag di pandora e dell'md e correggo di conseguenza. Se non esiste inserisco
-- Si potrebbe leggere Sto_sede della ditta ordinato per sto_inizio decrescente, 
	--	a) in sede_sto non esiste neanche un record di sotricizzazione - devo inserire il primo. Significa creare un record in sede_sto con tutti i flag dell'md (prima di fare l'update) , refoid � l�'oid della sede che sto aggiornando ,sto_inizio :11-11-1888 e sto_fine � uguale alla data di fine del flag. Su sede tolgo quel flag e in realt� generalizzando toglieri tutti i flag che hanno la data di fine compilata.
	-- b) se esiste un altro record di sede_sto per quella sede che sto trattando: sto_inizio = sto_fine+1 ( del record piu recente) e sto_fine=data di finedelflag di pandora.


*/





 /*
commento tolto da persona

 and exists (select * from servizi_comprati sc
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off and so.id_md is not null
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where   sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica  and  sc.id_md is not null)
*/



/*

commenti finali

select vr.ragione_sociale,vr.codice as codicediAltroEnte,i.carica,aii.codice as CodiceEnte,aii.cognome,aii.nome,avv.partita_iva from anagrafiche_id ai
join anagrafiche_vr vr on ai.id_anagrafica=vr.id_anagrafica and ai.[prog_vr_corr]=vr.prog_vr
join indipendenti i on i.id_anagrafica=ai.id_anagrafica
join anagrafiche_id aii on aii.id_anagrafica=i.id_indipendente
join anagrafiche_vr avv on aii.id_anagrafica=avv.id_anagrafica and aii.[prog_vr_corr]=avv.prog_vr
where ai.tipo_soggetto='e' and aii.tipo_soggetto='e'


select ai.* from anagrafiche_id ai where ai.codice = 'AP005760'




select * from dati_indirizzi where inizio_sl_re = fine_sl_re

*/
--drop table #CodComuneTmp

select 
codice_comune,
comune,
(select top 1 codice_comune from comuni c where replace(Upper(c.descrizione),' ','')=replace(Upper(av.comune),' ','') order by data_fine_validita desc) as codice,
av.id_anagrafica
,av.codice_part
,av.prog_vr
,av.codice as av_codice
,av.ragione_sociale
--into #CodComuneTmp
 from anagrafiche_vr av where codice_comune is null
and
-- and ai.id_anagrafica=65293
--and ai.id_anagrafica=@id_anagrafica and  ai.codice_part=@codice_part
  exists (select * from servizi_comprati sc
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where   sc.codice_part=av.codice_part and sc.id_cliente=av.id_anagrafica   and not so.descrizione like 'Cliente%' )
 

 select top 100 * from anagrafiche_vr where codice='G0161021'

 rollback
 select * from #CodComuneTmp where codice is not null 
 begin transaction
 update anagrafiche_vr set ute_upd='dbauser',data_upd=getdate(),codice_comune =ct.codice from #CodComuneTmp ct join anagrafiche_vr vr on  ct.codice_part=vr.codice_part and ct.id_anagrafica=vr.id_anagrafica and ct.prog_vr=vr.prog_vr where ct.codice is not null
 commit

 select * from comuni where codice_comune='058060'
 select 
av.codice_comune,
comune,
(select top 1 codice_comune from comuni c where c.descrizione=av.comune order by data_fine_validita desc) as codice,
av.id_anagrafica
,av.codice_part
,av.prog_vr
--into #CodComuneTmp
 from anagrafiche_vr av where codice_comune is not null
and av.ute_upd='dbauser' and
-- and ai.id_anagrafica=65293
--and ai.id_anagrafica=@id_anagrafica and  ai.codice_part=@codice_part
  exists (select * from servizi_comprati sc
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where   sc.codice_part=av.codice_part and sc.id_cliente=av.id_anagrafica  and not so.descrizione like 'Cliente%' )

 select av.*,
av.id_anagrafica
,av.codice_part
,av.prog_vr
--into #CodComuneTmp
 from anagrafiche_vr av join anagrafiche_id ai on av.id_anagrafica=ai.id_anagrafica where codice_comune is null
  and exists (select * from servizi_comprati sc
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where   sc.codice_part=av.codice_part and sc.id_cliente=av.id_anagrafica )

 select s.codice,s.descrizione,s.*,av.*,
av.id_anagrafica
,av.codice_part
,av.prog_vr
--into #CodComuneTmp
 from anagrafiche_vr av join anagrafiche_id ai on av.id_anagrafica=ai.id_anagrafica 
 join  servizi_comprati sc on sc.id_cliente =av.id_anagrafica
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where   sc.codice_part=av.codice_part and sc.id_cliente=av.id_anagrafica 
 and not so.descrizione like 'Cliente%' and
 av.codice_comune is null
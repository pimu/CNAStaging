--- 81 non fatto

select top 100 id_md,codice_sede,* from servizi_comprati where id_md is not null

select top 100 * from servizi_comprati where id_servizio=107 order by data_ins desc
select * from servizi 



drop table #ServCompTmp
select f.conta,f.codice_part,f.id_servizio_comp,f.id_cliente ,conta+isnull((select max(cast(isnull(id_md,0) as int)) from servizi_comprati),0) as conta1
into #ServCompTmp
from 
(
select row_number() over (order by id_servizio_comp) as conta, sc.id_md as id_md,sc.codice_sede,sc.codice_part,sc.id_cliente,sc.id_servizio_comp ,ai.codice
from  anagrafiche_id ai join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
join servizi_comprati sc on  sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off and so.id_md is not null
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where s.codice='C01000' and sc.id_md is null) 
 as f join servizi_comprati sc1  on   sc1.codice_part=f.codice_part and sc1.id_cliente=f.id_cliente  and sc1.id_servizio_comp=f.id_servizio_comp
  and sc1.id_md is null
 
 select * from #ServCompTmp

 select  cast(id_md as int) as oldidmd,(select max(cast(id_md as int)) from servizi_comprati ) as maxi,
 (conta +(select max(cast(id_md as int)) from servizi_comprati )) as snr,
 replicate('0',6-len(cast(conta1 as varchar(6))))+cast(conta1 as varchar(6))
 
 ,id_md ,codice_sede,* 
 from #ServCompTmp f
  join servizi_comprati sc1  on   sc1.codice_part=f.codice_part and sc1.id_cliente=f.id_cliente  and sc1.id_servizio_comp=f.id_servizio_comp
  where sc1.id_md is null


 begin transaction
 
 update servizi_comprati set id_md= replicate('0',6-len(cast(conta1 as varchar(6))))+cast(conta1 as varchar(6))
  ,data_upd=getdate() from #ServCompTmp f
  join servizi_comprati sc1  on   sc1.codice_part=f.codice_part and sc1.id_cliente=f.id_cliente  and sc1.id_servizio_comp=f.id_servizio_comp
  where sc1.id_md is null
  
  -- non serve piu quella sopra risolve tutto
  --update servizi_comprati set id_md=replicate('0', 6 - len(id_md)) +id_md from servizi_comprati where id_md is not null and len(id_md) <=6 and data_upd>='2020-07-22'
  commit
 rollback
 
 select id_md,* from servizi_comprati where id_md is not null  group by id_md having count(*) > 1
 --------- fin qua
 select ai.codice,count(*)
from  anagrafiche_id ai join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
join servizi_comprati sc on  sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where s.codice='A01000'
 group by ai.codice having count(*) > 1

 select conta,f.codice_part,f.id_servizio_comp,f.id_cliente ,f.id_md
--into #ServCompTmp
from 
(
select row_number() over (order by id_servizio_comp) as conta, sc.id_md,sc.codice_sede,sc.codice_part,sc.id_cliente,sc.id_servizio_comp ,ai.codice
from  anagrafiche_id ai join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
join servizi_comprati sc on  sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica 
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where s.codice='A01000' ) as f join servizi_comprati sc1  on   sc1.codice_part=f.codice_part and sc1.id_cliente=f.id_cliente  and sc1.id_servizio_comp=f.id_servizio_comp


 
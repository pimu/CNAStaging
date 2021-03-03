select ragione_sociale,codice_fiscale,codice_natura_giuridica,* 
from  anagrafiche_id ai join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 left join contatti cc on cc.codice_part=ai.codice_part and cc.id_anagrafica=ai.id_anagrafica
 where ai.tipo_soggetto='E' -- and so.id_md is not null
-- and ai.id_anagrafica=65293

 and exists (select * from servizi_comprati sc
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off --and so.id_md is not null
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where   sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica -- and  sc.id_md is not null
   and not so.descrizione like 'Cliente%'
 )
 and av.codice_natura_giuridica is null
 
 -- ditte individuali
 begin transaction
--update anagrafiche_vr set codice_natura_giuridica='015' 
--select * 
from   anagrafiche_id ai join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 left join contatti cc on cc.codice_part=ai.codice_part and cc.id_anagrafica=ai.id_anagrafica
 where ai.tipo_soggetto='E' and tipo_ente='F'
 and exists (select * from servizi_comprati sc
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off --and so.id_md is not null
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where   sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica  --and  sc.id_md is not null
  and not so.descrizione like 'Cliente%')
 and av.codice_natura_giuridica is null
 commit

 --srl

 begin transaction
update anagrafiche_vr set codice_natura_giuridica='002' 
--select * 
from   anagrafiche_id ai join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 left join contatti cc on cc.codice_part=ai.codice_part and cc.id_anagrafica=ai.id_anagrafica
 where ai.tipo_soggetto='E' and tipo_ente <>'F'
 and exists (select * from servizi_comprati sc
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off --and so.id_md is not null
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where   sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica  --and  sc.id_md is not null
 
   and not so.descrizione like 'Cliente%'
 )
 and av.codice_natura_giuridica is null and  (ragione_sociale like '%srl%' or ragione_sociale like '%s.r.l%' )
 commit
 
 -- quello che non riconosco ci metto 002

  begin transaction
update anagrafiche_vr set codice_natura_giuridica='002' 
--select * 
from   anagrafiche_id ai join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 left join contatti cc on cc.codice_part=ai.codice_part and cc.id_anagrafica=ai.id_anagrafica
 where ai.tipo_soggetto='E' and tipo_ente <>'F'
 and exists (select * from servizi_comprati sc
 join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off and so.id_md is not null
 join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
 where   sc.codice_part=ai.codice_part and sc.id_cliente=ai.id_anagrafica  and  sc.id_md is not null)
 and av.codice_natura_giuridica is null --and  (ragione_sociale like '%srl%' or ragione_sociale like '%s.r.l%' )
 commit
 

---fino a qui a qui

select NaturaGiuridica,* from EntiDaCaricare where codfiscale like '000%' and NaturaGiuridica='0'
select NaturaGiuridica,* from EntiDaCaricare where codfiscale like '000%' and NaturaGiuridica is null

begin transaction
update EntiDaCaricare set NaturaGiuridica='24' where NaturaGiuridica is null
and (ragionesociale like '%snc%' or ragionesociale like '%s.n.c%' )
and codfiscale like '0000%'
commit
--389
select * from EntiDaCaricare where NaturaGiuridica is null
and (ragionesociale like '%srl%' or ragionesociale like '%s.r.l%' )
and codfiscale like '0000%'

update EntiDaCaricare set NaturaGiuridica='02' where NaturaGiuridica is null
and (ragionesociale like '%srl%' or ragionesociale like '%s.r.l%' )
and codfiscale like '0000%'


-- 86
select * from EntiDaCaricare where NaturaGiuridica is null
and (ragionesociale like '%sas%' or ragionesociale like '%s.a.s%' )
and codfiscale like '0000%'

update entidacaricare set NaturaGiuridica='25' where 
NaturaGiuridica is null
and (ragionesociale like '%sas%' or ragionesociale like '%s.a.s%' )
and codfiscale like '0000%'

--10
select * from EntiDaCaricare where NaturaGiuridica is null
and (ragionesociale like '%spa%' or ragionesociale like '%s.p.a%' )
and codfiscale like '0000%'

update entidacaricare set NaturaGiuridica='03' where 
NaturaGiuridica is null
and (ragionesociale like '%spa%' or ragionesociale like '%s.p.a%' )
and codfiscale like '0000%'

--16
update EntiDaCaricare set NaturaGiuridica='8' where NaturaGiuridica is null and TipoAnagrafica='A' and codfiscale like '0000%' 
select * from entidacaricare where NaturaGiuridica is null and TipoAnagrafica='A' and codfiscale like '0000%'

-- sembrano consorzi

update EntiDaCaricare set naturagiuridica ='XX'  where NaturaGiuridica is null and codfiscale like '0000%'

select * from EntiDaCaricare where not CodFiscale like '0000%' and NaturaGiuridica is null 
update EntiDaCaricare set NaturaGiuridica='0' where not CodFiscale like '0000%' and NaturaGiuridica is null 
commit

select * from EntiDaCaricare where NaturaGiuridica is null and codfiscale like '0000%'
order by RagioneSociale

select codfiscale,PartitaIva,RagioneSociale,TipoAnagrafica,NaturaGiuridica,* from entidacaricare
where NaturaGiuridica is not null and ragionesociale like '%coop%'

select * from 

---- correzzione x udine
select * from EntiDaCaricare where CodFiscale like '000%' and NaturaGiuridica='0'
and (ragionesociale like '%srl%' or ragionesociale like '%s.r.l%' )
begin transaction
update EntiDaCaricare set NaturaGiuridica='02' where NaturaGiuridica='0' and  CodFiscale like '000%'
and (ragionesociale like '%srl%' or ragionesociale like '%s.r.l%' )
and codfiscale like '0000%'
commit
rollback

begin transaction
update EntiDaCaricare set NaturaGiuridica='24' where  NaturaGiuridica='0'
and (ragionesociale like '%snc%' or ragionesociale like '%s.n.c%' or RagioneSociale like '%S. N. C.%' )
and codfiscale like '0000%'
rollback

select * from EntiDaCaricare where CodFiscale like '000%' and NaturaGiuridica='0' and
(ragionesociale like '%snc%' or ragionesociale like '%s.n.c%' or RagioneSociale like '%S. N. C.%')
--PIZZA EXPRESS 2 DI ALBASINI SILVIA & C. S. N. C.
begin transaction

select * from EntiDaCaricare where CodFiscale like '000%' and NaturaGiuridica='0' 
and (ragionesociale like '%spa%' or ragionesociale like '%s.p.a%' )

update EntiDaCaricare set NaturaGiuridica='03' where  NaturaGiuridica='0'
and (ragionesociale like '%spa%' or ragionesociale like '%s.p.a%' )
and codfiscale like '0000%'


select * from EntiDaCaricare where CodFiscale like '000%' and NaturaGiuridica='0' 
and (ragionesociale like '%sas%' or ragionesociale like '%s.a.s%' )

update EntiDaCaricare set NaturaGiuridica='25' where  NaturaGiuridica='0'
and (ragionesociale like '%sas%' or ragionesociale like '%s.a.s%' )
and codfiscale like '0000%'


select * from EntiDaCaricare where CodFiscale like '000%' and NaturaGiuridica='0' 
and (ragionesociale like 'CONDOMIN%' )

update EntiDaCaricare set NaturaGiuridica='51' where  NaturaGiuridica='0'
and (ragionesociale like 'CONDOMIN%' )
and codfiscale like '0000%'



select * from EntiDaCaricare where CodFiscale like '000%' and NaturaGiuridica='0'  and TipoAnagrafica='A'
update EntiDaCaricare set NaturaGiuridica='8' where CodFiscale like '000%' and NaturaGiuridica='0'  and TipoAnagrafica='A'


select * from entidacaricare where  CodFiscale like '000%' and NaturaGiuridica='0' 
select * from entidacaricare where  CodFiscale like '000%' and NaturaGiuridica is null

update EntiDaCaricare set NaturaGiuridica='2' where CodFiscale like '000%' and NaturaGiuridica is null
update EntiDaCaricare set NaturaGiuridica='24' where CodFiscale like '000%' and NaturaGiuridica ='0'

commit

select * from PersoneDaCaricare
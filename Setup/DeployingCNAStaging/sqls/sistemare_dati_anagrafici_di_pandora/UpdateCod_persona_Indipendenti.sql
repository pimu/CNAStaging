-- alfa81-- non serve
select * from indipendenti where cod_persona is null

drop table #IndTmp
select row_number() over( partition by i.id_anagrafica,i.codice_part order by i.id_anagrafica,i.codice_part) as conta,i.id ,i.id_anagrafica,i.codice_part
into #IndTmp
from indipendenti i join  anagrafiche_id ai on i.id_anagrafica=ai.id_anagrafica and i.codice_part=ai.codice_part
join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 select * from #IndTmp where conta=2

 begin transaction
 update indipendenti set cod_persona=conta from #IndTmp it join indipendenti i on it.id=i.id and i.id_anagrafica=it.id_anagrafica and i.codice_part=it.codice_part
 commit
 rollback
 select codice,*
  from anagrafiche_id where id_anagrafica=65293
  select * from indipendenti where id_anagrafica=65293


 select * from (
  select row_number() over( partition by i.id_anagrafica,i.codice_part,i.carica order by i.id_anagrafica,i.codice_part) as conta
from indipendenti i join  anagrafiche_id ai on i.id_anagrafica=ai.id_anagrafica and i.codice_part=ai.codice_part
join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 ) as f where f.conta> 1


 select * from anagra 34707740

 select i.id_anagrafica from indipendenti i join  anagrafiche_id ai on i.id_anagrafica=ai.id_anagrafica and i.codice_part=ai.codice_part
join anagrafiche_vr av
 on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 group by i.id_anagrafica having count(*) > 1
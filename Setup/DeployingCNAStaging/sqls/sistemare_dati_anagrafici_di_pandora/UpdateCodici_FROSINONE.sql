--322 frosinone, 91 la spezia
select codice+replicate('0', 8 - len(codice)),codice,* from anagrafiche_id ai where len(codice)<8 and codice <> '0' and ai.codice like 'G%'
select codice+replicate('0', 8 - len(codice)),codice,* from anagrafiche_id ai where len(codice)<8 and codice <> '0' and ai.codice like 'P%'

--padding a zero
--320
select codice+replicate('0', 8 - len(codice)),codice,* from anagrafiche_id ai where len(codice)<8 and codice <> '0'
and not exists (select * from anagrafiche_id ai1  where ai1.codice=ai.codice+replicate('0', 8 - len(ai.codice)) and ai.id_anagrafica<> ai1.id_anagrafica)
and ai.codice like'G%'

select ai.codice,av.codice,av.ragione_sociale from anagrafiche_id ai join anagrafiche_vr av on av.id_anagrafica=ai.id_anagrafica and av.codice_part=ai.codice_part
and len(ai.codice)=8 and len(av.codice)<8 and av.codice+replicate('0', 8 - len(av.codice))=ai.codice
and ai.codice like'G%'

select ai.codice,av.codice,av.ragione_sociale from anagrafiche_id ai join anagrafiche_vr av on av.id_anagrafica=ai.id_anagrafica and av.codice_part=ai.codice_part
where 
ai.codice<> av.codice and
--len(ai.codice)=8 and len(av.codice)<8 and av.codice+replicate('0', 8 - len(av.codice))=ai.codice and 
ai.codice like'G%'

begin transaction
update anagrafiche_id set codice=codice+replicate('0', 8 - len(codice))
from anagrafiche_id ai where len(codice)<8 and codice <> '0'
and not exists (select * from anagrafiche_id ai1  where ai1.codice=ai.codice+replicate('0', 8 - len(ai.codice)) and ai.id_anagrafica<> ai1.id_anagrafica)
and ai.codice like'G%'

update anagrafiche_vr set codice=ai.codice from anagrafiche_id ai join anagrafiche_vr av on av.id_anagrafica=ai.id_anagrafica and av.codice_part=ai.codice_part
where len(ai.codice)=8 and len(av.codice)<8 and av.codice+replicate('0', 8 - len(av.codice))=ai.codice
and ai.codice like'G%'
commit

rollback
select count(*),codice+replicate('0', 8 - len(codice))  from anagrafiche_id
group by codice+replicate('0', 8 - len(codice)) 
having count(*) > 1

--padding a uno
select codice+replicate('1', 8 - len(codice)),codice,* from anagrafiche_id ai where len(codice)<8 and codice <> '0'
and not exists (select * from anagrafiche_id ai1  where ai1.codice=ai.codice+replicate('1', 8 - len(ai.codice)) and ai.id_anagrafica<> ai1.id_anagrafica)
and ai.codice like'G%'

begin transaction
update anagrafiche_id set codice=codice+replicate('1', 8 - len(codice))
from anagrafiche_id ai where len(codice)<8 and codice <> '0'
and not exists (select * from anagrafiche_id ai1  where ai1.codice=ai.codice+replicate('1', 8 - len(ai.codice)) and ai.id_anagrafica<> ai1.id_anagrafica)
and ai.codice like'G%'

update anagrafiche_vr set codice=ai.codice from anagrafiche_id ai join anagrafiche_vr av on av.id_anagrafica=ai.id_anagrafica and av.codice_part=ai.codice_part
where len(ai.codice)=8 and len(av.codice)<8 and av.codice+replicate('1', 8 - len(av.codice))=ai.codice
and ai.codice like'G%'
commit

-----------------------------
--codici che non vengon oda bpoint



select 'G'+replicate('0', 7 - len(codice))+codice,codice,* from anagrafiche_id ai where len(codice)<8 and codice <> '0' 


--padding a zero
--38
select 'G'+replicate('0', 7 - len(codice))+codice,codice,* from anagrafiche_id ai where len(codice)<8 and codice <> '0'
and not exists (select * from anagrafiche_id ai1  where ai1.codice='G'+replicate('0', 7 - len(codice))+codice and ai.id_anagrafica<> ai1.id_anagrafica)


select ai.codice,av.codice,av.ragione_sociale from anagrafiche_id ai join anagrafiche_vr av on av.id_anagrafica=ai.id_anagrafica and av.codice_part=ai.codice_part
and len(ai.codice)=8 and len(av.codice)<8 and 'G'+replicate('0', 7 - len(av.codice))+av.codice=ai.codice
and ai.codice like'G%'

select ai.codice,av.codice,av.ragione_sociale from anagrafiche_id ai join anagrafiche_vr av on av.id_anagrafica=ai.id_anagrafica and av.codice_part=ai.codice_part
where 
ai.codice<> av.codice 
--len(ai.codice)=8 and len(av.codice)<8 and av.codice+replicate('0', 8 - len(av.codice))=ai.codice and 


begin transaction
update anagrafiche_id set codice='G'+replicate('0', 7 - len(codice))+codice
from anagrafiche_id ai where len(codice)<8 and codice <> '0'
and not exists (select * from anagrafiche_id ai1  where ai1.codice='G'+replicate('0', 7 - len(ai.codice))+ai.codice and ai.id_anagrafica<> ai1.id_anagrafica)


update anagrafiche_vr set codice=ai.codice from anagrafiche_id ai join anagrafiche_vr av on av.id_anagrafica=ai.id_anagrafica and av.codice_part=ai.codice_part
where len(ai.codice)=8 and len(av.codice)<8 and 'G'+replicate('0', 7 - len(av.codice))+av.codice=ai.codice
and ai.codice like'G%'
commit


select 'G'+replicate('0', 7 - len(codice))+codice,codice,* from anagrafiche_id ai where len(codice)<8 and codice ='0'
select 'G'+replicate('0', 7 - len(codice))+codice,codice,* from anagrafiche_vr ai where len(codice)<8 and codice ='0'
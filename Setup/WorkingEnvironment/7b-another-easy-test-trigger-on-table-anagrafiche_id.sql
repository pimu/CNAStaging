
select * from CNAStagingForPandora.dbo.PanA10_staging

select p.PACCO,p.DESCRIZIONE,p.STMT, d.* from CNAStagingForPandora.dbo.PanA10_staging_pacchi p inner join CNAStagingForPandora.dbo.PanA10_staging_dipendenze d on p.PACCO=d.PACCO


use  PandoraAlfa10_Agnese

select * from obs.subscription
select * from obs.subs_log

select * from obs.ops_log_all

update anagrafiche_id set data_cessazione=data_cessazione,cognome=cognome where oid=10014519

select * from obs.ops_log_all

USE [PandoraAlfa81_Andrea]
GO

--select c_comune from comuni group by c_comune having count(*) > 1 --8486

select * from comuni pc
join sixdb1.md_tabelle.dbo.COMUNI c on pc.codice_comune=c.c_comune collate SQL_Latin1_General_CP1_CI_AS
where pc.cc_fisc is null


begin transaction
--update comuni set cc_fisc=c.cc_fisc from  comuni pc
join sixdb1.md_tabelle.dbo.COMUNI c on pc.codice_comune=c.c_comune collate SQL_Latin1_General_CP1_CI_AS
commit
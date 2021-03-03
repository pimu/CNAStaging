--81 ok

select * from nazioni

select nazione_char3,denominazione,c_stato,C.FINE,c.cc_fisc,n.* 
from sixdb1.md_tabelle.dbo.nazioni c join nazioni n on n.codice_nazione=c.nazione_char3 collate Latin1_General_CI_AS 
where  nazione_char3 is not null and c.fine <> '2044-04-01'

select nazione_char3,denominazione,c_stato,C.FINE,c.cc_fisc,n.* 
from sixdb1.md_tabelle.dbo.nazioni c join nazioni n on n.codice_nazione=c.nazione_char3 collate Latin1_General_CI_AS 
where  nazione_char3 is not null and c.fine = '2044-04-01'

select nazione_char3,comune,c_comune,C.FINE,c.cc_fisc,n.* 
from sixdb1.md_tabelle.dbo.comuni c join nazioni n on n.codice_nazione=c.nazione_char3 collate Latin1_General_CI_AS 
where  nazione_char3 is not null and c_comune like '000%'


select nazione_char3,comune,c_comune,C.FINE,c.cc_fisc,n.* 
from sixdb1.md_tabelle.dbo.comuni c join nazioni n on n.codice_nazione=c.nazione_char3 collate Latin1_General_CI_AS 
where  nazione_char3 is not null and c_comune like '000%'
and c.c_comune<> n.codice_istat collate Latin1_General_CI_AS 

-- ATTIVI

--begin transaction
--update nazioni set cc_fisc=c.cc_fisc,codice_istat=c.c_stato from sixdb1.md_tabelle.dbo.nazioni c join nazioni n on n.codice_nazione=c.nazione_char3 collate Latin1_General_CI_AS 
--where  nazione_char3 is not null and c.fine='2044-04-01'
--rollback
--commit

--CESSATI

--begin transaction
--update nazioni set cc_fisc=c.cc_fisc,codice_istat=c.c_stato,data_fine_validita=c.fine from sixdb1.md_tabelle.dbo.nazioni c join nazioni n on n.codice_nazione=c.nazione_char3 collate Latin1_General_CI_AS 
--where  nazione_char3 is not null and c.fine <> '2044-04-01'
--rollback
--commit


-- ATTIVI

begin transaction
update nazioni set cc_fisc=c.cc_fisc,codice_istat=c.c_comune from sixdb1.md_tabelle.dbo.comuni c join nazioni n on n.codice_nazione=c.nazione_char3 collate Latin1_General_CI_AS 
where  nazione_char3 is not null and c.fine='2044-04-01' and  c.c_comune<> n.codice_istat collate Latin1_General_CI_AS 
rollback
commit

--CESSATI

begin transaction
update nazioni set cc_fisc=c.cc_fisc,codice_istat=c.c_comune from sixdb1.md_tabelle.dbo.comuni c join nazioni n on n.codice_nazione=c.nazione_char3 collate Latin1_General_CI_AS 
where  nazione_char3 is not null and c.fine <> '2044-04-01' and  c.c_comune<> n.codice_istat collate Latin1_General_CI_AS 
--rollback
--commit

select * from sixdb1.md_tabelle.dbo.comuni where c_comune like '000%' and nazione_char3 is not null order by comune
select * from sixdb1.md_tabelle.dbo.nazioni order by denominazione



begin transaction

INSERT INTO [dbo].[nazioni]
           ([codice_nazione]
           ,[descrizione]
           ,[cee]
           ,[codice_lingua]
           ,[codice_paese_iban]
           ,[numero_caratteri_iban]
           ,[codice_iso]
           ,[data_inizio_validita]
           ,[data_fine_validita]
           ,[data_fine_visibilita]
           ,[codice_istat]
           ,[cc_fisc])
     SELECT
          nazione_char3 as [codice_nazione]
           ,denominazione as [descrizione]
           ,0 as [cee]
           ,null as [codice_lingua]
           ,null as [codice_paese_iban]
           ,null as [numero_caratteri_iban]
           ,nazione as [codice_iso]
           ,inizio as [data_inizio_validita]
           ,case when fine ='2044-04-01' then null
			else fine
		   end as  [data_fine_validita]
           ,null as [data_fine_visibilita]
           ,c_stato as [codice_istat]
           ,cc_fisc as [cc_fisc]
		   FROM 
		   sixdb1.md_tabelle.dbo.nazioni  nm WHERE NOT exists (select * from  nazioni n where n.codice_nazione=nm.nazione_char3 collate Latin1_General_CI_AS )
  and nazione_char3 is not null 
  rollback
  commit
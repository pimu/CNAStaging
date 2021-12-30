

select top 100 ppp.* from PERSONA ppp
inner join CLIENTE_P ccpp on ccpp.PERSONA = ppp.OID 
inner join [SIAERDBPAND].[PandoraAlfa60GA].[dbo].anagrafiche_id ai on ai.codice = ppp.CODICE COLLATE Latin1_General_CI_AS 
where   ppp.CODICE is not NULL 
			and isnull(ccpp.FINE_AMMINISTRAZIONE,getdate()) >= DATEADD(year,-1,GETDATE()) and ppp.OID > 50000



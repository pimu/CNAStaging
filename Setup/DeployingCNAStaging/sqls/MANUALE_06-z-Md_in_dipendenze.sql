USE [{MD.dbname}]
GO


-------------------------------------------------------------------------------
USE [{MD.dbname}]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[{stagingprefixtable}staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select '{stagingprefixtable}' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[{stagingprefixtable}staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


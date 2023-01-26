-------------------------------------------------------------------------------
Use PandoraAlfa44
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanTP44_GA_staging_dipendenze] dd
go
-------------------------------------------------------------------------------



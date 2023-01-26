-------------------------------------------------------------------------------
Use PandoraAlfa71
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA71_staging_dipendenze] dd
go
-------------------------------------------------------------------------------



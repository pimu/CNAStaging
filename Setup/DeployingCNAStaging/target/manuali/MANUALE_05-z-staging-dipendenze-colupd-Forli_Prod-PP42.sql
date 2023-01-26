-------------------------------------------------------------------------------
Use PandoraProd42
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP42_staging_dipendenze] dd
go
-------------------------------------------------------------------------------



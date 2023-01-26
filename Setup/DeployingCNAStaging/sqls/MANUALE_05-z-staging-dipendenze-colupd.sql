-------------------------------------------------------------------------------
Use Pandora{typeofprovincia}{cod_provincia}
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[{Pandora.stagingprefixtable}staging_dipendenze] dd
go
-------------------------------------------------------------------------------



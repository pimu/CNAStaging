-------------------------------------------------------------------------------
Use PandoraProd60
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP60_staging_dipendenze] dd

select 'PanP60_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP60_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd33
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP33_staging_dipendenze] dd

select 'PanP33_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP33_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd92
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP92_staging_dipendenze] dd

select 'PanP92_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP92_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd41
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP41_staging_dipendenze] dd

select 'PanP41_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP41_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd42
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP42_staging_dipendenze] dd

select 'PanP42_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP42_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd31
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP31_staging_dipendenze] dd

select 'PanP31_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP31_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd12
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP12_staging_dipendenze] dd

select 'PanP12_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP12_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd80
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP80_staging_dipendenze] dd

select 'PanP80_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP80_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd78
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP78_staging_dipendenze] dd

select 'PanP78_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP78_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd43
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP43_staging_dipendenze] dd

select 'PanP43_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP43_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd81
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP81_staging_dipendenze] dd

select 'PanP81_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP81_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd71
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP71_staging_dipendenze] dd

select 'PanP71_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP71_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd79
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP79_staging_dipendenze] dd

select 'PanP79_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP79_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd61
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP61_staging_dipendenze] dd

select 'PanP61_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP61_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd51
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP51_staging_dipendenze] dd

select 'PanP51_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP51_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd74
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP74_staging_dipendenze] dd

select 'PanP74_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP74_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd44
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP44_staging_dipendenze] dd

select 'PanP44_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP44_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd46
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP46_staging_dipendenze] dd

select 'PanP46_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP46_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd52
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP52_staging_dipendenze] dd

select 'PanP52_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP52_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd62
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP62_staging_dipendenze] dd

select 'PanP62_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP62_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd89
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP89_staging_dipendenze] dd

select 'PanP89_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP89_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd47
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP47_staging_dipendenze] dd

select 'PanP47_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP47_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd72
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP72_staging_dipendenze] dd

select 'PanP72_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP72_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd48
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP48_staging_dipendenze] dd

select 'PanP48_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP48_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd45
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP45_staging_dipendenze] dd

select 'PanP45_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP45_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd49
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP49_staging_dipendenze] dd

select 'PanP49_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP49_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd10
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP10_staging_dipendenze] dd

select 'PanP10_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP10_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd04
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP04_staging_dipendenze] dd

select 'PanP04_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP04_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------



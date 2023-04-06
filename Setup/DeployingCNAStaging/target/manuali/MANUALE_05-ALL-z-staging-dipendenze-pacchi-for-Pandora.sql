-------------------------------------------------------------------------------
Use PandoraAlfa60
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA60_staging_dipendenze] dd

select 'PanA60_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA60_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd60
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP60_staging_dipendenze] dd

select 'PanP60_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP60_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa33
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA33_staging_dipendenze] dd

select 'PanA33_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA33_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd33
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP33_staging_dipendenze] dd

select 'PanP33_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP33_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa92
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA92_staging_dipendenze] dd

select 'PanA92_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA92_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd92
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP92_staging_dipendenze] dd

select 'PanP92_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP92_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa41
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA41_staging_dipendenze] dd

select 'PanA41_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA41_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd41
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP41_staging_dipendenze] dd

select 'PanP41_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP41_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa42
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA42_staging_dipendenze] dd

select 'PanA42_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA42_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd42
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP42_staging_dipendenze] dd

select 'PanP42_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP42_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa12
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA12_staging_dipendenze] dd

select 'PanA12_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA12_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd12
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP12_staging_dipendenze] dd

select 'PanP12_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP12_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa80
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA80_staging_dipendenze] dd

select 'PanA80_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA80_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd80
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP80_staging_dipendenze] dd

select 'PanP80_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP80_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa78
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA78_staging_dipendenze] dd

select 'PanA78_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA78_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd78
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP78_staging_dipendenze] dd

select 'PanP78_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP78_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa43
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA43_staging_dipendenze] dd

select 'PanA43_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA43_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd43
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP43_staging_dipendenze] dd

select 'PanP43_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP43_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa81
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA81_staging_dipendenze] dd

select 'PanA81_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA81_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd81
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP81_staging_dipendenze] dd

select 'PanP81_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP81_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa71
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA71_staging_dipendenze] dd

select 'PanA71_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA71_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd71
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP71_staging_dipendenze] dd

select 'PanP71_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP71_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa79
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA79_staging_dipendenze] dd

select 'PanA79_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA79_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd79
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP79_staging_dipendenze] dd

select 'PanP79_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP79_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa51
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA51_staging_dipendenze] dd

select 'PanA51_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA51_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd51
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP51_staging_dipendenze] dd

select 'PanP51_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP51_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa74
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA74_staging_dipendenze] dd

select 'PanA74_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA74_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd74
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP74_staging_dipendenze] dd

select 'PanP74_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP74_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa44
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA44_staging_dipendenze] dd

select 'PanA44_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA44_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa44
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanTP44_GA_staging_dipendenze] dd

select 'PanTP44_GA_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanTP44_GA_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd44
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP44_staging_dipendenze] dd

select 'PanP44_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP44_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa52
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA52_staging_dipendenze] dd

select 'PanA52_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA52_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd52
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP52_staging_dipendenze] dd

select 'PanP52_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP52_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa72
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA72_staging_dipendenze] dd

select 'PanA72_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA72_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd72
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP72_staging_dipendenze] dd

select 'PanP72_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP72_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa48
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA48_staging_dipendenze] dd

select 'PanA48_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA48_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd48
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP48_staging_dipendenze] dd

select 'PanP48_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP48_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa45
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA45_staging_dipendenze] dd

select 'PanA45_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA45_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd45
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP45_staging_dipendenze] dd

select 'PanP45_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP45_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa10
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA10_staging_dipendenze] dd

select 'PanA10_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA10_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd10
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP10_staging_dipendenze] dd

select 'PanP10_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP10_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraAlfa04
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA04_staging_dipendenze] dd

select 'PanA04_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanA04_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


-------------------------------------------------------------------------------
Use PandoraProd04
go

update dd set dd.colupd = dbo.FromNameListToPositionList(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP04_staging_dipendenze] dd

select 'PanP04_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStagingForPandora].[dbo].[PanP04_staging_dipendenze] dd
) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------



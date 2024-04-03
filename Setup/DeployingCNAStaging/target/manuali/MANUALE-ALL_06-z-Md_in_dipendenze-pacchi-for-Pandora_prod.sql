USE [MD_PP60]
GO


-------------------------------------------------------------------------------
USE [MD_PP60]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP60_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP60_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP60_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP33]
GO


-------------------------------------------------------------------------------
USE [MD_PP33]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP33_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP33_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP33_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP92]
GO


-------------------------------------------------------------------------------
USE [MD_PP92]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP92_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP92_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP92_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP41]
GO


-------------------------------------------------------------------------------
USE [MD_PP41]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP41_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP41_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP41_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP42]
GO


-------------------------------------------------------------------------------
USE [MD_PP42]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP42_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP42_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP42_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP31]
GO


-------------------------------------------------------------------------------
USE [MD_PP31]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP31_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP31_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP31_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP12]
GO


-------------------------------------------------------------------------------
USE [MD_PP12]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP12_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP12_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP12_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP80]
GO


-------------------------------------------------------------------------------
USE [MD_PP80]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP80_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP80_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP80_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP78]
GO


-------------------------------------------------------------------------------
USE [MD_PP78]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP78_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP78_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP78_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP43]
GO


-------------------------------------------------------------------------------
USE [MD_PP43]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP43_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP43_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP43_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP81]
GO


-------------------------------------------------------------------------------
USE [MD_PP81]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP81_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP81_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP81_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP71]
GO


-------------------------------------------------------------------------------
USE [MD_PP71]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP71_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP71_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP71_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP79]
GO


-------------------------------------------------------------------------------
USE [MD_PP79]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP79_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP79_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP79_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP61]
GO


-------------------------------------------------------------------------------
USE [MD_PP61]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP61_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP61_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP61_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP51]
GO


-------------------------------------------------------------------------------
USE [MD_PP51]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP51_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP51_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP51_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP74]
GO


-------------------------------------------------------------------------------
USE [MD_PP74]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP74_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP74_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP74_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP44]
GO


-------------------------------------------------------------------------------
USE [MD_PP44]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP44_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP44_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP44_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP46]
GO


-------------------------------------------------------------------------------
USE [MD_PP46]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP46_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP46_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP46_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP52]
GO


-------------------------------------------------------------------------------
USE [MD_PP52]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP52_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP52_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP52_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP62]
GO


-------------------------------------------------------------------------------
USE [MD_PP62]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP62_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP62_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP62_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP89]
GO


-------------------------------------------------------------------------------
USE [MD_PP89]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP89_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP89_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP89_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP47]
GO


-------------------------------------------------------------------------------
USE [MD_PP47]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP47_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP47_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP47_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP72]
GO


-------------------------------------------------------------------------------
USE [MD_PP72]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP72_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP72_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP72_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP48]
GO


-------------------------------------------------------------------------------
USE [MD_PP48]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP48_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP48_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP48_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP45]
GO


-------------------------------------------------------------------------------
USE [MD_PP45]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP45_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP45_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP45_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP49]
GO


-------------------------------------------------------------------------------
USE [MD_PP49]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP49_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP49_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP49_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP10]
GO


-------------------------------------------------------------------------------
USE [MD_PP10]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP10_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP10_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP10_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PP04]
GO


-------------------------------------------------------------------------------
USE [MD_PP04]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PP04_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PP04_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PP04_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


USE [MD_PA60]
GO


-------------------------------------------------------------------------------
USE [MD_PA60]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA60_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA60_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA60_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA33]
GO


-------------------------------------------------------------------------------
USE [MD_PA33]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA33_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA33_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA33_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA92]
GO


-------------------------------------------------------------------------------
USE [MD_PA92]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA92_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA92_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA92_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA41]
GO


-------------------------------------------------------------------------------
USE [MD_PA41]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA41_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA41_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA41_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA42]
GO


-------------------------------------------------------------------------------
USE [MD_PA42]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA42_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA42_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA42_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA31]
GO


-------------------------------------------------------------------------------
USE [MD_PA31]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA31_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA31_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA31_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA12]
GO


-------------------------------------------------------------------------------
USE [MD_PA12]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA12_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA12_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA12_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA80]
GO


-------------------------------------------------------------------------------
USE [MD_PA80]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA80_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA80_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA80_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA78]
GO


-------------------------------------------------------------------------------
USE [MD_PA78]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA78_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA78_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA78_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA43]
GO


-------------------------------------------------------------------------------
USE [MD_PA43]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA43_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA43_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA43_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA81]
GO


-------------------------------------------------------------------------------
USE [MD_PA81]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA81_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA81_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA81_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA71]
GO


-------------------------------------------------------------------------------
USE [MD_PA71]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA71_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA71_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA71_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA79]
GO


-------------------------------------------------------------------------------
USE [MD_PA79]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA79_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA79_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA79_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA61]
GO


-------------------------------------------------------------------------------
USE [MD_PA61]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA61_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA61_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA61_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA51]
GO


-------------------------------------------------------------------------------
USE [MD_PA51]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA51_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA51_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA51_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA74]
GO


-------------------------------------------------------------------------------
USE [MD_PA74]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA74_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA74_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA74_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA44]
GO


-------------------------------------------------------------------------------
USE [MD_PA44]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA44_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA44_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA44_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_TP44_GA]
GO


-------------------------------------------------------------------------------
USE [MD_TP44_GA]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[TP44_GA_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'TP44_GA_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[TP44_GA_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA46]
GO


-------------------------------------------------------------------------------
USE [MD_PA46]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA46_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA46_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA46_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA52]
GO


-------------------------------------------------------------------------------
USE [MD_PA52]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA52_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA52_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA52_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA62]
GO


-------------------------------------------------------------------------------
USE [MD_PA62]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA62_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA62_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA62_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA89]
GO


-------------------------------------------------------------------------------
USE [MD_PA89]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA89_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA89_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA89_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA47]
GO


-------------------------------------------------------------------------------
USE [MD_PA47]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA47_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA47_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA47_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA72]
GO


-------------------------------------------------------------------------------
USE [MD_PA72]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA72_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA72_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA72_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA48]
GO


-------------------------------------------------------------------------------
USE [MD_PA48]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA48_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA48_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA48_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA45]
GO


-------------------------------------------------------------------------------
USE [MD_PA45]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA45_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA45_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA45_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA49]
GO


-------------------------------------------------------------------------------
USE [MD_PA49]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA49_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA49_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA49_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA10]
GO


-------------------------------------------------------------------------------
USE [MD_PA10]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA10_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA10_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA10_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------

USE [MD_PA04]
GO


-------------------------------------------------------------------------------
USE [MD_PA04]
go

update dd set dd.colupd = dbo.FromNameListToPositionListB(dd.classe,dd.colupd_nomi)  
from [SIXDB1].[CNAStaging].[dbo].[PA04_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null;

select 'PA04_' + gg.classe + ' '+ gg.pacco + ':'+ gg.diff + ':'+ gg.zeri as elenco_errori from  (
	select dd.classe , dd.pacco, cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',0', 'z')) )  as varchar(200)) as zeri , cast((LEN(dd.colupd) - LEN(REPLACE(dd.colupd, ',', '')) ) -  (LEN(dd.colupd_nomi) - LEN(REPLACE(dd.colupd_nomi, ',', '')) ) as varchar(200)) as diff 
	from [SIXDB1].[CNAStaging].[dbo].[PA04_staging_dipendenze] dd where pacco like 'Bidi%' and colupd_nomi is not null ) gg
where gg.diff <>'0' or gg.zeri > 0
go
-------------------------------------------------------------------------------


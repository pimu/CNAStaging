use MD_TABELLE
go

 
declare @sql varchar(max) = '
	declare @giorni int = 7;

with aa  as (
	select 
	log_id	,log_date	,log_context	,log_messages	,severity	,log_desc
	from $NEB$.integration_service_log nl
	where log_date > getdate()- @giorni
) , ab as (
	select  aa.log_id,	aa.log_date	,aa.log_messages	,aa.severity	,aa.log_desc
	, left(	cast (log_context as varchar(8000))	,1640) as l640log_context
	, ActionXml.value(''(/blob/ente/cod/text())[1]'',''nvarchar(max)'') AS CODICE_xml
	, ActionXml.value(''(/blob/pers/codice/text())[1]'',''nvarchar(max)'') AS CODICEP_xml
	, ActionXml.value(''(/blob/oggetto/OID/text())[1]'',''int'') AS oid_xml
	from aa 
	CROSS APPLY(SELECT CAST(REPLACE(aa.log_context,''encoding="UTF-8"'',''encoding="UTF-16"'') AS XML) ActionXml) A
 ), bb as (
select  ab.*, isnull(isnull(Codice_xml,CODICEP_xml),isnull(ente.cod,persona.CODICE)) as Cod  from  ab 
	left join $DB$.ente on ab.oid_xml = ente.oid
	left join $DB$.persona on ab.oid_xml = persona.oid
  where l640log_context like ''%blob%''
 )
select ''$PROV$'' as prov , log_id, log_date,severity,log_desc,Cod  from bb   order by 1 desc;

 --and log_desc  like ''%NullPointer%'' 

'
declare @t table 
(
	PROV char(4),
	LOG_ID bigint,
	log_date datetime,
	severity varchar(20),
	log_desc varchar(2000),
	Cod varchar(30)
)

DECLARE @cTuttiIDb varchar(2000) = 'PP04,PP10,PP12,PP31,PP33,PP41,PP42,PP43,PP44,PP45,PP47,PP48,PP49,PP51,PP52,PP71,PP72,PP74,PP78,PP79,PP80,PP81,PP89,PP92'
DECLARE @cVirgola varchar(2) = ',';
DECLARE @MyCursor CURSOR;
DECLARE @cDBProv varchar(30);
BEGIN
    SET @MyCursor = CURSOR FOR
    select  Items from dbo.Split (@cTuttiIDb,@cVirgola)

    OPEN @MyCursor 
    FETCH NEXT FROM @MyCursor 
    INTO @cDBProv

    WHILE @@FETCH_STATUS = 0
    BEGIN
		insert into @t exec dbo._ExecSql @cDBProv, @sql
		--print @cDBProv;
      FETCH NEXT FROM @MyCursor 
      INTO @cDBProv 
    END; 

    CLOSE @MyCursor ;
    DEALLOCATE @MyCursor;
END;

select * from @t order by 1,2 desc;


 

/*
use md_pp44
select * from neb.integration_service_log where log_id = 20452

select * from persona where codice = 'AP011350'





CREATE PROCEDURE _ExecSql(
	@prov char(4),
	@sql varchar(max)
)
as
begin
	
	declare @db varchar(20) = 'MD_' + @PROV + '.dbo'
	declare @neb varchar(20) = 'MD_' + @PROV + '.neb'

	set @sql = replace(@sql, '$DB$', @db)
	set @sql = replace(@sql, '$NEB$', @neb)
	set @sql = replace(@sql, '$PROV$', @prov)

	exec (@sql);
	print '| [_ExecSql] [prov='+  @prov +']';

	
end



CREATE FUNCTION dbo.Split(@String nvarchar(4000), @Delimiter char(1))
RETURNS @Results TABLE (Items nvarchar(4000))
AS
BEGIN
DECLARE @INDEX INT
DECLARE @SLICE nvarchar(4000)
-- HAVE TO SET TO 1 SO IT DOESNT EQUAL Z
--     ERO FIRST TIME IN LOOP
SELECT @INDEX = 1
WHILE @INDEX !=0
BEGIN
-- GET THE INDEX OF THE FIRST OCCURENCE OF THE SPLIT CHARACTER
SELECT @INDEX = CHARINDEX(@Delimiter,@STRING)
-- NOW PUSH EVERYTHING TO THE LEFT OF IT INTO THE SLICE VARIABLE
IF @INDEX !=0
SELECT @SLICE = LEFT(@STRING,@INDEX - 1)
ELSE
SELECT @SLICE = @STRING
-- PUT THE ITEM INTO THE RESULTS SET
INSERT INTO @Results(Items) VALUES(@SLICE)
-- CHOP THE ITEM REMOVED OFF THE MAIN STRING
SELECT @STRING = RIGHT(@STRING,LEN(@STRING) - @INDEX)
-- BREAK OUT IF WE ARE DONE
IF LEN(@STRING) = 0 BREAK
END
RETURN
END



*/

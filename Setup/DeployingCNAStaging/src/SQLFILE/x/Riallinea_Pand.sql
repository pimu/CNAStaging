
begin
--declare @nGiorni int = 5
declare @cprov as varchar(2);
declare @cALFA as varchar(2);
declare @cSql as varchar(MAX);
declare @cDB as varchar(200);
declare @cGG as varchar(200);

set @cALFA  = 'PA';
set @cprov= right(db_name(),2);
set @cALFA= case when db_name() like '%Prod%' then 'PP' else 'PA' end  ;
set @cDB = 'md_' + @cALFA + @cprov;
set @cGG = cast(@nGiorni as varchar(200));

print ' ----------------------------------------------------- ';
print ' [db='+ DB_NAME() +'][md='+  @cDB +'][gg='+ @cGG +']';

set @cSql ='
with aa  as (
	select 
	log_id	,log_date	,log_context	,log_messages	,severity	,log_desc
	from sixdb1.##DB##.neb.integration_service_log nl
	where log_date > getdate()- ##GG##
) , ab as (
	select  aa.log_id,	aa.log_date	,aa.log_messages	,aa.severity	,aa.log_desc
	, left(	cast (log_context as varchar(8000))	,1640) as l640log_context
	, ActionXml.value(''(/blob/ente/cod/text())[1]'',''nvarchar(max)'') AS CODICE_xml
	, ActionXml.value(''(/blob/pers/codice/text())[1]'',''nvarchar(max)'') AS CODICEP_xml
	, ActionXml.value(''(/blob/oggetto/OID/text())[1]'',''int'') AS oid_xml
	from aa 
	CROSS APPLY(SELECT CAST(REPLACE(aa.log_context,''encoding="UTF-8"'',''encoding="UTF-16"'') AS XML) ActionXml) A
 ), bb as (
select  ab.*, isnull(isnull(ente.cod,persona.CODICE),isnull(Codice_xml,CODICEP_xml)) as Cod  from  ab 
	left join  sixdb1.##DB##.dbo.ente on ab.oid_xml = ente.oid
	left join sixdb1.##DB##.dbo.persona on ab.oid_xml = persona.oid
  where l640log_context like ''%blob%'' --and log_desc  like ''%NullPointer%'' 
 )
--select * from bb   order by 1 desc;
update anagrafiche_id set nome=nome where codice in (select distinct cod collate Latin1_General_CI_AS   from bb);


';

set @cSql = replace(@cSql,'##DB##', @cDB);
set @cSql = replace(@cSql,'##GG##', @cGG );

--print @cSql; 
exec (@cSql);

end;
go
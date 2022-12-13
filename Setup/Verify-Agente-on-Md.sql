declare @qdb varchar(256)=''

declare @dbmatch varchar(16) = case when @@SERVERNAME = 'SIAERDBPAND' then 'Pand%' when @@SERVERNAME = 'SIXDB1' then 'MD%' else '' end;
declare @statusdefault varchar(16) = case when @@SERVERNAME = 'SIAERDBPAND' then 'Unknown' when @@SERVERNAME = 'SIXDB1' then 'Disabled' else '' end;

declare @T table (db varchar(64), [Agente in spGetNextBatchForSubscription] int, [Agente in ops_log_all] int, [Agente in ops_log_all_old] int)

select @qdb = MIN(name) from sys.databases where name > @qdb and database_id > 6  and [state]=0 and name like @dbmatch 

while (@qdb is not null)
begin

exec ('
print (''' + @qdb + ''' + '' is current db'')
')

insert into @T
exec ('
use ' + @qdb + '

select ''' + @qdb + ''' as db, 
(select case when definition like ''%o.agente%'' then 1 else 0 end as [Agente present in spGetNextBatchForSubscription] from sys.procedures p inner join sys.sql_modules m on p.object_id=m.object_id where p.name = ''spGetNextBatchForSubscription'') [Agente in spGetNextBatchForSubscription] 
,
(select count(*) as [Agente present in ops_log_all] from sys.columns where object_name(object_id) = ''ops_log_all'' and name=''agente'' ) [Agente in ops_log_all] 
,
(select count(*) as [Agente present in ops_log_all_old] from sys.columns where object_name(object_id) = ''ops_log_all_old'' and name=''agente'') [Agente in ops_log_all_old] 
')

select @qdb = MIN(name) from sys.databases where name > @qdb and database_id > 6  and [state]=0 and name like @dbmatch 
end;

With X as (
select case 
	when [Agente in spGetNextBatchForSubscription] <> [Agente in ops_log_all] or [Agente in spGetNextBatchForSubscription] <> [Agente in ops_log_all_old] then 'Pay attention!!' 
	when [Agente in spGetNextBatchForSubscription] = 1 and [Agente in ops_log_all] = 1 and [Agente in ops_log_all_old] = 1 then 'Enabled' 	
	when [Agente in spGetNextBatchForSubscription] = 0 and [Agente in ops_log_all] = 0 and [Agente in ops_log_all_old] = 0 then 'Disabled' 	
	else 'Unknown' end as [status about agente], * 
from @T
) select * from X where [status about agente] <> @statusdefault 
order by db

-- esempio: repair ops_log_all_old di PandoraAlfa60GA
--use PandoraAlfa60GA
--if (not exists(select OBJECT_NAME(object_id), * from PandoraAlfa60GA.sys.all_columns where OBJECT_NAME(object_id) = 'ops_log_all_old' and name='agente')) 
--alter table obs.ops_log_all_old add agente varchar(60);

-- esempio: repair ops_log_all_old di MD_PA45 
--use MD_PA45
--if (not exists(select OBJECT_NAME(object_id), * from MD_PA45.sys.all_columns where OBJECT_NAME(object_id) = 'ops_log_all_old' and name='agente')) 
--alter table dbo.ops_log_all_old add agente varchar(60);

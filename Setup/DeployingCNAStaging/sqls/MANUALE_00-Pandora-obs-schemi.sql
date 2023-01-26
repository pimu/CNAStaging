
/*
	"PA12" = @{
	
		'provincia'			= "Frosinone"
		'typeofprovincia'	= "Alfa"
												sostituire  {observed.sqlschema} con obs
		'cod_provincia'		= "12"              sostituire  {cod_provincia}
		'dbtag'				= "PA12"            sostituire  {dbtag}
        'Pandora.dbtag'		= "Alfa12"
        'Pandora.Staging.dbtag' = 'PanA12'
		'tipologiaambiente'	= "ALFA"
		'tipologiaamblower'	= "alfa"

		'host'			= '\\broker2'
		'Pandora.host'			= '\\broker2'
        'observed.sqlschema'    = 'obs'

        'servicefolderdisk'		= 'C$'
		'localservicefolderdisk'= 'C:'

	}
	
--	{Pandora.stagingprefixtable}staging_pacchi  MD_PP60   MD_{dbtag}
*/


Use Pandora{typeofprovincia}{cod_provincia}
go


if (not(exists(select * from sys.schemas where name = '{observed.sqlschema}')))
	EXEC('CREATE SCHEMA [{observed.sqlschema}];');

GO
--- qui ci vuole abbastanza potere per farlo
if (not(exists(select * from sys.sql_logins where name = 'observeruser')))
	CREATE LOGIN [observeruser] WITH PASSWORD=N'userobserver', DEFAULT_DATABASE=[master], DEFAULT_LANGUAGE=[us_english], CHECK_EXPIRATION=OFF, CHECK_POLICY=OFF

if (not(exists(select * from sys.sysusers where name = 'observeruser')))
BEGIN
	CREATE USER [observeruser] FOR LOGIN [observeruser] WITH DEFAULT_SCHEMA=[dbo]
	ALTER ROLE [db_owner] ADD MEMBER [observeruser]
END
go

IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[{observed.sqlschema}].[spRegisterCurrentSubscriptionSend]') AND type in (N'P', N'PC'))
	DROP PROCEDURE [{observed.sqlschema}].[spRegisterCurrentSubscriptionSend]

IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[{observed.sqlschema}].[spRegisterCurrentSubscriptionClosed]') AND type in (N'P', N'PC'))
	DROP PROCEDURE [{observed.sqlschema}].[spRegisterCurrentSubscriptionClosed]

IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[{observed.sqlschema}].[spGetNextBatchForSubscription]') AND type in (N'P', N'PC'))
	DROP PROCEDURE [{observed.sqlschema}].[spGetNextBatchForSubscription]

IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[{observed.sqlschema}].[DF_subscription_date_cre]') AND type = 'D')
	BEGIN
	ALTER TABLE [{observed.sqlschema}].[subscription] DROP CONSTRAINT [DF_subscription_date_cre]
	END

IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[{observed.sqlschema}].[DF_subscription_update_date]') AND type = 'D')
	BEGIN
	ALTER TABLE [{observed.sqlschema}].[subscription] DROP CONSTRAINT [DF_subscription_update_date]
	END

IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[{observed.sqlschema}].[DF_subscription_is_ops_log_all]') AND type = 'D')
	BEGIN
	ALTER TABLE [{observed.sqlschema}].[subscription] DROP CONSTRAINT [DF_subscription_is_ops_log_all]
	END

IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[{observed.sqlschema}].[DF_ops_log_all_data_cre]') AND type = 'D')
	BEGIN
	ALTER TABLE [{observed.sqlschema}].[ops_log_all] DROP CONSTRAINT [DF_ops_log_all_data_cre]
	END

IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[{observed.sqlschema}].[DF__ops_log_a__statu__35DCF99B]') AND type = 'D')
	BEGIN
	ALTER TABLE [{observed.sqlschema}].[ops_log_all] DROP CONSTRAINT [DF__ops_log_a__statu__35DCF99B]
	END

IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[{observed.sqlschema}].[subscription]') AND type in (N'U'))
	DROP TABLE [{observed.sqlschema}].[subscription]

IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[{observed.sqlschema}].[subs_log_old]') AND type in (N'U'))
	DROP TABLE [{observed.sqlschema}].[subs_log_old]

IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[{observed.sqlschema}].[subs_log]') AND type in (N'U'))
DROP TABLE [{observed.sqlschema}].[subs_log]

IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[{observed.sqlschema}].[ops_log_all_old]') AND type in (N'U'))
DROP TABLE [{observed.sqlschema}].[ops_log_all_old]

IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[{observed.sqlschema}].[ops_log_all]') AND type in (N'U'))
	DROP TABLE [{observed.sqlschema}].[ops_log_all]
GO

CREATE TABLE [{observed.sqlschema}].[ops_log_all](
	[oid] [bigint] IDENTITY(1,1) NOT NULL,
	[table_name] [varchar](64) NOT NULL,
	[table_oid] [int] NOT NULL,
	[operation] [char](1) NOT NULL,
	[record_oid] [bigint] NULL,
	[record_pkey] [binary](12) NULL,
	[cols_upd] [varbinary](64) NULL,
	[status] [int] NOT NULL,
	[extra] [varchar](200) NULL,
	[data_cre] [datetime] NOT NULL,
	[data_sent] [datetime] NULL,
	[ente_oid] [bigint] NULL,
	[persona_oid] [bigint] NULL,
	[before_version] [binary](8) NULL,
 CONSTRAINT [PK_ops_log_all] PRIMARY KEY CLUSTERED 
(	[oid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

go
CREATE TABLE [{observed.sqlschema}].[ops_log_all_old](
	[oid] [bigint] NOT NULL,
	[table_name] [varchar](64) NOT NULL,
	[table_oid] [int] NOT NULL,
	[operation] [char](1) NOT NULL,
	[record_oid] [bigint] NULL,
	[record_pkey] [binary](12) NULL,
	[cols_upd] [varbinary](64) NULL,
	[status] [int] NOT NULL,
	[extra] [varchar](200) NULL,
	[data_cre] [datetime] NOT NULL,
	[data_sent] [datetime] NULL,
	[ente_oid] [bigint] NULL,
	[persona_oid] [bigint] NULL,
	[before_version] [binary](8) NULL
) ON [PRIMARY]

go
CREATE TABLE [{observed.sqlschema}].[subs_log](
	[oid] [bigint] IDENTITY(1,1) NOT NULL,
	[subscription] [bigint] NOT NULL,
	[low_oid] [bigint] NOT NULL,
	[high_oid] [bigint] NOT NULL,
	[status] [int] NOT NULL,
	[date_sent] [datetime] NOT NULL,
	[date_closed] [datetime] NULL,
	[peer_date] [datetime] NULL,
 CONSTRAINT [PK_subscription_log] PRIMARY KEY CLUSTERED 
(	[oid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

go
CREATE TABLE [{observed.sqlschema}].[subs_log_old](
	[oid] [bigint] NOT NULL,
	[subscription] [bigint] NOT NULL,
	[low_oid] [bigint] NOT NULL,
	[high_oid] [bigint] NOT NULL,
	[status] [int] NOT NULL,
	[date_sent] [datetime] NOT NULL,
	[date_closed] [datetime] NULL,
	[peer_date] [datetime] NULL
) ON [PRIMARY]

go
CREATE TABLE [{observed.sqlschema}].[subscription](
	[oid] [bigint] IDENTITY(1,1) NOT NULL,
	[name] [varchar](32) NOT NULL,
	[description] [varchar](128) NOT NULL,
	[batch_size] [int] NOT NULL,
	[subs_log_last_oid] [bigint] NOT NULL,
	[ops_log_last_oid] [bigint] NOT NULL,
	[ops_log_sent_oid] [bigint] NOT NULL,
	[is_ops_log_all] [bit] NOT NULL,
	[date_cre] [datetime] NOT NULL,
	[date_upd] [datetime] NOT NULL,
 CONSTRAINT [PK_subscription_def] PRIMARY KEY CLUSTERED 
(	[oid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
go

ALTER TABLE [{observed.sqlschema}].[ops_log_all] ADD agente varchar(64)
GO

ALTER TABLE [{observed.sqlschema}].[ops_log_all] ADD  DEFAULT ((0)) FOR [status]
ALTER TABLE [{observed.sqlschema}].[ops_log_all] ADD  CONSTRAINT [DF_ops_log_all_data_cre]  DEFAULT (getdate()) FOR [data_cre]
ALTER TABLE [{observed.sqlschema}].[subscription] ADD  CONSTRAINT [DF_subscription_is_ops_log_all]  DEFAULT ((0)) FOR [is_ops_log_all]
ALTER TABLE [{observed.sqlschema}].[subscription] ADD  CONSTRAINT [DF_subscription_update_date]  DEFAULT (getdate()) FOR [date_cre]
ALTER TABLE [{observed.sqlschema}].[subscription] ADD  CONSTRAINT [DF_subscription_date_cre]  DEFAULT (getdate()) FOR [date_upd]
GO

ALTER TABLE [{observed.sqlschema}].[ops_log_all] ADD agente varchar(64)
GO
ALTER TABLE [{observed.sqlschema}].[ops_log_all_old] ADD agente varchar(64)
GO

CREATE procedure [{observed.sqlschema}].[spGetNextBatchForSubscription] 
  -- Add the parameters for the stored procedure here
       @subs_name varchar(32),
       @last_oid bigint = 0
AS
begin
       -- SET NOCOUNT ON added to prevent extra result sets from
       -- interfering with SELECT statements.
       set nocount on;

    -- Insert statements for procedure here
    declare @subs_oid bigint
    declare @ops_log_last_oid bigint
    declare @subs_log_last_oid bigint
    declare @is_ops_log_all bit
    declare @batch_size int
    select @batch_size = s.batch_size
             , @subs_oid = s.oid
             , @is_ops_log_all = s.is_ops_log_all
             , @ops_log_last_oid = s.ops_log_last_oid
             , @subs_log_last_oid = s.subs_log_last_oid
    from subscription s
    where name = @subs_name
   
    if @@ROWCOUNT = 1
       begin
             if @last_oid is not null and @last_oid > 0
                    select @ops_log_last_oid = @last_oid
               

             if @is_ops_log_all = 1
             begin
                    select top (@batch_size)
                           o.oid
                           , o.table_name
                           , o.table_oid
                           , o.operation
                           , o.record_oid
                           , o.record_pkey
                           , o.cols_upd
                           , o.extra
                           , o.ente_oid
                           , o.persona_oid
                           , o.before_version
                           , o.agente
                    from ops_log_all o
                    where o.oid > @ops_log_last_oid
                    order by oid asc
             end
             else
             begin
                    select top (@batch_size)
                           o.oid
                           , o.table_name
                           , o.table_oid
                           , o.operation
                           , o.record_oid
                           , o.record_pkey
                           , o.cols_upd
                           , o.extra
                           , null as ente_oid
                           , null as persona_oid
                           , null as before_version
                    from ops_log o
                    where o.oid > @ops_log_last_oid
                    order by oid asc
             end
    end
end

GO




CREATE procedure [{observed.sqlschema}].[spRegisterCurrentSubscriptionClosed] 
	@subs_name varchar(32) = '', 
	@log_oid bigint = 0,
	@peer_date datetime,
	@status int =2
as
begin
	set nocount on;
	declare @result int = 0

	update subscription
	set date_upd = getdate()
		, ops_log_last_oid = l.high_oid
		, subs_log_last_oid = l.oid
	from subs_log l
	where l.oid = @log_oid
	and l.subscription = subscription.oid
	and name = @subs_name

    if @@ROWCOUNT = 1
    begin
    
		update subs_log
		set date_closed = getdate(), status = @status, peer_date = @peer_date
		where oid = @log_oid
		
		set @result = @@ROWCOUNT
	end
	
	select @result
end
GO

CREATE procedure [{observed.sqlschema}].[spRegisterCurrentSubscriptionSend] 
	@subs_name varchar(32), 
	@low_oid bigint = 0,
	@high_oid bigint = 0
as
begin

	set nocount on;

	insert into subs_log ([subscription], [low_oid], [high_oid], [status], [date_sent])
	select s.oid, @low_oid, @high_oid, 0, getdate()
	from subscription s
    where s.name = @subs_name;
	
	select cast(scope_identity() AS bigint) as oid
end

go

IF  NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[{observed.sqlschema}].[Md_Properties]') AND type in (N'U'))
	CREATE TABLE [{observed.sqlschema}].[Md_Properties](
	[Provincia] [tinyint] NOT NULL,
	[Ambiente] [nchar](4) NOT NULL,
	[CragProv] [varchar](16) NOT NULL,
	[GolemUser] [varchar](50) NOT NULL,
	[GolemDb] [varchar](256) NULL,
	[TipoMd] [varchar](16) NULL,
	[Seroff] [bit] NULL,
	[Architettura] [varchar](50) NULL,
	[ServizioCompPEC] [bit] NULL,
 	CONSTRAINT [PK_MD_PROPERTIES] PRIMARY KEY CLUSTERED 
	(
	[Provincia] ASC
	)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
	) ON [PRIMARY]
GO



delete from [{observed.sqlschema}].Md_Properties;
GO
ALTER TABLE [{observed.sqlschema}].[Md_Properties] DROP CONSTRAINT DF_Md_Properties_GolemUser;
GO
ALTER TABLE [{observed.sqlschema}].[Md_Properties] ADD  CONSTRAINT [DF_Md_Properties_GolemUser] DEFAULT ('Golem2MdUpdate') FOR [GolemUser];
GO

declare @CodProv varchar(2) = '{cod_provincia}';
declare @Ambiente nvarchar(4) = N'{tipologiaambiente}';

INSERT [{observed.sqlschema}].[Md_Properties] ([Provincia], [Ambiente], [CragProv], [GolemUser], [GolemDb], [TipoMd], [Seroff], [Architettura], [ServizioCompPEC]) 
VALUES (@CodProv, @Ambiente, N'000', N'Golem2MdUpdate', N'SIG063::MRS$'+ @Ambiente + '_'+ @CodProv + '$DB:DBDIST.RDB', N'full', 0, N'Completo', NULL)

declare @nomeStaging varchar(16) = 'StagingPan' + substring(@Ambiente,1,1) + @CodProv;   -- es.'StagingPanA10'
declare @descrStaging varchar(30);
select @descrStaging =
	case when @Ambiente='PROD' then 'CNAStaging su \\broker1 (PagheMd,Pandora, ...)'
    else 'CNAStaging su \\broker2 (PagheMd,Pandora, ...)'
    end;
if (not(exists(select * from [{observed.sqlschema}].subscription where name=(@nomeStaging))))   
	insert into [{observed.sqlschema}].subscription 
	(name,description,batch_size,subs_log_last_oid,ops_log_last_oid,ops_log_sent_oid,is_ops_log_all) 
	select @nomeStaging,@descrStaging,1,0,coalesce(cast((select MAX(oid) from [{observed.sqlschema}].ops_log_all) as varchar(12)),0),0,1 


select * from [{observed.sqlschema}].subscription
--- fine Roba Pietro/Agnese  (eseguita su PandoraProd10_LauraC)
 
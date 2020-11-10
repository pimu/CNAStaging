---- su AssociativiTest
--USE [PandoraAlfa10_Agnese]
--GO

USE [PandoraAlfa10]
GO

CREATE SCHEMA [obs];
GO

if (not(exists(select * from sys.sql_logins where name = 'observeruser')))
CREATE LOGIN [observeruser] WITH PASSWORD=N'userobserver', DEFAULT_DATABASE=[master], DEFAULT_LANGUAGE=[us_english], CHECK_EXPIRATION=OFF, CHECK_POLICY=OFF
GO


if (not(exists(select * from sys.sysusers where name = 'observeruser')))
BEGIN

CREATE USER [observeruser] FOR LOGIN [observeruser] WITH DEFAULT_SCHEMA=[dbo]

ALTER ROLE [db_owner] ADD MEMBER [observeruser]

END


--if(not(exists(select * from sys.schemas where name='obs')))



begin transaction


/****** Object:  StoredProcedure [obs].[spRegisterCurrentSubscriptionSend]    Script Date: 27/01/2020 18:42:05 ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[obs].[spRegisterCurrentSubscriptionSend]') AND type in (N'P', N'PC'))
DROP PROCEDURE [obs].[spRegisterCurrentSubscriptionSend]
GO
/****** Object:  StoredProcedure [obs].[spRegisterCurrentSubscriptionClosed]    Script Date: 27/01/2020 18:42:05 ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[obs].[spRegisterCurrentSubscriptionClosed]') AND type in (N'P', N'PC'))
DROP PROCEDURE [obs].[spRegisterCurrentSubscriptionClosed]
GO
/****** Object:  StoredProcedure [obs].[spGetNextBatchForSubscription]    Script Date: 27/01/2020 18:42:05 ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[obs].[spGetNextBatchForSubscription]') AND type in (N'P', N'PC'))
DROP PROCEDURE [obs].[spGetNextBatchForSubscription]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[obs].[DF_subscription_date_cre]') AND type = 'D')
BEGIN
ALTER TABLE [obs].[subscription] DROP CONSTRAINT [DF_subscription_date_cre]
END
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[obs].[DF_subscription_update_date]') AND type = 'D')
BEGIN
ALTER TABLE [obs].[subscription] DROP CONSTRAINT [DF_subscription_update_date]
END
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[obs].[DF_subscription_is_ops_log_all]') AND type = 'D')
BEGIN
ALTER TABLE [obs].[subscription] DROP CONSTRAINT [DF_subscription_is_ops_log_all]
END
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[obs].[DF_ops_log_all_data_cre]') AND type = 'D')
BEGIN
ALTER TABLE [obs].[ops_log_all] DROP CONSTRAINT [DF_ops_log_all_data_cre]
END
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[obs].[DF__ops_log_a__statu__35DCF99B]') AND type = 'D')
BEGIN
ALTER TABLE [obs].[ops_log_all] DROP CONSTRAINT [DF__ops_log_a__statu__35DCF99B]
END
GO
/****** Object:  Table [obs].[subscription]    Script Date: 27/01/2020 18:42:05 ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[obs].[subscription]') AND type in (N'U'))
DROP TABLE [obs].[subscription]
GO
/****** Object:  Table [obs].[subs_log_old]    Script Date: 27/01/2020 18:42:05 ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[obs].[subs_log_old]') AND type in (N'U'))
DROP TABLE [obs].[subs_log_old]
GO
/****** Object:  Table [obs].[subs_log]    Script Date: 27/01/2020 18:42:05 ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[obs].[subs_log]') AND type in (N'U'))
DROP TABLE [obs].[subs_log]
GO
/****** Object:  Table [obs].[ops_log_all_old]    Script Date: 27/01/2020 18:42:05 ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[obs].[ops_log_all_old]') AND type in (N'U'))
DROP TABLE [obs].[ops_log_all_old]
GO
/****** Object:  Table [obs].[ops_log_all]    Script Date: 27/01/2020 18:42:05 ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[obs].[ops_log_all]') AND type in (N'U'))
DROP TABLE [obs].[ops_log_all]
GO
/****** Object:  Table [obs].[ops_log_all]    Script Date: 27/01/2020 18:42:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [obs].[ops_log_all](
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
(
	[oid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [obs].[ops_log_all_old]    Script Date: 27/01/2020 18:42:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [obs].[ops_log_all_old](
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
GO
/****** Object:  Table [obs].[subs_log]    Script Date: 27/01/2020 18:42:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [obs].[subs_log](
	[oid] [bigint] IDENTITY(1,1) NOT NULL,
	[subscription] [bigint] NOT NULL,
	[low_oid] [bigint] NOT NULL,
	[high_oid] [bigint] NOT NULL,
	[status] [int] NOT NULL,
	[date_sent] [datetime] NOT NULL,
	[date_closed] [datetime] NULL,
	[peer_date] [datetime] NULL,
 CONSTRAINT [PK_subscription_log] PRIMARY KEY CLUSTERED 
(
	[oid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [obs].[subs_log_old]    Script Date: 27/01/2020 18:42:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [obs].[subs_log_old](
	[oid] [bigint] NOT NULL,
	[subscription] [bigint] NOT NULL,
	[low_oid] [bigint] NOT NULL,
	[high_oid] [bigint] NOT NULL,
	[status] [int] NOT NULL,
	[date_sent] [datetime] NOT NULL,
	[date_closed] [datetime] NULL,
	[peer_date] [datetime] NULL
) ON [PRIMARY]
GO
/****** Object:  Table [obs].[subscription]    Script Date: 27/01/2020 18:42:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [obs].[subscription](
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
(
	[oid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [obs].[ops_log_all] ADD  DEFAULT ((0)) FOR [status]
GO
ALTER TABLE [obs].[ops_log_all] ADD  CONSTRAINT [DF_ops_log_all_data_cre]  DEFAULT (getdate()) FOR [data_cre]
GO
ALTER TABLE [obs].[subscription] ADD  CONSTRAINT [DF_subscription_is_ops_log_all]  DEFAULT ((0)) FOR [is_ops_log_all]
GO
ALTER TABLE [obs].[subscription] ADD  CONSTRAINT [DF_subscription_update_date]  DEFAULT (getdate()) FOR [date_cre]
GO
ALTER TABLE [obs].[subscription] ADD  CONSTRAINT [DF_subscription_date_cre]  DEFAULT (getdate()) FOR [date_upd]
GO
/****** Object:  StoredProcedure [obs].[spGetNextBatchForSubscription]    Script Date: 27/01/2020 18:42:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE procedure [obs].[spGetNextBatchForSubscription] 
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
/****** Object:  StoredProcedure [obs].[spRegisterCurrentSubscriptionClosed]    Script Date: 27/01/2020 18:42:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE procedure [obs].[spRegisterCurrentSubscriptionClosed] 
	-- Add the parameters for the stored procedure here
	@subs_name varchar(32) = '', 
	@log_oid bigint = 0,
	@peer_date datetime,
	@status int =2
as
begin
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	set nocount on;

	declare @result int = 0

    -- Insert statements for procedure here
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
/****** Object:  StoredProcedure [obs].[spRegisterCurrentSubscriptionSend]    Script Date: 27/01/2020 18:42:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE procedure [obs].[spRegisterCurrentSubscriptionSend] 
	-- Add the parameters for the stored procedure here
	@subs_name varchar(32), 
	@low_oid bigint = 0,
	@high_oid bigint = 0
as
begin
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	set nocount on;

    -- Insert statements for procedure here
	insert into subs_log ([subscription], [low_oid], [high_oid], [status], [date_sent])
	select s.oid, @low_oid, @high_oid, 0, getdate()
	from subscription s
    where s.name = @subs_name;
	
	select cast(scope_identity() AS bigint) as oid
end
GO


--rollback transaction
commit transaction


begin transaction

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON

GO
CREATE TABLE [obs].[Md_Properties](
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

INSERT [obs].[Md_Properties] ([Provincia], [Ambiente], [CragProv], [GolemUser], [GolemDb], [TipoMd], [Seroff], [Architettura], [ServizioCompPEC]) VALUES (10, N'ALFA', N'000', N'Golem2MdUpdate', N'SIG063::MRS$PROD_10$DB:DBDIST.RDB', N'full', 0, N'Completo', NULL)
GO
ALTER TABLE [obs].[Md_Properties] ADD  CONSTRAINT [DF_Md_Properties_GolemUser]  DEFAULT ('Golem2MdUpdate') FOR [GolemUser]
GO

commit transaction


---- su AssociativiTest
--USE [PandoraAlfa10_Agnese]
--GO

USE [PandoraAlfa10]
GO

select * from obs.subscription

--if (not(exists(select * from subscription where name=('Staging'+substring(db_name(),4,4)))))
if (not(exists(select * from obs.subscription where name=('StagingPanA10'))))

insert into obs.subscription (
name,description,batch_size,subs_log_last_oid,ops_log_last_oid,ops_log_sent_oid,is_ops_log_all
) 
select 'StagingPanA10','CNAStaging su \\broker2 (PagheMd,Pandora, ...)',1,0,
coalesce(cast((select MAX(oid) from obs.ops_log_all) as varchar(12)),0),0,1 

select * from obs.subscription



USE [{MD.dbname}]
GO


------------ attenzione alle modifiche per province 60,62,81 Ancona, Pesaro, la spezia

/****** Object:  StoredProcedure [dbo].[spGetNextBatchForSubscription]    Script Date: 21/02/2022 11:37:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
ALTER procedure [dbo].[spGetNextBatchForSubscription] 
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

go
-- persona, dati_indirizzo da trattare 

/****** Object:  Trigger [dbo].[PERSONA_2Golem_iud_trg]    Script Date: 15/02/2022 19:11:02 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
ALTER trigger [dbo].[PERSONA_2Golem_iud_trg] on [dbo].[PERSONA] after insert, update, delete 
as
begin
  SET NOCOUNT ON;
  declare @table_name nvarchar(64);
  declare @op char(1);
  declare @ci int;
  declare @cd int;
  declare @ambi nchar(4);
  declare @prov tinyint;
  declare @oidTable int;
  declare @golemUser varchar(50);

  set @oidTable = 134431616;
  set @table_name = 'PERSONA';
  select top 1 @ambi=Ambiente, @prov=Provincia, @golemUser=GolemUser from Md_Properties;
  
  select @ci = count(*) from inserted;
  select @cd = count(*) from deleted;
  
  -- Inserisco tutte le operazioni in ops_log_all
  if(@ci = @cd)
    begin -- UPDATE
      -- Inserisco i dati nel Log
      insert into ops_log_all(agente,table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid, before_version)
      select i.user_upd,@table_name, @oidTable, 'U', i.OID, i.PKEY, COLUMNS_UPDATED(), 0, getdate(), NULL, i.Oid, cast(d.VERSION as binary(8))
      from inserted i inner join deleted d on i.OID = d.OID;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into ops_log_all(agente,table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid)
      select i.user_upd,@table_name, @oidTable, 'D', i.OID, i.PKEY, null, 0, getdate(), NULL, i.Oid
      from deleted i;
    end;
  else if(@cd = 0)
    begin -- INSERT
      -- Calcolo le PKEY per le righe inserite
      update PERSONA set PKEY=dbo.CreatePkey(@oidTable, @prov, @ambi, OID) where OID in 
        (
			select inserted.OID 
			from inserted 
			where (PKEY = 0x00) or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
		);
      -- Inserisco i dati nel Log
      insert into ops_log_all(agente,table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      select i.user_upd,@table_name, @oidTable, 'I', i.OID, 
      case when (i.PKEY = 0x00)  or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
      then dbo.CreatePkey(@oidTable, @prov, @ambi, i.OID) else i.PKEY end, null, 0
             , getdate(), NULL, i.Oid
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
  if(@ci = @cd)
    begin -- UPDATE
      -- Inserisco i dati nel Log
       insert into ops_log(table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status)
       select @table_name, @oidTable, 'U', OID, PKEY, COLUMNS_UPDATED(), 0
      from inserted;
    end;
  else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into ops_log(table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status)
      select @table_name, @oidTable, 'D', OID, PKEY, null, 0
      from deleted;
    end;
  else if(@cd = 0)
    begin -- INSERT
      -- Calcolo le PKEY per le righe inserite
      update PERSONA set PKEY=dbo.CreatePkey(@oidTable, @prov, @ambi, OID) 
      where OID in (select inserted.OID from inserted 
      where ((PKEY = 0x00) or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000') ));
      -- Inserisco i dati nel Log
      insert into ops_log(table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status)
      select @table_name, @oidTable, 'I', OID, 
      case when (PKEY = 0x00) or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
      then dbo.CreatePkey(@oidTable, @prov, @ambi, OID) else PKEY end, null, 0
      from inserted;
    end;
end;


/****** Object:  Trigger [dbo].[DATI_INDIRIZZO_2Golem_iud_trg]    Script Date: 15/02/2022 19:11:54 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
ALTER trigger [dbo].[DATI_INDIRIZZO_2Golem_iud_trg] on [dbo].[DATI_INDIRIZZO] after insert, update, delete 
as
begin
  SET NOCOUNT ON;
  declare @table_name nvarchar(64);
  declare @op char(1);
  declare @ci int;
  declare @cd int;
  declare @ambi nchar(4);
  declare @prov tinyint;
  declare @oidTable int;
  declare @golemUser varchar(50);

  set @oidTable = 139766656;
  set @table_name = 'DATI_INDIRIZZO';
  select top 1 @ambi=Ambiente, @prov=Provincia, @golemUser=GolemUser from Md_Properties;
  
  select @ci = count(*) from inserted;
  select @cd = count(*) from deleted;
  
  -- Inserisco tutte le operazioni in ops_log_all
  if(@ci = @cd)
    begin -- UPDATE
      -- Inserisco i dati nel Log
      insert into ops_log_all(agente,table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid, before_version)
      select i.user_upd,@table_name, @oidTable, 'U', i.OID, i.PKEY, COLUMNS_UPDATED(), 0, getdate(), NULL, i.PERSONA, cast(d.VERSION as binary(8))
      from inserted i inner join deleted d on i.OID = d.OID;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into ops_log_all(agente,table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid)
      select i.user_upd,@table_name, @oidTable, 'D', i.OID, i.PKEY, null, 0, getdate(), NULL, i.PERSONA
      from deleted i;
    end;
  else if(@cd = 0)
    begin -- INSERT
      -- Calcolo le PKEY per le righe inserite
      update DATI_INDIRIZZO set PKEY=dbo.CreatePkey(@oidTable, @prov, @ambi, OID) where OID in 
        (
			select inserted.OID 
			from inserted 
			where (PKEY = 0x00) or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
		);
      -- Inserisco i dati nel Log
      insert into ops_log_all(agente,table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      select i.user_upd,@table_name, @oidTable, 'I', i.OID, 
      case when (i.PKEY = 0x00)  or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
      then dbo.CreatePkey(@oidTable, @prov, @ambi, i.OID) else i.PKEY end, null, 0
             , getdate(), NULL, i.PERSONA
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
  if(@ci = @cd)
    begin -- UPDATE
      -- Inserisco i dati nel Log
       insert into ops_log(table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status)
       select @table_name, @oidTable, 'U', OID, PKEY, COLUMNS_UPDATED(), 0
      from inserted;
    end;
  else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into ops_log(table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status)
      select @table_name, @oidTable, 'D', OID, PKEY, null, 0
      from deleted;
    end;
  else if(@cd = 0)
    begin -- INSERT
      -- Calcolo le PKEY per le righe inserite
      update DATI_INDIRIZZO set PKEY=dbo.CreatePkey(@oidTable, @prov, @ambi, OID) 
      where OID in (select inserted.OID from inserted 
      where ((PKEY = 0x00) or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000') ));
      -- Inserisco i dati nel Log
      insert into ops_log(table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status)
      select @table_name, @oidTable, 'I', OID, 
      case when (PKEY = 0x00) or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
      then dbo.CreatePkey(@oidTable, @prov, @ambi, OID) else PKEY end, null, 0
      from inserted;
    end;
end;


/****** Object:  Trigger [dbo].[PEC_2Golem_iud_trg]    Script Date: 21/02/2022 16:11:30 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
ALTER trigger [dbo].[PEC_2Golem_iud_trg] on [dbo].[PEC] after insert, update, delete 
as
begin
  SET NOCOUNT ON;
  declare @table_name nvarchar(64);
  declare @op char(1);
  declare @ci int;
  declare @cd int;
  declare @ambi nchar(4);
  declare @prov tinyint;
  declare @oidTable int;
  declare @golemUser varchar(50);

  set @oidTable = 140428928;
  set @table_name = 'PEC';
  select top 1 @ambi=Ambiente, @prov=Provincia, @golemUser=GolemUser from Md_Properties;
  
  select @ci = count(*) from inserted;
  select @cd = count(*) from deleted;
  
  -- Inserisco tutte le operazioni in ops_log_all
  if(@ci = @cd)
    begin -- UPDATE
      -- Inserisco i dati nel Log
      insert into ops_log_all(agente,table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid, before_version)
      select i.user_upd, @table_name, @oidTable, 'U', i.OID, i.PKEY, COLUMNS_UPDATED(), 0, getdate(), i.ENTE, NULL, cast(d.VERSION as binary(8))
      from inserted i inner join deleted d on i.OID = d.OID;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into ops_log_all(agente,table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid)
      select i.user_upd, @table_name, @oidTable, 'D', i.OID, i.PKEY, null, 0, getdate(), i.ENTE, NULL
      from deleted i;
    end;
  else if(@cd = 0)
    begin -- INSERT
      -- Calcolo le PKEY per le righe inserite
      update PEC set PKEY=dbo.CreatePkey(@oidTable, @prov, @ambi, OID) where OID in 
        (
			select inserted.OID 
			from inserted 
			where (PKEY = 0x00) or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
		);
      -- Inserisco i dati nel Log
      insert into ops_log_all(agente,table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      select i.user_upd,@table_name, @oidTable, 'I', i.OID, 
      case when (i.PKEY = 0x00)  or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
      then dbo.CreatePkey(@oidTable, @prov, @ambi, i.OID) else i.PKEY end, null, 0
             , getdate(), i.ENTE, NULL
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
  if(@ci = @cd)
    begin -- UPDATE
      -- Inserisco i dati nel Log
       insert into ops_log(table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status)
       select @table_name, @oidTable, 'U', OID, PKEY, COLUMNS_UPDATED(), 0
      from inserted;
    end;
  else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into ops_log(table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status)
      select @table_name, @oidTable, 'D', OID, PKEY, null, 0
      from deleted;
    end;
  else if(@cd = 0)
    begin -- INSERT
      -- Calcolo le PKEY per le righe inserite
      update PEC set PKEY=dbo.CreatePkey(@oidTable, @prov, @ambi, OID) 
      where OID in (select inserted.OID from inserted 
      where ((PKEY = 0x00) or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000') ));
      -- Inserisco i dati nel Log
      insert into ops_log(table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status)
      select @table_name, @oidTable, 'I', OID, 
      case when (PKEY = 0x00) or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
      then dbo.CreatePkey(@oidTable, @prov, @ambi, OID) else PKEY end, null, 0
      from inserted;
    end;
end;
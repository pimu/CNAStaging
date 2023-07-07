


USE [{MD.dbname}]
GO


------------- attenzione, mancano 2 trigger all'appello !!!!!!!!!!!!!!!!!!!!!!!!!!

------------ attenzione alle modifiche per province 60,62,81 Ancona, Pesaro, la spezia

-- persona, dati_indirizzo da trattare 
 

GO
/****** Object:  Trigger [dbo].[PERSONA_2Golem_iud_trg]    Script Date: 18/11/2021 17:10:30 USE [MD_PA60]******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--drop trigger [dbo].[PERSONA_2Golem_iud_trg] 
go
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

    DECLARE @Cinfo VARBINARY(128)  
      SELECT @Cinfo = Context_Info()  
      IF @Cinfo = 0x66666  
            RETURN 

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
      select i.user_upd, @table_name, @oidTable, 'U', i.OID, i.PKEY, COLUMNS_UPDATED(), 0, getdate(), NULL, i.Oid, cast(d.VERSION as binary(8))
      from inserted i inner join deleted d on i.OID = d.OID;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into ops_log_all(agente,table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid)
      select  i.user_upd, @table_name, @oidTable, 'D', i.OID, i.PKEY, null, 0, getdate(), NULL, i.Oid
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
      select  i.user_upd, @table_name, @oidTable, 'I', i.OID, 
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




GO
/****** Object:  Trigger [dbo].[DATI_INDIRIZZO_2Golem_iud_trg]    Script Date: 18/11/2021 17:11:18USE [MD_PA60] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--drop trigger [dbo].[DATI_INDIRIZZO_2Golem_iud_trg] 
go
CREATE trigger [dbo].[DATI_INDIRIZZO_2Golem_iud_trg] on [dbo].[DATI_INDIRIZZO] after insert, update, delete 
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

    DECLARE @Cinfo VARBINARY(128)  
      SELECT @Cinfo = Context_Info()  
      IF @Cinfo = 0x66666  
            RETURN 

  set @oidTable = 139627264;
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
      select  i.user_upd,@table_name, @oidTable, 'U', i.OID, i.PKEY, COLUMNS_UPDATED(), 0, getdate(), NULL, i.PERSONA, cast(d.VERSION as binary(8))
      from inserted i inner join deleted d on i.OID = d.OID;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into ops_log_all(agente,table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid)
      select  i.user_upd,@table_name, @oidTable, 'D', i.OID, i.PKEY, null, 0, getdate(), NULL, i.PERSONA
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
      select  i.user_upd, @table_name, @oidTable, 'I', i.OID, 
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

go


ALTER TABLE [dbo].[DIPENDENTE] DISABLE TRIGGER [DIPENDENTE_2Golem_iud_trg]
GO
ALTER TABLE [dbo].[PEC] DISABLE TRIGGER [PEC_2Golem_iud_trg]
GO
ALTER TABLE [dbo].[DATI_INDIRIZZO] DISABLE TRIGGER [DATI_INDIRIZZO_2Golem_iud_trg]
GO
ALTER TABLE [dbo].[PERSONA] DISABLE TRIGGER [PERSONA_2Golem_iud_trg]
GO
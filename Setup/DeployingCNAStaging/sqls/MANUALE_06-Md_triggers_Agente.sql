
USE [{MD.dbname}]
GO

--ParlaConMDSixtema

-- drop function Get_SeAgentPWCLIENT
CREATE  FUNCTION [dbo].Get_SeAgentPWClient (@agente varchar(64))  returns int
as   
begin 
  /*
  STAGINGMD DOPO ACQUISIZIONE DA MD: se AGENT è PWCLIENT mando la persona. se no nulla
  PANDORA: se esiste la persona la aggiorno, se non esiste la persona non la inserisco. mette agent PIPPO
  STAGING4PANDORA DOPO ACQUISIZIONE DA MD: se AGENT non è PIPPO mando la persona. se lo è nulla
  */
  declare @AgenteControllo varchar(32) ='ParlaConMDSixtema' 
  declare @AgenteControlloPec varchar(32) ='Clonatore' 
  declare @rv int =0

  if (@agente = @AgenteControllo or @agente = @AgenteControlloPec ) begin 
    set @rv=1;
  end;

  return  @rv 
end
go

ALTER TABLE dbo.[ops_log_all] ADD agente varchar(64)
GO

------------ attenzione alle modifiche per province 60,62,81 Ancona, Pesaro, la spezia

-- persona, dati_indirizzo e pec da trattare
 
 

/****** Object:  Trigger [dbo].[PERSONA_2Golem_iud_trg]    Script Date: 18/11/2021 14:22:46 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE trigger [dbo].[PERSONA_2Golem_iud_trg] on [dbo].[PERSONA] after insert, update, delete 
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
      select i.user_upd, @table_name, @oidTable, 'U', i.OID, i.PKEY, COLUMNS_UPDATED(), 0, getdate(), NULL, i.Oid, cast(d.VERSION as binary(8))
      from inserted i inner join deleted d on i.OID = d.OID;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into ops_log_all(agente,table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid)
      select i.user_upd, @table_name, @oidTable, 'D', i.OID, i.PKEY, null, 0, getdate(), NULL, i.Oid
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
      select i.user_upd, @table_name, @oidTable, 'I', i.OID, 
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

ALTER TABLE [dbo].[PERSONA] ENABLE TRIGGER [PERSONA_2Golem_iud_trg]
GO


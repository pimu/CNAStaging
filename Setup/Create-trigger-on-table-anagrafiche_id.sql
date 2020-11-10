USE [PandoraProd10]
GO

/****** Object:  Trigger [dbo].[anagrafiche_id_2Golem_iud_trg]    Script Date: 28/01/2020 17:46:26 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO




---- from
---- @codice_part ,@id_anagrafica numeric(12,0))
---- to
---- @OID int
---- e ritorno...
 
--CREATE  FUNCTION [dbo].[ToOID](@codice_part varchar(20),@id_anagrafica numeric(12,0))
--returns  int
--as
--begin
--return (cast(@codice_part as int)*1000000 + cast(@id_anagrafica as int))
--end
--GO

--CREATE  FUNCTION [dbo].[FromOIDTocodice_part](@OID int)
--returns  varchar(20)
--as begin
--	return cast(@OID/1000000 as varchar(20)) 
--end
--GO

--CREATE  FUNCTION [dbo].[FromOIDToid_anagrafica](@OID int)
--returns  numeric(12,0)
--as begin
--	return cast(@OID%1000000 as numeric(12,0)) 
--end
--GO


ALTER trigger [dbo].[anagrafiche_id_2Golem_iud_trg] on [dbo].[anagrafiche_id] after insert, update, delete 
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

  set @oidTable = 0;
  set @table_name = 'anagrafiche_id';
  select top 1 @ambi=Ambiente, @prov=Provincia, @golemUser=GolemUser from obs.Md_Properties;
  
  select @ci = count(*) from inserted;
  select @cd = count(*) from deleted;
  
  -- Inserisco tutte le operazioni in ops_log_all
  if(@ci = @cd)
    begin -- UPDATE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, 
							  ente_oid, 
							  persona_oid, 
							  before_version)
      select @table_name, @oidTable, 'U', dbo.ToOID(i.codice_part,i.id_anagrafica), 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(), NULL, NULL, --i.ENTE, i.PERSONA, 
	  NULL --cast(d.VERSION as binary(8))
      from inserted i inner join deleted d on dbo.ToOID(i.codice_part,i.id_anagrafica) = dbo.ToOID(d.codice_part,d.id_anagrafica);
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid)
      select @table_name, @oidTable, 'D', dbo.ToOID(i.codice_part,i.id_anagrafica), 0x000000000000000000000000, null, 0, getdate(), NULL, NULL --i.PERSONA
      from deleted i;
    end;
  else if(@cd = 0)
    begin -- INSERT
      -- Calcolo le PKEY per le righe inserite
  --    update anagrafiche_id set PKEY=dbo.CreatePkey(@oidTable, @prov, @ambi, OID) where OID in 
  --      (
		--	select inserted.OID 
		--	from inserted 
		--	where (PKEY = 0x00) or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
		--);
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      select @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
      0x0000000000000000000000,
      --case when (i.PKEY = 0x00)  or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
      --then dbo.CreatePkey(@oidTable, @prov, @ambi, i.OID) else i.PKEY end, 
	  null, 0
             , getdate(), NULL, NULL --i.PERSONA
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO

ALTER TABLE [dbo].[anagrafiche_id] ENABLE TRIGGER [anagrafiche_id_2Golem_iud_trg]
GO


ALTER TABLE [dbo].[anagrafiche_id] ADD OID AS (cast(codice_part as int)*1000000 + cast(id_anagrafica as int)) PERSISTED;




/****** Object:  Trigger [dbo].[anagrafiche_vr_2Golem_iud_trg]    Script Date: 21/01/2021 11:14:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- DROP trigger [dbo].[anagrafiche_vr_2Golem_iud_trg]
go
CREATE trigger [dbo].[anagrafiche_vr_2Golem_iud_trg] on [dbo].[anagrafiche_vr] after insert, update, delete 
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
  set @table_name = 'anagrafiche_vr';
  select top 1 @ambi=Ambiente, @prov=Provincia, @golemUser=GolemUser from obs.Md_Properties;
  
  select @ci = count(*) from inserted;
  select @cd = count(*) from deleted;
  
  -- Inserisco tutte le operazioni in ops_log_all
  if(@ci = @cd)
    begin -- UPDATE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, 
							  ente_oid, 
							  persona_oid, 
							  before_version)
      select i.ute_upd, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(), i.id_anagrafica, NULL, --i.ENTE --, i.PERSONA, 
	  NULL 
	  from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid)
      --select i.ute_upd, @table_name, @oidTable, 'D', dbo.ToOID(i.codice_part,i.id_anagrafica), 0x000000000000000000000000, null, 0, getdate(),  dbo.ToOID(i.codice_part,i.id_anagrafica), NULL --i.PERSONA
	  select i.ute_upd, @table_name, @oidTable, 'D', i.id, 0x000000000000000000000000, null, 0, getdate(),  i.id_anagrafica, NULL --i.PERSONA
      from deleted i;
    end;
  else if(@cd = 0)
    begin -- INSERT
      
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
	  select i.ute_upd, @table_name, @oidTable, 'I', i.id, 
      0x0000000000000000000000,

	  null, 0
             , getdate(), i.id_anagrafica, NULL --i.PERSONA
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO
ALTER TABLE [dbo].[anagrafiche_vr] ENABLE TRIGGER [anagrafiche_vr_2Golem_iud_trg]
GO



select * from anagrafiche_vr where id_anagrafica = 12

update  anagrafiche_vr set ragione_sociale = ragione_sociale  where id_anagrafica = 12

select * from obs.ops_log_all









/****** Script per comando SelectTopNRows da SSMS  ******/
SELECT *
  FROM [MD_PA44].[dbo].[PERSONA] p

  where p.COD_FISCALE = 'MLVNDR74C14F257O'









  /****** Script per comando SelectTopNRows da SSMS  ******/
SELECT TOP (1000) [OID]
      ,[PACCO]
      ,[CLASSE]
      ,[TIPO_OPER]
      ,[KNR]
      ,[KEYQUERY]
      ,[COLUPD_NOMI]
      ,[COLUPD]
  FROM [CNAStagingForPandora].[dbo].[PanTP44_GA_staging_dipendenze] where pacco = 'MdPers'



anagrafiche_id  --------- date_upd, ute_upd
anagrafiche_vr
servizi_comprati
dati_indirizzi
anagrafiche_inf
contatti     --------- data_ins, ute_ins, date_upd, ute_upd
pec




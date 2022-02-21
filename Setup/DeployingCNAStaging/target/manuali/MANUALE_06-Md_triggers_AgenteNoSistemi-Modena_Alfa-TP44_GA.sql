
USE [MD_TP44_GA]
GO

--ParlaConMDSixtema

-- drop function Get_SeAgentPWClient
CREATE  FUNCTION [dbo].Get_SeAgentPWClient (@agente varchar(64))  returns int
as   
begin 
  /*
  1)STAGINGMD DOPO ACQUISIZIONE DA MD: se AGENT ?? PWCLIENT mando la persona. se no nulla
  2)PANDORA: se esiste la persona la aggiorno, se non esiste la persona non la inserisco. mette agent PIPPO
  3)STAGING4PANDORA DOPO ACQUISIZIONE DA MD: se AGENT non ?? PIPPO mando la persona. se lo ?? nulla
  */
  declare @AgenteControllo varchar(32) ='ParlaConMDSixtema' 
  declare @AgenteControlloPec varchar(32) ='SP_PEC' 
  declare @rv int =0

  if (@agente = @AgenteControllo or @agente = @AgenteControlloPec ) begin  
    set @rv=1;
  end;

  return  @rv 
end
go



USE [CNAStaging]

INSERT [dbo].[TP44_GA_staging_pacchi] ([OID], [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES (98, N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[TP44_GA_staging_pacchi] ([OID], [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES (99, N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO


SET IDENTITY_INSERT [dbo].[TP44_GA_staging_dipendenze] ON 
GO
INSERT [dbo].[TP44_GA_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (186, N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[TP44_GA_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (187, N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[TP44_GA_staging_dipendenze] ([OID], [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (188, N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO', '19,15,17,22,18,16')
GO
SET IDENTITY_INSERT [dbo].[TP44_GA_staging_dipendenze] OFF
GO


USE [MD_TP44_GA]
GO



-- ****************** agente


ALTER TABLE dbo.[ops_log_all] ADD agente varchar(64)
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

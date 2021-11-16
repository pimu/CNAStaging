
-- #############################################
-- #############################################
-- #############################################

-- attenzione alla data tappo!
declare @dDataTappo datetime;
set @dDataTappo = cast('2099-12-31' as datetime);

INSERT INTO CONFIGURAZIONI(CHIAVE, NOME, DESCRIZIONE, CHIAVE_PADRE, VALORE_INIZIALE)
VALUES ('anagrafiche.gestoreAnagrafico.tappoPandora2Md', 'tappoPandora2Md', 'data limite del gestore anagrafico. tutte le aziende con data cessazione servizi fino a questa data NON verranno allineate.   ###### inserire data in forma AAAA-MM-GG come variabile di server o di partizione',
 'anagrafiche.gestoreAnagrafico', @dDataTappo)
;
INSERT INTO CONFIGURAZIONI_VALORI_PART(CHIAVE, CODICE_PART, VALORE)
SELECT distinct 'anagrafiche.gestoreAnagrafico.tappoPandora2Md', codice_part, @dDataTappo FROM partizioni  where codice_part <> 'BASE'
;

 
 -- drop    FUNCTION [dbo].[Get_SeHaServizio]
 go

CREATE  FUNCTION [dbo].[Get_SeHaServizio](@codice_part varchar(20),@id_anagrafica numeric(12,0))  returns int
as   
begin 
	declare @rv int =0;
	declare @conta bigint =0 ;
	declare @dDataCess datetime, @dDataTappo datetime;

	select  @dDataCess = v.data_cessazione_servizi from anagrafiche_id i inner join anagrafiche_vr v 
    on i.codice_part = v.codice_part and i.id_anagrafica = v.id_anagrafica and i.prog_vr_corr = v.prog_vr
	where i.codice_part = @codice_part and i.id_anagrafica = @id_anagrafica;

	select @dDataTappo= cast(valore as datetime) from CONFIGURAZIONI_VALORI_PART where codice_part = @codice_part and chiave = 'anagrafiche.gestoreAnagrafico.tappoPandora2Md' and valore<>'';
	if (@dDataTappo is null) begin 
		select @dDataTappo= cast(VALORE_INIZIALE as datetime)   from CONFIGURAZIONI where  chiave = 'anagrafiche.gestoreAnagrafico.tappoPandora2Md' and VALORE_INIZIALE<>'' ;
	end
	
    if ((@dDataTappo is null) or (@dDataCess is null) or (@dDataTappo > @dDataCess ) ) begin 
		
		select @conta= count(*) from  servizi_comprati sc 
		join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off 
		join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio 
		where @codice_part=sc.codice_part and @id_anagrafica=sc.id_cliente and so.id_md is not null
   
		if (@conta > 0 )  begin
			set @rv=1;
		end 

		else begin
			SELECT @conta= count(*) 
			from anagrafiche_id ai join aziende a on ai.codice = a.codice_azienda  
			where @codice_part=ai.codice_part and @id_anagrafica=ai.id_anagrafica;

			if (@conta > 0 )  begin
				set @rv=1;
			end;
		end;

	end;

	return  @rv 
end




go
 




/****** Object:  UserDefinedFunction [dbo].[bits_at_one_in_varbinary]    Script Date: 03/03/2021 12:23:16 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


-- drop FUNCTION [dbo].[bits_at_one_in_varbinary]
go
CREATE FUNCTION [dbo].[bits_at_one_in_varbinary] (@param varbinary(128))
RETURNS TABLE AS
RETURN (
	select n+(ind-1)*8 as position from (
		values (1),(2),(3),(4),(5),(6),(7),(8)
	) N(n) 
	inner join 
	(
		select n as ind, substring(@param,n,1) as [value]
		from (
			select row_number() over (order by a1.i)  as dummycol 
			from 
			(values (1),(2),(3),(4),(5),(6),(7),(8)) a1(i), 
			(values (1),(2),(3),(4),(5),(6),(7),(8)) a2(i), 
			(values (1),(2)) a3(i)
		) N(n) where n < datalength(@param)+1
	) V
	on power(2,n-1) & value > 0

)

GO










/****** Object:  UserDefinedFunction [obs].[columns_from_cols_upd]    Script Date: 03/03/2021 12:11:03 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO
-- drop function [obs].[columns_from_cols_upd]
go
CREATE function [obs].[columns_from_cols_upd](@table_name varchar(128), @cols_upd varbinary(128))
returns varchar(max)
as
begin
declare @retvalue varchar(max) = ''
select @retvalue = @retvalue + c.[name] +';' from dbo.bits_at_one_in_varbinary(@cols_upd) b 
inner join sys.columns c on object_name(c.object_id)=@table_name and c.column_id=b.position
return case when len(@retvalue) > 0 then substring(@retvalue,1,len(@retvalue)-1) else @retvalue end 
end
GO






 
 -- drop  FUNCTION obs.aggiornamenti_ops_log_all
 go

CREATE  FUNCTION obs.aggiornamenti_ops_log_all(@cAzienda varchar(20), @nGiorniIndagine int)  returns table
as   

return
with V as (
select 'anagrafiche_vr' as table_name , av.id as record_oid from anagrafiche_vr av where av.codice = @cAzienda
union all
select 'anagrafiche_id' as tabella , ai.id as rec_oid from anagrafiche_id ai
join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
where av.codice = @cAzienda
union all
select 'indipendenti' as tabella , i.id as rec_oid from indipendenti i
join anagrafiche_id ai on i.codice_part = ai.codice_part and i.id_anagrafica = ai.id_anagrafica
join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
where av.codice = @cAzienda
union all
select 'servizi_comprati' as tabella , sc.id as rec_oid from servizi_comprati sc
join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off
join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
join anagrafiche_id ai on sc.codice_part = ai.codice_part and sc.id_cliente = ai.id_anagrafica
join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
where av.codice = @cAzienda
union all
select 'contatti' as tabella , c.id as rec_oid from contatti c
join anagrafiche_id ai on c.codice_part = ai.codice_part and c.id_anagrafica = ai.id_anagrafica
join anagrafiche_vr av on ai.codice_part=av.codice_part and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
where av.codice = @cAzienda
)
select [obs].[columns_from_cols_upd](o.table_name,cols_upd) cols , o.* from V
join obs.ops_log_all o on o.table_name = v.table_name and o.record_oid = v.record_oid
where o.data_cre > GETDATE()-@nGiorniIndagine;

go



/****** Object:  Trigger [dbo].[anagrafiche_id_2Golem_iud_trg]    Script Date: 21/01/2021 11:14:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- DROP trigger [dbo].[anagrafiche_id_2Golem_iud_trg]
go
CREATE trigger [dbo].[anagrafiche_id_2Golem_iud_trg] on [dbo].[anagrafiche_id] after insert, update, delete 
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
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, 
							  ente_oid, 
							  persona_oid, 
							  before_version)
      select SYSTEM_USER, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  i.id_anagrafica, NULL, --i.ENTE --, i.PERSONA, 
	  NULL --cast(d.VERSION as binary(8))
      --from inserted i inner join deleted d on dbo.ToOID(i.codice_part,i.id_anagrafica) = dbo.ToOID(d.codice_part,d.id_anagrafica);
	  from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'D', dbo.ToOID(i.codice_part,i.id_anagrafica), 0x000000000000000000000000, null, 0, getdate(),  dbo.ToOID(i.codice_part,i.id_anagrafica), NULL --i.PERSONA
	  select SYSTEM_USER, @table_name, @oidTable, 'D', i.id, 0x000000000000000000000000, null, 0, getdate(),  i.id_anagrafica, NULL --i.PERSONA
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
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
	  select SYSTEM_USER, @table_name, @oidTable, 'I', i.id,  0x0000000000000000000000,  null, 0 , getdate(),  i.id_anagrafica, NULL --i.PERSONA
     
      --case when (i.PKEY = 0x00)  or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
      --then dbo.CreatePkey(@oidTable, @prov, @ambi, i.OID) else i.PKEY end, 
	
            
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO
ALTER TABLE [dbo].[anagrafiche_id] ENABLE TRIGGER [anagrafiche_id_2Golem_iud_trg]
GO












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
      select SYSTEM_USER, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(), i.id_anagrafica, NULL, --i.ENTE --, i.PERSONA, 
	  NULL --cast(d.VERSION as binary(8))
      --from inserted i inner join deleted d on dbo.ToOID(i.codice_part,i.id_anagrafica) = dbo.ToOID(d.codice_part,d.id_anagrafica);
	  from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'D', dbo.ToOID(i.codice_part,i.id_anagrafica), 0x000000000000000000000000, null, 0, getdate(),  dbo.ToOID(i.codice_part,i.id_anagrafica), NULL --i.PERSONA
	  select SYSTEM_USER, @table_name, @oidTable, 'D', i.id, 0x000000000000000000000000, null, 0, getdate(),  i.id_anagrafica, NULL --i.PERSONA
      from deleted i;
    end;
  else if(@cd = 0)
    begin -- INSERT
      -- Calcolo le PKEY per le righe inserite
  --    update anagrafiche_vr set PKEY=dbo.CreatePkey(@oidTable, @prov, @ambi, OID) where OID in 
  --      (
		--	select inserted.OID 
		--	from inserted 
		--	where (PKEY = 0x00) or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
		--);
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
	  select SYSTEM_USER, @table_name, @oidTable, 'I', i.id, 
      0x0000000000000000000000,
      --case when (i.PKEY = 0x00)  or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
      --then dbo.CreatePkey(@oidTable, @prov, @ambi, i.OID) else i.PKEY end, 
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









/****** Object:  Trigger [dbo].[contatti_2Golem_iud_trg]    Script Date: 21/01/2021 11:14:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- drop trigger [dbo].[contatti_2Golem_iud_trg] 
go
create trigger [dbo].[contatti_2Golem_iud_trg] on [dbo].[contatti] after insert, update, delete 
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
  set @table_name = 'contatti';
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
      --select SYSTEM_USER, @table_name, @oidTable, 'U', dbo.ToOID(i.codice_part,i.id), 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  dbo.ToOID(i.codice_part,i.id_anagrafica),  dbo.ToOID(i.codice_part,i.id_indipendente), --i.ENTE --, i.PERSONA, 
	  select SYSTEM_USER, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  i.id_anagrafica,  null, --i.ENTE --, i.PERSONA, 
	  NULL --cast(d.VERSION as binary(8))
      from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid)
     -- select SYSTEM_USER, @table_name, @oidTable, 'D', dbo.ToOID(i.codice_part,i.id), 0x000000000000000000000000, null, 0, getdate(),  dbo.ToOID(i.codice_part,i.id_anagrafica),  dbo.ToOID(i.codice_part,i.id_indipendente) --i.PERSONA
	  select SYSTEM_USER, @table_name, @oidTable, 'D', i.id, 0x000000000000000000000000, null, 0, getdate(), i.id_anagrafica, null --i.PERSONA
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
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
		--select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id), 0x0000000000000000000000,
      select SYSTEM_USER, @table_name, @oidTable, 'I', i.id, 0x0000000000000000000000,
      --case when (i.PKEY = 0x00)  or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
      --then dbo.CreatePkey(@oidTable, @prov, @ambi, i.OID) else i.PKEY end, 
	  null, 0, getdate(), i.id_anagrafica, null --i.PERSONA
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO
ALTER TABLE [dbo].[contatti] ENABLE TRIGGER [contatti_2Golem_iud_trg]
GO
/****** Object:  Trigger [dbo].[indipendenti_2Golem_iud_trg]    Script Date: 21/01/2021 11:14:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO





-- drop   trigger [dbo].[indipendenti_2Golem_iud_trg]
go
create trigger [dbo].[indipendenti_2Golem_iud_trg] on [dbo].[indipendenti] after insert, update, delete 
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
  set @table_name = 'indipendenti';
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
      --select SYSTEM_USER, @table_name, @oidTable, 'U', dbo.ToOID(i.codice_part,i.id), 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  dbo.ToOID(i.codice_part,i.id_anagrafica),  dbo.ToOID(i.codice_part,i.id_indipendente), --i.ENTE --, i.PERSONA, 
	  select SYSTEM_USER, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  i.id_anagrafica , null , --i.ENTE --, i.PERSONA, 
	  NULL --cast(d.VERSION as binary(8))
      from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid)
     -- select SYSTEM_USER, @table_name, @oidTable, 'D', dbo.ToOID(i.codice_part,i.id), 0x000000000000000000000000, null, 0, getdate(),  dbo.ToOID(i.codice_part,i.id_anagrafica),  dbo.ToOID(i.codice_part,i.id_indipendente) --i.PERSONA
	  select SYSTEM_USER, @table_name, @oidTable, 'D', i.id, 0x000000000000000000000000, null, 0, getdate(),  i.id_anagrafica,  null --i.PERSONA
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
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
		--select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id), 0x0000000000000000000000,
      select SYSTEM_USER, @table_name, @oidTable, 'I', i.id, 0x0000000000000000000000,
      --case when (i.PKEY = 0x00)  or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
      --then dbo.CreatePkey(@oidTable, @prov, @ambi, i.OID) else i.PKEY end, 
	  null, 0, getdate(), i.id_anagrafica,null --i.PERSONA
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO
ALTER TABLE [dbo].[indipendenti] ENABLE TRIGGER [indipendenti_2Golem_iud_trg]
GO





/****** Object:  Trigger [dbo].[servizi_comprati_2Golem_iud_trg]    Script Date: 21/01/2021 11:14:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- drop   trigger [dbo].[servizi_comprati_2Golem_iud_trg]
go
CREATE trigger [dbo].[servizi_comprati_2Golem_iud_trg] on [dbo].[servizi_comprati] after insert, update, delete 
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
  set @table_name = 'servizi_comprati';
  select top 1 @ambi=Ambiente, @prov=Provincia, @golemUser=GolemUser from obs.Md_Properties;
  
  select @ci = count(*) from inserted;
  select @cd = count(*) from deleted;
  
  -- Inserisco tutte le operazioni in ops_log_all
  --  sc1.codice_part=ai.codice_part and sc1.id_cliente=ai.id_anagrafica 

  if(@ci = @cd)
    begin -- UPDATE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status,data_cre,ente_oid,persona_oid,before_version)
      select SYSTEM_USER, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  i.id_cliente , null ,null --i.ENTE --, i.PERSONA, befofev
	  from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status ,data_cre, ente_oid, persona_oid)
	  select SYSTEM_USER, @table_name, @oidTable, 'D', i.id, 0x000000000000000000000000, null, 0, getdate(),    i.id_cliente , null  --i.ENTE --, i.PERSONA,
      from deleted i;
    end;
  else if(@cd = 0)
    begin -- INSERT
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status, data_cre, ente_oid, persona_oid)
	  select SYSTEM_USER, @table_name, @oidTable, 'I', i.id, 0x0000000000000000000000, null, 0 , getdate(),    i.id_cliente , null  --i.ENTE --, i.PERSONA,
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO
ALTER TABLE [dbo].[servizi_comprati] ENABLE TRIGGER [servizi_comprati_2Golem_iud_trg]
GO





/*
---------------------------------
arrivato qui..... gli script dopo sono per i trigger a gestore Anagrafico avviato
---------------------------------
*/



/****** Object:  Trigger [dbo].[anagrafiche_vr_2Golem_iud_trg]    Script Date: 21/01/2021 11:14:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- drop   trigger [dbo].[attivita_fiscale_2007_2Golem_iud_trg]
go
CREATE trigger [dbo].[attivita_fiscale_2007_2Golem_iud_trg] on [dbo].[attivita_fiscale_2007] after insert, update, delete 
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
  set @table_name = 'attivita_fiscale_2007';
  select top 1 @ambi=Ambiente, @prov=Provincia, @golemUser=GolemUser from obs.Md_Properties;
  
  select @ci = count(*) from inserted;
  select @cd = count(*) from deleted;
  
  -- Inserisco tutte le operazioni in ops_log_all
  if(@ci = @cd)
    begin -- UPDATE
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status ,data_cre, ente_oid, persona_oid, before_version)
      select SYSTEM_USER, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(), i.id_anagrafica, NULL, NULL --i.ENTE --, i.PERSONA, --,before
	  from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status ,data_cre, ente_oid, persona_oid)
	  select SYSTEM_USER, @table_name, @oidTable, 'D', i.id, 0x000000000000000000000000, null, 0, getdate(),  i.id_anagrafica, NULL --i.PERSONA
      from deleted i;
    end;
  else if(@cd = 0)
    begin -- INSERT
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status , data_cre, ente_oid, persona_oid)
	  select SYSTEM_USER, @table_name, @oidTable, 'I', i.id,       0x0000000000000000000000,	  null, 0  , getdate(),  i.id_anagrafica, NULL --i.PERSONA
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO
ALTER TABLE [dbo].[attivita_fiscale_2007] ENABLE TRIGGER [attivita_fiscale_2007_2Golem_iud_trg]
GO
/****** Object:  Trigger [dbo].[contatti_2Golem_iud_trg]    Script Date: 21/01/2021 11:14:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




  




/*
CREATE TABLE [dbo].[dati_indirizzi](
	[codice_part] [varchar](20) NOT NULL,
	[id_anagrafica] [numeric](12, 0) NOT NULL,
	[id_insed] [numeric](12, 0) NOT NULL,
	[cod_insed_md] [int] NULL,
...
 CONSTRAINT [indi_pk] PRIMARY KEY CLUSTERED 
*/



/****** Object:  Trigger [dbo].[anagrafiche_vr_2Golem_iud_trg]    Script Date: 21/01/2021 11:14:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- drop  trigger [dbo].[dati_indirizzi_2Golem_iud_trg] on [dbo].[dati_indirizzi]
go
CREATE trigger [dbo].[dati_indirizzi_2Golem_iud_trg] on [dbo].[dati_indirizzi] after insert, update, delete 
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
  set @table_name = 'dati_indirizzi';
  select top 1 @ambi=Ambiente, @prov=Provincia, @golemUser=GolemUser from obs.Md_Properties;
  
  select @ci = count(*) from inserted;
  select @cd = count(*) from deleted;
  
  -- TODO attenzione a  'U', i.id_anagrafica. non ho un id che fa chiave.
  -- Inserisco tutte le operazioni in ops_log_all
  if(@ci = @cd)
    begin -- UPDATE
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status ,data_cre, ente_oid, persona_oid, before_version)
      select SYSTEM_USER, @table_name, @oidTable, 'U', i.id , 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(), i.id_anagrafica,null , NULL --i.ENTE --, i.PERSONA, --,before --TODO
	  from inserted i inner join deleted d  on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status ,data_cre, ente_oid, persona_oid)
	  select SYSTEM_USER, @table_name, @oidTable, 'D', i.id, 0x000000000000000000000000, null, 0, getdate(), i.id_anagrafica , NULL --i.PERSONA
      from deleted i;
    end;
  else if(@cd = 0)
    begin -- INSERT
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status , data_cre, ente_oid, persona_oid)
	  select SYSTEM_USER, @table_name, @oidTable, 'I', i.id,       0x0000000000000000000000,	  null, 0  , getdate(),i.id_anagrafica , NULL
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO
ALTER TABLE [dbo].[dati_indirizzi] ENABLE TRIGGER [dati_indirizzi_2Golem_iud_trg]
GO
/****** Object:  Trigger [dbo].[contatti_2Golem_iud_trg]    Script Date: 21/01/2021 11:14:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




/****** Object:  Trigger [dbo].[anagrafiche_inf_2Golem_iud_trg]    Script Date: 21/01/2021 11:14:05 ******/

-- drop trigger [anagrafiche_inf_2Golem_iud_trg]
go
CREATE trigger [dbo].[anagrafiche_inf_2Golem_iud_trg] on [dbo].[anagrafiche_inf] after insert, update, delete 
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
  set @table_name = 'anagrafiche_inf';
  select top 1 @ambi=Ambiente, @prov=Provincia, @golemUser=GolemUser from obs.Md_Properties;
  
  select @ci = count(*) from inserted;
  select @cd = count(*) from deleted;
  
  -- Inserisco tutte le operazioni in ops_log_all
  --  sc1.codice_part=ai.codice_part and sc1.id_cliente=ai.id_anagrafica 

  if(@ci = @cd)
    begin -- UPDATE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status,data_cre,ente_oid,persona_oid,before_version)
      select SYSTEM_USER, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  i.id_anagrafica,null,null --i.ENTE --, i.PERSONA, befofev
	  from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status ,data_cre, ente_oid, persona_oid)
	  select SYSTEM_USER, @table_name, @oidTable, 'D', i.id, 0x000000000000000000000000, null, 0, getdate(),  i.id_anagrafica,null--i.ENTE --, i.PERSONA,
      from deleted i;
    end;
  else if(@cd = 0)
    begin -- INSERT
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status, data_cre, ente_oid, persona_oid)
	  select SYSTEM_USER, @table_name, @oidTable, 'I', i.id, 0x0000000000000000000000, null, 0 , getdate(),  i.id_anagrafica,null--i.ENTE --, i.PERSONA,
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO
ALTER TABLE [dbo].[anagrafiche_inf] ENABLE TRIGGER [anagrafiche_inf_2Golem_iud_trg]
GO


/****** Object:  Trigger [dbo].[inail_2Golem_iud_trg]    Script Date: 22/09/2021 15:49:36 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE trigger [dbo].[inail_2Golem_iud_trg] on [dbo].[inail] after insert, update, delete 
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
  set @table_name = 'inail';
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
      select SYSTEM_USER, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  i.id_anagrafica, NULL, --i.ENTE --, i.PERSONA, 
	  NULL --cast(d.VERSION as binary(8))
      --from inserted i inner join deleted d on dbo.ToOID(i.codice_part,i.id_anagrafica) = dbo.ToOID(d.codice_part,d.id_anagrafica);
	  from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'D', dbo.ToOID(i.codice_part,i.id_anagrafica), 0x000000000000000000000000, null, 0, getdate(),  dbo.ToOID(i.codice_part,i.id_anagrafica), NULL --i.PERSONA
	  select SYSTEM_USER, @table_name, @oidTable, 'D', i.id, 0x000000000000000000000000, null, 0, getdate(),  i.id_anagrafica, NULL --i.PERSONA
      from deleted i;
    end;
  else if(@cd = 0)
    begin -- INSERT
      -- Calcolo le PKEY per le righe inserite
  --    update inail set PKEY=dbo.CreatePkey(@oidTable, @prov, @ambi, OID) where OID in 
  --      (
		--	select inserted.OID 
		--	from inserted 
		--	where (PKEY = 0x00) or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
		--);
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
	  select SYSTEM_USER, @table_name, @oidTable, 'I', i.id,  0x0000000000000000000000,  null, 0 , getdate(),  i.id_anagrafica, NULL --i.PERSONA
     
      --case when (i.PKEY = 0x00)  or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
      --then dbo.CreatePkey(@oidTable, @prov, @ambi, i.OID) else i.PKEY end, 
	
            
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO

ALTER TABLE [dbo].[inail] ENABLE TRIGGER [inail_2Golem_iud_trg]
GO



/****** Object:  Trigger [dbo].[inps_2Golem_iud_trg]    Script Date: 28/09/2021 17:06:44 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE trigger [dbo].[inps_2Golem_iud_trg] on [dbo].[inps] after insert, update, delete 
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
  set @table_name = 'inps';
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
      select SYSTEM_USER, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  i.id_anagrafica, NULL, --i.ENTE --, i.PERSONA, 
	  NULL --cast(d.VERSION as binary(8))
      --from inserted i inner join deleted d on dbo.ToOID(i.codice_part,i.id_anagrafica) = dbo.ToOID(d.codice_part,d.id_anagrafica);
	  from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid,extra)
      --select SYSTEM_USER, @table_name, @oidTable, 'D', dbo.ToOID(i.codice_part,i.id_anagrafica), 0x000000000000000000000000, null, 0, getdate(),  dbo.ToOID(i.codice_part,i.id_anagrafica), NULL --i.PERSONA
	  select SYSTEM_USER, @table_name, @oidTable, 'D', ai.id, 0x000000000000000000000000, null, 0, getdate(),  i.id_anagrafica, NULL, 'DEL ID=' + cast(i.id as varchar(20))  --i.PERSONA
      from deleted i join anagrafiche_id ai on i.codice_part = ai.codice_part and i.id_anagrafica = ai.id_anagrafica;
    end;
  else if(@cd = 0)
    begin -- INSERT
      -- Calcolo le PKEY per le righe inserite
  --    update inps set PKEY=dbo.CreatePkey(@oidTable, @prov, @ambi, OID) where OID in 
  --      (
		--	select inserted.OID 
		--	from inserted 
		--	where (PKEY = 0x00) or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
		--);
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
	  select SYSTEM_USER, @table_name, @oidTable, 'I', i.id,  0x0000000000000000000000,  null, 0 , getdate(),  i.id_anagrafica, NULL --i.PERSONA
     
      --case when (i.PKEY = 0x00)  or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
      --then dbo.CreatePkey(@oidTable, @prov, @ambi, i.OID) else i.PKEY end, 
	
            
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO

ALTER TABLE [dbo].[inps] ENABLE TRIGGER [inps_2Golem_iud_trg]
GO




/****** Object:  Trigger [dbo].[divisione_art36_2Golem_iud_trg]    Script Date: 28/09/2021 17:06:44 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE trigger [dbo].[divisione_art36_2Golem_iud_trg] on [dbo].[divisione_art36] after insert, update, delete 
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
  set @table_name = 'divisione_art36';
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
      select SYSTEM_USER, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  i.id_anagrafica, NULL, --i.ENTE --, i.PERSONA, 
	  NULL --cast(d.VERSION as binary(8))
      --from inserted i inner join deleted d on dbo.ToOID(i.codice_part,i.id_anagrafica) = dbo.ToOID(d.codice_part,d.id_anagrafica);
	  from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid,extra)
      --select SYSTEM_USER, @table_name, @oidTable, 'D', dbo.ToOID(i.codice_part,i.id_anagrafica), 0x000000000000000000000000, null, 0, getdate(),  dbo.ToOID(i.codice_part,i.id_anagrafica), NULL --i.PERSONA
	  select SYSTEM_USER, @table_name, @oidTable, 'D', ai.id, 0x000000000000000000000000, null, 0, getdate(),  i.id_anagrafica, NULL, 'DEL ID=' + cast(i.id as varchar(20))  --i.PERSONA
      from deleted i join anagrafiche_id ai on i.codice_part = ai.codice_part and i.id_anagrafica = ai.id_anagrafica;
    end;
  else if(@cd = 0)
    begin -- INSERT
      -- Calcolo le PKEY per le righe inserite
  --    update divisione_art36 set PKEY=dbo.CreatePkey(@oidTable, @prov, @ambi, OID) where OID in 
  --      (
		--	select inserted.OID 
		--	from inserted 
		--	where (PKEY = 0x00) or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
		--);
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
	  select SYSTEM_USER, @table_name, @oidTable, 'I', i.id,  0x0000000000000000000000,  null, 0 , getdate(),  i.id_anagrafica, NULL --i.PERSONA
     
      --case when (i.PKEY = 0x00)  or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
      --then dbo.CreatePkey(@oidTable, @prov, @ambi, i.OID) else i.PKEY end, 
	
            
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO

ALTER TABLE [dbo].[divisione_art36] ENABLE TRIGGER [divisione_art36_2Golem_iud_trg]
GO




/****** Object:  Trigger [dbo].[pec_2Golem_iud_trg]    Script Date: 28/09/2021 17:06:44 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE trigger [dbo].[pec_2Golem_iud_trg] on [dbo].[pec] after insert, update, delete 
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
  set @table_name = 'pec';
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
      select SYSTEM_USER, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  i.id_anagrafica, NULL, --i.ENTE --, i.PERSONA, 
	  NULL --cast(d.VERSION as binary(8))
      --from inserted i inner join deleted d on dbo.ToOID(i.codice_part,i.id_anagrafica) = dbo.ToOID(d.codice_part,d.id_anagrafica);
	  from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid,extra)
      --select SYSTEM_USER, @table_name, @oidTable, 'D', dbo.ToOID(i.codice_part,i.id_anagrafica), 0x000000000000000000000000, null, 0, getdate(),  dbo.ToOID(i.codice_part,i.id_anagrafica), NULL --i.PERSONA
	  select SYSTEM_USER, @table_name, @oidTable, 'D', ai.id, 0x000000000000000000000000, null, 0, getdate(),  i.id_anagrafica, NULL, 'DEL ID=' + cast(i.id as varchar(20))  --i.PERSONA
      from deleted i join anagrafiche_id ai on i.codice_part = ai.codice_part and i.id_anagrafica = ai.id_anagrafica;
    end;
  else if(@cd = 0)
    begin -- INSERT
      -- Calcolo le PKEY per le righe inserite
  --    update pec set PKEY=dbo.CreatePkey(@oidTable, @prov, @ambi, OID) where OID in 
  --      (
		--	select inserted.OID 
		--	from inserted 
		--	where (PKEY = 0x00) or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
		--);
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
	  select SYSTEM_USER, @table_name, @oidTable, 'I', i.id,  0x0000000000000000000000,  null, 0 , getdate(),  i.id_anagrafica, NULL --i.PERSONA
     
      --case when (i.PKEY = 0x00)  or (SUBSTRING(CONVERT( varchar(32), PKEY, 2), 1, 16) = '0000000000000000')
      --then dbo.CreatePkey(@oidTable, @prov, @ambi, i.OID) else i.PKEY end, 
	
            
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO

ALTER TABLE [dbo].[pec] ENABLE TRIGGER [pec_2Golem_iud_trg]
GO






/*
select i.codice_part as '@codice_part',i.id_anagrafica as '@id_anagrafica','!ENTE_TABLE?' as DummyName  
from indipendenti i where 
i.id_anagrafica=10528

exists(select * from  servizi_comprati sc   
join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off 
join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio
where  i.codice_part=sc.codice_part and i.id_anagrafica=sc.id_cliente and so.id_md is not null )
and i.id=10528



select i.codice_part as '@codice_part',i.id_anagrafica as '@id_anagrafica','!ENTE_TABLE?' as DummyName  
from indipendenti i where exists(select * from  servizi_comprati sc   join servizi_offerti so on so.codice_part=sc.codice_part
and so.id_servizio_off=sc.id_servizio_off  join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio 
where  i.codice_part=sc.codice_part and i.id_anagrafica=sc.id_cliente and so.id_md is not null ) and i.id={1}


*/

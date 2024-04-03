
-- #############################################
-- #############################################
-- #############################################

Use Pandora{typeofprovincia}{cod_provincia}
go

-- attenzione alla data tappo!
declare @dDataTappo varchar(20); -- datetime
set @dDataTappo = '2020-01-01' --cast('2099-12-31' as datetime);

INSERT INTO CONFIGURAZIONI(CHIAVE, NOME, DESCRIZIONE, CHIAVE_PADRE, VALORE_INIZIALE)
VALUES ('anagrafiche.gestoreAnagrafico.tappoPandora2Md', 'tappoPandora2Md', 'data limite del gestore anagrafico. tutte le aziende con data cessazione servizi fino a questa data NON verranno allineate.   ###### inserire data in forma AAAA-MM-GG come variabile di server o di partizione',
 'anagrafiche.gestoreAnagrafico', @dDataTappo)
;
INSERT INTO CONFIGURAZIONI_VALORI_PART(CHIAVE, CODICE_PART, VALORE)
SELECT distinct 'anagrafiche.gestoreAnagrafico.tappoPandora2Md', codice_part, @dDataTappo FROM partizioni  where codice_part <> 'BASE'
;


INSERT INTO CONFIGURAZIONI(CHIAVE, NOME, DESCRIZIONE, CHIAVE_PADRE, VALORE_INIZIALE)
VALUES ('anagrafiche.gestoreAnagrafico.updPecContattoDefault', 'updPecContattoDefault', 'Aggiorna contatto di default assieme alla Pec durante l''allineamento da MD ##### S:Aggiorna Sempre | N:Non Aggiornare | U:Riempi se vuoto (default)',
 'anagrafiche.gestoreAnagrafico', 'U')
;

INSERT INTO CONFIGURAZIONI_VALORI_PART(CHIAVE, CODICE_PART, VALORE)
SELECT distinct 'anagrafiche.gestoreAnagrafico.updPecContattoDefault', codice_part, 'U' FROM partizioni  where codice_part <> 'BASE'
;

go


insert into job (job_id,executor_name,description,active) select max(job_id) +1 
  ,'JobAggiornaCodiceSegmento'    
 ,'Job che aggiorna codice segmento su servizi comprati'    
 ,1
  from job 
 
go
 


/*
--x OBIM 45
INSERT INTO CONFIGURAZIONI(CHIAVE, NOME, DESCRIZIONE, CHIAVE_PADRE, VALORE_INIZIALE)
VALUES ('anagrafiche.gestoreAnagrafico.escludiAzienda', 'escludiAzienda', 'codice_azienda_erogante da escludere in allineatore anagrafico', 'anagrafiche.gestoreAnagrafico', '')
;
INSERT INTO CONFIGURAZIONI_VALORI_PART(CHIAVE, CODICE_PART, VALORE)
SELECT distinct 'anagrafiche.gestoreAnagrafico.escludiAzienda', codice_part, 'G1014502' FROM partizioni  where codice_part <> 'BASE'
;
*/




/****** Object:  UserDefinedFunction [dbo].[inline_split_me_with_index]    Script Date: 25/01/2023 14:34:40 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- This stored procedure splits a string value with the specified delimiter.
-- Copyright 2007 Omid Mafakher.
CREATE FUNCTION [dbo].[inline_split_me_with_index] (@String nvarchar(MAX),@Delimiter varchar(1))
Returns @Results Table ([pos] int identity(1,1), [Value] nvarchar(MAX))
As
Begin
	--Declare @Delimiter char(1)
	--Set @Delimiter =','

	Declare @Index int
	Declare @Slice nvarchar(4000) 

	Set @Index = 1
	If @String Is NULL Return 

	While @Index != 0 Begin
		Select @Index = CharIndex(@Delimiter, @String)
		If (@Index != 0) 
		Begin
			Select @Slice = left(@String, @Index - 1)
		End else Begin
			Select @Slice = @String
		End
		Insert into @Results([Value]) Values (@Slice)
		Select @String = right(@String, Len(@String) - @Index) 

		If Len(@String) = 0 break
	End
	Return
End
GO




/****** Object:  UserDefinedFunction [dbo].[FromNameListToPositionList]    Script Date: 25/01/2023 14:33:56 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE 
FUNCTION [dbo].[FromNameListToPositionList](@CLASSE varchar(64), @colupd_nomi varchar(MAX))
RETURNS varchar(2000)
AS
begin

IF (@colupd_nomi is NULL) RETURN NULL

set @colupd_nomi = replace(@colupd_nomi,char(13),'');
set @colupd_nomi = replace(@colupd_nomi,char(10),'');
set @colupd_nomi = ltrim(rtrim(@colupd_nomi))+',';
set @colupd_nomi = replace(@colupd_nomi,',',';');
set @colupd_nomi = replace(@colupd_nomi,';','  ;  '); 


declare @result varchar(2000)
set @result =''

SELECT @result = @result + isnull(cast(C.Colid-1 as varchar(12)),'0') + ','
FROM 
(SELECT ltrim(rtrim([Value])) as campo, pos  FROM [dbo].[inline_split_me_with_index]( @colupd_nomi  ,';')) I
left join SYSCOLUMNS C ON C.name = I.campo
left JOIN SYSOBJECTS O ON C.ID = O.ID 
WHERE (O.NAME =@CLASSE or O.name is null) 
order by i.pos

/*
SELECT   @errori = @errori +  i.campo +','
FROM 
(SELECT ltrim(rtrim([Value])) as campo, pos  FROM [dbo].[inline_split_me_with_index]( @colupd_nomi  ,';')) I
left join SYSCOLUMNS C ON C.name = I.campo
left JOIN SYSOBJECTS O ON C.ID = O.ID 
WHERE  O.name is null
order by i.pos


if LEN(@errori)>1 begin
	set @errori ='campi non trovati:'
	RAISERROR (  @errori,0,1);
end 


SELECT @result = @result + cast(C.Colid-1 as varchar(12)) + ',' FROM SYSCOLUMNS C
INNER JOIN SYSOBJECTS O
ON C.ID = O.ID WHERE O.NAME =@CLASSE
AND C.NAME IN (SELECT ltrim(rtrim([Value])) FROM [dbo].[inline_split_me_with_index]( @colupd_nomi  ,';'))
order by C.Colid
*/

/*
controllo


*/


RETURN substring(@result,1,LEN(@result)-1)  

END



 
 -- drop    FUNCTION [dbo].[Get_SeHaServizio]
 go

CREATE  FUNCTION [dbo].[Get_SeHaServizio](@codice_part varchar(20),@id_anagrafica numeric(12,0))  returns int
as   
begin 
	declare @rv int =0;
	declare @conta bigint =0 ;
	declare @dDataCess datetime, @dDataTappo datetime;
	declare @cEscludiAzienda varchar(20) = '' ;


  if len(@codice_part) > 2 begin
    return 0;
  end

	select  @dDataCess = v.data_cessazione_servizi from anagrafiche_id i inner join anagrafiche_vr v 
    on i.codice_part = v.codice_part and i.id_anagrafica = v.id_anagrafica and i.prog_vr_corr = v.prog_vr
	where i.codice_part = @codice_part and i.id_anagrafica = @id_anagrafica;

	select @dDataTappo= cast(valore as datetime) from CONFIGURAZIONI_VALORI_PART where codice_part = @codice_part and chiave = 'anagrafiche.gestoreAnagrafico.tappoPandora2Md' and valore<>'';
	if (@dDataTappo is null) begin 
		select @dDataTappo= cast(VALORE_INIZIALE as datetime)   from CONFIGURAZIONI where  chiave = 'anagrafiche.gestoreAnagrafico.tappoPandora2Md' and VALORE_INIZIALE<>'' ;
	end

	select @cEscludiAzienda= cast(valore as varchar(20)) from CONFIGURAZIONI_VALORI_PART where codice_part = @codice_part and chiave = 'anagrafiche.gestoreAnagrafico.escludiAzienda' and valore<>'';
	if (@cEscludiAzienda is null) begin 
		select @cEscludiAzienda= cast(VALORE_INIZIALE as varchar(20))   from CONFIGURAZIONI where  chiave = 'anagrafiche.gestoreAnagrafico.escludiAzienda' and VALORE_INIZIALE<>'' ;
	end
	
    if ((@dDataTappo is null) or (@dDataCess is null) or (@dDataTappo < @dDataCess ) ) begin 
		
		select @conta= count(*) from  servizi_comprati sc 
		join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off 
		join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio 
		where @codice_part=sc.codice_part and @id_anagrafica=sc.id_cliente and so.id_md is not null
			 and not (@cEscludiAzienda <> '' and sc.codice_azienda_erogante = @cEscludiAzienda)
   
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



 -- drop    FUNCTION [dbo].[AUNICA_SEDI_STORICHE_PER_MD]
go

/****** Object:  UserDefinedFunction [dbo].[AUNICA_SEDI_STORICHE_PER_MD]    Script Date: 14/06/2022 14:36:49 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [dbo].[AUNICA_SEDI_STORICHE_PER_MD] (@codice_part varchar(20), @id_anagrafica numeric(12,0) )  
        RETURNS TABLE  
        AS  
        RETURN  (
        
          with aa as (
            --select * from dati_indirizzi   where id_anagrafica = 532 and codice_part = '45'
            select * from dati_indirizzi   where id_anagrafica = @id_anagrafica and codice_part = @codice_part
        ), bb as (
        select id_insed, 'SL' as tipo, sl_re as sede_flag, inizio_sl_re as inizio_sede, fine_sl_re as fine_sede  from aa   
            union all
            select id_insed, 'UE' as tipo, ue as sede_flag, inizio_ue as inizio_sede, fine_ue as fine_sede  from aa  
            union all
            select id_insed, 'DF' as tipo, df as sede_flag, inizio_df as inizio_sede, fine_df as fine_sede  from aa  
            union all
            select id_insed, 'RP' as tipo, rp as sede_flag, inizio_rp as inizio_sede, fine_rp as fine_sede  from aa  
            union all
            select id_insed, 'UL' as tipo, ul as sede_flag, inizio_ul as inizio_sede, fine_ul as fine_sede  from aa  
            union all
            select id_insed, 'UP' as tipo, up as sede_flag, inizio_up as inizio_sede, fine_up as fine_sede  from aa  
            union all
            select id_insed, 'SC' as tipo, sc as sede_flag, inizio_sc as inizio_sede, fine_sc as fine_sede  from aa 
        ), pezzi as (
            select distinct fine_sede as pezzo from bb  where fine_sede is not null
        ), di2 as (
        select 1 as dentro, id_insed,tipo,sede_flag, inizio_sede, fine_sede,  CONVERT(VARCHAR(50),inizio_sede,102) +'#'+  CONVERT(VARCHAR(50),fine_sede,102) as parentela from bb join pezzi on pezzo = inizio_sede or pezzo = fine_sede
        union all
        select 1 as dentro, id_insed,tipo,sede_flag, inizio_sede, pezzo as fine_sede,  CONVERT(VARCHAR(50),inizio_sede,102) +'#'+ CONVERT(VARCHAR(50),coalesce(fine_sede,pezzo),102) as parentela from bb join pezzi on pezzo > inizio_sede and (pezzo < fine_sede or fine_sede is null)
        union all
        select 1 as dentro, id_insed,tipo,sede_flag, pezzo+1,fine_sede,  CONVERT(VARCHAR(50),inizio_sede,102) +'#'+ CONVERT(VARCHAR(50),fine_sede,102) as parentela from bb join pezzi on pezzo > inizio_sede and pezzo < fine_sede
        --union all
        --select 0 as dentro, id_insed,tipo,0 ,pezzo,inizio_sede-1,  CONVERT(VARCHAR(50),inizio_sede,102) +'#'+ CONVERT(VARCHAR(50),fine_sede,102)as parentela from bb join pezzi on pezzo < inizio_sede 
        --union all
        --select 0 as dentro, id_insed,tipo,0 ,fine_sede +1 ,pezzo,  CONVERT(VARCHAR(50),inizio_sede,102) +'#'+ CONVERT(VARCHAR(50),fine_sede,102) as parentela from bb join pezzi on pezzo > fine_sede 
        ), fin1 as( select id_insed, inizio_sede, (fine_sede) as fine_sede , MAX(parentela) as parentela
        , max(case when tipo = 'SL' then sede_flag else 0 end) as SL
        , max(case when tipo = 'UE' then sede_flag else 0 end) as UE
        , max(case when tipo = 'DF' then sede_flag else 0 end) as DF
        , max(case when tipo = 'RP' then sede_flag else 0 end) as RP
        , max(case when tipo = 'UL' then sede_flag else 0 end) as UL
        , max(case when tipo = 'UP' then sede_flag else 0 end) as UP
        , max(case when tipo = 'SC' then sede_flag else 0 end) as SC
        from  di2 where inizio_sede is not null 
        group by id_insed, inizio_sede, fine_sede)
        select id_insed, min(inizio_sede) as inizio_sede, max(fine_sede) as fine_sede,SL,UE,DF,RP,UL,UP,SC, max(parentela) as parentela  from fin1  where SL+UE+DF+RP+UL+UP+SC  >0 and fine_sede is not null
        group by id_insed,SL,UE,DF,RP,UL,UP,SC ,parentela
        -- nota al momento del raggruppamento finale, dovrei incollare insieme le righe con gli stessi flag,e stesso insediamento, E date adiacenti (ma non è semplice)
        
        ) 
  ;      
GO
 



/****** Object:  UserDefinedFunction [dbo].[bits_at_one_in_varbinary]    Script Date: 03/03/2021 12:23:16 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO




 -- drop    FUNCTION [dbo].[Get_SeHaServizioAgentMd]
go

CREATE  FUNCTION [dbo].Get_SeHaServizioAgentMd (@codice_part varchar(20),@id_anagrafica numeric(12,0), @agente varchar(64))  returns int
as   
begin 
   /*
   STAGINGMD DOPO ACQUISIZIONE DA MD: se AGENT è PWCLIENT mando la persona. se no nulla
   PANDORA: se esiste la persona la aggiorno, se non esiste la persona non la inserisco. mette agent 60_AMM_GA
   STAGING4PANDORA DOPO ACQUISIZIONE DA MD: se AGENT non è 60_AMM_GA mando la persona. se lo è nulla
   */
   declare @AgenteControllo varchar(32) = @codice_part+'_AMM_GA' --IPOTIZZO 60_AMM_GA
   declare @rv int =-1
	
    if (@agente <> @AgenteControllo or @agente is null ) begin 
		set @rv= dbo.Get_SeHaServizio(@codice_part ,@id_anagrafica);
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

  DECLARE @Cinfo VARBINARY(128)  
      SELECT @Cinfo = Context_Info()  
      IF @Cinfo = 0x66666  
            RETURN  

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
      select i.ute_upd, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  i.id_anagrafica, NULL, --i.ENTE --, i.PERSONA, 
	  NULL 
	  from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'D', dbo.ToOID(i.codice_part,i.id_anagrafica), 0x000000000000000000000000, null, 0, getdate(),  dbo.ToOID(i.codice_part,i.id_anagrafica), NULL --i.PERSONA
	  select i.ute_upd, @table_name, @oidTable, 'D', i.id, 0x000000000000000000000000, null, 0, getdate(),  i.id_anagrafica, NULL --i.PERSONA
      from deleted i;
    end;
  else if(@cd = 0)
    begin -- INSERT
      
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
	  select i.ute_upd, @table_name, @oidTable, 'I', i.id,  0x0000000000000000000000,  null, 0 , getdate(),  i.id_anagrafica, NULL --i.PERSONA
     
      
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

    DECLARE @Cinfo VARBINARY(128)  
      SELECT @Cinfo = Context_Info()  
      IF @Cinfo = 0x66666  
            RETURN 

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

    DECLARE @Cinfo VARBINARY(128)  
      SELECT @Cinfo = Context_Info()  
      IF @Cinfo = 0x66666  
            RETURN 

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
	  select i.ute_upd, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  i.id_anagrafica,  null, --i.ENTE --, i.PERSONA, 
	  NULL --cast(d.VERSION as binary(8))
      from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid)
     -- select SYSTEM_USER, @table_name, @oidTable, 'D', dbo.ToOID(i.codice_part,i.id), 0x000000000000000000000000, null, 0, getdate(),  dbo.ToOID(i.codice_part,i.id_anagrafica),  dbo.ToOID(i.codice_part,i.id_indipendente) --i.PERSONA
	  select i.ute_upd, @table_name, @oidTable, 'D', i.id, 0x000000000000000000000000, null, 0, getdate(), i.id_anagrafica, null --i.PERSONA
      from deleted i;
    end;
  else if(@cd = 0)
    begin -- INSERT
      
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
		--select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id), 0x0000000000000000000000,
      select i.ute_upd, @table_name, @oidTable, 'I', i.id, 0x0000000000000000000000,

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

    DECLARE @Cinfo VARBINARY(128)  
      SELECT @Cinfo = Context_Info()  
      IF @Cinfo = 0x66666  
            RETURN 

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
      
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
		--select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id), 0x0000000000000000000000,
      select SYSTEM_USER, @table_name, @oidTable, 'I', i.id, 0x0000000000000000000000,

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

    DECLARE @Cinfo VARBINARY(128)  
      SELECT @Cinfo = Context_Info()  
      IF @Cinfo = 0x66666  
            RETURN 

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
      select i.ute_upd, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  i.id_cliente , null ,null --i.ENTE --, i.PERSONA, befofev
	  from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status ,data_cre, ente_oid, persona_oid)
	  select i.ute_upd, @table_name, @oidTable, 'D', i.id, 0x000000000000000000000000, null, 0, getdate(),    i.id_cliente , null  --i.ENTE --, i.PERSONA,
      from deleted i;
    end;
  else if(@cd = 0)
    begin -- INSERT
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status, data_cre, ente_oid, persona_oid)
	  select i.ute_upd, @table_name, @oidTable, 'I', i.id, 0x0000000000000000000000, null, 0 , getdate(),    i.id_cliente , null  --i.ENTE --, i.PERSONA,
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

    DECLARE @Cinfo VARBINARY(128)  
      SELECT @Cinfo = Context_Info()  
      IF @Cinfo = 0x66666  
            RETURN 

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











/****** Object:  Trigger [dbo].[anagrafiche_vr_2Golem_iud_trg]    Script Date: 21/01/2021 11:14:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- drop  trigger [dbo].[dati_indirizzi_2Golem_iud_trg] 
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

    DECLARE @Cinfo VARBINARY(128)  
      SELECT @Cinfo = Context_Info()  
      IF @Cinfo = 0x66666  
            RETURN 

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
      select i.ute_upd, @table_name, @oidTable, 'U', i.id , 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(), i.id_anagrafica,null , NULL --i.ENTE --, i.PERSONA, --,before --TODO
	  from inserted i inner join deleted d  on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status ,data_cre, ente_oid, persona_oid)
	  select i.ute_upd, @table_name, @oidTable, 'D', i.id, 0x000000000000000000000000, null, 0, getdate(), i.id_anagrafica , NULL --i.PERSONA
      from deleted i;
    end;
  else if(@cd = 0)
    begin -- INSERT
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status , data_cre, ente_oid, persona_oid)
	  select i.ute_upd, @table_name, @oidTable, 'I', i.id,       0x0000000000000000000000,	  null, 0  , getdate(),i.id_anagrafica , NULL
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

    DECLARE @Cinfo VARBINARY(128)  
      SELECT @Cinfo = Context_Info()  
      IF @Cinfo = 0x66666  
            RETURN 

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
      select i.ute_upd, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  i.id_anagrafica,null,null --i.ENTE --, i.PERSONA, befofev
	  from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status ,data_cre, ente_oid, persona_oid)
	  select i.ute_upd, @table_name, @oidTable, 'D', i.id, 0x000000000000000000000000, null, 0, getdate(),  i.id_anagrafica,null--i.ENTE --, i.PERSONA,
      from deleted i;
    end;
  else if(@cd = 0)
    begin -- INSERT
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status, data_cre, ente_oid, persona_oid)
	  select i.ute_upd, @table_name, @oidTable, 'I', i.id, 0x0000000000000000000000, null, 0 , getdate(),  i.id_anagrafica,null--i.ENTE --, i.PERSONA,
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
-- drop   trigger [dbo].[inail_2Golem_iud_trg]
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

    DECLARE @Cinfo VARBINARY(128)  
      SELECT @Cinfo = Context_Info()  
      IF @Cinfo = 0x66666  
            RETURN 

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
	  NULL 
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

      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
	  select SYSTEM_USER, @table_name, @oidTable, 'I', i.id,  0x0000000000000000000000,  null, 0 , getdate(),  i.id_anagrafica, NULL --i.PERSONA
     
      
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
-- drop   trigger [dbo].[inps_2Golem_iud_trg]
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

  DECLARE @Cinfo VARBINARY(128)  
      SELECT @Cinfo = Context_Info()  
      IF @Cinfo = 0x66666  
            RETURN 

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
	  NULL 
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
     
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
	  select SYSTEM_USER, @table_name, @oidTable, 'I', i.id,  0x0000000000000000000000,  null, 0 , getdate(),  i.id_anagrafica, NULL --i.PERSONA
     
      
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
-- drop   trigger [dbo].[divisione_art36_2Golem_iud_trg]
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

    DECLARE @Cinfo VARBINARY(128)  
      SELECT @Cinfo = Context_Info()  
      IF @Cinfo = 0x66666  
            RETURN 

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
	  NULL 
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
    
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
	  select SYSTEM_USER, @table_name, @oidTable, 'I', i.id,  0x0000000000000000000000,  null, 0 , getdate(),  i.id_anagrafica, NULL --i.PERSONA
     
      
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
-- drop   trigger [dbo].[pec_2Golem_iud_trg]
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

    DECLARE @Cinfo VARBINARY(128)  
      SELECT @Cinfo = Context_Info()  
      IF @Cinfo = 0x66666  
            RETURN 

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
      select i.ute_upd, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  i.id_anagrafica, NULL, --i.ENTE --, i.PERSONA, 
	  NULL 
	  from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid,extra)
      --select SYSTEM_USER, @table_name, @oidTable, 'D', dbo.ToOID(i.codice_part,i.id_anagrafica), 0x000000000000000000000000, null, 0, getdate(),  dbo.ToOID(i.codice_part,i.id_anagrafica), NULL --i.PERSONA
	  select i.ute_upd, @table_name, @oidTable, 'D', ai.id, 0x000000000000000000000000, null, 0, getdate(),  i.id_anagrafica, NULL, 'DEL ID=' + cast(i.id as varchar(20))  --i.PERSONA
      from deleted i join anagrafiche_id ai on i.codice_part = ai.codice_part and i.id_anagrafica = ai.id_anagrafica;
    end;
  else if(@cd = 0)
    begin -- INSERT
      
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
	  select i.ute_upd, @table_name, @oidTable, 'I', i.id,  0x0000000000000000000000,  null, 0 , getdate(),  i.id_anagrafica, NULL --i.PERSONA
     
      
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO

ALTER TABLE [dbo].[pec] ENABLE TRIGGER [pec_2Golem_iud_trg]
GO





/****** Object:  Trigger [dbo].[trasformazioni_2Golem_iud_trg]    Script Date: 30/05/2022 22:10:17 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE trigger [dbo].[trasformazioni_2Golem_iud_trg] on [dbo].[trasformazioni] after insert, update, delete 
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

  set @oidTable = 0;
  set @table_name = 'trasformazioni';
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
	  NULL 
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
     
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
	  select SYSTEM_USER, @table_name, @oidTable, 'I', i.id,  0x0000000000000000000000,  null, 0 , getdate(),  i.id_anagrafica, NULL --i.PERSONA
     
      
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO

ALTER TABLE [dbo].[trasformazioni] ENABLE TRIGGER [trasformazioni_2Golem_iud_trg]
GO



/****** O 17 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE trigger [dbo].[privacy_2Golem_iud_trg] on [dbo].[privacy] after insert, update, delete 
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

  set @oidTable = 0;
  set @table_name = 'privacy';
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
	  NULL 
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
     
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
	  select SYSTEM_USER, @table_name, @oidTable, 'I', i.id,  0x0000000000000000000000,  null, 0 , getdate(),  i.id_anagrafica, NULL --i.PERSONA
     
      
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO
ALTER TABLE [dbo].[privacy] ENABLE TRIGGER [privacy_2Golem_iud_trg]
GO



/****** O 17 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE trigger [dbo].[medici_competenti_2Golem_iud_trg] on [dbo].[medici_competenti] after insert, update, delete 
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

  set @oidTable = 0;
  set @table_name = 'medici_competenti';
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
	  NULL 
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
     
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
	  select SYSTEM_USER, @table_name, @oidTable, 'I', i.id,  0x0000000000000000000000,  null, 0 , getdate(),  i.id_anagrafica, NULL --i.PERSONA
     
      
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO
ALTER TABLE [dbo].[medici_competenti] ENABLE TRIGGER [medici_competenti_2Golem_iud_trg]
GO




CREATE trigger [dbo].[pensionati_2Golem_iud_trg] on [dbo].[pensionati] after insert, update, delete 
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


  set @oidTable = 0;
  set @table_name = 'pensionati';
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
      select i.ute_upd, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  NULL,i.id_anagrafica,  --i.ENTE --, i.PERSONA, 
	  NULL 
	  from inserted i inner join deleted d on i.id=d.id;
    end;
   else if(@ci = 0)
    begin -- DELETE
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              ,data_cre, ente_oid, persona_oid,extra)
      --select SYSTEM_USER, @table_name, @oidTable, 'D', dbo.ToOID(i.codice_part,i.id_anagrafica), 0x000000000000000000000000, null, 0, getdate(),  dbo.ToOID(i.codice_part,i.id_anagrafica), NULL --i.PERSONA
	  select i.ute_upd, @table_name, @oidTable, 'D', ai.id, 0x000000000000000000000000, null, 0, getdate(), NULL, i.id_anagrafica,  'DEL ID=' + cast(i.id as varchar(20))  --i.PERSONA
      from deleted i join anagrafiche_id ai on i.codice_part = ai.codice_part and i.id_anagrafica = ai.id_anagrafica;
    end;
  else if(@cd = 0)
    begin -- INSERT
      
      -- Inserisco i dati nel Log
      insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                              , data_cre, ente_oid, persona_oid)
      --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
	  select i.ute_upd, @table_name, @oidTable, 'I', i.id,  0x0000000000000000000000,  null, 0 , getdate(),NULL,  i.id_anagrafica  --i.PERSONA
     
      
      from inserted i;
    end;
    
 -- Inserisco solo le operazioni di MD in ops_log
 
 if SYSTEM_USER = @golemUser return;
      
end;
GO




 -- disable



ALTER TABLE [dbo].[anagrafiche_id] DISABLE TRIGGER [anagrafiche_id_2Golem_iud_trg]
Go

ALTER TABLE [dbo].[anagrafiche_vr] DISABLE TRIGGER [anagrafiche_vr_2Golem_iud_trg]
GO

ALTER TABLE [dbo].[contatti] DISABLE TRIGGER [contatti_2Golem_iud_trg]
GO

ALTER TABLE [dbo].[indipendenti] DISABLE TRIGGER [indipendenti_2Golem_iud_trg]
GO

ALTER TABLE [dbo].[servizi_comprati] DISABLE TRIGGER [servizi_comprati_2Golem_iud_trg]
GO

ALTER TABLE [dbo].[attivita_fiscale_2007] DISABLE TRIGGER [attivita_fiscale_2007_2Golem_iud_trg]
GO

ALTER TABLE [dbo].[dati_indirizzi] DISABLE TRIGGER [dati_indirizzi_2Golem_iud_trg]
GO

ALTER TABLE [dbo].[anagrafiche_inf] DISABLE TRIGGER [anagrafiche_inf_2Golem_iud_trg]
GO

ALTER TABLE [dbo].[inail] DISABLE TRIGGER [inail_2Golem_iud_trg]
GO

ALTER TABLE [dbo].[inps] DISABLE TRIGGER [inps_2Golem_iud_trg]
GO

ALTER TABLE [dbo].[divisione_art36] DISABLE TRIGGER [divisione_art36_2Golem_iud_trg]
GO

ALTER TABLE [dbo].[pec] DISABLE TRIGGER [pec_2Golem_iud_trg]
GO

ALTER TABLE [dbo].[trasformazioni] disable trigger [trasformazioni_2Golem_iud_trg]
GO

ALTER TABLE [dbo].[privacy] disable trigger [privacy_2Golem_iud_trg]
GO

ALTER TABLE [dbo].[medici_competenti] disable trigger [medici_competenti_2Golem_iud_trg]
GO

ALTER TABLE [dbo].[pensionati] disable TRIGGER [pensionati_2Golem_iud_trg]
GO



/*

controlli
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



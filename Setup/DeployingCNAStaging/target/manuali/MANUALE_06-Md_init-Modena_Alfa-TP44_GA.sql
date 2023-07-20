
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


create view dbo.CASIND_SETTORE_VW as 
select C_SETTORE,SETTORE from CASIND
GO



 
create FUNCTION [dbo].[FromNameListToPositionListB](@CLASSE varchar(64), @colupd_nomi varchar(MAX))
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
declare @errori varchar(2000)
set @result =''
set @errori =''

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
go



USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_TP44_GA_staging_dipendenze]  FROM [dbo].[TP44_GA_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[TP44_GA_staging_dipendenze]  where PACCO like 'pan%';
GO


*/





USE [MD_TP44_GA]
GO



-- ****************** agente


ALTER TABLE dbo.[ops_log_all] ADD agente varchar(64)
GO
ALTER TABLE dbo.[ops_log_all_old] ADD agente varchar(64)
GO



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


--trigger condiviso
--drop  trigger [dbo].[PEC_id_pandora]

CREATE trigger [dbo].[PEC_id_pandora] on [dbo].[PEC] after insert
as
begin
  SET NOCOUNT ON;
  update p
  set p.id_pandora = 'MO'+ cast(new.oid as varchar(20))
  from pec p JOIN inserted AS new ON new.oid = p.oid 
  where p.id_pandora is  null
end;
GO

ALTER TABLE [dbo].[PEC] ENABLE TRIGGER [PEC_id_pandora]
GO

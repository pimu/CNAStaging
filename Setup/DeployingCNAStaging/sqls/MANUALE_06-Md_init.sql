
USE [{MD.dbname}]
GO

--ParlaConMDSixtema

-- drop function Get_SeAgentPWClient
CREATE  FUNCTION [dbo].Get_SeAgentPWClient (@agente varchar(64))  returns int
as   
begin 
  /*
  1)STAGINGMD DOPO ACQUISIZIONE DA MD: se AGENT è PWCLIENT mando la persona. se no nulla
  2)PANDORA: se esiste la persona la aggiorno, se non esiste la persona non la inserisco. mette agent PIPPO
  3)STAGING4PANDORA DOPO ACQUISIZIONE DA MD: se AGENT non è PIPPO mando la persona. se lo è nulla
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






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_{dbtag}_staging_dipendenze]  FROM [dbo].[{dbtag}_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[{dbtag}_staging_dipendenze]  where PACCO like 'pan%';
GO


*/


delete from [dbo].[{dbtag}_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;

INSERT [dbo].[{dbtag}_staging_pacchi] ([OID], [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES (98, N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[{dbtag}_staging_pacchi] ([OID], [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES (99, N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[{dbtag}_staging_pacchi] ([OID], [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES (100, N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO


delete from [dbo].[{dbtag}_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

INSERT [dbo].[{dbtag}_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[{dbtag}_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[{dbtag}_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO', '19,15,17,22,18,16')
GO
INSERT [dbo].[{dbtag}_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO





USE [{MD.dbname}]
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

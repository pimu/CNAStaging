


USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_{dbtag}_staging_dipendenze]  FROM [dbo].[{dbtag}_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[{dbtag}_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[{dbtag}_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[{dbtag}_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[{dbtag}_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[{dbtag}_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[{dbtag}_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[{dbtag}_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[{dbtag}_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[{dbtag}_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[{dbtag}_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[{dbtag}_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[{dbtag}_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[{dbtag}_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO




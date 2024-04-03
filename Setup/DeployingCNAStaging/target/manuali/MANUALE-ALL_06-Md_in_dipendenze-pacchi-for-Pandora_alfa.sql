


USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA60_staging_dipendenze]  FROM [dbo].[PA60_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA60_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA60_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA60_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA60_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA60_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA60_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA60_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA60_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA60_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA33_staging_dipendenze]  FROM [dbo].[PA33_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA33_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA33_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA33_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA33_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA33_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA33_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA33_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA33_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA33_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA92_staging_dipendenze]  FROM [dbo].[PA92_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA92_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA92_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA92_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA92_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA92_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA92_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA92_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA92_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA92_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA41_staging_dipendenze]  FROM [dbo].[PA41_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA41_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA41_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA41_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA41_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA41_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA41_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA41_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA41_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA41_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA42_staging_dipendenze]  FROM [dbo].[PA42_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA42_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA42_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA42_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA42_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA42_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA42_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA42_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA42_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA42_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA31_staging_dipendenze]  FROM [dbo].[PA31_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA31_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA31_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA31_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA31_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA31_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA31_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA31_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA31_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA31_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA31_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA31_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA31_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA31_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA12_staging_dipendenze]  FROM [dbo].[PA12_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA12_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA12_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA12_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA12_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA12_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA12_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA12_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA12_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA12_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA80_staging_dipendenze]  FROM [dbo].[PA80_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA80_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA80_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA80_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA80_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA80_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA80_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA80_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA80_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA80_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA78_staging_dipendenze]  FROM [dbo].[PA78_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA78_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA78_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA78_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA78_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA78_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA78_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA78_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA78_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA78_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA43_staging_dipendenze]  FROM [dbo].[PA43_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA43_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA43_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA43_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA43_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA43_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA43_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA43_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA43_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA43_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA81_staging_dipendenze]  FROM [dbo].[PA81_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA81_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA81_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA81_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA81_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA81_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA81_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA81_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA81_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA81_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA71_staging_dipendenze]  FROM [dbo].[PA71_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA71_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA71_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA71_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA71_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA71_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA71_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA71_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA71_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA71_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA79_staging_dipendenze]  FROM [dbo].[PA79_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA79_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA79_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA79_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA79_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA79_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA79_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA79_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA79_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA79_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA61_staging_dipendenze]  FROM [dbo].[PA61_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA61_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA61_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA61_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA61_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA61_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA61_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA61_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA61_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA61_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA61_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA61_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA61_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA61_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA51_staging_dipendenze]  FROM [dbo].[PA51_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA51_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA51_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA51_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA51_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA51_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA51_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA51_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA51_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA51_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA74_staging_dipendenze]  FROM [dbo].[PA74_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA74_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA74_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA74_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA74_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA74_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA74_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA74_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA74_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA74_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA44_staging_dipendenze]  FROM [dbo].[PA44_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA44_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA44_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA44_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA44_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA44_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA44_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA44_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA44_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA44_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_TP44_GA_staging_dipendenze]  FROM [dbo].[TP44_GA_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[TP44_GA_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[TP44_GA_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[TP44_GA_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[TP44_GA_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[TP44_GA_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[TP44_GA_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[TP44_GA_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[TP44_GA_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[TP44_GA_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[TP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[TP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[TP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[TP44_GA_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA46_staging_dipendenze]  FROM [dbo].[PA46_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA46_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA46_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA46_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA46_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA46_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA46_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA46_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA46_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA46_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA46_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA46_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA46_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA46_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA52_staging_dipendenze]  FROM [dbo].[PA52_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA52_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA52_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA52_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA52_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA52_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA52_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA52_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA52_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA52_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA62_staging_dipendenze]  FROM [dbo].[PA62_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA62_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA62_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA62_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA62_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA62_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA62_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA62_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA62_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA62_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA62_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA62_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA62_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA62_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA89_staging_dipendenze]  FROM [dbo].[PA89_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA89_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA89_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA89_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA89_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA89_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA89_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA89_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA89_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA89_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA89_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA89_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA89_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA89_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA47_staging_dipendenze]  FROM [dbo].[PA47_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA47_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA47_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA47_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA47_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA47_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA47_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA47_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA47_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA47_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA47_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA47_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA47_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA47_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA72_staging_dipendenze]  FROM [dbo].[PA72_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA72_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA72_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA72_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA72_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA72_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA72_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA72_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA72_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA72_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA48_staging_dipendenze]  FROM [dbo].[PA48_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA48_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA48_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA48_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA48_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA48_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA48_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA48_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA48_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA48_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA45_staging_dipendenze]  FROM [dbo].[PA45_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA45_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA45_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA45_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA45_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA45_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA45_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA45_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA45_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA45_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA49_staging_dipendenze]  FROM [dbo].[PA49_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA49_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA49_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA49_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA49_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA49_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA49_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA49_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA49_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA49_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA49_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA49_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA49_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA49_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA10_staging_dipendenze]  FROM [dbo].[PA10_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA10_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA10_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA10_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA10_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA10_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA10_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA10_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA10_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA10_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PA04_staging_dipendenze]  FROM [dbo].[PA04_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PA04_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PA04_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PA04_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PA04_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA04_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PA04_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA04_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PA04_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PA04_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PA04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO




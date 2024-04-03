


USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP60_staging_dipendenze]  FROM [dbo].[PP60_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP60_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP60_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP60_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP60_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP60_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP60_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP60_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP60_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP60_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP60_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP33_staging_dipendenze]  FROM [dbo].[PP33_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP33_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP33_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP33_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP33_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP33_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP33_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP33_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP33_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP33_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP33_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP92_staging_dipendenze]  FROM [dbo].[PP92_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP92_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP92_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP92_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP92_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP92_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP92_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP92_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP92_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP92_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP92_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP41_staging_dipendenze]  FROM [dbo].[PP41_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP41_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP41_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP41_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP41_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP41_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP41_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP41_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP41_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP41_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP41_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP42_staging_dipendenze]  FROM [dbo].[PP42_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP42_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP42_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP42_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP42_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP42_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP42_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP42_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP42_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP42_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP42_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP31_staging_dipendenze]  FROM [dbo].[PP31_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP31_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP31_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP31_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP31_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP31_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP31_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP31_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP31_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP31_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP31_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP31_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP31_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP31_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP12_staging_dipendenze]  FROM [dbo].[PP12_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP12_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP12_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP12_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP12_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP12_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP12_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP12_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP12_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP12_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP12_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP80_staging_dipendenze]  FROM [dbo].[PP80_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP80_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP80_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP80_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP80_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP80_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP80_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP80_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP80_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP80_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP80_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP78_staging_dipendenze]  FROM [dbo].[PP78_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP78_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP78_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP78_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP78_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP78_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP78_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP78_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP78_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP78_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP78_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP43_staging_dipendenze]  FROM [dbo].[PP43_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP43_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP43_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP43_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP43_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP43_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP43_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP43_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP43_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP43_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP43_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP81_staging_dipendenze]  FROM [dbo].[PP81_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP81_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP81_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP81_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP81_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP81_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP81_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP81_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP81_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP81_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP81_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP71_staging_dipendenze]  FROM [dbo].[PP71_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP71_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP71_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP71_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP71_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP71_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP71_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP71_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP71_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP71_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP71_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP79_staging_dipendenze]  FROM [dbo].[PP79_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP79_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP79_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP79_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP79_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP79_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP79_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP79_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP79_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP79_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP79_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP61_staging_dipendenze]  FROM [dbo].[PP61_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP61_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP61_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP61_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP61_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP61_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP61_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP61_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP61_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP61_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP61_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP61_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP61_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP61_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP51_staging_dipendenze]  FROM [dbo].[PP51_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP51_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP51_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP51_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP51_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP51_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP51_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP51_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP51_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP51_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP51_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP74_staging_dipendenze]  FROM [dbo].[PP74_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP74_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP74_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP74_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP74_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP74_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP74_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP74_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP74_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP74_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP74_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP44_staging_dipendenze]  FROM [dbo].[PP44_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP44_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP44_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP44_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP44_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP44_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP44_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP44_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP44_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP44_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP44_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP46_staging_dipendenze]  FROM [dbo].[PP46_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP46_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP46_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP46_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP46_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP46_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP46_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP46_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP46_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP46_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP46_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP46_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP46_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP46_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP52_staging_dipendenze]  FROM [dbo].[PP52_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP52_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP52_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP52_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP52_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP52_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP52_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP52_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP52_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP52_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP52_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP62_staging_dipendenze]  FROM [dbo].[PP62_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP62_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP62_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP62_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP62_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP62_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP62_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP62_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP62_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP62_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP62_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP62_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP62_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP62_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP89_staging_dipendenze]  FROM [dbo].[PP89_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP89_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP89_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP89_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP89_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP89_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP89_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP89_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP89_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP89_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP89_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP89_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP89_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP89_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP47_staging_dipendenze]  FROM [dbo].[PP47_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP47_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP47_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP47_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP47_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP47_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP47_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP47_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP47_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP47_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP47_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP47_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP47_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP47_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP72_staging_dipendenze]  FROM [dbo].[PP72_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP72_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP72_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP72_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP72_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP72_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP72_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP72_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP72_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP72_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP72_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP48_staging_dipendenze]  FROM [dbo].[PP48_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP48_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP48_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP48_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP48_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP48_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP48_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP48_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP48_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP48_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP48_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP45_staging_dipendenze]  FROM [dbo].[PP45_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP45_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP45_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP45_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP45_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP45_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP45_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP45_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP45_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP45_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP45_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP49_staging_dipendenze]  FROM [dbo].[PP49_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP49_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP49_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP49_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP49_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP49_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP49_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP49_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP49_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP49_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP49_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP49_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP49_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP49_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP10_staging_dipendenze]  FROM [dbo].[PP10_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP10_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP10_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP10_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP10_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP10_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP10_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP10_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP10_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP10_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP10_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO






USE [CNAStaging]



/*

DA ESEGUIRE SOLO NEL GIORNO DEL PASSAGGIO DEFINITIVO, non nei giorni precedenti


USE [CNAStaging]
SELECT *  into [dbo].[ZZ_PP04_staging_dipendenze]  FROM [dbo].[PP04_staging_dipendenze]  where PACCO like 'pan%';
delete  FROM [dbo].[PP04_staging_dipendenze]  where PACCO like 'pan%';
GO


*/

delete from [dbo].[PP04_staging_dipendenze] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go

delete from [dbo].[PP04_staging_pacchi] where pacco in ('BidiPc','BidiPe','BidiCo') ;
go



INSERT [dbo].[PP04_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP04_staging_pacchi] ) ,N'BidiPc', N'pacco per bidirezionalita pec', N'FILE:PANDORA_PEC.sql', N'Query xml per BIDREZIONALE PEC', N'Pandora.PEC_ENTE')
GO
INSERT [dbo].[PP04_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP04_staging_pacchi] ) ,N'BidiPe', N'pacco per bidirezionalita persona', N'FILE:PANDORA_PERSONE_GA.sql', N'Query xml per BIDREZIONALE PERSONA', N'Pandora.PERSONE_GA')
GO
INSERT [dbo].[PP04_staging_pacchi] ( oid, [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES ( (select max(oid)+1 from [dbo].[PP04_staging_pacchi] )  , N'BidiCo', N'pacco per bidirezionalita colleghi', N'FILE:PANDORA_COLLEGHI2.sql', N'Query xml per BIDREZIONALE COLLEGHI', N'Pandora.COLLEGHI2')
GO



INSERT [dbo].[PP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPc', N'PEC', N'*', N'0', N'select {2} as ''@ENTE_OID'',''ENTE'' as ''!ENTE_TABLE?'' , p.oid as ''@PEC_OID'' from ENTE E join pec p on p.ente = e.oid where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'PERSONA', N'*', N'0', N'select {1} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p where  p.oid={1} and dbo.Get_SeAgentPWClient(''{6}'') >0', NULL, NULL)
GO
INSERT [dbo].[PP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiPe', N'DATI_INDIRIZZO', N'*', N'0', N'select {3} as ''@PERSONA_OID'',''PERSONA'' as ''!PERSONA_TABLE?'' from persona p join dati_indirizzo di on p.oid=di.persona where   di.oid={1}  and dbo.Get_SeAgentPWClient(''{6}'') >0', '	COD_COMUNE,INDIRIZZO,NUM_CIVICO,CAP,LOCALITA,TOPONIMO ,RE,DF,DATA_VAR_INDIRIZZO', '19,15,14,21,17,22,18,20,16')
GO
INSERT [dbo].[PP04_staging_dipendenze] ( [PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES ( N'BidiCo', N'DIPENDENTE', N'*', N'0', N'WITH X as (select ROW_NUMBER() over (partition by DIPENDENTE.PERSONA, CNA_SISTEMA.OID order by DIPENDENTE.DATA_ASS desc) as InvPos, DIPENDENTE.PERSONA as ''@PERSONA_OID'', ''PERSONA'' as ''!PERSONA_TABLE?'', CNA_SISTEMA.OID as ''@CNA_SISTEMA_OID'' , DIPENDENTE.OID as  ''@DIPENDENTE_OID'' FROM DIPENDENTE join ENTE on ENTE.OID=DIPENDENTE.ENTE join CNA_SISTEMA on CNA_SISTEMA.ENTE=ENTE.OID and CNA_SISTEMA.GESTIONALE = ''P'') select * from X where InvPos=1 and [@DIPENDENTE_OID]={1}', NULL, NULL)
GO




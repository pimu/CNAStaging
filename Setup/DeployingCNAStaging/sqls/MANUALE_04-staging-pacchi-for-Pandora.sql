
USE [{MD.dbname}]
GO

-- #############################################
-- #############################################
-- #############################################

-- attenzione alla data tappo!
declare @dDataTappo VARCHAR(20); --datetime;
set @dDataTappo = '2099-12-31'; -- cast('2099-12-31' as datetime);

INSERT INTO  neb.CONFIGURAZIONI(CHIAVE, NOME, DESCRIZIONE, CHIAVE_PADRE, VALORE_INIZIALE)
VALUES ('anagrafiche', 'anagrafiche', 'Chiavi di configurazione ricevitore Pandora->Md', NULL, NULL)
;
INSERT INTO  neb.CONFIGURAZIONI(CHIAVE, NOME, DESCRIZIONE, CHIAVE_PADRE, VALORE_INIZIALE)
VALUES ('anagrafiche.gestoreAnagrafico', 'gestoreAnagrafico', 'Allineatore Anagrafico ricevitore Pandora->Md', 'anagrafiche', '')
;
INSERT INTO neb.CONFIGURAZIONI(CHIAVE, NOME, DESCRIZIONE, CHIAVE_PADRE, VALORE_INIZIALE)
VALUES ('anagrafiche.gestoreAnagrafico.tappoPandora2Md', 'tappoPandora2Md', 'data limite dell'' Allineatore Anagrafico. i record STORICIZZATI su MD con data inserimento fino a questa data non verranno eliminati.  ###### inserire data in forma AAAA-MM-GG come variabile di server',
'anagrafiche.gestoreAnagrafico', @dDataTappo)
;
go





USE [CNAStagingForPandora]
GO


delete from [dbo].[{Pandora.stagingprefixtable}staging_pacchi] where oid between 101 and 106;
go

INSERT [dbo].[{Pandora.stagingprefixtable}staging_pacchi] ([OID], [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES (101, N'ANAGID', N'pacco per test Anagrafiche_Id', N'select cast ((SELECT @PARAM1, @PARAM3 as OIDx FROM @PARAM2 WHERE OID=@PARAM3  FOR XML AUTO,ELEMENTS XSINIL) as XML)', N'query zero', N'ANAGRAFICHE_ID')
GO
INSERT [dbo].[{Pandora.stagingprefixtable}staging_pacchi] ([OID], [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES (102, N'MdEnte', N'pacco per gestire l''anagrafica ditta in md', N'FILE:MD_ENTE.SQL', N'query xml per ente per Md', N'Md.Ente')
GO
INSERT [dbo].[{Pandora.stagingprefixtable}staging_pacchi] ([OID], [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES (103, N'MdPers', N'pacco per gestire i dati anag delle persone', N'FILE:MD_PERSONA.SQL', N'queryxml per perso fisiche', N'Md.Persona')
GO
INSERT [dbo].[{Pandora.stagingprefixtable}staging_pacchi] ([OID], [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES (104, N'TESSE', N'pacco per il tessweb da Pandora', N'FILE:PND_TESS_ENTE.sql', N'Query xml per ente', N'Pandora.TessWeb')
GO
INSERT [dbo].[{Pandora.stagingprefixtable}staging_pacchi] ([OID], [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES (105, N'TESSP', N'pacco per il tessweb da Pandora', N'FILE:PND_TESS_PERSONA.sql', N'Query xml per persona', N'Pandora.TessWeb')
GO
INSERT [dbo].[{Pandora.stagingprefixtable}staging_pacchi] ([OID], [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES (106, N'TESSI', N'pacco per il tessweb da Pandora', N'FILE:PND_TESS_INDIPENDENTE.sql', N'Query xml per indipendente', N'Pandora.TessWeb')
GO

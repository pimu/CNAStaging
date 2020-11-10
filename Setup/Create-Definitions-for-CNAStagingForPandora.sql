use CNAStagingForPandora

INSERT [dbo].[PanP10_staging_pacchi] ([OID], [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES 
(101, N'ANAGID', N'pacco per test Anagrafiche_Id', N'select cast ((SELECT @PARAM1, @PARAM3 as OIDx FROM @PARAM2 WHERE OID=@PARAM3  FOR XML AUTO,ELEMENTS XSINIL) as XML)', N'query zero', N'ANAGRAFICHE_ID');

--INSERT [dbo].[PanP10_staging_dipendenze] ([PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (N'ANAGID', N'Anagrafiche_id', N'*', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE obs.ToOID(Anagrafiche_id.codice_part,Anagrafiche_id.id_anagrafica)={1}', NULL, NULL);
INSERT [dbo].[PanP10_staging_dipendenze] ([PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (N'ANAGID', N'Anagrafiche_id', N'*', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], ''*'' as [@PARAM1], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL);


--delete from [dbo].[PanP10_staging_dipendenze] 
--delete from [dbo].[PanP10_staging_pacchi] 

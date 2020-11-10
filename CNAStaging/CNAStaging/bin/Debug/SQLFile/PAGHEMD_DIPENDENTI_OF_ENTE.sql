select cast ((
	SELECT	persona.OID,
            CONVERT(VARCHAR(32),persona.PKEY,1) AS PKEY,
            persona.OWNER,
            CAST(persona.VERSION AS BIGINT) AS [VERSION],
			persona.[DATE_CRE]
			,persona.[DATE_UPD]
			,persona.[USER_CRE]
			,persona.[USER_UPD]
			,persona.[INIZIO]
			,persona.[FINE]
			,persona.[LOCALITA]
			,persona.[COMUNE_RESIDENZA]
			,persona.[UFFICIO_IMPOSTE]
			,persona.[USL]
			,persona.[VAR_DOMICILIO_AAAAMM]
			,persona.[DATA_DECESSO]
			,persona.[DATA_CANCELLAZIONE]
			,persona.[STATO_CIVILE]
			,persona.[VAR_ST_CIVILE_AAAAMM]
			,persona.[TITOLO_STUDIO]
			,persona.[IVS_COD_INPS]
			,persona.[COD_INPS]
			,persona.[COD_INPDAI]
			,persona.[COD_FASI]
			,persona.[INDIRIZZO]
			,persona.[CAP]
			,persona.[DATA_AGG]
			,persona.[TIPO_MOV]
			,persona.[COGNOME]
			,persona.[NOME]
			,persona.[DATA_NASCITA]
			,persona.[COMUNE_NASCITA]
			,persona.[COD_FISCALE]
			,persona.[SESSO]
			,persona.[PRE_TELEFONO]
			,persona.[NUM_TELEFONO]
			,persona.[CODICE_ASSEMBLAGGIO]
			,persona.[CITTADINANZA_ESTERA]
			,persona.[SAP]
			,persona.[SISTEMA_INCASSO]
			,persona.[COND_INC]
			,persona.[FIRMATO_DELEGA_ECO]
			,persona.[DATA_FIRMATO_DELEGA_ECO]
			,persona.[LINGUA]
			,persona.[COD_FISCALE_OLD]
			,persona.[OMO_CODICE]
			,persona.[C_BANCA]
			,persona.[C_CAB]
			,persona.[C_FILIALE]
			,persona.[C_CONTO_CORRENTE]
			,persona.[CIN_COORDINATE_BANCARIE]
			,persona.[NUM_CELLULARE]
			,persona.[DESCRIZIONE_TITOLO_STUDIO]
			,persona.[E_MAIL]
			,persona.[COMUNE_NAZIONALITA]
			,persona.[IBAN_PAESE]
			,persona.[IBAN_CHECK_DIGIT]
			,persona.[TIPO_DOC_RICONOSCIMENTO]
			,persona.[NUMERO_DOC_RICONOSCIMENTO]
			,persona.[ENTE_DOC_RICONOSCIMENTO]
			,persona.[DT_RILASCIO_DOC_RICONOSCIMENTO]
			,persona.[COMUNE_ENTE_DOC_RICONOSCIMENTO]
			,persona.[DESC_ATTIV_COMPLESSIVA]
			,persona.[ESTRATTO_X_ANTIRICICLAGGIO]
			,persona.[DATA_VAR_INDIRIZZO]
			,persona.[TIPO_CONTO_CORRENTE]
			,persona.[APPOGGIO]
			,persona.[LOCALITA_NASCITA]
			,persona.[LOCALITA_ENTE_DOC_RICONOSCIM]
			,persona.[NOTA]
			,persona.[DT_FINE_DOC_RICONOSCIMENTO]
			,persona.[TIPO_IDENTIFICAZIONE]
			,persona.[DATA_SCAD_PERMESSO_DI_SOGGIORNO]
			,persona.[CODICE]
			,persona.[INVIO_POSTA]
			,persona.[RID_COD_FISCALE]
--29012015
			,persona.[NAZIONE]
			,persona.[FORZATURA_PAGHE]



-- DATI_INDIRIZZO
			,(SELECT [OID]
--			,[PKEY]
            ,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
			,[OWNER]
--			,[VERSION]
			,[DATE_CRE]
			,[DATE_UPD]
			,[USER_CRE]
			,[USER_UPD]
			,[PERSONA]
			,[INIZIO]
			,[FINE]
			,[DATA_AGG]
			,[TIPO_MOV]
			,[COD_INDIRIZZO]
			,[DATA_VAR_INDIRIZZO]
			,[COD_COMUNE]
			,[TOPONIMO]
			,[INDIRIZZO]
			,[NUM_CIVICO]
			,[CAP]
			,[RE]
			,[DF]
			,[LOCALITA]
			,[TELEFONO]
			,[FAX]
			,[CELLULARE]
			,[E_MAIL]
			,[COD_LOCALITA]
			,[RP]
			,[NAZIONE]
			,[FLAG_TRASFORMAZIONE]
			FROM DATI_INDIRIZZO dati_indirizzo WHERE dati_indirizzo.PERSONA = persona.OID
			ORDER BY dati_indirizzo.FINE DESC
			FOR XML AUTO, ELEMENTS XSINIL, TYPE) as dati_indirizzo_root

-- start of 2015-05-15 addiction
-- COORDINATE_BANCARIE
	,(SELECT [OID]
       ,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
      ,[OWNER]
      ,[VERSION]
      ,[DATE_CRE]
      ,[DATE_UPD]
      ,[USER_CRE]
      ,[USER_UPD]
      ,[PERSONA]
      ,[INIZIO]
      ,[FINE]
      ,[DATA_AGG]
      ,[TIPO_MOV]
      ,[IBAN_PAESE]
      ,[IBAN_CHECK_DIGIT]
      ,[CIN_BBAN]
      ,[BANCA]
      ,[CAB]
      ,[CONTO_CORRENTE]
      ,[BIC]
      ,[IBAN]
      ,[IBAN_STATO_ESTERO]
      ,[FATTURAZIONE]
      ,[AUTORIZZAZIONE_ADDEBITO_FATT]
      ,[CODICE_ENTE_EROGATORE]
      ,[TIPO_CODICE]
      ,[CODICE_CLIENTE_RID]
      ,[SERVIZIO_DR_PERSONA]
      ,[SERVIZIO_ICI_P]
      ,[SERVIZIO_IVS_P]
      ,[ACCREDITO_STIPENDIO]
      ,[REFERENZA_ESTERNA]
      ,[FIRMATO]
	  FROM COORDINATE_BANCARIE_P coordinate_bancarie_p WHERE coordinate_bancarie_p.PERSONA = persona.OID
			ORDER BY coordinate_bancarie_p.FINE DESC
			FOR XML AUTO, ELEMENTS XSINIL, TYPE) as coordinate_bancarie_p_root

--	[2013-10-14: no more contratto_cococo ...
--
---- CONTRATTO_COCOCO 
--			,(SELECT [OID]
----			,[PKEY]
--            ,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
--			,[OWNER]
----			,[VERSION]
--			,[DATE_CRE]
--			,[DATE_UPD]
--			,[USER_CRE]
--			,[USER_UPD]
--			,[PERSONA]
--			,[INIZIO]
--			,[FINE]
--			,[DATA_AGG]
--			,[TIPO_MOV]
--			,[COD_FISCALE]
--			,[DATA_INIZIO]
--			,[DATA_FINE]
--			,[IMPORTO_MENSILE]
--			,[IMP_MENS_PRECONVERSIONE]
--			,[DATA_SCADENZA_PREAVVISO]
--			FROM CONTRATTO_COCOCO contratto_cococo WHERE contratto_cococo.PERSONA = persona.OID
--			ORDER BY contratto_cococo.FINE DESC
--			FOR XML AUTO, ELEMENTS XSINIL, TYPE) as contratto_cococo_root

			,dipendente.[OID]
--			,dipendente.[PKEY]
            ,CONVERT(VARCHAR(32),dipendente.PKEY,1) AS PKEY
			,dipendente.[OWNER]
--			,dipendente.[VERSION]
			,dipendente.[DATE_CRE]
			,dipendente.[DATE_UPD]
			,dipendente.[USER_CRE]
			,dipendente.[USER_UPD]
			,dipendente.[PERSONA]
			,dipendente.[ENTE]
			,dipendente.[INIZIO]
			,dipendente.[FINE]
			,dipendente.[DATA_AGG]
			,dipendente.[TIPO_MOV]
			,dipendente.[DATA_ASS]
			,dipendente.[DATA_LIC]
			,dipendente.[COD_MECCANOGRAFICO]
			,dipendente.[DL_CONS_TRAT_DATI]
			,dipendente.[DL_CONS_TRAT_DATI_SENSIBILI]
			,dipendente.[DL_CONS_COMUNICAZIONE]
			,dipendente.[CNA_CONS_TRAT_DATI]
			,dipendente.[CNA_CONS_TRAT_DATI_SENSIBILI]
			,dipendente.[CNA_CONS_COMUNICAZIONE]
			,dipendente.[MAN_SICUREZZA_NEO_ASS]
			,dipendente.[C_BANCA]
			,dipendente.[C_CAB]
			,dipendente.[C_FILIALE]
			,dipendente.[C_CONTO_CORRENTE]
			,dipendente.[CIN_COORDINATE_BANCARIE]
			,dipendente.[RIF_MECCANOGRAFICO]
			,dipendente.[COCOCO]
			,dipendente.[COD_ATTIVITA_GLA]
			,dipendente.[COD_ALTRA_ASSIC_GLA]
			,dipendente.[TIPO_AUTO]
			,dipendente.[BUONO_PASTO]
			,dipendente.[IBAN_PAESE]
			,dipendente.[IBAN_CHECK_DIGIT]
			,dipendente.[COD_INSED]
			,dipendente.[TIPO_RAPPORTO]
			,dipendente.[CODICE_ATTIVITA_EMENS]
			,dipendente.[INDIRIZZO_E_MAIL]
			,dipendente.[ABILITAZIONE_INVIO_MODULISTICA]
-- 2013-09-05
			,dipendente.[INTERINALE]
			,dipendente.[PERCETTORE_ASSEGNO_MANTENIMENTO]


--	[2013-10-14: no more contratto_cococo ...
--
---- SCADENZIARIO_COCOCO (forse solo per DIPENDENTE)
--			,(SELECT [OID]
----			,[PKEY]
--            ,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
--			,[OWNER]
----			,[VERSION]
--			,[DATE_CRE]
--			,[DATE_UPD]
--			,[USER_CRE]
--			,[USER_UPD]
--			,[DIPENDENTE]
--			,[PERSONA]
--			,[INIZIO]
--			,[FINE]
--			,[DATA_AGG]
--			,[TIPO_MOV]
--			,[DATA_EROGAZIONE]
--			,[IMPORTO]
--			,[PERIODO_DA]
--			,[PERIODO_A]
--			,[IMPORTO_PRECONVERSIONE]
--			FROM SCADENZIARIO_COCOCO scadenziario_cococo WHERE scadenziario_cococo.DIPENDENTE = DIPENDENTE.OID
--			ORDER BY scadenziario_cococo.FINE DESC
--			FOR XML AUTO, ELEMENTS XSINIL, TYPE) as scadenziario_cococo_root

-- SCADENZIARIO_INDIP (forse solo per INDIPENDENTE)
			,(SELECT [OID]
--			,[PKEY]
            ,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
			,[OWNER]
--			,[VERSION]
			,[DATE_CRE]
			,[DATE_UPD]
			,[USER_CRE]
			,[USER_UPD]
			,[INDIPENDENTE]
			,[PERSONA]
			,[INIZIO]
			,[FINE]
			,[DATA_AGG]
			,[TIPO_MOV]
			,[DATA_EROGAZIONE]
			,[IMPORTO]
			,[PERIODO_DA]
			,[PERIODO_A]
--			FROM SCADENZIARIO_INDIP scadenziario_indip WHERE scadenziario_indip.INDIPENDENTE = dipendente.OID
			FROM SCADENZIARIO_INDIP scadenziario_indip WHERE 0 = 1
			ORDER BY scadenziario_indip.FINE DESC
			FOR XML AUTO, ELEMENTS XSINIL, TYPE) as scadenziario_indip_root

-- start of 2012-06-01 addiction PERSONA
-- SCADENZIARIO_INDIP (forse solo per INDIPENDENTE)
			,(SELECT [OID]
--			,[PKEY]
            ,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
			,[OWNER]
--			,[VERSION]
			,[DATE_CRE]
			,[DATE_UPD]
			,[USER_CRE]
			,[USER_UPD]
			,[INDIPENDENTE]
			,[PERSONA]
			,[INIZIO]
			,[FINE]
			,[DATA_AGG]
			,[TIPO_MOV]
			,[ANNO_RIF]
			,[MESE_RIF]
			,[NUM_PAT]
			,[GRUPPO_VOCE_INAIL]
			,[IMPORTO]
--			FROM POSIZIONE_INAIL posizione_inail WHERE posizione_inail.INDIPENDENTE = indipendente.OID
			FROM POSIZIONE_INAIL posizione_inail WHERE 0 = 1
			ORDER BY posizione_inail.FINE DESC
			FOR XML AUTO, ELEMENTS XSINIL, TYPE) as posizione_inail_root
-- end of 2012-06-01 addiction PERSONA


FROM PERSONA persona
INNER JOIN DIPENDENTE dipendente on persona.OID = dipendente.PERSONA 
INNER JOIN ENTE ente ON ente.OID=dipendente.ENTE
WHERE ente.OID=!CURROID?
FOR XML AUTO,ROOT('MD_DIPEND_ENTE'),ELEMENTS XSINIL
) as XML)

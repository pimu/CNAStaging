select cast ((
SELECT  ente.OID,
                CONVERT(VARCHAR(32),ente.PKEY,1) AS PKEY,
                ente.OWNER,
                CAST(ente.VERSION AS BIGINT) AS [VERSION],
                ente.DATE_CRE,
                ente.DATE_UPD,
                ente.USER_CRE,
                ente.USER_UPD,
                ente.INIZIO ,--AS INIZIO_ENTE,
                ente.FINE ,--AS FINE_ENTE,
                ente.PR_CCIAA,
                ente.N_CCIAA,
                ente.UFFICIO_COMPETENZA,
                ente.PRE_TELEFONO,
                ente.NUM_TELEFONO,
                ente.FAX,
                ente.DESC_ATTIV_COMPLESSIVA,
                ente.DATA_AGG,-- AS DATA_AGG_ENTE,
 				ente.TIPO_MOV,
                ente.RAGIONE_SOCIALE,
                ente.RAGIONE_SOCIALE_PREC,
                ente.PARTITA_IVA,
                ente.COD_FISCALE,
                ente.NATURA_GIURIDICA,
                ente.PRO_COMPETENZA,
                ente.STATO_SOCIETA,
                ente.SITUAZIONE_SOCIETA,
                ente.DATA_COSTITUZIONE_SOCIETA,
                ente.COMUNE_COSTITUZIONE_SOCIETA,
                ente.NUM_CELLULARE,
                ente.DATA_SCADENZA_SOCIETA,
                ente.ISCRIZIONE_ALBO,
                ente.PRE_FAX,
                ente.COD_APPARTENENZA_ALBO,
                ente.SITO,
                ente.E_MAIL,-- AS E_MAIL_ENTE,
                ente.ADESIONE_CONSORZIO,
                ente.NO_IMPRESA,
                ente.LINGUA,
                ente.NAT_GIU_CCIAA,
                ente.NUM_DIP_INPS,
                ente.DATA_NUM_DIP_INPS,
                ente.SOLO_ISCRITTO_CCIAA,
                ente.ATECOFIN_2007_1,
                ente.ATECOFIN_2007_2,
                ente.ATECOFIN_2007_3,
                ente.ATECOFIN_2007_4,
                ente.ATECOFIN_2007_5,
                ente.ATECOFIN_2007_6,
                ente.ATECOFIN_2007_7,
                ente.ATECOFIN_2007_8,
                ente.COD_ATTIV_ISTAT_2007,
                ente.COD_ATTIV_ISTAT_2007_SEC,
                ente.COD_ATTIV_ISTAT_2007_TER,
                ente.COD_ATTIV_ISTAT_2007_QUARTA,
                ente.SEZIONE_ISTAT_2007,
                ente.SEZIONE_ISTAT_2007_SEC,
                ente.SEZIONE_ISTAT_2007_TER,
                ente.SEZIONE_ISTAT_2007_QUARTA,
                ente.INIZIO_RAGIONE_SOCIALE,
                ente.INIZIO_NATURA_GIURIDICA,
-- 2015-04-21
				ente.ATECOFIN_2004_1,
				ente.ISTAT_FISCALE,
-- end 2015-04-21
                cliente_cna.OID,
                CONVERT(VARCHAR(32),cliente_cna.PKEY,1) AS PKEY,
                cliente_cna.OWNER,
                cliente_cna.ENTE,
                cliente_cna.INIZIO,-- AS INIZIO_CLIENTE_CNA,
                cliente_cna.FINE,-- AS FINE_CLIENTE_CNA,
                cliente_cna.DATA_AGG,-- AS DATA_AGG_CLIENTE_CNA,
				cliente_cna.TIPO_MOV,
                cliente_cna.TARIFFA_CEDOL,
                cliente_cna.FINE_CLIENTE,
                cliente_cna.COD_PROVINCIA,
                cliente_cna.CODICE,
                cliente_cna.COD_UFFICIO,-- AS COD_UFFICIO_CLIENTE_CNA,
                cliente_cna.INI_CLIENTE,
                cliente_cna.SISTEMA_INCASSO,
                cliente_cna.COD_UFFICIO_PREC,
                cliente_cna.DATA_DECENTRAMENTO,
                cliente_cna.PRODUZIONE_DELEGA_UNIFICATA,
                cliente_cna.ABILITATO_VERSAMENTI_AUTOMATICI,
                cliente_cna.UFFICIO_PRODUZIONE_DELEGA,
                cliente_cna.UFFICIO_STUDI_SETTORE,
                cliente_cna.C_BANCA,-- AS C_BANCA_CLIENTE_CNA,
                cliente_cna.C_CAB,-- AS C_CAB_CLIENTE_CNA,
                cliente_cna.C_FILIALE,-- AS C_FILIALE_CLIENTE_CNA,
                cliente_cna.C_CONTO_CORRENTE,-- AS C_CONTO_CORRENTE_CLIENTE_CNA,
                cliente_cna.CIN_COORDINATE_BANCARIE,-- AS CIN_COORDINATE_BANCARIE_CLIENTE_CNA,
                cliente_cna.TIPO_PRESENTAZIONE_GLA,
                cliente_cna.DATA_PRESENTAZIONE_GLA,
                cliente_cna.IBAN_PAESE,-- AS IBAN_PAESE_CLIENTE_CNA,
                cliente_cna.IBAN_CHECK_DIGIT,-- AS IBAN_CHECK_DIGIT_CLIENTE_CNA,
                cliente_cna.A_CURA_DI,-- AS A_CURA_DI_CLIENTE_CNA,
                cliente_cna.UFF_PRODUZ_AUTOLIQ,
                cliente_cna.TIPO_CONTO_CORRENTE,
                cliente_cna.PUBBLICAZIONE_ANTICIPATA,
                cliente_cna.TIPO_CONTABILITA,
				cliente_cna.EROGATORE_SERVIZIO_770_NO_PAGHE,
-- 2015-04-21
				cliente_cna.TIPO_CONTABILITA_AP,
--end 2015-04-21
-- 2015-05-07
				cliente_cna.FD,
--end 2015-05-07
-- 2015-06-04
				cliente_cna.F24_WEB,
--end 2015-06-04

--                paghe.OID,
--                CONVERT(VARCHAR(32),paghe.PKEY,1) AS PKEY,
--                paghe.OWNER,
--                paghe.ENTE,
--                paghe.CLIENTE_CNA,
--                paghe.INIZIO,-- AS INIZIO_PAGHE,
--                paghe.FINE,-- AS FINE_PAGHE,
--                paghe.DATA_AGG,-- AS DATA_AGG_PAGHE,
--				paghe.TIPO_MOV,
--                paghe.DATE_CRE,
--                paghe.DATE_UPD,
--                paghe.USER_CRE,
--                paghe.USER_UPD,
--                paghe.ARROTOND_NETTO_CEDOLINO,
--                paghe.VARIE3,
--                paghe.FLAG_FAT,
--                paghe.CALENDARIO,
--                paghe.DATA_ULTIMA_PAGA,
--                paghe.NO_FONDO_REL_SIND,
--                paghe.DATA_PATRONO,
--                paghe.PERCENTUALE_SCONTO,
--                paghe.DEPOSITO_CAUZIONALE,
--                paghe.COD_CONTRATTO,
--                paghe.DATA_INIZIO_PAGHE,
--                paghe.DATA_FINE_PAGHE,
--                paghe.CENTRI_DI_COSTO,
--                paghe.BUDGET,
--                paghe.SIP,
--                paghe.PERIODO,
--                paghe.FERIE,
--                paghe.PERMESSI,
--                paghe.TREDICESIMA,
--                paghe.QUATTORDICESIMA,
--                paghe.ASSENZE,
--                paghe.TARIFFE,
--                paghe.REGISTRAZ_CONTABILI,
--                paghe.TABULATO_ACCREDITO_BANCA,
--                paghe.ARTIGIANATO_INDOTTO,
--                paghe.COD_CONTRIB_16, --'0') AS COD_CONTRIB_16,
--                paghe.COD_CONTRIB_17, --'0') AS COD_CONTRIB_17,
--                paghe.COD_CONTRIB_18, --'0') AS COD_CONTRIB_18,
--                paghe.COD_CONTRIB_19, --'0') AS COD_CONTRIB_19,
--                paghe.COD_CONTRIB_20, -- '0') AS COD_CONTRIB_20,
--                paghe.COD_CONTRIB_21, -- '0') AS COD_CONTRIB_21,
--                paghe.COD_CONTRIB_22, -- '0') AS COD_CONTRIB_22,
--                paghe.COD_CONTRIB_23, -- '0') AS COD_CONTRIB_23,
--                paghe.COD_CONTRIB_24, -- '0') AS COD_CONTRIB_24,
--                paghe.SCATTI,
--                paghe.MENSILE,
--                paghe.LIQUIDATORIA,
--                paghe.COD_CONTRIB_4, -- '0') AS COD_CONTRIB_4,
--                paghe.COD_CONTRIB_5, -- '0') AS COD_CONTRIB_5,
--                paghe.COD_CONTRIB_6, -- '0') AS COD_CONTRIB_6,
--                paghe.COD_CONTRIB_7, -- '0') AS COD_CONTRIB_7,
--                paghe.COD_CONTRIB_8, -- '0') AS COD_CONTRIB_8,
--                paghe.COD_CONTRIB_9, -- '0') AS COD_CONTRIB_9,
--                paghe.COD_CONTRIB_10, -- '0') AS COD_CONTRIB_10,
--                paghe.COD_CONTRIB_11, -- '0') AS COD_CONTRIB_11,
--                paghe.COD_CONTRIB_12, -- '0') AS COD_CONTRIB_12,
--                paghe.COD_CONTRIB_13, -- '0') AS COD_CONTRIB_13,
--                paghe.COD_CONTRIB_14, -- '0') AS COD_CONTRIB_14,
--                paghe.COD_CONTRIB_15, -- '0') AS COD_CONTRIB_15,
--                paghe.COD_UFFICIO,-- AS COD_UFFICIO_PAGHE,
--                paghe.COD_CASSA,
--                paghe.COD_CONTRIB_2, -- '0') AS COD_CONTRIB_2,
--                paghe.COD_CONTRIB_3, -- '0') AS COD_CONTRIB_3,
--                paghe.TIPO_MODELLO_IRPEF,
--                paghe.A_CURA_DI,-- AS A_CURA_DI_PAGHE,
--                paghe.MMAAAA_SOSPENSIONE,
--                paghe.AAAAMM_FINE_BUDGETS,
--                paghe.CONTRIBUTO_ASSOCIATIVO,
--                paghe.NO_CONTR_STRAORD,
--                paghe.SISTEMA_INCASSO,-- AS SISTEMA_INCASSO_PAGHE,
--                paghe.MOTIVO_RITIRO_PAGHE,
--                paghe.TIPO_CODIFICA_REGISTR_CONTAB,
--                paghe.LIV_DETTAGLIO_REGISTR_CONTAB,
--                paghe.LIV_DETTAGLIO_CENTRI_COSTO,
--                paghe.NO_FONDO_SOST_REDDITO,
--                paghe.NO_RAPPR_TERRIT_SICUREZZA,
--                paghe.PIANO_DEI_CONTI_SPECIALIZ,
--                paghe.EROGATORE_SERVIZIO, -- 0) AS EROGATORE_SERVIZIO,
--                paghe.CEDOLINO_TREDICESIMA,
--                paghe.PERCENTUALE_ACCONTO_TREDICESIMA,
--                paghe.DATA_ADESIONE_EBCONF,
--                paghe.DATA_RITIRO_EBCONF,
--                paghe.DATA_ADESIONE_CORESI,
--                paghe.DATA_RITIRO_CORESI,
--                paghe.CODICE_ENTE_EROGATORE,
--                paghe.GRUPPO_PIANO_DEI_CONTI,
--                paghe.CODICE_STUDIO,
--                paghe.ROL,
--                paghe.CEDOLINO_QUATTORDICESIMA,
--                paghe.PERCENTUALE_ACCONTO_QUATTORD,
--                paghe.SALARIO_VARIABILE,
--                paghe.ACCREDITO_CEDOLINO,
--                paghe.GG_VALUTA_ACCREDITO,
--                paghe.FONDO_TFR_01012000_PER_ALIQ,
--                paghe.C_BANCA,-- AS C_BANCA_PAGHE,
--                paghe.C_CAB,-- AS C_CAB_PAGHE,
--                paghe.C_FILIALE,-- AS C_FILIALE_PAGHE,
--                paghe.C_CONTO_CORRENTE,-- AS C_CONTO_CORRENTE_PAGHE,
--                paghe.CIN_COORDINATE_BANCARIE,-- AS CIN_COORDINATE_BANCARIE_PAGHE,
--                paghe.INIZIO_OBBLIGO_DIFF_DISABILI,
--                paghe.INIZIO_OBBLIGO_IMM_DISABILI,
--                paghe.RIMBORSO_TOTALE_SOSTITUTO,
--                paghe.GRUPPO_ENTE_BILATERALE,
--                paghe.MEDIA_OCCUPAZIONALE_TOTALE,
--                paghe.MEDIA_OCCUPAZIONALE_TEMPO_INDET,
--                paghe.E_MAIL,-- AS E_MAIL_PAGHE,
--                paghe.GESTIONE_FERIE_RESIDUE,
--                paghe.GG_10_FERIE_CORRENTI,
--                paghe.FIRMA_DATORE_CUD,
--                paghe.DEP_CAUZIONALE_EURO,
--                paghe.MEDIA_OCCUPAZ_TOTALE_NUOVA,
--                paghe.CRED_TFR_01012000_PER_ALIQ,
--                paghe.CREDITO_CE1,
--                paghe.CREDITO_CE2,
--                paghe.CREDITO_CE3,
--                paghe.CREDITO_IRPEF_INCAPIENTE,
--                paghe.EUROTASSA_TFR,
--                paghe.EUROTASSA_TFR_RECUPERATA,
--                paghe.IMPORTO_NON_VERSATO_EB,
--                paghe.RIVALUTAZ_EUROTASSA_TFR,
--                paghe.SERVIZI_ACCESSORI,
--                paghe.ULT_AGG_DATE_DIS,
--                paghe.GRUPPO_BANCA_ORE,
--                paghe.IBAN_PAESE,-- AS IBAN_PAESE_PAGHE,
--                paghe.IBAN_CHECK_DIGIT,-- AS IBAN_CHECK_DIGIT_PAGHE,
--                paghe.GG_VALUTA_MENS_AGG,
--                paghe.INIBIZIONE_CUD_DA_ISTANZA,
--                paghe.COD_DITTA_BOLZANO,
--                paghe.SERVIZIO_GESTPARTOUT,
--                paghe.CRED_TASS_SEPARATA_INCAPIENTE,
--                paghe.GESTIONE_FERIE_RESIDUE_NEW,
--                paghe.MODALITA_ABBAT_RESIDUE,
--                paghe.SITUAZIONE_RATEI,
--                paghe.GESTIONE_PERMESSI_RESIDUI,
--                paghe.GESTIONE_ROL_RESIDUI,
--                paghe.PROFESSIONISTA,
--                paghe.IRAP_MEDIA_AAIMPOSTAPREC,
--                paghe.N_DIP_AAIMPOSTA,
--                paghe.IRAP_MEDIA_ST_2004,
--                paghe.N_DIP_TOT_AAIMPOSTA,
--                paghe.ORDINAMENTO_SITUAZ_RATEI,
--                paghe.AUTONOMIA_DM_TELEMATICO,
--                paghe.INIBIZ_TICKET_SOSP_EBER,
--                paghe.GESTIONE_ORARIO_TEMPLATE,
--                paghe.SGRAVIO_CONTRIB_APPRENDISTI,
--                paghe.ANTICIPO_VERS_TRIB_IRPEF,
--                paghe.SUPERAMENTO_50_DIP_TFR,
--                paghe.FONDO_ASSEGNAZIONE_SILENTI,
--                paghe.ADESIONE_ARTIFOND_ASSOLTA,
--                paghe.SERVIZIO_REGOLO,
--                paghe.MM_PROD_MOD_ASS,
--                paghe.GPT_SCARICO_CONTAB,
--                paghe.INIB_COD_AUT_FERIE,
--                paghe.INIZIO_POST_FONDO_TESORERIA,
--                paghe.CONTRIBUTI_ASSOCIATIVI_API,
--                paghe.PERIODICITA_PROSPETTO_TFR,
--                paghe.ORDINAMENTO_PROSPETTO_TFR,
--                paghe.X_PERSONALI_DETASSABILI,
--                paghe.RICHIESTA_SGRAVIO_L247,
--                paghe.DATA_DEPOSITO,
--                paghe.CREDITO_IRPEF_AGEV_INCAPIENTE,
--                paghe.LUL_SU_UNA_PAGINA,
--                paghe.LUL_SENZA_PRESENZE,
--                paghe.GG_CALENDARIO_SEMISFASATO,
--                paghe.LUL_PRESSO_ASS_CDL,
--                paghe.UNICO_ZIP_MAIL_LUL,
--                paghe.BOZZA_PROVVISORIA,
--                paghe.UP_LUL,
--                paghe.ANNO_ULTIMA_PRES_DURC,
--                paghe.GRUPPO_VO,
--                paghe.CODICE_SERVIZIO,
--                paghe.REG_CONTABILI_PER_CONTO, -- ' ') AS REG_CONTABILI_PER_CONTO,
--                paghe.CRED_IRPEF_AGEV_INCAP_31_12, -- 0) AS CRED_IRPEF_AGEV_INCAP_31_12,
--                paghe.PARTICOLARITA_GESTIONALI, -- 0) AS PARTICOLARITA_GESTIONALI,
--                paghe.POSTALIZZAZIONE_ELABORATI, -- 0) AS POSTALIZZAZIONE_ELABORATI,
--                paghe.AUTONOMIA_FILE_UNIEMENS, -- 0) AS AUTONOMIA_FILE_UNIEMENS,
--                paghe.SITUAZIONE_RATEI_X_DIP,
--                paghe.ANTICIPO_ADDIZIONALI_730, -- 0) AS ANTICIPO_ADDIZIONALI_730,
--                paghe.LUL_ELETTRONICO, -- '9') AS LUL_ELETTRONICO,
--                paghe.ACCENTRAMENTO_CONTRIB, -- 0) AS ACCENTRAMENTO_CONTRIB,
--                paghe.AUTORIZZAZIONE_AGRIC, -- 0) AS AUTORIZZAZIONE_AGRIC,
--                paghe.ASSOCIAZIONE_AGRIC, -- 0) AS ASSOCIAZIONE_AGRIC,
--                paghe.RIALLINEAMENTO_AGRIC, -- 0) AS RIALLINEAMENTO_AGRIC,
--                paghe.FISLAF, -- '0') AS FISLAF,
--                paghe.CAC_NAZIONALE, -- '0') AS CAC_NAZIONALE,
--                paghe.CAC_PROVINCIALE, -- '0') AS CAC_PROVINCIALE,
--                paghe.CASSA_EXTRA_LEGEM, -- '0') AS CASSA_EXTRA_LEGEM
--                paghe.CEDOLINO_SCORPORATO_TFR,
--                paghe.ANTICIPO_VERS_IRPEF_14MA_SCORP,
--                paghe.INIZIO_CONS_LUL_ELETTRONICO,
---- 2012-10-29
--                paghe.[ANTICIPO_VERS_COCOCO],
--                paghe.[ANTICIPO_VERS_ASSOCIATI],
---- 2012-12-17
--                paghe.[HR_SERVICE],
--                paghe.[SITUAZIONE_SOSPENSIONE_SISMA],
---- 2013-01-29
--                paghe.[CREDITO_IRPEF_ORD_31_12],
--                paghe.[PRODUZIONE_COMUNICAZIONE_730],
--                paghe.[DETASSAZIONE],
--                paghe.[NO_CONTR_DIP_ASS_SAN],
--                paghe.[PAGA_SFASATA],
--                paghe.[REGISTRAZ_RETR_DIFF],
---- 2013-04-23
--                paghe.[ADESIONE_EBNA],
--                paghe.[PARTICOLARITA_REGOLE_MALATTIA],
---- 2013-10-21				
--				paghe.[PARTICOLARITA_OPNC],
--				paghe.[ADESIONE_BILATERALITA],
--				paghe.[CONG_ACCONTI_13MA_14MA],
--				paghe.[FILE_HB],
---- 2014-04-14
--				paghe.[VERSAMENTO_EST_F24],
--				paghe.[CODICE_DITTA_VERS_F24BPOINT],
--				paghe.[REFERENTE_MODULISTICA],
--				paghe.[RUOLO_REFERENTE_MODULISTICA],
--				paghe.[SITUAZIONE_SOSP_CALAMITA_NATUR],
--				paghe.[MODALITA_ABBAT_ROL_RESIDUE],
--				paghe.[MODALITA_ABBAT_PERMESSI_RESIDUI],
----2015-01-22
--			    paghe.[NUM_RATE_CONTR_SOSPESI],
--				paghe.[MODIFICA_VERS_14MA],
--				paghe.[INIBIZIONE_CU],
--				paghe.[PAGA_PER_ACCONTO],
----2015-04-21
--				paghe.PERIODICITA_COSTO_PERSONALE,
--				paghe.ORDINAMENTO_COSTO_PERSONALE,
--				paghe.FILE_EXCEL_COSTO_PERS,
--				paghe.ORDINAMENTO_FONDO_QUIESCENZA,
--				paghe.FILE_EXCEL_FONDO_QUIESCENZA,
---- 2015-05-07
--				PAGHE.CONGUAGLIO_FISCALE_POSTICIPATO,
--				PAGHE.LORDIZZAZIONE_INPDAP
			(SELECT 
            cliente_inail.OID,
            CONVERT(VARCHAR(32),cliente_inail.PKEY,1) AS PKEY,
            cliente_inail.OWNER,
            CAST(cliente_inail.VERSION AS BIGINT) AS [VERSION],
            cliente_inail.DATE_CRE,
            cliente_inail.DATE_UPD,
            cliente_inail.USER_CRE,
            cliente_inail.USER_UPD,
            cliente_inail.ENTE,
            cliente_inail.INIZIO,-- AS INIZIO_CLIENTE_INAIL,
            cliente_inail.FINE,-- AS FINE_CLIENTE_INAIL,
            cliente_inail.DATA_AGG,-- AS DATA_AGG_CLIENTE_INAIL,
			cliente_inail.TIPO_MOV,
            cliente_inail.SEDE_INAIL_COMP,
            cliente_inail.NUMERO_RATE,
            cliente_inail.MESE_DECOR_AUTOLIQ,
            cliente_inail.CONTROCODICE_CLIENTE,
            cliente_inail.CODICE_CLIENTE,
            cliente_inail.CODICE_PIN,
            cliente_inail.ACCONTO_SUL_VERSAMENTO,
            cliente_inail.INIZIO_SERVIZIO,
            cliente_inail.RITIRO_SERVIZIO,
            cliente_inail.DT_STAMPA_DELEGA,
            cliente_inail.DT_STAMPA_REVOCA,
            cliente_inail.DATA_CESSAZIONE_INAIL,
            cliente_inail.A_CURA_DI,-- AS A_CURA_DI_CLIENTE_INAIL,
            cliente_inail.NUMERO_AUTORIZZAZIONE_MONO,
            cliente_inail.DATA_AUTORIZZAZIONE_MONO,
            cliente_inail.AUTORIZ_VIDIMAZIONE_MONOAZ
            FROM CLIENTE_INAIL cliente_inail WHERE cliente_inail.ENTE = ente.OID
			ORDER BY cliente_inail.FINE DESC
			FOR XML AUTO, ELEMENTS XSINIL, TYPE) as cliente_inail_root

--12052015
	,(
				SELECT		
				SERVIZIO_COMPRATO.OID			
			  ,CONVERT(VARCHAR(32),SERVIZIO_COMPRATO.PKEY,1) AS PKEY
			  ,SERVIZIO_COMPRATO.OWNER            
			  ,SERVIZIO_COMPRATO.[DATE_CRE]
			  ,SERVIZIO_COMPRATO.[DATE_UPD]
			  ,SERVIZIO_COMPRATO.[USER_CRE]
			  ,SERVIZIO_COMPRATO.[USER_UPD]		      
			  ,SERVIZIO_COMPRATO.[ENTE]
			  ,SERVIZIO_COMPRATO.[INIZIO]
			  ,SERVIZIO_COMPRATO.[FINE]
			  ,SERVIZIO_COMPRATO.[DATA_AGG]
			  ,SERVIZIO_COMPRATO.[TIPO_MOV]
			  ,SERVIZIO_COMPRATO.[COD_UFFICIO]
			  ,SERVIZIO_COMPRATO.[A_CURA_DI]
			  ,SERVIZIO_COMPRATO.[ID_SERVIZIO_COMPRATO]
			  ,SERVIZIO_COMPRATO.[INIZIO_SERVIZIO]
			  ,SERVIZIO_COMPRATO.[MOTIVO_INIZIO_SERVIZIO]
			  ,SERVIZIO_COMPRATO.[FINE_SERVIZIO]
			  ,SERVIZIO_COMPRATO.[RIFERIMENTO_COMMERCIALE]
			  ,SERVIZIO_COMPRATO.[MOTIVO_FINE_SERVIZIO]
			  ,SERVIZIO_COMPRATO.[PRODUZIONE_ELABORATI_FINE_ANNO]
			  ,SERVIZIO_COMPRATO.[STATO_SERVIZIO]
			  ,SERVIZIO_COMPRATO.[TIPO_SERVIZIO]
			  ,SERVIZIO_COMPRATO.[E_MAIL]
			  ,SERVIZIO_COMPRATO.[CODICE_CPS]
			  ,SERVIZIO_COMPRATO.[A_CURA_DI_CPS]
			  ,SERVIZIO_COMPRATO.[CAMPO_PROV]
			  ,SERVIZIO_COMPRATO.[CAMPO_PROV_2]
			  ,SERVIZIO_COMPRATO.[NOTA_PROV]
			  ,SERVIZIO_COMPRATO.[NOTA_PROV_2]
			  ,SERVIZIO_COMPRATO.[COD_IMPRESA_RIFER]
			  ,SERVIZIO_COMPRATO.[TIPO_COMPENSO]
			  ,SERVIZIO_COMPRATO.[DATA_INCARICO_X_ANTIRICICLAGGIO]
			  ,SERVIZIO_COMPRATO.[PROV_DEC1]
			  ,SERVIZIO_COMPRATO.[PROV_DEC2]
			  ,SERVIZIO_OFFERTO.CODICE_ENTE_EROGATORE as 'CODICE_ENTE_EROGATORE' 
			  ,SERVIZIO.CODICE As 'CODICE'	
				FROM SERVIZIO_COMPRATO INNER JOIN SERVIZIO on SERVIZIO_COMPRATO.SERVIZIO=SERVIZIO.OID 
				INNER JOIN SERVIZIO_OFFERTO on SERVIZIO_OFFERTO.oid = SERVIZIO_COMPRATO.SERVIZIO_OFFERTO 
				inner join ENTE e on e.oid =  SERVIZIO_COMPRATO.ENTE
				where SERVIZIO.CODICE in ('P01010','P02000','P01000','P10000','X5','XL') and SERVIZIO_COMPRATO.ENTE = ente.OID 
				ORDER BY SERVIZIO_COMPRATO.FINE_SERVIZIO DESC
			FOR xml path('SERVIZIO_COMPRATO'), ELEMENTS XSINIL, TYPE) as servizio_comprato_root
--fine 12052015

			,(SELECT 
			sede.OID, 
-- o cosi'	sede.PKEY, 
-- o cola'  CONVERT(VARCHAR(32),sede.PKEY,1) AS PKEY,
			CONVERT(VARCHAR(32),sede.PKEY,1) AS PKEY,
			sede.OWNER, 
			sede.DATE_CRE, 
			sede.DATE_UPD, 
			sede.USER_CRE, 
			sede.USER_UPD, 
			sede.ENTE,-- AS DITTA, 
			sede.INIZIO, 
			sede.FINE, 
			sede.INDIRIZZO, 
            sede.UFFICIO_IMPOSTE, 
			sede.RP, 
			sede.SL, 
			sede.SC, 
			sede.UL, 
			sede.UE, 
			sede.DF, 
			sede.TIPO_SEDE, 
			sede.MQ_TOTALI, 
			sede.MQ_MAGAZZINO, 
			sede.MQ_COPERTI, 
			sede.MQ_SCOPERTI, 
            sede.DATA_AGG, 
			sede.TIPO_MOV, 
			sede.LOCALITA, 
			sede.COD_COMUNE, 
			sede.CAP, 
			sede.CIRCOSCRIZIONE, 
			sede.COD_STRADARIO, 
			sede.USL, 
			sede.COD_INSED, 
			sede.TOT_ADDETTI, 
            sede.AAAA_MM_VAR_SL, 
			sede.AAAA_MM_VAR_UE, 
			sede.AAAA_MM_VAR_SC, 
			sede.AGEV_IMPOSTA_CONSUMO, 
			sede.MUD_COGNOME_LEGRAPP_DEL, 
            sede.MUD_NOME_LEGRAPP_DEL, 
			sede.MUD_DATA_COMPILAZIONE, 
			sede.MUD_ANNO, 
			sede.PR_CCIAA_MUD, 
			sede.N_CCIAA_MUD, 
			sede.MUD_TIPO_VERSAMENTO, 
            sede.AREA_DEPRESSA, 
			sede.SC_IDRICO_TIPO, 
			sede.SC_IDRICO_RECAPITO, 
			sede.SC_IDRICO_DATA_AUTORIZ, 
			sede.MUD_DATA_INVIO_TELEMATICO, 
			sede.UP, 
			sede.UP_OLD, 
            sede.AAAA_MM_CESS_UP, 
			sede.TELEFONO, 
			sede.FAX, 
			sede.CELLULARE, 
			sede.E_MAIL, 
			sede.TOPONIMO_S, 
			sede.INDIRIZZO_S, 
			sede.NUM_CIVICO_S, 
			sede.LOCALITA_S, 
			sede.CAP_S, 
            sede.DATA_VAR_SCOMPONI, 
			sede.DATA_VAR_INDIRIZZO_S, 
			sede.INIZIO_VALIDITA_SEDE, 
			sede.COD_LOCALITA,
			sede.RECAPITO_DMAG,
			sede.SEDE_FONDO_DMAG, 
			sede.NAZIONE,
			sede.FLAG_TRASFORMAZIONE,
			sede.COMUNE_CORRELATO
			FROM SEDE sede WHERE sede.ENTE = ente.OID 
			ORDER BY sede.FINE DESC
			FOR XML AUTO, ELEMENTS XSINIL, TYPE) as sedi_root

			,(SELECT 
			inps.OID, 
--			inps.PKEY, 
			CONVERT(VARCHAR(32),inps.PKEY,1) AS PKEY,
			inps.OWNER, 
			inps.DATE_CRE, 
			inps.DATE_UPD, 
			inps.USER_CRE, 
			inps.USER_UPD, 
			inps.ENTE,-- AS DITTA, 
			inps.INIZIO, 
			inps.FINE, 
			inps.NUM_APPRENDISTI, 
			inps.DATA_CHIUSURA, 
			inps.MOTIVO_CHIUSURA, 
			inps.MATRICOLA, 
			inps.CSC, 
			inps.COD_AUTORIZZAZIONE, 
			inps.ZONA, 
			inps.DATA_AGG, 
			inps.TIPO_MOV, 
			inps.DATA_APERTURA, 
			inps.COD_ATTIVITA, 
			inps.COD_PARTICOLARITA, 
			inps.COD_FISCALIZZAZIONE, 
			inps.TIPO_AZIENDA, 
			inps.NUM_IMPIEGATI, 
			inps.NUM_OPERAI, 
			inps.COD_SETTORE, 
			inps.COD_SETTORE_AA_PREC, 
			inps.NO_SUPPORTO_MAGNETICO_O1M, 
			inps.ELABORAZIONE_O1M, 
			inps.NO_SUPPORTO_MAGNETICO_DM, 
			inps.POSIZIONE,
			inps.CIDA, -- '          ') as CIDA, 
			inps.ZONA_TARIFFARIA, -- '  ') as ZONA_TARIFFARIA,
			inps.TIPOLOGIA_AGRICOLA, 
			inps.CONTRIBUZIONE_AGRICOLA
-- 2012-10-29
			,inps.[ARTIGIANATO_INDOTTO]
--2014-10-27
			,inps.INIBISCI_CIGS
			FROM INPS inps WHERE inps.ENTE = cliente_cna.ENTE
			ORDER BY inps.FINE DESC
			FOR XML AUTO, ELEMENTS XSINIL, TYPE) as inps_root

-- eliminazione di CASSA_EDILE - 2013-07-24
--			,(SELECT     
--			cassa_edile.OID, 
----			cassa_edile.PKEY, 
--			CONVERT(VARCHAR(32),cassa_edile.PKEY,1) AS PKEY,
--			cassa_edile.OWNER, 
--			cassa_edile.DATE_CRE, 
--			cassa_edile.DATE_UPD, 
--			cassa_edile.USER_CRE, 
--			cassa_edile.USER_UPD, 
--			cassa_edile.ENTE,-- AS DITTA, 
--			cassa_edile.PAGHE,
--			cassa_edile.INIZIO, 
--			cassa_edile.FINE, 
--			cassa_edile.DATA_AGG, 
--			cassa_edile.TIPO_MOV, 
--			cassa_edile.DATA_APERTURA,
--			cassa_edile.POSIZIONE,
--			cassa_edile.IDENTIFICATIVO_CASSA,
--			cassa_edile.CCNL_APPLICATO,
--			cassa_edile.COD_POSIZIONE,
--			cassa_edile.DATA_CHIUSURA
--			FROM CASSA_EDILE cassa_edile WHERE cassa_edile.ENTE = cliente_cna.ENTE
--			ORDER BY cassa_edile.FINE DESC
--			FOR XML AUTO, ELEMENTS XSINIL, TYPE) as cassa_edile_root

			,(SELECT
			[OID]
--			,[PKEY]
			,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
			,[OWNER]
			,[DATE_CRE]
			,[DATE_UPD]
			,[USER_CRE]
			,[USER_UPD]
			,[ENTE]
			,[INIZIO]
			,[FINE]
			,[DATA_AGG]
			,[TIPO_MOV]
			,[NUM_PAT]
			,[CODICE_PAT]
			,[DATA_APERTURA]
			,[DATA_CHIUSURA]
			,[COMP_AA_CORSO_TIT_SOCI_ART]
			,[ANTIC_AA_SUCC_TIT_SOCI_ART]
			,[DATA_ADESIONE_CONTRIB_ASS]
			,[DATA_DISDETTA_CONTRIB_ASS]
			,[PER_COMP_CONTRIB_ASS]
			,[PER_ANTIC_CONTRIB_ASS]
			,[CALCOLO_ANTIC_AA_SUCC_ASS]
			,[ULTIMA_PAG_LP]
			,[SITUAZIONE_PAGATO_ASS]
			,[DELEGA_CONTRIB_ASSOC]
			,[CONTROCODICE_PAT]
			,[DATA_PASSAGGIO]
			,[RITORNO_BASI_CALCOLO_ANNO]
			,[COMP_CESS_TIT_SOCI_ART]
			,[PER_COMP_CONTRIB_ASS_CESS]
			,[CALCOLO_COMP_CONTRIB_ASS]			
-- 2012-12-17
			,[PAT_SPECIALE_FACCHINI]
			,[APPLICAZIONE_SGRAVIO_ART_DIP]
			,[APPLICAZIONE_SGRAVIO_ART_INDIP]
			,[COMP_AA_CORSO_TIT_AUTOTRASP_ART]
			,[ANTIC_AA_SUCC_TIT_AUTOTRASP_ART]
-- 2014-04-14
			,[COMP_AA_CORSO_TIT_L147_2013]
			,[ANTIC_AA_SUCC_TIT_L147_2013]
--2015-07-24
			,[NO_AGG_VOCI_BC]
--2016-03-31
			,[DATA_INVIO_DELEGA]
			,[CESSAZIONE_PREMIO_TIT_L147_2013]

 			
			FROM PAT_INAIL pat_inail WHERE pat_inail.ENTE = cliente_cna.ENTE
			ORDER BY pat_inail.FINE DESC
			FOR XML AUTO, ELEMENTS, TYPE) as pat_inail_root

--			,(SELECT  
--			 [OID]
----			,[PKEY]
--			,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
--			,[OWNER]
--			,[DATE_CRE]
--			,[DATE_UPD]
--			,[USER_CRE]
--			,[USER_UPD]
--			,[ENTE]
--			,[INIZIO]
--			,[FINE]
--			,[DATA_AGG]
--			,[TIPO_MOV]
--			,[CODICE_VOCE]
--			,[GRUPPO_VOCE]
--			,[DATA_INIZIO_VALIDITA]
--			,[DATA_FINE_VALIDITA]
--			,[INCIDENZA_VOCE_INF]
--			,[GESTIONE_INQUADRAMENTO]
--			,[TASSO_APPLICATO]
--			,[TASSO_SIL_ASB]
--			,[SGRAVIO_EDILE]
--			,[SGRAVIO_EDILE_AA_SUCC]
--			,[SGRAVIO_AUTOTRASPORTO]
--			,[SGRAVIO_AUTOTRASPORTO_AA_SUCC]
--			,[PRESUNTO_DIPENDENTI]
--			,[PRESUNTO_INDIPENDENTI]
--			,[RETRIBUZIONI_ESTERNE_AA_CORSO]
--			,[RETRIBUZIONI_ESTERNE_AA_SUCC]
--			,[SILICOSI]
--			,[NUM_PAT_RIF]
--			,[TASSO_PER_SGRAVIO_AUTOTRASP]
--			,[TASSO_PER_SGR_AUTO_AA_SUCC]
--			,[PERC_INCIDENZA_SILICOSI]
--			,[SGRAVIO_PESCA]
--			,[SGRAVIO_PESCA_AA_SUCC]
--			,[RETRIBUZIONI_ESTERNE_CESS]
---- 2012-12-17
--			,[ADDIZIONALE_AMIANTO]
--			,[ADDIZIONALE_AMIANTO_AA_SUCC]

---- 2014-04-14
--			,[RIDUZIONE_L147_2013]
--			,[RIDUZIONE_L147_2013_AA_SUCC]


--			FROM VOCE_TARIFFA_INAIL voce_tariffa_inail WHERE voce_tariffa_inail.ENTE = cliente_cna.ENTE
--			ORDER BY voce_tariffa_inail.FINE DESC
--			FOR XML AUTO, ELEMENTS, TYPE) as voce_tariffa_inail_root
-- eliminazione di CANTIERE e SUBAPPALTO
---- CANTIERE - 2012-05 addiction
--			,(SELECT [OID]
----			,[PKEY]
--			,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
--			,[OWNER]
----			,[VERSION]
--			,[DATE_CRE]
--			,[DATE_UPD]
--			,[USER_CRE]
--			,[USER_UPD]
--			,[PAGHE]
--			,[ENTE]
--			,[INIZIO]
--			,[FINE]
--			,[DATA_AGG]
--			,[TIPO_MOV]
--			,[CODICE]
--			,[DT_INIZIO]
--			,[DT_FINE]
--			,[DENOMINAZIONE]
--			,[INDIRIZZO]
--			,[COD_COMUNE]
--			,[CAP]
--			,[DT_RIPRESA_LAVORI]
--			,[DT_SOSP_LAVORI]
--			,[TIPO_COMMITTENTE]
--			,[COMMITTENTE]
--			,[ATTIV_PROD_PREV]
--			,[SUBAPPALTO]
--			,[LAVORO_INTERINALE]
--			,[FUORI_PROVINCIA]
--			,[COD_PROVVISORIO]
--			,[CIP]
--			,[COD_FISC_COMMITTENTE]
--			,[TIPO_TOPONIMO_COMM]
--			,[TOPONIMO_COMMITTENTE]
--			,[NUMERO_CIVICO_COMM]
--			,[CODICE_COMUNE_COMM]
--			,[PROTOCOLLO_APPALTO]
--			,[DATA_APPALTO]
--			,[COD_FISC_APPALTATORE]
--			,[CAP_COMMITTENTE]
--			,[DENOMINAZIONE_APPALTATORE]
--			,[CA_TIPO_LAVORO]
--			,[OP_VALORE_COMPLESSIVO_OPERA]
--			,[OP_IMPORTO_VALORE_EDILI]
--			,[OP_DATA_PRESUNTA_FINELAVORO]
--			,[CA_CODICE_IDENTIFICATIVO_MUT]
---- 2012-12-17
--			,[INIBIZIONE_DENUNCIA]
---- 2013-05-24
--			,[CA_CANTIERE_GENERICO]
--			,[AP_CODICE_CIG]

--			FROM CANTIERE cantiere WHERE cantiere.PAGHE = paghe.OID
--			ORDER BY cantiere.FINE DESC
--			FOR XML AUTO, ELEMENTS, TYPE) as cantiere_root
---- SUBAPPALTO - 2012-05 addiction
--			,(SELECT [OID]
----			,[PKEY]
--			,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
--			,[OWNER]
----			,[VERSION]
--			,[DATE_CRE]
--			,[DATE_UPD]
--			,[USER_CRE]
--			,[USER_UPD]
--			,[PAGHE]
--			,[ENTE]
--			,[INIZIO]
--			,[FINE]
--			,[DATA_AGG]
--			,[TIPO_MOV]
--			,[CODICE_CANTIERE]
--			,[CODICE_FISCALE]
--			,[DENOMINAZIONE]
--			,[TIPO_VIA]
--			,[COD_COMUNE]
--			,[INDIRIZZO]
--			,[NUM_CIVICO]
--			,[LOCALITA]
--			,[CAP]
--			,[DESCRIZIONE_LAVORI]
--			,[IMPORTO_LAVORI]
--			,[DATA_PRESUNTA_INIZIO_LAVORI]
--			,[DATA_PRESUNTA_FINE_LAVORI]
--			FROM SUBAPPALTO subappalto WHERE subappalto.PAGHE = paghe.OID
--			ORDER BY subappalto.FINE DESC
--			FOR XML AUTO, ELEMENTS, TYPE) as subappalto_root
-- DATI_AUTOLIQ_INAIL - 2012-05 addiction
--			,(SELECT [OID]
----			,[PKEY]
--			,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
--			,[OWNER]
----			,[VERSION]
--			,[DATE_CRE]
--			,[DATE_UPD]
--			,[USER_CRE]
--			,[USER_UPD]
--			,[ENTE]
--			,[INIZIO]
--			,[FINE]
--			,[DATA_AGG]
--			,[TIPO_MOV]
--			,[ANNO_RIF]
--			,[COMPETENZA_OPE_LDOM]
--			,[COMPETENZA_DIRIGENTI]
--			,[COMPETENZA_ALTRI_DIP]
--			,[COMPETENZA_COCOCO_AMM]
--			,[COMPETENZA_COCOCO_ALTRI]
--			,[COMPETENZA_INDIPENDENTI]
--			,[COMPETENZA_SOCIOCOOP_IMP]
--			,[COMPETENZA_SOCIOCOOP_OPE]
--			,[IMPORTO_TOTALE_ANTICIPI]
--			,[CREDITI_PREGRESSI]
--			,[DATA_ULT_ELAB_AUTOLIQ]
--			,[RICHIESTA_BASI_CALCOLO]
--			,[RITORNO_BASI_CALCOLO]
--			,[VERSATO_ANTICIPO_DIPENDENTI]
--			,[ANTIC_VE_CONTRIB_ASS]
--			,[CERTIFICAZIONE_SGRAVIO_ART]
--			,[TOTALE_ANTICIPO_DIPENDENTI]
--			,[TOTALE_ANTICIPO_INDIPENDENTI]
--			FROM DATI_AUTOLIQ_INAIL dati_autoliq_inail WHERE dati_autoliq_inail.ENTE = ente.OID
--			ORDER BY dati_autoliq_inail.FINE DESC
--			FOR XML AUTO, ELEMENTS, TYPE) as dati_autoliq_inail_root

-- start of 2012-06-01 addiction
-- PEC - 2012-06-01 addiction
			,(SELECT [OID]
--			,[PKEY]
			,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
			,[OWNER]
--			,[VERSION]
			,[DATE_CRE]
			,[DATE_UPD]
			,[USER_CRE]
			,[USER_UPD]
			,[ENTE]
			,[INIZIO]
			,[FINE]
			,[DATA_AGG]
			,[TIPO_MOV]
			,[NOME]
			,[DATA_RICHIESTA]
			,[DATA_ATTIVAZIONE]
			,[RILASCIATA_DA]
			,[PUBBLICATA_SU_REGISTRO_IMPRESE]
			,[ANNO_PROMOZIONE]
			,[DATA_ULTIMO_RINNOVO]
			,[DATA_DISDETTA]
			,[NOTA]
			,[INVIO_INFORMAZIONI]
			,[COD_UFFICIO]
			,[DATA_COMUNIC_A_REG_IMPRESE]
			,[DATA_INIZIO_CONTRATTO]
			,[DATA_FINE_CONTRATTO]
			FROM PEC pec WHERE pec.ENTE = ente.OID
			ORDER BY pec.FINE DESC
			FOR XML AUTO, ELEMENTS, TYPE) as pec_root

--	[2013-10-14: no more fondo_paritetico, flessibilita ...
--
---- FONDO_PARITETICO - 2012-06-01 addiction
--			,(SELECT [OID]
----			,[PKEY]
--			,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
--			,[OWNER]
----			,[VERSION]
--			,[DATE_CRE]
--			,[DATE_UPD]
--			,[USER_CRE]
--			,[USER_UPD]
--			,[PAGHE]
--			,[ENTE]
--			,[INIZIO]
--			,[FINE]
--			,[DATA_AGG]
--			,[TIPO_MOV]
--			,[CODICE]
--			,[DATA_ADESIONE]
--			,[DATA_REVOCA]
--			,[NOTIFICATO_DM]
--			FROM FONDO_PARITETICO fondo_paritetico WHERE fondo_paritetico.ENTE = ente.OID
--			ORDER BY fondo_paritetico.FINE DESC
--			FOR XML AUTO, ELEMENTS, TYPE) as fondo_paritetico_root

-- COLLABORATORE_AUTONOMO_EDILIZIA - 2012-06-01 addiction
			,(SELECT [OID]
--			,[PKEY]
			,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
			,[OWNER]
--			,[VERSION]
			,[DATE_CRE]
			,[DATE_UPD]
			,[USER_CRE]
			,[USER_UPD]
			,[ENTE]
			,[INIZIO]
			,[FINE]
			,[DATA_AGG]
			,[TIPO_MOV]
			,[DATA_INIZIO]
			,[CODICE_FISCALE]
			,[COGNOME]
			,[NOME]
			,[DATA_NASCITA]
			,[DATA_FINE]
			FROM COLLABORATORE_AUTONOMO_EDILIZIA collaboratore_autonomo_edilizia WHERE collaboratore_autonomo_edilizia.ENTE = ente.OID
			ORDER BY collaboratore_autonomo_edilizia.FINE DESC
			FOR XML AUTO, ELEMENTS, TYPE) as collaboratore_autonomo_edilizia_root

--	[2013-10-14: no more fondo_paritetico, flessibilita ...
--
---- FLESSIBILITA - 2012-06-01 addiction
--			,(SELECT [OID]
----			,[PKEY]
--			,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
--			,[OWNER]
----			,[VERSION]
--			,[DATE_CRE]
--			,[DATE_UPD]
--			,[USER_CRE]
--			,[USER_UPD]
--			,[PAGHE]
--			,[ENTE]
--			,[INIZIO]
--			,[FINE]
--			,[DATA_AGG]
--			,[TIPO_MOV]
--			,[GRUPPO]
--			,[CODICE]
--			,[DATA_INIZIO]
--			,[DATA_FINE]
--			,[SCADENZA]
--			,[GRIGLIA_SET]
--			FROM FLESSIBILITA flessibilita WHERE flessibilita.ENTE = ente.OID
--			ORDER BY flessibilita.FINE DESC
--			FOR XML AUTO, ELEMENTS, TYPE) as flessibilita_root

-- ISCRITTO - 2012-06-01 addiction
			,(SELECT [OID]
--			,[PKEY]
			,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
			,[OWNER]
--			,[VERSION]
			,[DATE_CRE]
			,[DATE_UPD]
			,[USER_CRE]
			,[USER_UPD]
			,[CLIENTE_CNA]
			,[ENTE]
			,[INIZIO]
			,[FINE]
			,[FIRMATO_DELEGA]
			FROM ISCRITTO iscritto WHERE iscritto.ENTE = ente.OID
			ORDER BY iscritto.FINE DESC
			FOR XML AUTO, ELEMENTS, TYPE) as iscritto_root

-- IMPRESA - 2012-06-01 addiction
			,(SELECT [OID]
--			,[PKEY]
			,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
			,[OWNER]
--			,[VERSION]
			,[DATE_CRE]
			,[DATE_UPD]
			,[USER_CRE]
			,[USER_UPD]
			,[ENTE]
			,[INIZIO]
			,[FINE]
			,[DATA_DEN_CESSAZ_CCIAA]
			,[PROV_ISCRIZIONE_CCIAA]
			,[DATA_INI_ATTIV]
			,[DATA_ISCRIZIONE_CCIAA]
			,[DATA_CESSAZ_CCIAA]
			,[NUM_CCIAA]
			,[MOTIVO_CESSAZ_CCIAA]
			,[DATA_AGG_CCIAA]
			,[PROV_ISCRIZIONE_CCIAA_PREC]
			,[NUM_CCIAA_PREC]
			FROM IMPRESA impresa WHERE impresa.ENTE = ente.OID
			ORDER BY impresa.FINE DESC
			FOR XML AUTO, ELEMENTS, TYPE) as impresa_root
-- end of 2012-06-01 addiction

-- start of 2015-05-15 addiction
-- COORDINATE_BANCARIE
		,(SELECT[OID]
				  ,CONVERT(VARCHAR(32),PKEY,1) AS PKEY
				  ,[OWNER]
				  ,[VERSION]
				  ,[DATE_CRE]
				  ,[DATE_UPD]
				  ,[USER_CRE]
				  ,[USER_UPD]
				  ,[CLIENTE_CNA]
				  ,[ENTE]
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
				  ,[CONVENZIONE_BANCARIA]
				  ,[DATA_INIZIO_CONVENZIONE]
				  ,[DATA_FINE_CONVENZIONE]
				  ,[FATTURAZIONE]
				  ,[AUTORIZZAZIONE_ADDEBITO_FATT]
				  ,[CODICE_ENTE_EROGATORE]
				  ,[TIPO_CODICE]
				  ,[CODICE_CLIENTE_RID]
				  ,[F24]
				  ,[SERVIZIO_PAGHE]
				  ,[SERVIZIO_CONTABILITA]
				  ,[SERVIZIO_DR]
				  ,[SERVIZIO_ICI]
				  ,[SERVIZIO_CONSULENZA]
				  ,[REFERENZA_ESTERNA]
				  ,[FIRMATO]
		  FROM [dbo].[COORDINATE_BANCARIE] coordinate_bancarie
		  WHERE coordinate_bancarie.ENTE = ente.OID
			ORDER BY coordinate_bancarie.FINE DESC
			FOR XML AUTO, ELEMENTS, TYPE) as coordinate_bancarie_root


FROM ENTE AS ente
INNER JOIN CLIENTE_CNA AS cliente_cna ON cliente_cna.ENTE = ente.OID
--INNER JOIN PAGHE AS paghe ON paghe.ENTE = ente.OID
--WHERE PAGHE.OID=!CURROID?
WHERE ENTE.OID=@ENTE_OID
FOR XML AUTO,ROOT('MD_PAGHE'),ELEMENTS XSINIL
) as XML)

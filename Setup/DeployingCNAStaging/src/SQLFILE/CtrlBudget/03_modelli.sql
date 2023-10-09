
delete from OLAP_CUBI_MIS where NOME_MODELLO = 'stampeCtrlBudgetCal1';
delete from OLAP_CUBI_DIM where NOME_MODELLO = 'stampeCtrlBudgetCal1';
delete from OLAP_CUBI where NOME_MODELLO = 'stampeCtrlBudgetCal1';
delete from OLAP_MISURE where NOME_MODELLO = 'stampeCtrlBudgetCal1';
delete from OLAP_DIMENSIONI where NOME_MODELLO = 'stampeCtrlBudgetCal1';
delete from OLAP_MODELLI where NOME_MODELLO = 'stampeCtrlBudgetCal1';
go




declare @CODICE_AZIENDA varchar(10);

DECLARE db_cursor CURSOR FOR 
SELECT CODICE_AZIENDA from aziende 

OPEN db_cursor

FETCH NEXT FROM db_cursor INTO @CODICE_AZIENDA  


WHILE @@FETCH_STATUS = 0  
 
BEGIN  
	



INSERT INTO OLAP_MODELLI(CODICE_AZIENDA, NOME_MODELLO, DESCRIZIONE, NOME_BUSINESS_OBJECT, FILTRO_DATI)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'Controllo Budget', 'stampeCtrlBudgetCal', NULL)
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centroAttivitaLIV1', 'Centro Attivita LIV 1', 'coalesce(alberoCentroAttivita.centroAttivitaLiv1.codice,'''') + '' '' + coalesce(alberoCentroAttivita.centroAttivitaLiv1.descrizione,'''')')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centroAttivitaLIV2', 'Centro Attivita LIV 2', 'coalesce(alberoCentroAttivita.centroAttivitaLiv2.codice,'''') + '' '' + coalesce(alberoCentroAttivita.centroAttivitaLiv2.descrizione,'''')')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centroAttivitaLIV3', 'Centro Attivita LIV 3', 'coalesce(alberoCentroAttivita.centroAttivitaLiv3.codice,'''') + '' '' + coalesce(alberoCentroAttivita.centroAttivitaLiv3.descrizione,'''')')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centroAttivitaLIV4', 'Centro Attivita LIV 4', 'coalesce(alberoCentroAttivita.centroAttivitaLiv4.codice,'''') + '' '' + coalesce(alberoCentroAttivita.centroAttivitaLiv4.descrizione,'''')')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centroAttivitaLIV5', 'Centro Attivita LIV 5', 'coalesce(alberoCentroAttivita.centroAttivitaLiv5.codice,'''') + '' '' + coalesce(alberoCentroAttivita.centroAttivitaLiv5.descrizione,'''')')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centroCostoLIV1', 'Centro Costo LIV 1', 'coalesce(alberoCentroCosto.centroCostoLiv1.codice,'''') + '' '' + coalesce(alberoCentroCosto.centroCostoLiv1.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centroCostoLIV2', 'Centro Costo LIV 2', 'coalesce(alberoCentroCosto.centroCostoLiv2.codice,'''') + '' '' + coalesce(alberoCentroCosto.centroCostoLiv2.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centroCostoLIV3', 'Centro Costo LIV 3', 'coalesce(alberoCentroCosto.centroCostoLiv3.codice,'''') + '' '' + coalesce(alberoCentroCosto.centroCostoLiv3.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centroCostoLIV4', 'Centro Costo LIV 4', 'coalesce(alberoCentroCosto.centroCostoLiv4.codice,'''') + '' '' + coalesce(alberoCentroCosto.centroCostoLiv4.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centroCostoLIV5', 'Centro Costo LIV 5', 'coalesce(alberoCentroCosto.centroCostoLiv5.codice,'''') + '' '' + coalesce(alberoCentroCosto.centroCostoLiv5.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centrogestionaleLIV1', 'Centro Gestionale LIV 1', 'coalesce(alberoCentroGestionale.centroGestionaleLiv1.codice,'''') + '' '' + coalesce(alberoCentroGestionale.centroGestionaleLiv1.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centrogestionaleLIV2', 'Centro Gestionale LIV 2', 'coalesce(alberoCentroGestionale.centroGestionaleLiv2.codice,'''') + '' '' + coalesce(alberoCentroGestionale.centroGestionaleLiv2.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centrogestionaleLIV3', 'Centro Gestionale LIV 3', 'coalesce(alberoCentroGestionale.centroGestionaleLiv3.codice,'''') + '' '' + coalesce(alberoCentroGestionale.centroGestionaleLiv3.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centrogestionaleLIV4', 'Centro Gestionale LIV 4', 'coalesce(alberoCentroGestionale.centroGestionaleLiv4.codice,'''') + '' '' + coalesce(alberoCentroGestionale.centroGestionaleLiv4.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centrogestionaleLIV5', 'Centro Gestionale LIV 5', 'coalesce(alberoCentroGestionale.centroGestionaleLiv5.codice,'''') + '' '' + coalesce(alberoCentroGestionale.centroGestionaleLiv5.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centroRiclass1', 'Centro Riclassificazione 1', 'coalesce(centroRiclass1.codice,'''') + '' ''+ coalesce(centroRiclass1.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'centroRiclass2', 'Centro Riclassificazione 2', 'coalesce(centroRiclass2.codice,'''') + '' ''+ coalesce(centroRiclass2.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'contoLIV1', 'Conto LIV 1', 'coalesce(alberoConto.contoLiv1.codice,'''') + '' '' + coalesce(alberoConto.contoLiv1.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'contoLIV2', 'Conto LIV 2', 'coalesce(alberoConto.contoLiv2.codice,'''') + '' '' + coalesce(alberoConto.contoLiv2.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'contoLIV3', 'Conto LIV 3', 'coalesce(alberoConto.contoLiv3.codice,'''') + '' '' + coalesce(alberoConto.contoLiv3.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'contoLIV4', 'Conto LIV 4', 'coalesce(alberoConto.contoLiv4.codice,'''') + '' '' + coalesce(alberoConto.contoLiv4.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'contoLIV5', 'Conto LIV 5', 'coalesce(alberoConto.contoLiv5.codice,'''') + '' '' + coalesce(alberoConto.contoLiv5.descrizione,'''') ')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'evento', 'Evento', 'coalesce(evento.codice,'''') + '' '' + coalesce(evento.descrizione,'''')')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'sottoconto', 'Sottoconto', 'coalesce(sottoconto.codice,'''') + '' '' + coalesce(sottoconto.descrizione,'''')')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'tipoCtrlBudget', 'Tipo', 'coalesce(tipoCtrlBudget,'''')')
;
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'tipoMastro', 'Tipo Mastro', 'right(coalesce(conto.tipoMastro,''''),1)')
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'delta', 'Disponibilità', 'coalesce(importoBU_EM,0) -coalesce(importoCO_EM,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'deltaperc', 'Disponibilità Perc.', NULL, NULL, NULL, '###,##0.00', 'round((delta / importoBU_EM  ) * 100,2) ')
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'deltaSF', 'Disponibilità', 'coalesce(importoBU_EM,0) -coalesce(importoCO_EM,0) -coalesce(importoSF_EM,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'deltaSFperc', 'Disponibilità Perc.', NULL, NULL, NULL, '###,##0.00', 'round((deltaSF / importoBU_EM  ) * 100,2) ')
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoBU', 'Budget', 'coalesce(importoBU,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoBU_EM', 'BU Margine', 'coalesce(importoBU_EM,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoBU_PM', 'BU Patr.Utile', 'coalesce(importoBU_PM,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoBU1PA', 'BU Patr.Attivo', 'coalesce(importoBU1PA,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoBU2PP', 'BU Patr.Passivo', 'coalesce(importoBU2PP,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoBU3EC', 'BU Costi', 'coalesce(importoBU3EC,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoBU4ER', 'BU Ricavi', 'coalesce(importoBU4ER,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoCO', 'Consuntivo', 'coalesce(importoCO,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoCO_EM', 'CO Margine', 'coalesce(importoCO_EM,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoCO_PM', 'CO Patr.Utile', 'coalesce(importoCO_PM,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoCO1PA', 'CO Patr.Attivo', 'coalesce(importoCO1PA,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoCO2PP', 'CO Patr.Passivo', 'coalesce(importoCO2PP,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoCO3EC', 'CO Costi', 'coalesce(importoCO3EC,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoCO4ER', 'CO Ricavi', 'coalesce(importoCO4ER,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoSF', 'Fatturabili', 'coalesce(importoSF,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoSF_EM', 'SF Margine', 'coalesce(importoSF_EM,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoSF_PM', 'SF Patr.Utile', 'coalesce(importoSF_PM,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoSF1PA', 'SF Patr.Attivo', 'coalesce(importoSF1PA,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoSF2PP', 'SF Patr.Passivo', 'coalesce(importoSF2PP,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoSF3EC', 'SF Costi', 'coalesce(importoSF3EC,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'importoSF4ER', 'SF Ricavi', 'coalesce(importoSF4ER,0)', 'SUM', NULL, '###,##0.00', NULL)
;
INSERT INTO OLAP_CUBI(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, DESCRIZIONE, FILTRO_DATI, NOME_VISTA, FLAG_POPOLA_IPERCUBO, FLAG_SPLITTA_CELLE, NOME_REPORT)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'Stampa Controllo Budget', NULL, NULL, '1', '1', 'ctrlBudgetOlap')
;
INSERT INTO OLAP_CUBI_DIM(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_DIMENSIONE, POSIZIONE, SEQUENZA, ATTIVA, ORDINE_CANONICO, NOME_DIM_DRILL_DOWN)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'centroAttivitaLIV1', 'X', 6, '0', 5, NULL)
;
INSERT INTO OLAP_CUBI_DIM(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_DIMENSIONE, POSIZIONE, SEQUENZA, ATTIVA, ORDINE_CANONICO, NOME_DIM_DRILL_DOWN)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'centroAttivitaLIV2', 'X', 7, '0', 6, NULL)
;
INSERT INTO OLAP_CUBI_DIM(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_DIMENSIONE, POSIZIONE, SEQUENZA, ATTIVA, ORDINE_CANONICO, NOME_DIM_DRILL_DOWN)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'centroCostoLIV1', 'X', 3, '1', 2, NULL)
;
INSERT INTO OLAP_CUBI_DIM(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_DIMENSIONE, POSIZIONE, SEQUENZA, ATTIVA, ORDINE_CANONICO, NOME_DIM_DRILL_DOWN)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'centrogestionaleLIV1', 'Z', 5, '0', 4, NULL)
;
INSERT INTO OLAP_CUBI_DIM(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_DIMENSIONE, POSIZIONE, SEQUENZA, ATTIVA, ORDINE_CANONICO, NOME_DIM_DRILL_DOWN)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'contoLIV1', 'X', 1, '1', 0, NULL)
;
INSERT INTO OLAP_CUBI_DIM(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_DIMENSIONE, POSIZIONE, SEQUENZA, ATTIVA, ORDINE_CANONICO, NOME_DIM_DRILL_DOWN)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'contoLIV2', 'X', 2, '1', 1, NULL)
;
INSERT INTO OLAP_CUBI_DIM(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_DIMENSIONE, POSIZIONE, SEQUENZA, ATTIVA, ORDINE_CANONICO, NOME_DIM_DRILL_DOWN)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'sottoconto', 'X', 4, '1', 3, NULL)
;
INSERT INTO OLAP_CUBI_MIS(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_MISURA, SEQUENZA, ATTIVA, ORDINE_CANONICO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'delta', 3, '1', 2)
;
INSERT INTO OLAP_CUBI_MIS(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_MISURA, SEQUENZA, ATTIVA, ORDINE_CANONICO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'deltaperc', 4, '1', 3)
;
INSERT INTO OLAP_CUBI_MIS(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_MISURA, SEQUENZA, ATTIVA, ORDINE_CANONICO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'importoBU_EM', 1, '1', 0)
;
INSERT INTO OLAP_CUBI_MIS(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_MISURA, SEQUENZA, ATTIVA, ORDINE_CANONICO)
VALUES (@CODICE_AZIENDA, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'importoCO_EM', 2, '1', 1)
;



 	FETCH NEXT FROM db_cursor INTO @CODICE_AZIENDA 
END 


CLOSE db_cursor  
DEALLOCATE db_cursor 





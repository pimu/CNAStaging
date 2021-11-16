note su funzionamento

	- per ogni operazione su MD generata su ops_log_all si devono avere (come minimo):
		- tipo op		[= {I,U,D} ]
		- classe        [nome table]
		- record oid	[oid del record principale]
		
		
	[vedere OSRA_DIPENDENZE]
	- per ogni pacco da generare esiste 
		insieme di {
		- tipo operazione
		- classe
		- colonne significative
		- [condizione]
	}
	
	
	- per ogni pacco esiste
		- query che genera Xml
		
			Nota:
			(query ha dei parametri "formali" che andrebbero esplicitati e 
			messi in match con i parametri attuali provenienti dall'operazione.
			In Osra erano per ogni operazione 4, impliciti e fissati (RecordOid, EnteOid, PersonaOid, TableName):
			qui bisognerebbe decidere, e probabilmente calcolarli con ulteriore operazione
			su db, qualcosa del tipo (get_op (from db) + get_params (from db through op and "dipendenza")).
			Diciamo cosi', 
				1) pacco ha una query con parametri "chiave"
				2) ogni operazione che partecipa ad un "pacco" deve portare i parametri per la query del "pacco"
					
					esempio:
								op=(Update,sede,pacco_ente) 
						Hp: { 	
								pacco_ente=('select * ... from T where T.k={1}')
						
						se avviene update di ente questa deve calcolare param0, param1, etc etc
						e quindi 
							op=(Update,sede,pacco_ente) deve avere qualcosa che permetta di fare
								param1 = ente.Sede o anche una costante( '(select ente from sede where oid={0})' )
								(bah, verificare..)

	variazione [24-05-2010]::

		precisazione:
			una dipendenza puo' scatenare l'invio di 0, 1 o piu' pacchi di stesso tipo ma per diversi oggetti

			esempio:

			abbiamo
					pacco "cliente persona"
						|
						-- update persona
				
					pacco "cliente ditta"
						|
						-- update persona (is indipendente con carica (1,4,5) di ente)

			se avviene 
				modifica a nome di persona P

			allora avremo uno dei seguenti casi:
				
				caso 0) 
					solo pacco "cliente persona" perche' persona P non e' indipendente di alcun ente E
					
				caso 1) 
					pacco "cliente persona" 
					+
					pacco "cliente ditta" di E perche' persona P e' indipendente con carica 1 di E
				
				caso N) 
					pacco "cliente persona" 
					+
					pacco "cliente ditta" di E perche' persona P e' indipendente con carica 1 di E
	
			morale:

				i) ogni dipendenza deve restituire l'insieme delle n-uple che permettono di generare il pacco 
				relativo alla dipendenza
				
				ii) ogni pacco deve definire una n-upla con i parametri di cui necesssita per esser generato
				
				iii) in Md2Osra l'assunzione piu' o meno esplicita era che ogni pacco potesse esser generato 
					 con al piu' i 4 parametri di default - {nome table, oid in table, oid ente, oid persona}
					 Ora va in qualche modo formalizzato cio', il legame tra pacco e dipendenza e parametri 
					 della query del pacco

		concettini::
		
			evento = (tipo operazione, table, oid, time)
			
			dipendenza = (pacco, tipo operazione, table, {"parametri attuali"} )
			
			pacco = (nome, query generatrice, {"dipendenze"}, {"parametri formali (della query)"})

	quindi 
		da evento e si ha insieme delle dipendenze D = {d | match(tipo(e),operazione(e),tipo(d),operazione(d)) }
		
		per ogni dipendenza d occorre calcolare la lista delle "liste di parametri attuali" Lpa
		
		per ogni lista di parametri attuali occorre generare un pacco facendo il match tra parametri attuali e formali
		
		
	esempio semplice:

	-	il pacco di default ha come parametri formali impliciti "tablename" e "oid" mentre le dipendenze di default
		portano tablename e oid implicitamente (nel codice)
		
		
				
		

nice to do:
	- esplicitare bene (in intaliano-inglese) le relazioni tra i vari oggetti
		(vedere cosa succede a eventoid e paccooid, a pacco di default) 								
								
Punti da affrontare ancora:


-	interfaccia per Writer (ed eventuali implementazioni su altri trasporti)

-	lettura da ops_log_all senza alterare la table
	(utilizzo di stored proc e resto di Giorgio)

-   indagine XQuery per generare Xml piu' complessi e articolati

-	espressione esplicita della chiave direi nella table staging_dipendenze
	(data un'operazione occorre sapere a quale root ricondurre la query che la originera') 
	
-	...			


Punti da sistemare ancora:

	- version is timestamp e in Xml vien codificato come stringa in BASE64
	
	- COLUMN_UPDATED parte da 0, COLID in syscolumns parte da 1, ... (sistemato)
	
Note:

	- tutto il meccanismo attuale (12/5/2010) e' piuttosto orientato al caso di default
	  complessita' spostata nella generazione delle query dei vari pacchi (serve 
	  riflessione piu' approfondita.. 
	  (penso ad esplicitazione di 
			- mapping tra nodi xml e campi MD
			- join interni alle query MD
			- ..
	  )	  
	  

--------- update al 9 agosto 2010 ----------------------------------------------------------------------

Nell'ottica della soluzione di Modena fatte prime prove con query per generare Xml "reale".
Introdotti 2 data context, uno relativo alla fase di definizione dei messaggi Xml e relativo contenimento,
l'altro e' quello da cui provengono i dati reali. 
(Da verificare la possibilita' e utilita' di gestire piu' database da un unico processo di staging ...)

	Puo' esistere il problema di evitare produzione di  piu' messaggi uguali: si modificano 
	piu' record che comportano produzione di stesso Xml, si veda pos_ivs per esempio)
	

--------- update al 7 febbraio 2011 ----------------------------------------------------------------------

Introduzione di Before_Version in ops_log_all

Per il caso generico - di default, diciamo le singole modifiche - introdotto un ulteriore parametro.
Quindi ora abbiamo i seguenti parametri attuali per ogni query di default

query di default (nel database in table staging_pacchi)

	SELECT CAST({5} as BIGINT) as '@BEFOREVERSION',OID,
	CONVERT(VARCHAR(32),PKEY,1) as PKEY,{2} 
	FROM {0} WHERE OID={1} FOR XML PATH('{0}'),ELEMENTS XSINIL

mentre parametri per query di default sono:
                0) op.TableName
                1) op.RecordOid
                2) String.Join(",", columns.ToArray()) (con columns modificato eventualmente)
                3) null
                4) null
                5) BeforeVersionHex (di record di table op.TableName)
                6) agente 

	rem: BeforeVersionHex = 0x0000000000000000 se null (insert or delete)


Se uno vuole BeforeVersion anche negli Xml espliciti, occorre strutturare le query delle chiavi 
con qualcosa del genere ?BEFORE_VERSION! sia nella query delle key che in quella che genera XML

	query per key: 
		SELECT ... {5} as '?BEFORE_VERSION!' ...
	
	query per xml: 
		SELECT ... ?BEFORE_VERSION! as 'xxx/yyy', ...


-- test del 3 febbraio 2020 su PandoraProd10...

use CNAStagingForPandora

INSERT [dbo].[PanP10_staging_pacchi] ([OID], [PACCO], [DESCRIZIONE], [STMT], [DESCRIZIONEQUERY], [NOMEPACCO]) VALUES 
(101, N'ANAGID', N'pacco per test Anagrafiche_Id', N'select cast ((SELECT ''@PARAM1'' as PARAM1, @PARAM3 as OIDx FROM @PARAM2 WHERE OID=@PARAM3  FOR XML AUTO,ELEMENTS XSINIL) as XML)', N'query zero', N'ANAGRAFICHE_ID');

--INSERT [dbo].[PanP10_staging_dipendenze] ([PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (N'ANAGID', N'Anagrafiche_id', N'*', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE obs.ToOID(Anagrafiche_id.codice_part,Anagrafiche_id.id_anagrafica)={1}', NULL, NULL);
INSERT [dbo].[PanP10_staging_dipendenze] ([PACCO], [CLASSE], [TIPO_OPER], [KNR], [KEYQUERY], [COLUPD_NOMI], [COLUPD]) VALUES (N'ANAGID', N'Anagrafiche_id', N'*', N'0', N'select {1} as [@PARAM3], ''Anagrafiche_id'' as [@PARAM2], CONVERT(VARCHAR(32),0x000000000000000000000000,1) as ''!Anagrafiche_id_PKEY?'' FROM Anagrafiche_id WHERE OID={1}', NULL, NULL);


--------- update al 16 novembre 2021 ---------

{6} gestione dell' Agente 
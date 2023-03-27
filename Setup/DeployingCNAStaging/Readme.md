# Introduction 

Insieme di scripts e dati per generare file di configurazione e script di deployment per le diverse installazioni di CNAStagingForPandora.
Nel caso si utilizzi il meccanismo delle route camel gestite via esb (Red Hat Fuse) per comunicare con Domino andranno generate e opportunamnete gestite le route, come descritto in specifica sezione.


# Getting Started

Partendo da un insieme di file template e prendendo i dati degli ambienti su cui installare CNAStagingForPandora si generano i seguenti artefatti

1.	configurazione in forma di file di configurazione e di tabelle Sql
2.	script per deployment 
    1.  deployment su Sql Server
    2.  deployment su Windows Server

# Build and Test:: Workflow per fare deployment di uno specifico ambiente CNAStaging per Pandora

Tutte queste operazioni possono essere fatte manualmente o in maniera piu' o meno automatizzata.  
Al momento ho adottato una modalita' semi-automatica dove, a fronte della compilazione di un file Powershell che funge da db di configurazione, viene generato per ogni ambiente definito, l'insieme di file necessari a creare e configurare il windows service CNAStagingForPandora partendo da template precedentemente preparati.

## preparazione del deployment di uno specifico ambiente 

Facendo un esempio, dato un ambiente di cui fare il rollout, diciamo PA12 (ambiente Alfa Frosinone (di Produzione))), occorre fare le seguenti operazioni:

- preparare  la configurazione nello script **config_data_CNAStagingForPandora.ps1** andando a definire in pratica una chiave "PA12" con relativo Hash (insieme di coppie chiavi-valore, simile a Dictionary di C# per fare un esempio) 

- eseguire script **to-refresh-local-artifacts.ps1**

- verificare che siano stati generati "correttamente" i seguenti file:
    
    - command files
        - to-deploy-with-creation-Frosinone_Alfa-PA12.bat
        - to-deploy-as-refresh-Frosinone_Alfa-PA12.bat  
    
    - sql files
        - Create-User-for-Pandora-Frosinone_Alfa-PA12.sql
        - BaseDefs-for-StagingDb-Frosinone_Alfa-PA12.sql
        - Init_Subscription-CnaStagingSvc-for-Pandora-Frosinone_Alfa-PA12.sql
    
    - config file
        - CNAStagingForPandora_Service_exe-Frosinone_Alfa-PA12.config

- eseguire il command file **target\to-deploy-with-creation-Frosinone_Alfa-PA12.bat** che se tutto andra' bene, avra' creato sulla macchina scelta, in genere broker1 o broker2, il Windows service **CNAStagingForPandora_PA12.Service** nello stato stopped


## esecuzione del deployment di uno specifico ambiente 

0. definire table ops_log_all, subscription, subs_log e relative stored proc con schema **obs** su database Pandora [a carico di chi gestisce Pandora]

1. eseguire script per creare e configurare windows service CNAStagingForPandora
    1. creare se non gia' presenti table staging, staging_pacchi,  staging_dipendenze e altre 
    2. creare directory su macchina e copiare file
    3. creare windows service

2. verificare se servizio creato ed eventualmente far partire il servizio


# Build and Test:: generazione delle route per esb 

Per generare le route per ogni ambiente basta eseguire lo stesso script **to-refresh-local-artifacts.ps1** e le route vengono generate nella directory target/routes partendo sempre da template presenti nella directory templates.   Nel caso specifico si parla dei template template-route-get-from-staging-XXNN-onlyAQ.xml e template-route-PagheMDPandora-XXNN.xml che vengono usati per creare le route route-get-from-staging-onlyAQ.xml e route-to-PagheMDPandora-<nome ambiente>.xml per ogni specifico ambiente. 

Riprendendo l'esempio precedente di Alfa Frosinone (PA12) le route di cui fare il deployment su esb sarannno le route route-get-from-staging-onlyAQ-Frosinone_Alfa-PA12.xml e route-to-PagheMDPandora-Frosinone_Alfa-PA12.xml.

E' stata realizzata anche la generazione di script, a partire dal template to-deploy-route-on-esb-<nome ambiente>, che permetta il deployment delle route su esb per ogni singolo ambiente. 
Riprendendo l'esempio solito di Alfa Frosinone, sara' sufficiente eseguire lo script **target\to-deploy-routes-on-esb-Frosinone_Alfa-PA12.bat** per eseguirne il deployment su esb.


# Contribute
TODO: Explain how other users and developers can contribute to make your code better. 


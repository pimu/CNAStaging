# Introduction 

Insieme di scripts e dati per generare file di configurazione e script di deployment per le diverse installazioni di CNAStagingForPandora

# Getting Started

TODO: Partendo da un insieme di file template e prendendo i dati degli ambienti su cui installare CNAStagingForPandora si generano i seguenti artefatti

1.	configurazione in forma di file di configurazione e di tabelle Sql
2.	script per deployment 
2.a  deployment su Sql Server
2.b  deployment su Windows Server

# Build and Test

# Workflow per fare deployment di uno specifico ambiente CNAStaging per Pandora

Tutte queste operazioni possono essere fatte manualmente o in maniera piu' o meno automatizzata.  
Al momento ho adottato una modalita' semi-automatica dove, a fronte della compilazione di un file Powershell che funge da db di configurazione, viene generato per ogni ambiente definito, l'insieme di file necessari a creare e configurare il windows service CNAStagingForPandora partendo da template precedentemente preparati.

## preparazione del deployment di uno specifico ambiente 

Facendo un esempio, dato un ambiente di cui fare il rollout, diciamo PA12 (ambiente Alfa Frosinone (di Produzione))), occorre fare le seguenti operazioni:

- preparare  la configurazione nello script **config_data_CNAStagingForPandora.ps1** andando a definire in pratica una chiave "PA12" con relativo Hash (insieme di coppie chiavi-valore, simile a Dictionary di C# per fare un esempio) 

- eseguire script to-refresh-local-artifacts.ps1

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

- eseguire il command file to-deploy-with-creation-Frosinone_Alfa-PA12.bat che se tutto andra' bene, avra' creato sulla macchina scelta, in genere broker1 o broker2, il Windows service **CNAStagingForPandora_PA12.Service** nello stato stopped


## esecuzione del deployment di uno specifico ambiente 

0. definire table ops_log_all, subscription, subs_log e relative stored proc con schema **obs** su database Pandora [a carico di chi gestisce Pandora]

1. eseguire script per creare e configurare windows service CNAStagingForPandora
    1. creare se non gia' presenti table staging, staging_pacchi,  staging_dipendenze e altre 
    2. creare directory su macchina e copiare file
    3. creare windows service

2. verificare se servizio creato ed eventualmente far partire il servizio


TODO: Describe and show how to build your code and run the tests. 

# Contribute
TODO: Explain how other users and developers can contribute to make your code better. 

If you want to learn more about creating good readme files then refer the following [guidelines](https://docs.microsoft.com/en-us/azure/devops/repos/git/create-a-readme?view=azure-devops). You can also seek inspiration from the below readme files:
- [ASP.NET Core](https://github.com/aspnet/Home)
- [Visual Studio Code](https://github.com/Microsoft/vscode)
- [Chakra Core](https://github.com/Microsoft/ChakraCore)



---
> ndr: per far bene e aiutarsi forse si dovrebbe fare
>- per ogni file di template estrarre le possibili chiavi da definire
        <!-- quindi da file di template a {keys} con {descrizione}
        poi da key a {file}
>
>-        esercizio da graph database... vedere presto...




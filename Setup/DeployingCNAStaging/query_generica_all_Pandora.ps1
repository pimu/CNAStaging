#
# se lo script da errore. L'esecuzione di script è disattivata
# Get-ExecutionPolicy 
#  se rende Restricted eseguire
# Set-ExecutionPolicy Unrestricted
#
# Loop sui Database Pandora delle provincie elencate in $array 
# Import-Module 'C:\Program Files (x86)\Microsoft SQL Server\120\Tools\PowerShell\Modules\SQLPS' -DisableNameChecking
#
# &"C:\Users\atozzi\OneDrive - InfoCert Spa\PwShell\query_generica_all_Pandora.ps1" |ConvertTo-Csv|Out-File DatiPandora.csv

#$arrayA = @("Prod")
$arrayA = @("Alfa") 

#$arrayP = @("44")#,"60","CF"

# NOGA ALFA
#$arrayP = @( "26", "40", "46", "55","56","60","61","62","IN","CF","CF2","SX","BN","NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")
#  GA ALFA
#$arrayP = @( "04","10","12","21" ,"31","33" ,"41","42" ,"43","44","45","47","48","49","51","52","71","72","74","78","79","80","81","89","92")

# NOGA PROD
#$arrayP = @( "21","26", "40", "46", "55","56","60","61","62","IN","CF","CF2","SX","BN","NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")
#  GA PROD
#$arrayP = @("04","10","12",       "31","33" ,"41","42" ,"43","44","45","47","48","49","51","52","71","72","74","78","79","80","81","89","92")

### Nebula
#$arrayP = @("NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")
### Pandora



#da cavani
#  TUTTI
$arrayP = @("04","10","12","21","26","31","33","40","41","42","43","44","45","46","47","48","49","51","52","55","56","60","61","62","71","72","74","78","79","80","81","89","92","IN","CF","CF2","CF3","SX","BN","NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")

#  NO GA
#$arrayP = @("21","26","40","46","55","56","60","61","62","IN","CF","CF2","CF3","SX","BN","NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")

#  GA ALFA
#$arrayP = @("04","10","12","31","33","41","42","43","44","45","47","48","49","51","52","71","72","74","78","79","80","81","89","92")

#  GA PROD
#$arrayP = @("04","10","12","31","33","41","42","43","44","45","47","48","49","51","52","71","72","74","78","79","80","81","89","92")

 


$arrayA |ForEach-Object {
    $ambi = $_
    $arrayP |ForEach-Object {
        $pro = $_
        $amb = $ambi
        if ($_ -Like "Neb*" -and $amb -eq "Prod") 
        {
            $amb = ""
        } 
        # Invoke-Sqlcmd -Encrypt Optional funziona solo per il modulo SqlServer 22.0 +  prima non ci vuole

        Invoke-Sqlcmd -Encrypt Optional -Database pandora$amb$pro -ServerInstance siaerdbpand -HostName siaerdbpand -Query "

       


        update db_version_rkn set db_version = '0';

        update db_version
        set db_version = replace(db_version,'1.373.01','1.373.02')
        where branch = 'svil'
        ;
        go
        
        update db_version
        set db_version = replace(db_version,'1.373.02','1.373.10')
        where branch = 'svil'
        ;
        go
         
        
        DROP VIEW partitario_solleciti
        ;
        go

        CREATE VIEW partitario_solleciti AS
        WITH scadenze as (
          SELECT
             p.codice_part,
             p.codice_azienda,
             COALESCE(d.codice_sede, '000') as codice_sede,
             p.id_anagrafica,
             MIN(p.data_scadenza) as data_scadenza_min,
             SUM(p.saldo) AS importo_scaduto
          FROM partitario p
          JOIN documenti d
            ON d.codice_azienda = p.codice_azienda
            AND d.id_documento = p.id_documento
          WHERE p.saldo <> 0 
          AND p.segno = 1
          AND p.tipo = 'C'
          AND p.data_scadenza < getdate()
          GROUP BY p.codice_part, p.codice_azienda, d.codice_sede, p.id_anagrafica
        ),
        scad_filtrate as (
          SELECT s.*, 
            c.id_politica_sollecito,
            c.id_stato_soll,
            (
              SELECT MAX(data_sollecito)
              FROM solleciti_pagamento
              WHERE codice_part = s.codice_part
              AND id_anagrafica = s.id_anagrafica
              AND flag_chiuso = '0'
            ) as data_ultimo_soll
          FROM scadenze s
          JOIN anagrafiche_cli c
            ON c.codice_azienda = s.codice_azienda
            AND c.id_anagrafica = s.id_anagrafica
          LEFT JOIN stati_sollecito ss
            ON ss.codice_part = c.codice_part
            AND ss.id_stato_soll = c.id_stato_soll
          WHERE COALESCE(ss.flag_solleciti, '1') = '1'
          AND importo_scaduto > 0
        ),
        ultimo_pagamento as (
          SELECT 
            sf.codice_part, 
            sf.id_anagrafica,
            MAX(i.data_doc) data_ultimo_pag
          FROM scad_filtrate sf
          JOIN documenti_righe_inc_pag drip
            ON drip.codice_part = sf.codice_part
            AND drip.id_anagrafica = sf.id_anagrafica
          JOIN documenti i
            ON i.codice_azienda = drip.codice_azienda
            AND i.id_documento = drip.id_documento
          WHERE drip.importo_v > 0
          GROUP BY sf.codice_part, sf.id_anagrafica
        ),
        ultimo_crm AS (
          SELECT 
            sf.codice_part, 
            sf.id_anagrafica,
            MAX(det.data_ricontatto) data_ricontatto_crm
          FROM scad_filtrate sf
          JOIN crm_log_contatti crm
            ON crm.codice_part = sf.codice_part
            AND crm.id_anagrafica = sf.id_anagrafica
          JOIN crm_log_contatti_det det
            ON det.codice_azienda = crm.codice_azienda
            AND det.log_id_parent = crm.log_id
          WHERE crm.id_sollecito IS NOT NULL
          GROUP BY sf.codice_part, sf.id_anagrafica
        )
        SELECT 
          sf.*, 
          up.data_ultimo_pag,
          uc.data_ricontatto_crm,
          MIN(prog_caso) as prog_caso
        FROM scad_filtrate sf
        OUTER APPLY (
          SELECT * 
          FROM politiche_sollecito_casi psc
          WHERE psc.codice_part = sf.codice_part
          AND psc.id_politica = sf.id_politica_sollecito
          AND dateadd(day, COALESCE(psc.giorni_da_scadenza, 0), data_scadenza_min) <= getdate()
          AND (  
               (psc.giorni_da_scadenza > 0 AND dateadd(day, psc.giorni_da_scadenza, data_scadenza_min) > COALESCE(data_ultimo_soll, '1900-01-01'))
            OR (psc.giorni_da_sollecito > 0 AND dateadd(day, psc.giorni_da_sollecito, data_ultimo_soll) <= getdate())
          )
          AND (psc.flag_ripetizione = '1' 
            OR NOT EXISTS(
              SELECT 'x'
                FROM solleciti_pagamento
                WHERE codice_part = sf.codice_part
                AND id_anagrafica = sf.id_anagrafica
                AND id_politica_soll = psc.id_politica
                AND prog_caso = psc.prog_caso
                AND flag_chiuso = '0'
            )
          )
        ) as psc
        LEFT JOIN ultimo_pagamento up
          ON up.codice_part = sf.codice_part
          AND up.id_anagrafica = sf.id_anagrafica
        LEFT JOIN ultimo_crm uc
          ON uc.codice_part = sf.codice_part
          AND uc.id_anagrafica = sf.id_anagrafica  
        GROUP BY sf.codice_azienda, sf.codice_sede, sf.id_anagrafica, sf.data_scadenza_min, sf.importo_scaduto,
          sf.codice_part, sf.id_politica_sollecito, sf.id_stato_soll, sf.data_ultimo_soll, up.data_ultimo_pag,
          uc.data_ricontatto_crm
        ;
 go
       
        ---
        INSERT INTO job(job_id, executor_name, description, active, codice_modulo, email_notification)
        SELECT MAX(job_id)+1, 'it.interprise.entrasp.users.adcsrl.adcsrl.JobMSDynAllineaOrdineCliente', 
        'Allinea gli stati degli ordini con il CRM Dynamics', '1', NULL, '0'
        FROM job
        WHERE NOT EXISTS(
          SELECT 'x'
          FROM job
          WHERE executor_name = 'it.interprise.entrasp.users.adcsrl.adcsrl.JobMSDynAllineaOrdineCliente'
        );
        
        
        
        
        update db_version
        set db_version = replace(db_version,'1.373.10','1.373.11')
        where branch = 'svil'
        ;
        go
        
        
        select * from db_version;
        GO
        

 
        
select cast('$amb$pro' as varchar(20)) as Ambiente , cast('Pandora$amb$pro' as varchar(20)) as Db , db_version from db_version;

		"
    }
}

 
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


$arrayA = @("Prod") 
#$arrayA = @("Alfa")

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
#$arrayP = @("21","26","40", "55","56", "61","62","IN","CF","CF2","CF3","SX","BN","NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")

#  GA ALFA
#$arrayP = @("04","10","12","31","33","41","42","43","44","45","47","48","49","51","52","71","72","74","78","79","80","81","89","92")

#  GA PROD
#$arrayP = @("04","10","12","31","33","41","42","43","44","45","46","47","48","49","51","52","60","71","72","74","78","79","80","81","89","92")

 
 
 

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



 

        select cast('$amb$pro' as varchar(20)) as Ambiente  ,
        
(select count(*)  from  tipi_avviso_azienda ) as crm_tot,
(select count(*)  from  tipi_avviso_azienda where    flag_attivo = 1)  as crm_flag_attivo,
(select count(*)  from  tipi_avviso_azienda where  flag_attivo = 1 and numero_avvisi_presenti >0)  as  flag_attivo_avvisi,
(select count(*)  from  tipi_avviso_azienda where  flag_attivo = 1 and data_ultimo_aggiornamento > '2024-04-01')  as  flag_attivo_oggi 



 

go



 


 
		"
    }





#

#
#
#go
#;
#/


}

 







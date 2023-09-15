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
#$arrayP = @("21","26","40","46","55","56","60","61","62","IN","CF","CF2","CF3","SX","BN","NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")

#  GA ALFA
#$arrayP = @("04","10","12","31","33","41","42","43","44","45","47","48","49","51","52","71","72","74","78","79","80","81","89","92")

#  GA PROD
#$arrayP = @("04","10","12","31","33","41","42","43","44","45","47","48","49","51","52","71","72","74","78","79","80","81","89","92")


#$arrayP = @("81")#,"60","CF"
$arrayP = @("04","10","12","21","26","31","33","40","41","42","43","44","45","46","47","48","49","51","52","55","56","60","61","62","71","72","74","78","79","80","81","89","92","IN","CF","CF2","CF3","SX","BN","NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")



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





       -- select cast('$amb$pro' as varchar(20)) as Ambiente____________ , cast('Pandora$amb$pro' as varchar(20)) as Db________________________________ , db_version as db_version________________________  from db_version;

 
        select
        max(cast('$amb$pro' as varchar(20)) ) as Ambiente____________ 
       -- ,sum(1) as nr_rec
        ,sum(case when  (data_ins is null) then 1 else 0 end) as nr_null_data_ins
        ,sum(case when  (ute_ins is null) then 1 else 0 end) as nr_null_ute_ins
        ,sum(case when  (data_upd is null) then 1 else 0 end) as nr_null_data_upd
        ,sum(case when  (ute_upd is null) then 1 else 0 end) as nr_null_ute_upd
         from anagrafiche_inf

         ;

         with aa as (
            SELECT  c.name, c.isnullable
           FROM SYSCOLUMNS C
           INNER JOIN SYSOBJECTS O
           ON C.ID = O.ID WHERE O.NAME ='anagrafiche_inf' 
           and  c.name in ( 'data_ins','ute_ins','data_upd','ute_upd' )
           )
           select 
           sum(case when  (name = 'data_ins') then isnullable else 0 end) as nullable_data_ins
           ,sum(case when  (name = 'ute_ins') then isnullable else 0 end) as nullable_ute_ins
           ,sum(case when  (name = 'data_upd') then isnullable else 0 end) as nullable_data_upd
           ,sum(case when  (name = 'ute_upd') then isnullable else 0 end) as nullable_ute_upd
           from aa
            ;
           

		"
    }
}

 
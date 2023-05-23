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
#$arrayA = @("Alfa")
#$arrayP = @("04","10","12","21","26","31","33","40","41","42","43","44","45","46","47","48","49","51","52","55","56","60","61","62","71","72","74","78","79","80","81","89","92","IN","CF","CF2","SX","BN","NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")



$arrayA = @("Prod")
$arrayP = @("60")#,"60","CF"

#  GA ALFA
#$arrayP = @("04","10","12","21","33","41","42","43","44","45","48","49","51","52","71","72","74","78","79","80","81","92")
#  GA PROD
#$arrayP = @("04","10","12","33","42","43","44","45","48","49","51","52","71","72","74","78","79","80","81","92")

### Nebula
#$arrayP = @("NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")
### Pandora

### Nebula
#$arrayP = @("NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")
#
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

        


       
GO
alter table utl_load_rec add id_documento_duplica numeric(12,0) null
;
GO
ALTER TABLE utl_load_rec ADD CONSTRAINT utlr_ddup_fk 
 FOREIGN KEY(codice_azienda, id_documento_duplica)
 REFERENCES documenti (codice_azienda, id_documento)
;
GO
INSERT INTO CONFIGURAZIONI(CHIAVE, NOME, DESCRIZIONE, CHIAVE_PADRE, VALORE_INIZIALE)
VALUES ('contabilita.gestioneDichiarativoCU', 'gestioneDichiarativoCU', 'abilita la creazione del file per integrazione con piattaforma esterna per dichiarativo CU. Valori Ammessi :S-Sistemi, B-Bpoint (default) ', 'contabilita', 'B')
;
GO
ALTER TABLE certificazione_unica_documenti ADD contributo_prev_az numeric(16, 2) NULL
;
ALTER TABLE certificazione_unica_documenti ADD contributo_prev_anag numeric(16, 2) NULL
;
ALTER TABLE certificazione_unica_documenti ADD somma_non_soggetta_n1 numeric(16, 2) NULL
;
ALTER TABLE certificazione_unica_documenti ADD somma_non_soggetta_no_n1 numeric(16, 2) NULL
;
ALTER TABLE certificazione_unica_documenti ADD codice_snsogg char(2) null
;
GO
update db_version
set db_version = replace(db_version,'1.371.96','1.371.98')
where branch = 'svil'
;
GO



select cast('$amb$pro' as varchar(20)) as Ambiente , cast('Pandora$amb$pro' as varchar(20)) as Db , db_version from db_version;

		"
    }
}

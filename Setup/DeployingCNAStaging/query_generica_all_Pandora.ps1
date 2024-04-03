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

 
$arrayP = @( "04","10","12","31","33","41","42","43","44","45","46","47","48","49","51","52","60", "61", "62" ,"71","72","74","78","79","80" ,"81","89","92");

 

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

 
        

        CREATE trigger [dbo].[pensionati_2Golem_iud_trg] on [dbo].[pensionati] after insert, update, delete 
        as
        begin
          SET NOCOUNT ON;
          declare @table_name nvarchar(64);
          declare @op char(1);
          declare @ci int;
          declare @cd int;
          declare @ambi nchar(4);
          declare @prov tinyint;
          declare @oidTable int;
          declare @golemUser varchar(50);
        
           DECLARE @Cinfo VARBINARY(128)  
              SELECT @Cinfo = Context_Info()  
              IF @Cinfo = 0x66666  
                    RETURN  
        
        
          set @oidTable = 0;
          set @table_name = 'pensionati';
          select top 1 @ambi=Ambiente, @prov=Provincia, @golemUser=GolemUser from obs.Md_Properties;
          
          select @ci = count(*) from inserted;
          select @cd = count(*) from deleted;
          
          -- Inserisco tutte le operazioni in ops_log_all
          if(@ci = @cd)
            begin -- UPDATE
              -- Inserisco i dati nel Log
              insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                                      ,data_cre, 
                                      ente_oid, 
                                      persona_oid, 
                                      before_version)
              select i.ute_upd, @table_name, @oidTable, 'U', i.id, 0x000000000000000000000000, COLUMNS_UPDATED(), 0, getdate(),  NULL,i.id_anagrafica,  --i.ENTE --, i.PERSONA, 
              NULL 
              from inserted i inner join deleted d on i.id=d.id;
            end;
           else if(@ci = 0)
            begin -- DELETE
              -- Inserisco i dati nel Log
              insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                                      ,data_cre, ente_oid, persona_oid,extra)
              --select SYSTEM_USER, @table_name, @oidTable, 'D', dbo.ToOID(i.codice_part,i.id_anagrafica), 0x000000000000000000000000, null, 0, getdate(),  dbo.ToOID(i.codice_part,i.id_anagrafica), NULL --i.PERSONA
              select i.ute_upd, @table_name, @oidTable, 'D', ai.id, 0x000000000000000000000000, null, 0, getdate(), NULL, i.id_anagrafica,  'DEL ID=' + cast(i.id as varchar(20))  --i.PERSONA
              from deleted i join anagrafiche_id ai on i.codice_part = ai.codice_part and i.id_anagrafica = ai.id_anagrafica;
            end;
          else if(@cd = 0)
            begin -- INSERT
              
              -- Inserisco i dati nel Log
              insert into obs.ops_log_all(agente, table_name, table_oid, operation, record_oid, record_pkey, cols_upd, status
                                      , data_cre, ente_oid, persona_oid)
              --select SYSTEM_USER, @table_name, @oidTable, 'I', dbo.ToOID(i.codice_part,i.id_anagrafica), 
              select i.ute_upd, @table_name, @oidTable, 'I', i.id,  0x0000000000000000000000,  null, 0 , getdate(),NULL,  i.id_anagrafica  --i.PERSONA
             
              
              from inserted i;
            end;
            
         -- Inserisco solo le operazioni di MD in ops_log
         
         if SYSTEM_USER = @golemUser return;
              
        end;
        GO
        
        ALTER TABLE [dbo].[pensionati] ENABLE TRIGGER [pensionati_2Golem_iud_trg]
        GO
        
        
        
        


        select cast('$amb$pro' as varchar(20)) as Ambiente____________ ,
        cast('Pandora$amb$pro' as varchar(20)) as Db________________________________ ,
         db_version as db_version________________________   from db_version;
         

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

 







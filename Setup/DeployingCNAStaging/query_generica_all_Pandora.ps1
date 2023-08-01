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
$arrayP = @("04","10","12","31","33","41","42","43","44","45","47","48","49","51","52","71","72","74","78","79","80","81","89","92")

#  GA PROD
#$arrayP = @("04","10","12","31","33","41","42","43","44","45","47","48","49","51","52","71","72","74","78","79","80","81","89","92")

#$arrayP = @("04")#,"60","CF"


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

       

        ALTER FUNCTION [dbo].[AUNICA_SEDI_STORICHE_PER_MD] (@codice_part varchar(20), @id_anagrafica numeric(12,0) )  
        RETURNS TABLE  
        AS  
        RETURN  (
        
          with aa as (
            --select * from dati_indirizzi   where id_anagrafica = 532 and codice_part = '45'
            select * from dati_indirizzi   where id_anagrafica = @id_anagrafica and codice_part = @codice_part
        ), bb as (
        select id_insed, 'SL' as tipo, sl_re as sede_flag, inizio_sl_re as inizio_sede, fine_sl_re as fine_sede  from aa   
            union all
            select id_insed, 'UE' as tipo, ue as sede_flag, inizio_ue as inizio_sede, fine_ue as fine_sede  from aa  
            union all
            select id_insed, 'DF' as tipo, df as sede_flag, inizio_df as inizio_sede, fine_df as fine_sede  from aa  
            union all
            select id_insed, 'RP' as tipo, rp as sede_flag, inizio_rp as inizio_sede, fine_rp as fine_sede  from aa  
            union all
            select id_insed, 'UL' as tipo, ul as sede_flag, inizio_ul as inizio_sede, fine_ul as fine_sede  from aa  
            union all
            select id_insed, 'UP' as tipo, up as sede_flag, inizio_up as inizio_sede, fine_up as fine_sede  from aa  
            union all
            select id_insed, 'SC' as tipo, sc as sede_flag, inizio_sc as inizio_sede, fine_sc as fine_sede  from aa 
        ), pezzi as (
            select distinct fine_sede as pezzo from bb  where fine_sede is not null
        ), di2 as (
        select 1 as dentro, id_insed,tipo,sede_flag, inizio_sede, fine_sede,  CONVERT(VARCHAR(50),inizio_sede,102) +'#'+  CONVERT(VARCHAR(50),fine_sede,102) as parentela from bb join pezzi on pezzo = inizio_sede or pezzo = fine_sede
        union all
        select 1 as dentro, id_insed,tipo,sede_flag, inizio_sede, pezzo as fine_sede,  CONVERT(VARCHAR(50),inizio_sede,102) +'#'+ CONVERT(VARCHAR(50),coalesce(fine_sede,pezzo),102) as parentela from bb join pezzi on pezzo > inizio_sede and (pezzo < fine_sede or fine_sede is null)
        union all
        select 1 as dentro, id_insed,tipo,sede_flag, pezzo+1,fine_sede,  CONVERT(VARCHAR(50),inizio_sede,102) +'#'+ CONVERT(VARCHAR(50),fine_sede,102) as parentela from bb join pezzi on pezzo > inizio_sede and pezzo < fine_sede
        --union all
        --select 0 as dentro, id_insed,tipo,0 ,pezzo,inizio_sede-1,  CONVERT(VARCHAR(50),inizio_sede,102) +'#'+ CONVERT(VARCHAR(50),fine_sede,102)as parentela from bb join pezzi on pezzo < inizio_sede 
        --union all
        --select 0 as dentro, id_insed,tipo,0 ,fine_sede +1 ,pezzo,  CONVERT(VARCHAR(50),inizio_sede,102) +'#'+ CONVERT(VARCHAR(50),fine_sede,102) as parentela from bb join pezzi on pezzo > fine_sede 
        ), fin1 as( select id_insed, inizio_sede, (fine_sede) as fine_sede , MAX(parentela) as parentela
        , max(case when tipo = 'SL' then sede_flag else 0 end) as SL
        , max(case when tipo = 'UE' then sede_flag else 0 end) as UE
        , max(case when tipo = 'DF' then sede_flag else 0 end) as DF
        , max(case when tipo = 'RP' then sede_flag else 0 end) as RP
        , max(case when tipo = 'UL' then sede_flag else 0 end) as UL
        , max(case when tipo = 'UP' then sede_flag else 0 end) as UP
        , max(case when tipo = 'SC' then sede_flag else 0 end) as SC
        from  di2 where inizio_sede is not null 
        group by id_insed, inizio_sede, fine_sede)
        select id_insed, min(inizio_sede) as inizio_sede, max(fine_sede) as fine_sede,SL,UE,DF,RP,UL,UP,SC, max(parentela) as parentela  from fin1  where SL+UE+DF+RP+UL+UP+SC  >0 and fine_sede is not null
        group by id_insed,SL,UE,DF,RP,UL,UP,SC ,parentela
        -- nota al momento del raggruppamento finale, dovrei incollare insieme le righe con gli stessi flag,e stesso insediamento, E date adiacenti (ma non è semplice)
        
        ) 
  ;      
GO
 

        
 
        
select cast('$amb$pro' as varchar(20)) as Ambiente , cast('Pandora$amb$pro' as varchar(20)) as Db , db_version from db_version;

		"
    }
}

 
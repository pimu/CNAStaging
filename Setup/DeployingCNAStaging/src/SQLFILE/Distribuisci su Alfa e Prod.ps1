
$global:broker=" "
$global:alfaprod=" "

function Archivia_Distribuisci {
    param (
        [string[]]$acElencoProvince
    )

    #$oCredential = Get-Credential
    $broker = $global:broker
    $bbbroker = "\\" + $broker

    Push-Location $PSScriptRoot
    
    
    <#
    foreach ($acE in $acElencoProvince) {
        $AllArgs = @($bbbroker, "stop", "CnaStagingForPandora_" + $acE + ".service")
        & sc.exe $AllArgs
    }
     #> 
    
    $destips1 = $PSScriptRoot + "\stopstart_CnaStagingForPandora" + $global:alfaprod + ".ps1"
    If(Test-path $destips1) {Remove-item $destips1}
    
    foreach ($acE in $acElencoProvince) {

       $sourcepath = "\\" + $broker + "\Software\CNaStagingForPandora\" + $acE + "\SQLFILE"
       $source = $sourcepath + "\*.sql"
       $destmp = "C:\temp\t" + $acE + "p.zip"
       $destination =  $sourcepath + "\" + $acE + "_" + $(Get-Date -format 'yyyy_MM_dd_hh_mm_ss') + ".zip"
       
       Write-Output "---------------------------------------------------------------------------------------------"
       $titolo = "-------------------------------------- prov. " + $acE 
       Write-Output $titolo
       Write-Output "---------------------------------------------------------------------------------------------"

       Write-Output $destination 

       If(Test-path $destmp) {Remove-item $destmp}
       compress-archive -path $source $destmp -compressionlevel optimal


       Copy-Item -Path $destmp -Destination $destination

       Copy-Item -Path ".\*.sql" -Destination $sourcepath 

    }

    
    foreach ($acE in $acElencoProvince) {
        $cStr1 = "sc.exe " + $bbbroker + " stop " + "CnaStagingForPandora_" + $acE + ".service"
        Add-Content -Path $destips1 -Value $cStr1
    }
    for ($num = 1 ; $num -le 2 ; $num++){    
        foreach ($acE in $acElencoProvince) {
            $cStr1 = "sc.exe " + $bbbroker + " start " + "CnaStagingForPandora_" + $acE + ".service"
            Add-Content -Path $destips1 -Value $cStr1
        }
    }

    Invoke-Item $destips1

}

$global:alfaprod = "Alfa"
$global:broker="broker2"
#Archivia_Distribuisci  "PA10","PA12","PA31","PA41","PA42","PA44","PA45","PA48","PA52" ,"PA71","PA72","PA74","PA79","PA80" ,"PA81"


$global:alfaprod = "Prod"
$global:broker="broker1"
Archivia_Distribuisci  "PP04","PP10","PP12","PP31","PP33","PP41","PP42","PP43","PP44","PP45","PP46","PP47","PP48","PP49","PP51","PP52","PP60", "PP61", "PP62" ,"PP71","PP72","PP74","PP78","PP79","PP80" ,"PP81","PP89","PP92"

#Copy-Item D:\Temp\PowerShellcommands.csv -ToSession $destsession -PassThru



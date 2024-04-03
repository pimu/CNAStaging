
$global:broker="broker2"
$global:alfaprod="Alfa"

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
    
    $destips1 = $PSScriptRoot + "\stopstart_CnaStaging" + $global:alfaprod + ".ps1"
    If(Test-path $destips1) {Remove-item $destips1}
    
    foreach ($acE in $acElencoProvince) {

       $sourcepath = "\\" + $broker + "\Software\CNaStaging\" + $acE + "\SQLFILE"
       $source = $sourcepath + "\*.sql"
       $destmp = "C:\temp\t" + $acE + "p.zip"
       $destination =  $sourcepath + "\" + $acE + "_" + $(Get-Date -format 'yyyy_MM_dd_hh_mm_ss') + ".zip"
       

       Write-Output $destination 

       If(Test-path $destmp) {Remove-item $destmp}
       compress-archive -path $source $destmp -compressionlevel optimal


       Copy-Item -Path $destmp -Destination $destination

       Copy-Item -Path ".\*.sql" -Destination $sourcepath 

    }

    
    foreach ($acE in $acElencoProvince) {
        $cStr1 = "sc.exe " + $bbbroker + " stop " + "CnaStaging_" + $acE + ".service"
        Add-Content -Path $destips1 -Value $cStr1
    }
    foreach ($acE in $acElencoProvince) {
        $cStr1 = "sc.exe " + $bbbroker + " start " + "CnaStaging_" + $acE + ".service"
        Add-Content -Path $destips1 -Value $cStr1
    }
    foreach ($acE in $acElencoProvince) {
        $cStr1 = "sc.exe " + $bbbroker + " start " + "CnaStaging_" + $acE + ".service"
        Add-Content -Path $destips1 -Value $cStr1
    }

    Invoke-Item $destips1

}

$global:alfaprod = "Alfa"
$global:broker="broker2"
Archivia_Distribuisci  "PA10","PA12","PA81","PA44","PA45","PA71","PA48","PA42","PA41","PA52","PA72","PA74","PA79","PA80","PA04","PA51","PA49","PA78","PA31"



$global:alfaprod = "Prod"
$global:broker="broker1"
Archivia_Distribuisci  "PP04","PP10","PP12","PP33","PP41","PP42","PP43","PP44","PP45","PP46","PP47","PP48","PP49","PP51","PP52" ,"PP71","PP72","PP74","PP78","PP79","PP80" ,"PP81","PP89","PP92"


#Copy-Item D:\Temp\PowerShellcommands.csv -ToSession $destsession -PassThru
 

 
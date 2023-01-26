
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
Archivia_Distribuisci  "PA10","PA12","PA44","PA45","PA60","PA81","PA42"


$global:alfaprod = "Prod"
$global:broker="broker1"
Archivia_Distribuisci  "PP10","PP12","PP44","PP45","PP81","PP42"

#Copy-Item D:\Temp\PowerShellcommands.csv -ToSession $destsession -PassThru
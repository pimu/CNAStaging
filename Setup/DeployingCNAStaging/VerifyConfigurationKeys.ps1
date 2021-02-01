<#
    .SYNOPSIS

    Analizzando lo script to-refresh-local-artifacts.ps1 vengino fatte le seguenti operazioni:

        a) estrazione delle possibili chiavi presenti in ogni file template utilizzato nello script.

        b) verifica della presenza nel file di configurazione usato, config_data_CNAStagingForPandora.ps1, delle chiavi trovate al punto precedente a)

    .DESCRIPTION

    si crea Hash con chiavi presenti per ogni file 
    si crea Hash con ricerca dentro la configurazione di ogni singola chiave
    


    .PARAMETER None

    .INPUTS
    None. 

    .OUTPUTS
    None. 

    .EXAMPLE
    
    $YY = .\VerifyConfigurationKeys.ps1

    # per vedere le chiavi mancanti
    $YY['KeyLocations'].Keys |%{ $kA=$_; $YY['KeyLocations'][$kA].keys |? {$YY['KeyLocations'][$kA][$_] -eq 'notFound' }}


#>


pushd $PSScriptRoot

$AllResults = @{};

$KeysForFile = @{};

@(
    '.\sqls\Template-Create-User-for-Pandora.sql',
    '.\sqls\Template-Init_Subscription-CnaStagingSvc-for-Pandora.sql',
    '.\sqls\Template-BaseDefs-for-StagingDb.sql',
    '.\templates\CNAStagingForPandora.Service.exe.tplconfig',
    '.\templates\to-deploy-with-creation.tpl',
    '.\templates\to-deploy-as-refresh.tpl',
    '.\templates\template-route-get-from-staging-XXNN-onlyAQ.xml',
    '.\templates\template-route-PagheMDPandora-XXNN.xml'
) |% {

    $f = $_
    Write-Verbose "handling $f"

    $currKeylist = $(
        gc $_  |% { 
        $res = [regex]::new('{.*?}').matches($_);  
        if ($res.Count -gt 0) { $res.value } 
        } 
        |? { $_ -notmatch '^{\d+}$' }
        | Sort -Unique
    )

    $KeysForFile.Add($_, @(,$currKeylist))
}

#$KeysForFile
$AllResults['KeysForFile'] = $KeysForFile

$FileForKeys = @{};

$KeysForFile.Keys |% {
    $currFile = $_;
    Write-Verbose "[KeysForFile]::handling $currFile"

    $KeysForFile[$currFile] |% {  $_ |% { 
            $currKey =$_;
            Write-Verbose "[KeysForFile]::handling $currKey"
            
            if (-not ($FileForKeys.ContainsKey($currKey))) {
                $FileForKeys[$currKey] = @(,$currfile)
            } else {
                $FileForKeys[$currKey] += @(,$currfile)
            }
        }
    }
}

#$FileForKeys
$AllResults['FileForKeys'] = $FileForKeys

$AllKeys = ($KeysForFile.Keys |% { $KeysForFile[$_] |% { $_ }} | Sort -Unique |? { $_ -notmatch '^{\d+}$' } )

# for each key present in templates verify if it is defined in actual configuration file

$currentConfig = mergehash -fileconfig .\config_data_CNAStagingForPandora.ps1

$KeyLocations = @{};

$currentConfig.keys |% {
    $configkey =$_;
    Write-Verbose "handling $configkey"    
    
    $AllKeys |% {
        $k0 =$_;
        $k = $k0 -replace '[{}]','' 
        Write-Verbose "handling $k"

        if (-not ($KeyLocations.ContainsKey($configkey))) {
            $KeyLocations[$configkey] = @{};
        }

        if ($currentConfig[$configkey].contains($k)) {
            $KeyLocations[$configkey].Add($k, $currentConfig[$configkey][$k]);
        } else {
            $KeyLocations[$configkey].Add($k, 'notFound');
        }

    } 
} 

# $KeyLocations
$AllResults['KeyLocations'] = $KeyLocations

$AllResults

popd

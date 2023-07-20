# cosa fare per preparare un rollout:
Push-Location $PSScriptRoot
###cd 
### not override new fun in module MergeModule!!!
###. .\combinefiles.ps1

if  ($null -eq $(get-module -Name MergeModule)) { 
    if (Test-path ".\MergeModule.psm1") { 
        Import-Module .\MergeModule.psm1 
    } else { 
        Write-Error "Missing module MergeModule.psm1"
        Return
    } 
}

#Set-PSDebug -Trace 0
## usato per vedere se e quali tag fossero usati 
##    gc  .\templates\* |% { if ($_ -match '{.*?}') { $Matches[0] } } | sort -Unique
##
##  this under is better (when multiple matches on same row...)
##    gc .\templates\*  |% { $res = [regex]::new('{.*?}').matches($_);  if ($res.Count -gt 0) { $res.value } } | sort -Unique
# prepare files to install CNAStaging as Windows Service

# 	1) prepare sql files
# 		a) prepare sql file for user definition in specific MD



Write-Output "MANUALE_06n2"
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\sqls\MANUALE_06-Md_in_dipendenze.sql -outfile "manuali\MANUALE_06-Md_in_dipendenze" -outfileextension ".sql" -outfiledir .\target
Write-Output "MANUALE_06n3"
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\sqls\MANUALE_06-z-Md_in_dipendenze.sql -outfile "manuali\MANUALE_06-z-Md_in_dipendenze" -outfileextension ".sql" -outfiledir .\target
Write-Output "MANUALE_06all"
Get-Content .\target\manuali\MANUALE_06-Md_in_dipendenze*Alfa* | Set-Content .\target\manuali\MANUALE-ALL_06-Md_in_dipendenze-pacchi-for-Pandora_alfa.sql
Get-Content .\target\manuali\MANUALE_06-Md_in_dipendenze*Prod* | Set-Content .\target\manuali\MANUALE-ALL_06-Md_in_dipendenze-pacchi-for-Pandora_prod.sql
Write-Output "MANUALE_06all-z"
Get-Content .\target\manuali\MANUALE_06-z-Md_in_dipendenze*Alfa* | Set-Content .\target\manuali\MANUALE-ALL_06-z-Md_in_dipendenze-pacchi-for-Pandora_alfa.sql
Get-Content .\target\manuali\MANUALE_06-z-Md_in_dipendenze*Prod* | Set-Content .\target\manuali\MANUALE-ALL_06-z-Md_in_dipendenze-pacchi-for-Pandora_prod.sql







## required:
## 
## {Pandora.dbname}             example: CNAStagingForPandora      descrizione: db Staging
## {Pandora.dbuser}             example: CNAStageUser              descrizione: user per db Staging
Write-Output "Create-User-for-Pandora"
merge2 -fileconficd g .\config_data_CNAStagingForPandora.ps1 -filetemplate .\sqls\Template-Create-User-for-Pandora.sql -outfile "Create-User-for-Pandora" -outfileextension ".sql" -outfiledir .\target 

# 		b) prepare sql file for service subscription to MD

## required:
##  {Pandora.dbname}            example: CNAStagingForPandora      descrizione: db Staging
##  {Pandora.host}              example: broker1
##  {Pandora.opslogservice}     example: Staging{dbtag} ie StagingPanP10
Write-Output "Init_Subscription-CnaStagingSvc-for-Pandora"
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\sqls\Template-Init_Subscription-CnaStagingSvc-for-Pandora.sql -outfile "Init_Subscription-CnaStagingSvc-for-Pandora" -outfileextension ".sql" -outfiledir .\target

# 		c.1) prepare sql file with Pandora definitions

## required:
##  {Pandora.dbtag_prefix}      example: PanA10
Write-Output "BaseDefs-for-StagingDb"
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\sqls\Template-BaseDefs-for-StagingDb.sql -outfile "BaseDefs-for-StagingDb" -outfileextension ".sql" -outfiledir .\target
Write-Output "MANUALE_00"
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\sqls\MANUALE_00-Pandora-obs-schemi.sql -outfile "manuali\MANUALE_00-Pandora-obs-schemi" -outfileextension ".sql" -outfiledir .\target
Write-Output "MANUALE_01"
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\sqls\MANUALE_01-Pandora-triggers_pandora.sql -outfile "manuali\MANUALE_01-Pandora-triggers_pandora" -outfileextension ".sql" -outfiledir .\target
Write-Output "MANUALE_04"
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\sqls\MANUALE_04-staging-pacchi-for-Pandora.sql -outfile "manuali\MANUALE_04-staging-pacchi-for-Pandora" -outfileextension ".sql" -outfiledir .\target
Write-Output "MANUALE_06t"
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\sqls\MANUALE_06-Md_triggers_AgenteSistemi.sql -outfile "manuali\MANUALE_06-Md_triggers_AgenteSistemi" -outfileextension ".sql" -outfiledir .\target
Write-Output "MANUALE_06s"
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\sqls\MANUALE_06-Md_triggers_AgenteNoSistemi.sql -outfile "manuali\MANUALE_06-Md_triggers_AgenteNoSistemi" -outfileextension ".sql" -outfiledir .\target
Write-Output "MANUALE_06n"
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\sqls\MANUALE_06-Md_init.sql -outfile "manuali\MANUALE_06-Md_init" -outfileextension ".sql" -outfiledir .\target
Write-Output "MANUALE_05"
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\sqls\MANUALE_05-staging-dipendenze-pacchi-for-Pandora.sql -outfile "manuali\MANUALE_05-staging-dipendenze-pacchi-for-Pandora" -outfileextension ".sql" -outfiledir .\target
Write-Output "MANUALE_05z"
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\sqls\MANUALE_05-z-staging-dipendenze-colupd.sql -outfile "manuali\MANUALE_05-z-staging-dipendenze-colupd" -outfileextension ".sql" -outfiledir .\target




Write-Output "MANUALE_05all"
Get-Content .\target\manuali\MANUALE_05-staging*Alfa* | Set-Content .\target\manuali\MANUALE_05-ALL-staging-dipendenze-pacchi-for-Pandora_alfa.sql
Get-Content .\target\manuali\MANUALE_05-staging*Prod* | Set-Content .\target\manuali\MANUALE_05-ALL-staging-dipendenze-pacchi-for-Pandora_prod.sql
Write-Output "MANUALE_05all-z"
Get-Content .\target\manuali\MANUALE_05-z-staging*Alfa* | Set-Content .\target\manuali\MANUALE_05-ALL-z-staging-dipendenze-pacchi-for-Pandora_alfa.sql
Get-Content .\target\manuali\MANUALE_05-z-staging*Prod* | Set-Content .\target\manuali\MANUALE_05-ALL-z-staging-dipendenze-pacchi-for-Pandora_prod.sql

# 	2) prepare file .config

## required:
##      {}      | example: PanA10
##  {Pandora.dbname}                example: CNAStagingForPandora      descrizione: db Staging
##  {cod_provincia}                 example: 10
##  {observed.sqlschema}            example: obs                       descrizione: obs o dbo
##  {Pandora.cnastaging_dbtag}
##  {Pandora.dataserializer_type}   example: dbandactiveMQ              descrizione: tipologioa di DataSerializer da usare
##  {Pandora.dbname}                example: PandoraProd10
##  {Pandora.dbpwd}                 
##  {Pandora.dbserver}
##  {Pandora.dbtag}                 
##  {Pandora.dbuser}
##  {Pandora.input.broker.Url}
##  {Pandora.opslogservice}
##  {Pandora.Staging.dbname}
##  {Pandora.Staging.dbpwd}
##  {Pandora.Staging.dbserver}
##  {Pandora.Staging.dbuser}
##  {Pandora.Staging.route.inputqueue}
##  {Pandora.stagingprefixtable}
##  {tipologiaambiente}
Write-Output "config"
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\templates\CNAStagingForPandora.Service.exe.tplconfig -outfileextension ".config" -outfiledir .\target

# 	3.1) prepare file .bat per new service

##  {MD.dbname}
##  {Pandora.dbserver}
##  {Pandora.descriptionforfiles}
##  {Pandora.host}
##  {Pandora.localservicefolder}
##  {Pandora.localserviceprogram}
##  {Pandora.scriptSqlforDbUser}
##  {Pandora.scriptSqlforSubscription}
##  {Pandora.servicefolder}
##  {Pandora.servicename}
##  {Pandora.SQLFILE.servicefolder}
##  {Pandora.Staging.dbname}
##  {Pandora.Staging.dbserver}
##  {Pandora.Staging.Pandora.scriptSql}
##  {Pandora.tipoamb}
##  {remoteexecutor}
##  {serviceinstaller}
Write-Output "to deploy"
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\templates\to-deploy-with-creation.tpl -outfileextension ".bat" -outfiledir .\target

# 	3.2) prepare file .bat per refresh sw

##  {descriptionforfiles}
##  {host}
##  {servicefolder}
##  {servicename}
##  {tipoamb}
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\templates\to-deploy-as-refresh.tpl -outfileextension ".bat" -outfiledir .\target


merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\templates\to-deploy-routes-on-esb.tpl -outfileextension ".bat" -outfiledir .\target

# # prepare camel routes 

Write-Output "routes"
# # prepare files for initial camel route (..)
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\templates\template-route-get-from-staging-XXNN-onlyAQ.xml -outfile route-get-from-staging-onlyAQ -outfileextension .xml -outfiledir .\target\routes

# # prepare files for further camel route (..)
merge2 -fileconfig .\config_data_CNAStagingForPandora.ps1 -filetemplate .\templates\template-route-PagheMDPandora-XXNN.xml -outfile route-to-PagheMDPandora -outfileextension .xml -outfiledir .\target\routes


# # execute post-generation activities per file di Paghe (no file stored for budget routes..)
# .\adjustPagheroutes.ps1

Pop-Location

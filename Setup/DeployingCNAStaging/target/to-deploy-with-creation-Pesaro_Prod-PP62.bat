
SQLCMD -e -E -S SIAERDBPAND -d PandoraProd62 -i target\Create-User-for-Pandora-Pesaro_Prod-PP62.sql
SQLCMD -e -E -S SIAERDBPAND -d PandoraProd62 -i target\Init_Subscription-CnaStagingSvc-for-Pandora-Pesaro_Prod-PP62.sql

SQLCMD -e -E -S CNAStagingDb -d CNAStagingForPandora -i target\BaseDefs-for-StagingDb-Pesaro_Prod-PP62.sql

rem copy executable files in SQLFILE

if NOT EXIST \\broker1\Software\CnaStagingForPandora\PP62\logs mkdir \\broker1\Software\CnaStagingForPandora\PP62\logs

copy src\Apache.NMS.ActiveMQ.dll	\\broker1\Software\CnaStagingForPandora\PP62
copy src\Apache.NMS.dll				\\broker1\Software\CnaStagingForPandora\PP62
copy src\CNAStaging.Library.dll		\\broker1\Software\CnaStagingForPandora\PP62
copy src\Core.dll					\\broker1\Software\CnaStagingForPandora\PP62
copy src\Generic.Library.dll		\\broker1\Software\CnaStagingForPandora\PP62
copy src\log4net.dll				\\broker1\Software\CnaStagingForPandora\PP62
copy src\Microsoft.Practices.ServiceLocation.dll		\\broker1\Software\CnaStagingForPandora\PP62
copy src\Microsoft.Practices.Unity.Configuration.dll	\\broker1\Software\CnaStagingForPandora\PP62
copy src\Microsoft.Practices.Unity.dll					\\broker1\Software\CnaStagingForPandora\PP62

copy src\CNAStaging.Service.pdb		\\broker1\Software\CnaStagingForPandora\PP62
copy src\CNAStaging.Service.exe		\\broker1\Software\CnaStagingForPandora\PP62

copy src\OperationsSourceMapping.map	\\broker1\Software\CnaStagingForPandora\PP62
copy src\StagingClassesMapping.map	    \\broker1\Software\CnaStagingForPandora\PP62

rem copy customized file .config if present
if EXIST target\CNAStagingForPandora_Service_exe-Pesaro_Prod-PP62.config (copy target\CNAStagingForPandora_Service_exe-Pesaro_Prod-PP62.config \\broker1\Software\CnaStagingForPandora\PP62\CNAStaging.Service.exe.config) ELSE (echo CNAStaging.Service.exe.config NOT copied!)

rem copy file .sql in SQLFILE
if NOT EXIST \\broker1\Software\CnaStagingForPandora\PP62\SQLFILE mkdir \\broker1\Software\CnaStagingForPandora\PP62\SQLFILE
copy src\SQLFILE\*.sql \\broker1\Software\CnaStagingForPandora\PP62\SQLFILE

rem ERRORLEVEL Ge 1 if string not found
sc \\broker1 query CnaStagingForPandora_PP62.Service | FINDSTR /I /C:"not exist" /C:"non esiste"
IF ERRORLEVEL 1 GOTO ServiceAlreadyCreated

C:\Tools\SysinternalsSuite\PsExec.exe \\broker1 cmd /c "cd /d D:\Software\CnaStagingForPandora\PP62 &  C:\Windows\Microsoft.Net\Framework\v4.0.30319\InstallUtil.exe /name=CnaStagingForPandora_PP62.Service D:\Software\CnaStagingForPandora\PP62\CNAStaging.Service.exe"

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null
sc \\broker1 failure CnaStagingForPandora_PP62.Service reset= 0 actions= restart/60000/restart/60000/restart/60000

sc \\broker1 qc CnaStagingForPandora_PP62.Service 

:ServiceAlreadyCreated
echo CnaStagingForPandora_PP62.Service created

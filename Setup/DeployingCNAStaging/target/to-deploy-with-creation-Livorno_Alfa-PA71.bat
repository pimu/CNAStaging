
SQLCMD -e -E -S SIAERDBPAND -d PandoraAlfa71 -i target\Create-User-for-Pandora-Livorno_Alfa-PA71.sql
SQLCMD -e -E -S SIAERDBPAND -d PandoraAlfa71 -i target\Init_Subscription-CnaStagingSvc-for-Pandora-Livorno_Alfa-PA71.sql

SQLCMD -e -E -S CNAStagingDb -d CNAStagingForPandora -i target\BaseDefs-for-StagingDb-Livorno_Alfa-PA71.sql

rem copy executable files in SQLFILE

if NOT EXIST \\broker2\Software\CnaStagingForPandora\PA71\logs mkdir \\broker2\Software\CnaStagingForPandora\PA71\logs

copy src\Apache.NMS.ActiveMQ.dll	\\broker2\Software\CnaStagingForPandora\PA71
copy src\Apache.NMS.dll				\\broker2\Software\CnaStagingForPandora\PA71
copy src\CNAStaging.Library.dll		\\broker2\Software\CnaStagingForPandora\PA71
copy src\Core.dll					\\broker2\Software\CnaStagingForPandora\PA71
copy src\Generic.Library.dll		\\broker2\Software\CnaStagingForPandora\PA71
copy src\log4net.dll				\\broker2\Software\CnaStagingForPandora\PA71
copy src\Microsoft.Practices.ServiceLocation.dll		\\broker2\Software\CnaStagingForPandora\PA71
copy src\Microsoft.Practices.Unity.Configuration.dll	\\broker2\Software\CnaStagingForPandora\PA71
copy src\Microsoft.Practices.Unity.dll					\\broker2\Software\CnaStagingForPandora\PA71

copy src\CNAStaging.Service.pdb		\\broker2\Software\CnaStagingForPandora\PA71
copy src\CNAStaging.Service.exe		\\broker2\Software\CnaStagingForPandora\PA71

copy src\OperationsSourceMapping.map	\\broker2\Software\CnaStagingForPandora\PA71
copy src\StagingClassesMapping.map	    \\broker2\Software\CnaStagingForPandora\PA71

rem copy customized file .config if present
if EXIST target\CNAStagingForPandora_Service_exe-Livorno_Alfa-PA71.config (copy target\CNAStagingForPandora_Service_exe-Livorno_Alfa-PA71.config \\broker2\Software\CnaStagingForPandora\PA71\CNAStaging.Service.exe.config) ELSE (echo CNAStaging.Service.exe.config NOT copied!)

rem copy file .sql in SQLFILE
if NOT EXIST \\broker2\Software\CnaStagingForPandora\PA71\SQLFILE mkdir \\broker2\Software\CnaStagingForPandora\PA71\SQLFILE
copy src\SQLFILE\*.sql \\broker2\Software\CnaStagingForPandora\PA71\SQLFILE

rem ERRORLEVEL Ge 1 if string not found
sc \\broker2 query CnaStagingForPandora_PA71.Service | FINDSTR /I /C:"not exist" /C:"non esiste"
IF ERRORLEVEL 1 GOTO ServiceAlreadyCreated

C:\Tools\SysinternalsSuite\PsExec.exe \\broker2 cmd /c "cd /d C:\Software\CnaStagingForPandora\PA71 &  C:\Windows\Microsoft.Net\Framework\v4.0.30319\InstallUtil.exe /name=CnaStagingForPandora_PA71.Service C:\Software\CnaStagingForPandora\PA71\CNAStaging.Service.exe"

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null
sc \\broker2 failure CnaStagingForPandora_PA71.Service reset= 0 actions= restart/60000/restart/60000/restart/60000

sc \\broker2 qc CnaStagingForPandora_PA71.Service 

:ServiceAlreadyCreated
echo CnaStagingForPandora_PA71.Service created

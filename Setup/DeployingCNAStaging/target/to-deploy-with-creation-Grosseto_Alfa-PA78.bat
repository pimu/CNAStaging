
SQLCMD -e -E -S SIAERDBPAND -d PandoraAlfa78 -i target\Create-User-for-Pandora-Grosseto_Alfa-PA78.sql
SQLCMD -e -E -S SIAERDBPAND -d PandoraAlfa78 -i target\Init_Subscription-CnaStagingSvc-for-Pandora-Grosseto_Alfa-PA78.sql

SQLCMD -e -E -S CNAStagingDb -d CNAStagingForPandora -i target\BaseDefs-for-StagingDb-Grosseto_Alfa-PA78.sql

rem copy executable files in SQLFILE

if NOT EXIST \\broker2\Software\CnaStagingForPandora\PA78\logs mkdir \\broker2\Software\CnaStagingForPandora\PA78\logs

copy src\Apache.NMS.ActiveMQ.dll	\\broker2\Software\CnaStagingForPandora\PA78
copy src\Apache.NMS.dll				\\broker2\Software\CnaStagingForPandora\PA78
copy src\CNAStaging.Library.dll		\\broker2\Software\CnaStagingForPandora\PA78
copy src\Core.dll					\\broker2\Software\CnaStagingForPandora\PA78
copy src\Generic.Library.dll		\\broker2\Software\CnaStagingForPandora\PA78
copy src\log4net.dll				\\broker2\Software\CnaStagingForPandora\PA78
copy src\Microsoft.Practices.ServiceLocation.dll		\\broker2\Software\CnaStagingForPandora\PA78
copy src\Microsoft.Practices.Unity.Configuration.dll	\\broker2\Software\CnaStagingForPandora\PA78
copy src\Microsoft.Practices.Unity.dll					\\broker2\Software\CnaStagingForPandora\PA78

copy src\CNAStaging.Service.pdb		\\broker2\Software\CnaStagingForPandora\PA78
copy src\CNAStaging.Service.exe		\\broker2\Software\CnaStagingForPandora\PA78

copy src\OperationsSourceMapping.map	\\broker2\Software\CnaStagingForPandora\PA78
copy src\StagingClassesMapping.map	    \\broker2\Software\CnaStagingForPandora\PA78

rem copy customized file .config if present
if EXIST target\CNAStagingForPandora_Service_exe-Grosseto_Alfa-PA78.config (copy target\CNAStagingForPandora_Service_exe-Grosseto_Alfa-PA78.config \\broker2\Software\CnaStagingForPandora\PA78\CNAStaging.Service.exe.config) ELSE (echo CNAStaging.Service.exe.config NOT copied!)

rem copy file .sql in SQLFILE
if NOT EXIST \\broker2\Software\CnaStagingForPandora\PA78\SQLFILE mkdir \\broker2\Software\CnaStagingForPandora\PA78\SQLFILE
copy src\SQLFILE\*.sql \\broker2\Software\CnaStagingForPandora\PA78\SQLFILE

rem ERRORLEVEL Ge 1 if string not found
sc \\broker2 query CnaStagingForPandora_PA78.Service | FINDSTR /I /C:"not exist" /C:"non esiste"
IF ERRORLEVEL 1 GOTO ServiceAlreadyCreated

C:\Tools\SysinternalsSuite\PsExec.exe \\broker2 cmd /c "cd /d C:\Software\CnaStagingForPandora\PA78 &  C:\Windows\Microsoft.Net\Framework\v4.0.30319\InstallUtil.exe /name=CnaStagingForPandora_PA78.Service C:\Software\CnaStagingForPandora\PA78\CNAStaging.Service.exe"

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null
sc \\broker2 failure CnaStagingForPandora_PA78.Service reset= 0 actions= restart/60000/restart/60000/restart/60000

sc \\broker2 qc CnaStagingForPandora_PA78.Service 

:ServiceAlreadyCreated
echo CnaStagingForPandora_PA78.Service created


SQLCMD -e -E -S SIAERDBPAND -d PandoraAlfa46 -i target\Create-User-for-Pandora-Parma_Alfa-PA46.sql
SQLCMD -e -E -S SIAERDBPAND -d PandoraAlfa46 -i target\Init_Subscription-CnaStagingSvc-for-Pandora-Parma_Alfa-PA46.sql

SQLCMD -e -E -S CNAStagingDb -d CNAStagingForPandora -i target\BaseDefs-for-StagingDb-Parma_Alfa-PA46.sql

rem copy executable files in SQLFILE

if NOT EXIST \\broker2\Software\CnaStagingForPandora\PA46\logs mkdir \\broker2\Software\CnaStagingForPandora\PA46\logs

copy src\Apache.NMS.ActiveMQ.dll	\\broker2\Software\CnaStagingForPandora\PA46
copy src\Apache.NMS.dll				\\broker2\Software\CnaStagingForPandora\PA46
copy src\CNAStaging.Library.dll		\\broker2\Software\CnaStagingForPandora\PA46
copy src\Core.dll					\\broker2\Software\CnaStagingForPandora\PA46
copy src\Generic.Library.dll		\\broker2\Software\CnaStagingForPandora\PA46
copy src\log4net.dll				\\broker2\Software\CnaStagingForPandora\PA46
copy src\Microsoft.Practices.ServiceLocation.dll		\\broker2\Software\CnaStagingForPandora\PA46
copy src\Microsoft.Practices.Unity.Configuration.dll	\\broker2\Software\CnaStagingForPandora\PA46
copy src\Microsoft.Practices.Unity.dll					\\broker2\Software\CnaStagingForPandora\PA46

copy src\CNAStaging.Service.pdb		\\broker2\Software\CnaStagingForPandora\PA46
copy src\CNAStaging.Service.exe		\\broker2\Software\CnaStagingForPandora\PA46

copy src\OperationsSourceMapping.map	\\broker2\Software\CnaStagingForPandora\PA46
copy src\StagingClassesMapping.map	    \\broker2\Software\CnaStagingForPandora\PA46

rem copy customized file .config if present
if EXIST target\CNAStagingForPandora_Service_exe-Parma_Alfa-PA46.config (copy target\CNAStagingForPandora_Service_exe-Parma_Alfa-PA46.config \\broker2\Software\CnaStagingForPandora\PA46\CNAStaging.Service.exe.config) ELSE (echo CNAStaging.Service.exe.config NOT copied!)

rem copy file .sql in SQLFILE
if NOT EXIST \\broker2\Software\CnaStagingForPandora\PA46\SQLFILE mkdir \\broker2\Software\CnaStagingForPandora\PA46\SQLFILE
copy src\SQLFILE\*.sql \\broker2\Software\CnaStagingForPandora\PA46\SQLFILE

rem ERRORLEVEL Ge 1 if string not found
sc \\broker2 query CnaStagingForPandora_PA46.Service | FINDSTR /I /C:"not exist" /C:"non esiste"
IF ERRORLEVEL 1 GOTO ServiceAlreadyCreated

C:\Tools\SysinternalsSuite\PsExec.exe \\broker2 cmd /c "cd /d C:\Software\CnaStagingForPandora\PA46 &  C:\Windows\Microsoft.Net\Framework\v4.0.30319\InstallUtil.exe /name=CnaStagingForPandora_PA46.Service C:\Software\CnaStagingForPandora\PA46\CNAStaging.Service.exe"

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null
sc \\broker2 failure CnaStagingForPandora_PA46.Service reset= 0 actions= restart/60000/restart/60000/restart/60000

sc \\broker2 qc CnaStagingForPandora_PA46.Service 

:ServiceAlreadyCreated
echo CnaStagingForPandora_PA46.Service created

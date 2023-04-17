
SQLCMD -e -E -S SIAERDBPAND -d PandoraProd49 -i target\Create-User-for-Pandora-Rimini_Prod-PP49.sql
SQLCMD -e -E -S SIAERDBPAND -d PandoraProd49 -i target\Init_Subscription-CnaStagingSvc-for-Pandora-Rimini_Prod-PP49.sql

SQLCMD -e -E -S CNAStagingDb -d CNAStagingForPandora -i target\BaseDefs-for-StagingDb-Rimini_Prod-PP49.sql

rem copy executable files in SQLFILE

if NOT EXIST \\broker1\Software\CnaStagingForPandora\PP49\logs mkdir \\broker1\Software\CnaStagingForPandora\PP49\logs

copy src\Apache.NMS.ActiveMQ.dll	\\broker1\Software\CnaStagingForPandora\PP49
copy src\Apache.NMS.dll				\\broker1\Software\CnaStagingForPandora\PP49
copy src\CNAStaging.Library.dll		\\broker1\Software\CnaStagingForPandora\PP49
copy src\Core.dll					\\broker1\Software\CnaStagingForPandora\PP49
copy src\Generic.Library.dll		\\broker1\Software\CnaStagingForPandora\PP49
copy src\log4net.dll				\\broker1\Software\CnaStagingForPandora\PP49
copy src\Microsoft.Practices.ServiceLocation.dll		\\broker1\Software\CnaStagingForPandora\PP49
copy src\Microsoft.Practices.Unity.Configuration.dll	\\broker1\Software\CnaStagingForPandora\PP49
copy src\Microsoft.Practices.Unity.dll					\\broker1\Software\CnaStagingForPandora\PP49

copy src\CNAStaging.Service.pdb		\\broker1\Software\CnaStagingForPandora\PP49
copy src\CNAStaging.Service.exe		\\broker1\Software\CnaStagingForPandora\PP49

copy src\OperationsSourceMapping.map	\\broker1\Software\CnaStagingForPandora\PP49
copy src\StagingClassesMapping.map	    \\broker1\Software\CnaStagingForPandora\PP49

rem copy customized file .config if present
if EXIST target\CNAStagingForPandora_Service_exe-Rimini_Prod-PP49.config (copy target\CNAStagingForPandora_Service_exe-Rimini_Prod-PP49.config \\broker1\Software\CnaStagingForPandora\PP49\CNAStaging.Service.exe.config) ELSE (echo CNAStaging.Service.exe.config NOT copied!)

rem copy file .sql in SQLFILE
if NOT EXIST \\broker1\Software\CnaStagingForPandora\PP49\SQLFILE mkdir \\broker1\Software\CnaStagingForPandora\PP49\SQLFILE
copy src\SQLFILE\*.sql \\broker1\Software\CnaStagingForPandora\PP49\SQLFILE

rem ERRORLEVEL Ge 1 if string not found
sc \\broker1 query CnaStagingForPandora_PP49.Service | FINDSTR /I /C:"not exist" /C:"non esiste"
IF ERRORLEVEL 1 GOTO ServiceAlreadyCreated

C:\Tools\SysinternalsSuite\PsExec.exe \\broker1 cmd /c "cd /d D:\Software\CnaStagingForPandora\PP49 &  C:\Windows\Microsoft.Net\Framework\v4.0.30319\InstallUtil.exe /name=CnaStagingForPandora_PP49.Service D:\Software\CnaStagingForPandora\PP49\CNAStaging.Service.exe"

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null
sc \\broker1 failure CnaStagingForPandora_PP49.Service reset= 0 actions= restart/60000/restart/60000/restart/60000

sc \\broker1 qc CnaStagingForPandora_PP49.Service 

:ServiceAlreadyCreated
echo CnaStagingForPandora_PP49.Service created

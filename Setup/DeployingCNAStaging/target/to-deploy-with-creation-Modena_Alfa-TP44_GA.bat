
SQLCMD -e -E -S associativitest -d PandoraProd44_GA -i target\Create-User-for-Pandora-Modena_Alfa-TP44_GA.sql
SQLCMD -e -E -S associativitest -d PandoraProd44_GA -i target\Init_Subscription-CnaStagingSvc-for-Pandora-Modena_Alfa-TP44_GA.sql

SQLCMD -e -E -S CNAStagingDb -d CNAStagingForPandora -i target\BaseDefs-for-StagingDb-Modena_Alfa-TP44_GA.sql

rem copy executable files in SQLFILE

if NOT EXIST \\broker2\Software\CnaStagingForPandora\TP44_GA\logs mkdir \\broker2\Software\CnaStagingForPandora\TP44_GA\logs

copy src\Apache.NMS.ActiveMQ.dll	\\broker2\Software\CnaStagingForPandora\TP44_GA
copy src\Apache.NMS.dll				\\broker2\Software\CnaStagingForPandora\TP44_GA
copy src\CNAStaging.Library.dll		\\broker2\Software\CnaStagingForPandora\TP44_GA
copy src\Core.dll					\\broker2\Software\CnaStagingForPandora\TP44_GA
copy src\Generic.Library.dll		\\broker2\Software\CnaStagingForPandora\TP44_GA
copy src\log4net.dll				\\broker2\Software\CnaStagingForPandora\TP44_GA
copy src\Microsoft.Practices.ServiceLocation.dll		\\broker2\Software\CnaStagingForPandora\TP44_GA
copy src\Microsoft.Practices.Unity.Configuration.dll	\\broker2\Software\CnaStagingForPandora\TP44_GA
copy src\Microsoft.Practices.Unity.dll					\\broker2\Software\CnaStagingForPandora\TP44_GA

copy src\CNAStaging.Service.pdb		\\broker2\Software\CnaStagingForPandora\TP44_GA
copy src\CNAStaging.Service.exe		\\broker2\Software\CnaStagingForPandora\TP44_GA

copy src\OperationsSourceMapping.map	\\broker2\Software\CnaStagingForPandora\TP44_GA
copy src\StagingClassesMapping.map	    \\broker2\Software\CnaStagingForPandora\TP44_GA

rem copy customized file .config if present
if EXIST target\CNAStagingForPandora_Service_exe-Modena_Alfa-TP44_GA.config (copy target\CNAStagingForPandora_Service_exe-Modena_Alfa-TP44_GA.config \\broker2\Software\CnaStagingForPandora\TP44_GA\CNAStaging.Service.exe.config) ELSE (echo CNAStaging.Service.exe.config NOT copied!)

rem copy file .sql in SQLFILE
if NOT EXIST \\broker2\Software\CnaStagingForPandora\TP44_GA\SQLFILE mkdir \\broker2\Software\CnaStagingForPandora\TP44_GA\SQLFILE
copy src\SQLFILE\*.sql \\broker2\Software\CnaStagingForPandora\TP44_GA\SQLFILE

rem ERRORLEVEL Ge 1 if string not found
sc \\broker2 query CnaStagingForPandora_TP44_GA.Service | FINDSTR /I /C:"not exist" /C:"non esiste"
IF ERRORLEVEL 1 GOTO ServiceAlreadyCreated

C:\Tools\SysinternalsSuite\PsExec.exe \\broker2 cmd /c "cd /d C:\Software\CnaStagingForPandora\TP44_GA &  C:\Windows\Microsoft.Net\Framework\v4.0.30319\InstallUtil.exe /name=CnaStagingForPandora_TP44_GA.Service C:\Software\CnaStagingForPandora\TP44_GA\CNAStaging.Service.exe"

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null
sc \\broker2 failure CnaStagingForPandora_TP44_GA.Service reset= 0 actions= restart/60000/restart/60000/restart/60000

sc \\broker2 qc CnaStagingForPandora_TP44_GA.Service 

:ServiceAlreadyCreated
echo CnaStagingForPandora_TP44_GA.Service created

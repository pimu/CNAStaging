
SQLCMD -e -E -S SIAERDBPAND -d PandoraProd60 -i target\Create-User-for-Pandora-Ancona_Prod-PP60.sql
SQLCMD -e -E -S SIAERDBPAND -d PandoraProd60 -i target\Init_Subscription-CnaStagingSvc-for-Pandora-Ancona_Prod-PP60.sql

SQLCMD -e -E -S CNAStagingDb -d CNAStagingForPandora -i target\BaseDefs-for-StagingDb-Ancona_Prod-PP60.sql

rem copy executable files in SQLFILE

if NOT EXIST \\broker1\D$\Software\CnaStagingForPandora\PP60\logs mkdir \\broker1\D$\Software\CnaStagingForPandora\PP60\logs

copy src\Apache.NMS.ActiveMQ.dll	\\broker1\D$\Software\CnaStagingForPandora\PP60
copy src\Apache.NMS.dll				\\broker1\D$\Software\CnaStagingForPandora\PP60
copy src\CNAStaging.Library.dll		\\broker1\D$\Software\CnaStagingForPandora\PP60
copy src\Core.dll					\\broker1\D$\Software\CnaStagingForPandora\PP60
copy src\Generic.Library.dll		\\broker1\D$\Software\CnaStagingForPandora\PP60
copy src\log4net.dll				\\broker1\D$\Software\CnaStagingForPandora\PP60
copy src\Microsoft.Practices.ServiceLocation.dll		\\broker1\D$\Software\CnaStagingForPandora\PP60
copy src\Microsoft.Practices.Unity.Configuration.dll	\\broker1\D$\Software\CnaStagingForPandora\PP60
copy src\Microsoft.Practices.Unity.dll					\\broker1\D$\Software\CnaStagingForPandora\PP60

copy src\CNAStaging.Service.pdb		\\broker1\D$\Software\CnaStagingForPandora\PP60
copy src\CNAStaging.Service.exe		\\broker1\D$\Software\CnaStagingForPandora\PP60

copy src\OperationsSourceMapping.map	\\broker1\D$\Software\CnaStagingForPandora\PP60
copy src\StagingClassesMapping.map	    \\broker1\D$\Software\CnaStagingForPandora\PP60

rem copy customized file .config if present
if EXIST target\CNAStagingForPandora_Service_exe-Ancona_Prod-PP60.config (copy target\CNAStagingForPandora_Service_exe-Ancona_Prod-PP60.config \\broker1\D$\Software\CnaStagingForPandora\PP60\CNAStaging.Service.exe.config) ELSE (echo CNAStaging.Service.exe.config NOT copied!)

rem copy file .sql in SQLFILE
if NOT EXIST \\broker1\D$\Software\CnaStagingForPandora\PP60\SQLFILE mkdir \\broker1\D$\Software\CnaStagingForPandora\PP60\SQLFILE
copy src\SQLFILE\*.sql \\broker1\D$\Software\CnaStagingForPandora\PP60\SQLFILE

rem ERRORLEVEL Ge 1 if string not found
sc \\broker1 query CnaStagingForPandora_PP60.Service | FINDSTR /I /C:"not exist"
IF ERRORLEVEL 1 GOTO ServiceAlreadyCreated

C:\Tools\SysinternalsSuite\PsExec.exe \\broker1 cmd /c "cd /d D:\Software\CnaStagingForPandora\PP60 &  C:\Windows\Microsoft.Net\Framework\v4.0.30319\InstallUtil.exe /name=CnaStagingForPandora_PP60.Service D:\Software\CnaStagingForPandora\PP60\CNAStaging.Service.exe"

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null
sc \\broker1 failure CnaStagingForPandora_PP60.Service reset= 0 actions= restart/60000/restart/60000/restart/60000

sc \\broker1 qc CnaStagingForPandora_PP60.Service 

:ServiceAlreadyCreated
echo CnaStagingForPandora_PP60.Service created

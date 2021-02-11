rem copy executable files in SQLFILE

if NOT EXIST \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10 mkdir \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10

copy src\log4net.dll                            \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10
copy src\Apache.NMS.ActiveMQ.dll        \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10
copy src\Apache.NMS.dll                         \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10
copy src\Core.dll                                       \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10
copy src\Generic.Library.dll            \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10
copy src\CNAStaging.Library.dll         \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10
copy src\Microsoft.Practices.ServiceLocation.dll                \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10
copy src\Microsoft.Practices.Unity.Configuration.dll    \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10
copy src\Microsoft.Practices.Unity.dll                                  \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10

copy src\CNAStaging.Service.pdb         \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10
copy src\CNAStaging.Service.exe         \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10

copy src\StagingClassesMapping.map      \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10

rem copy customized file .config if present
if EXIST target\CNAStaging_Service_exe-Pandora-PA10.config (copy target\CNAStaging_Service_exe-Pandora-PA10.config \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10\CNAStaging.Service.exe.config) ELSE (echo CNAStaging.Service.exe.config NOT copied!)

rem copy file .sql in SQLFILE
if NOT EXIST \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10\SQLFILE mkdir \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10\SQLFILE
IF EXIST src\SQLFILE\*.sql copy src\SQLFILE\*.sql \\broker2\C$\Software\CNaStagingForPandoraALFA\PA10\SQLFILE

rem ERRORLEVEL Ge 1 if string not found
sc \\broker2 query CnaStagingForPandora_PA10ALFA.Service | FINDSTR /I /C:"not exist"
IF ERRORLEVEL 1 GOTO ServiceAlreadyCreated

"C:\Tools\SysinternalsSuite\PsExec.exe" \\broker2 cmd /c "cd /d C:\Software\CNaStagingForPandoraALFA\PA10\SQLFILE &  C:\Windows\Microsoft.Net\Framework\v2.0.50727\InstallUtil.exe /name=CnaStagingForPandora_PA10ALFA.Service  C:\Software\CNaStagingForPandoraALFA\PA10\CNAStaging.Service.exe"

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null
sc \\broker2 failure CnaStagingForPandora_PA10ALFA.Service reset= 0 actions= restart/60000/restart/60000/restart/60000

sc \\broker2 qc CnaStagingForPandora_PA10ALFA.Service

:ServiceAlreadyCreated
echo CnaStagingForPandora_PA10ALFA.Service created

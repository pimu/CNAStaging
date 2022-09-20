
if NOT EXIST \\broker2\Software\CnaStaging\PA44 GOTO ServiceNotCreated

sc \\broker2 query CnaStagingForPandora_PA44.Service 
sc \\broker2 stop CnaStagingForPandora_PA44.Service 

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null

copy src\Apache.NMS.ActiveMQ.dll	\\broker2\Software\CnaStagingForPandora\PA44
copy src\Apache.NMS.dll				\\broker2\Software\CnaStagingForPandora\PA44
copy src\CNAStaging.Library.dll		\\broker2\Software\CnaStagingForPandora\PA44
copy src\Core.dll					\\broker2\Software\CnaStagingForPandora\PA44
copy src\Generic.Library.dll		\\broker2\Software\CnaStagingForPandora\PA44
copy src\log4net.dll				\\broker2\Software\CnaStagingForPandora\PA44
copy src\Microsoft.Practices.ServiceLocation.dll		\\broker2\Software\CnaStagingForPandora\PA44
copy src\Microsoft.Practices.Unity.Configuration.dll	\\broker2\Software\CnaStagingForPandora\PA44
copy src\Microsoft.Practices.Unity.dll					\\broker2\Software\CnaStagingForPandora\PA44

copy src\CNAStaging.Service.pdb		\\broker2\Software\CnaStagingForPandora\PA44
copy src\CNAStaging.Service.exe		\\broker2\Software\CnaStagingForPandora\PA44

copy src\OperationsSourceMapping.map	\\broker2\Software\CnaStagingForPandora\PA44
copy src\StagingClassesMapping.map	    \\broker2\Software\CnaStagingForPandora\PA44

rem copy customized file .config if present
if EXIST target\CNAStagingForPandora_Service_exe-ReggioEmilia_Alfa-PA44.config (copy target\CNAStagingForPandora_Service_exe-ReggioEmilia_Alfa-PA44.config \\broker2\Software\CnaStagingForPandora\PA44\CNAStaging.Service.exe.config) ELSE (echo CNAStaging.Service.exe.config NOT copied!)

sc \\broker2 stop CnaStagingForPandora_PA44.Service 
rem era start la riga precedente, ma accendere una coda senza consapevolezza ?? male

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null

sc \\broker2 query CnaStagingForPandora_PA44.Service 

:ServiceAlreadyCreated
echo CnaStagingForPandora_PA44.Service refreshed
exit /b

:ServiceNotCreated
echo CnaStagingForPandora_PA44.Service not created. use creation script before refreshing!!

exit /b

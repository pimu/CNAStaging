
if NOT EXIST \\broker1\Software\CnaStaging\PP10 GOTO ServiceNotCreated

sc \\broker1 query CnaStagingForPandora_PP10.Service 
sc \\broker1 stop CnaStagingForPandora_PP10.Service 

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null

copy src\Apache.NMS.ActiveMQ.dll	\\broker1\Software\CnaStagingForPandora\PP10
copy src\Apache.NMS.dll				\\broker1\Software\CnaStagingForPandora\PP10
copy src\CNAStaging.Library.dll		\\broker1\Software\CnaStagingForPandora\PP10
copy src\Core.dll					\\broker1\Software\CnaStagingForPandora\PP10
copy src\Generic.Library.dll		\\broker1\Software\CnaStagingForPandora\PP10
copy src\log4net.dll				\\broker1\Software\CnaStagingForPandora\PP10
copy src\Microsoft.Practices.ServiceLocation.dll		\\broker1\Software\CnaStagingForPandora\PP10
copy src\Microsoft.Practices.Unity.Configuration.dll	\\broker1\Software\CnaStagingForPandora\PP10
copy src\Microsoft.Practices.Unity.dll					\\broker1\Software\CnaStagingForPandora\PP10

copy src\CNAStaging.Service.pdb		\\broker1\Software\CnaStagingForPandora\PP10
copy src\CNAStaging.Service.exe		\\broker1\Software\CnaStagingForPandora\PP10

copy src\OperationsSourceMapping.map	\\broker1\Software\CnaStagingForPandora\PP10
copy src\StagingClassesMapping.map	    \\broker1\Software\CnaStagingForPandora\PP10

rem copy customized file .config if present
if EXIST target\CNAStagingForPandora_Service_exe-Roma_Prod-PP10.config (copy target\CNAStagingForPandora_Service_exe-Roma_Prod-PP10.config \\broker1\Software\CnaStagingForPandora\PP10\CNAStaging.Service.exe.config) ELSE (echo CNAStaging.Service.exe.config NOT copied!)

sc \\broker1 stop CnaStagingForPandora_PP10.Service 
rem era start la riga precedente, ma accendere una coda senza consapevolezza ?? male

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null

sc \\broker1 query CnaStagingForPandora_PP10.Service 

:ServiceAlreadyCreated
echo CnaStagingForPandora_PP10.Service refreshed
exit /b

:ServiceNotCreated
echo CnaStagingForPandora_PP10.Service not created. use creation script before refreshing!!

exit /b

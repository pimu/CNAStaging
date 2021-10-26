
if NOT EXIST \\broker2\Software\CnaStaging\TP44_GA GOTO ServiceNotCreated

sc \\broker2 query CnaStagingForPandora_TP44_GA.Service 
sc \\broker2 stop CnaStagingForPandora_TP44_GA.Service 

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null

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

sc \\broker2 stop CnaStagingForPandora_TP44_GA.Service 
rem era start la riga precedente, ma accendere una coda senza consapevolezza ?? male

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null

sc \\broker2 query CnaStagingForPandora_TP44_GA.Service 

:ServiceAlreadyCreated
echo CnaStagingForPandora_TP44_GA.Service refreshed
exit /b

:ServiceNotCreated
echo CnaStagingForPandora_TP44_GA.Service not created. use creation script before refreshing!!

exit /b


if NOT EXIST {servicefolder} GOTO ServiceNotCreated

sc {Pandora.host} query {Pandora.servicename} 
sc {Pandora.host} stop {Pandora.servicename} 

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null

copy src\Apache.NMS.ActiveMQ.dll	{Pandora.servicefolder}
copy src\Apache.NMS.dll				{Pandora.servicefolder}
copy src\CNAStaging.Library.dll		{Pandora.servicefolder}
copy src\Core.dll					{Pandora.servicefolder}
copy src\Generic.Library.dll		{Pandora.servicefolder}
copy src\log4net.dll				{Pandora.servicefolder}
copy src\Microsoft.Practices.ServiceLocation.dll		{Pandora.servicefolder}
copy src\Microsoft.Practices.Unity.Configuration.dll	{Pandora.servicefolder}
copy src\Microsoft.Practices.Unity.dll					{Pandora.servicefolder}

copy src\CNAStaging.Service.pdb		{Pandora.servicefolder}
copy src\CNAStaging.Service.exe		{Pandora.servicefolder}

copy src\OperationsSourceMapping.map	{Pandora.servicefolder}
copy src\StagingClassesMapping.map	    {Pandora.servicefolder}

rem copy customized file .config if present
if EXIST target\CNAStagingForPandora_Service_exe-{descriptionforfiles}-{tipoamb}.config (copy target\CNAStagingForPandora_Service_exe-{descriptionforfiles}-{tipoamb}.config {Pandora.servicefolder}\CNAStaging.Service.exe.config) ELSE (echo CNAStaging.Service.exe.config NOT copied!)

sc {Pandora.host} stop {Pandora.servicename} 
rem era start la riga precedente, ma accendere una coda senza consapevolezza è male

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null

sc {Pandora.host} query {Pandora.servicename} 

:ServiceAlreadyCreated
echo {Pandora.servicename} refreshed
exit /b

:ServiceNotCreated
echo {Pandora.servicename} not created. use creation script before refreshing!!

exit /b

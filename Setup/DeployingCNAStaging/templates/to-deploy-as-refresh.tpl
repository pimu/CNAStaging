
if NOT EXIST {servicefolder} GOTO ServiceNotCreated

sc {host} query {servicename} 
sc {host} stop {servicename} 

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null

copy src\log4net.dll				{servicefolder}
copy src\Apache.NMS.ActiveMQ.dll	{servicefolder}
copy src\Apache.NMS.dll				{servicefolder}
copy src\Core.dll					{servicefolder}
copy src\Generic.Library.dll		{servicefolder}
copy src\CNAStaging.Library.dll		{servicefolder}
copy src\Microsoft.Practices.ServiceLocation.dll		{servicefolder}
copy src\Microsoft.Practices.Unity.Configuration.dll	{servicefolder}
copy src\Microsoft.Practices.Unity.dll					{servicefolder}

copy src\CNAStaging.Service.pdb		{servicefolder}
copy src\CNAStaging.Service.exe		{servicefolder}

copy src\StagingClassesMapping.map	{servicefolder}

rem copy customized file .config if present
if EXIST target\CNAStaging_Service_exe-{descriptionforfiles}-{tipoamb}.config (copy target\CNAStaging_Service_exe-{descriptionforfiles}-{tipoamb}.config {servicefolder}\CNAStaging.Service.exe.config) ELSE (echo CNAStaging.Service.exe.config NOT copied!)

sc {host} start {servicename} 

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null

sc {host} query {servicename} 

:ServiceAlreadyCreated
echo {servicename} refreshed
exit /b

:ServiceNotCreated
echo {servicename} not created. use creation script before refreshing!!
exit /b

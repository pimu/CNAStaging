
SQLCMD -e -E -S {Pandora.dbserver} -d {Pandora.dbname} -i target\{Pandora.scriptSqlforDbUser}
SQLCMD -e -E -S {Pandora.dbserver} -d {Pandora.dbname} -i target\{Pandora.scriptSqlforSubscription}

SQLCMD -e -E -S {Pandora.Staging.dbserver} -d {Pandora.Staging.dbname} -i target\{Pandora.Staging.BasescriptSql}

rem copy executable files in SQLFILE

if NOT EXIST {Pandora.servicefolder}\logs mkdir {Pandora.servicefolder}\logs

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

rem copy file .sql in SQLFILE
if NOT EXIST {Pandora.SQLFILE.servicefolder} mkdir {Pandora.SQLFILE.servicefolder}
copy src\SQLFILE\*.sql {Pandora.SQLFILE.servicefolder}

rem ERRORLEVEL Ge 1 if string not found
sc {Pandora.host} query {Pandora.servicename} | FINDSTR /I /C:"not exist" /C:"non esiste"
IF ERRORLEVEL 1 GOTO ServiceAlreadyCreated

{remoteexecutor} {Pandora.host} cmd /c "cd /d {Pandora.localservicefolder} &  {serviceinstaller} /name={Pandora.servicename} {Pandora.localserviceprogram}"

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null
sc {Pandora.host} failure {Pandora.servicename} reset= 0 actions= restart/60000/restart/60000/restart/60000

sc {Pandora.host} qc {Pandora.servicename} 

:ServiceAlreadyCreated
echo {Pandora.servicename} created
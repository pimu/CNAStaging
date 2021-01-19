
SQLCMD -e -E -S {MD.dbserver} -d {MD.dbname} -i sqls\{MD.scriptSql}
SQLCMD -e -E -S {MD.dbserver} -d {MD.dbname} -i target\{MD.scriptSqlforDbUser}
SQLCMD -e -E -S {MD.dbserver} -d {MD.dbname} -i target\{MD.scriptSqlforSubscription}

SQLCMD -e -E -S {Staging.dbserver} -d {Staging.dbname} -i target\{Staging.Pandora.scriptSql}
SQLCMD -e -E -S {Staging.dbserver} -d {Staging.dbname} -i target\{Staging.PagheMd.scriptSql}


rem copy executable files in SQLFILE

if NOT EXIST {servicefolder} mkdir {servicefolder}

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

rem copy file .sql in SQLFILE
if NOT EXIST {SQLFILE.servicefolder} mkdir {SQLFILE.servicefolder}
copy src\SQLFILE\*.sql {SQLFILE.servicefolder}

rem ERRORLEVEL Ge 1 if string not found
sc {host} query {servicename} | FINDSTR /I /C:"not exist"
IF ERRORLEVEL 1 GOTO ServiceAlreadyCreated

{remoteexecutor} {host} cmd /c "cd /d {localservicefolder} &  {serviceinstaller} /name={servicename} {localserviceprogram}"

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null
sc {host} failure {servicename} reset= 0 actions= restart/60000/restart/60000/restart/60000

sc {host} qc {servicename} 

:ServiceAlreadyCreated
echo {servicename} created
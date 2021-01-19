
if NOT EXIST {servicefolder} GOTO ServiceNotCreated

sc {host} query {servicename} 
sc {host} stop {servicename} 

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null


SQLCMD -e -E -S {Staging.dbserver} -d {Staging.dbname} -i target\{Staging.F24.scriptSql}

rem copy file .sql in SQLFILE
if NOT EXIST {SQLFILE.servicefolder} mkdir {SQLFILE.servicefolder}
copy src\SQLFILE\F24*.sql {SQLFILE.servicefolder}

sc {host} start {servicename} 

cmd /c ping 128.0.0.1 -n 1  -w 5000 > null

sc {host} query {servicename} 

:ServiceAlreadyCreated
echo {servicename} refreshed
exit /b

:ServiceNotCreated
echo {servicename} not created. use creation script before refreshing!!
exit /b

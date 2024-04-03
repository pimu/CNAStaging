### 
$SqlServer = "siaerdbpaghe"
$SqlCatalog = "DBPagheSIA050"


$SqlQuery = @"

DECLARE @strSQL VARCHAR(MAX)
DECLARE @strSQLTemp VARCHAR(4000)
DECLARE @Prov INT
DECLARE @contatore INT
DECLARE @strProvincia NVARCHAR(2)
DECLARE PROV_Cursor CURSOR FOR

SELECT Codice FROM [DBPaghe].[dbo].[PTAB_DDPROV]

SET @contatore = 0
SET @strSQL = ''

OPEN PROV_Cursor

FETCH NEXT FROM PROV_Cursor INTO @Prov

WHILE @@FETCH_STATUS = 0
BEGIN
	SET @strProvincia = CAST(@prov AS NVARCHAR(2))
	
	SET @strProvincia = REPLACE(STR(@strProvincia, 2), SPACE(1), '0')
	
	IF (@strProvincia <> '76' AND @strProvincia <> '05')
	BEGIN	
		IF (@contatore > 0)
		BEGIN
			SET @strSQL =  @strSQL + ' UNION '
		END

		SET @strSQL = @strSQL + 'SELECT DATE_CRE,ISNULL(x.MAX_DATA_LOG,DATE_CRE) AS MAX_DATA_LOG,PROV,UFFICIO,OID,TIPO_OP,STATO '
		SET @strSQL = @strSQL + 'FROM DBPaghe' + @strProvincia +'.dbo.CU_CODA_BATCH '
		SET @strSQL = @strSQL + 'LEFT OUTER JOIN '
		SET @strSQL = @strSQL + '( '
		SET @strSQL = @strSQL + 'SELECT OID_MISSIONE,MAX([DATA]) AS MAX_DATA_LOG '
		SET @strSQL = @strSQL + 'FROM DBPaghe' + @strProvincia +'.dbo.CU_LOG '
		SET @strSQL = @strSQL + 'GROUP BY OID_MISSIONE '
		SET @strSQL = @strSQL + ') x ON x.OID_MISSIONE = OID '
		SET @strSQL = @strSQL + 'WHERE '
		SET @strSQL = @strSQL + 'STATO = ''A'' OR STATO = ''G'''

		SET @contatore = @contatore + 1
	END
	
	FETCH NEXT FROM PROV_Cursor INTO @Prov
END

CLOSE PROV_Cursor
DEALLOCATE PROV_Cursor

SET @strSQL = @strSQL + ' and ( dateDIFF(MINUTE,DATE_CRE,GETDATE()) > 10 or dateDIFF(MINUTE,MAX_DATA_LOG,GETDATE()) > 30  ) ORDER BY PROV,OID'

EXEC (@strSQL)
--EXEC ('select 1')
"@



$SqlConnection = New-Object System.Data.SqlClient.SqlConnection
$SqlConnection.ConnectionString = �Server = $SqlServer; Database = $SqlCatalog; Integrated Security = True�
$SqlCmd = New-Object System.Data.SqlClient.SqlCommand
$SqlCmd.CommandText = $SqlQuery
$SqlCmd.Connection = $SqlConnection
$SqlAdapter = New-Object System.Data.SqlClient.SqlDataAdapter
$SqlAdapter.SelectCommand = $SqlCmd
$DataSet = New-Object System.Data.DataSet
$SqlAdapter.Fill($DataSet)
$SqlConnection.Close()
$oDati = $dataSet.Tables[0]

$ni=0
foreach($row in $oDati)
{ 
    $ni = $ni+1
}

$html= ""



if ($ni -gt 0){
    #$results = $DataSet.Tables | format-table -autosize | out-string

    $html += "<div style='border: 1px ;'><table border=2 cellspacing=2 cellpadding=2 ><tr><td>" + $oDati.Columns[0].ColumnName + "</td><td>" + $oDati.Columns[1].ColumnName + "</td><td>" + $oDati.Columns[2].ColumnName + "</td><td>" + $oDati.Columns[3].ColumnName + "</td><td>" + $oDati.Columns[4].ColumnName + "</td><td>" + $oDati.Columns[5].ColumnName + "</td><td>" + $oDati.Columns[6].ColumnName + "</td></tr>"
    foreach ($row in $oDati)
    { 
        $html += "<tr><td>" + $row[0] + "</td><td>" + $row[1] + "</td><td>" + $row[2] + "</td><td>" + $row[3] + "</td><td>" + $row[4] + "</td><td>" + $row[5] + "</td><td>" + $row[6] + "</td></tr>"
    }
    $html += "</table></div>"

    $body1 =�$html�
    $body2 = @�
$body1
�@
    $emailFrom = �abonsignori@sixtema.it�
    $emailTo = �abonsignori@sixtema.it�
    $subject = �allarme code ferme PTAB_DDPROV�
    $emailbody = $body2
    #$message = New-Object Net.Mail.MailMessage($emailFrom, $emailTo, $subject, $emailbody)
    $smtpServer = �siaermail4.siaer.prv�  # siapt1 #siaermail4.siaer.prv
    #$smtp = New-Object Net.Mail.SmtpClient($smtpServer)
    #$smtp.Send($message)
    Send-MailMessage -smtpserver $smtpServer -from $emailFrom -to $emailTo -subject $subject -body $emailbody -bodyashtml

    #Write-Host $body1
} 

###
$ambi = "Prod";
$arrayP = @("04","10","12","21","26","31","33","40","41","42","43","44","45","46","47","48","49","51","52","55","56","60","61","62","71","72","74","78","79","80","81","89","92","IN","CF","CF2","CF3","SX","BN","NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")
$cNomeFile ="c:\Temp\pandoracsv\oooo.csv"

$nuovo = 1;
$arrayP | foreach {
Write-Output	$ambi$_;
$cQuery = "
select '$ambi$_' as ambiente,
  * from  articoli_varianti where  codice_variante <> 'UNICA' ;
" 
	if (1 -eq $nuovo ){
		Invoke-Sqlcmd -Encrypt Optional -Database pandora$ambi$_  -ServerInstance siaerdbpand -HostName siaerdbpand -Query $cQuery | Export-Csv -Path $cNomeFile -Delimiter ',' -NoTypeInformation -Encoding UTF8;
		$nuovo =0;
	} else {
		Invoke-Sqlcmd -Encrypt Optional -Database pandora$ambi$_  -ServerInstance siaerdbpand -HostName siaerdbpand -Query $cQuery | Export-Csv  -Path $cNomeFile -Delimiter ',' -NoTypeInformation -Encoding UTF8 -Append ;
	}
}

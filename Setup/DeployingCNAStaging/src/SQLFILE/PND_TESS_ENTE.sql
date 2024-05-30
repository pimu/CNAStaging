select cast(coalesce((
select

e.ID_ANAGRAFICA aS 'oggetto/OID'
,'ENTE' as 'oggetto/NomeTabella'
FROM anagrafiche_id E
where e.id_anagrafica=@ENTE_OID AND E.CODICE_PART=@codice_part
--where e.OID=125695
		 for xml path(''), elements xsinil),(
--select 125695
SELECT @ENTE_OID 
 as 'oggetto/oid' for xml path(''), elements xsinil
)) as xml)



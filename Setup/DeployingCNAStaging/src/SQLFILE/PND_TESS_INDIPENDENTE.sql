select cast(coalesce((
select
e.id_anagrafica aS 'oggetto/OID'
,e.id_indipendente aS 'oggetto/ALTRO_OID'
,'INDIPENDENTE' as 'oggetto/NomeTabella'
FROM indipendenti E
where e.id_anagrafica=@ENTE_OID
and e.id_indipendente=@PERSONA_OID
and e.codice_part=@CODICE_PART
--where e.OID=10
 for xml path(''), elements xsinil),(
--select 10
SELECT @OID 
 as 'oggetto/oid' ,@ALTRO_OID as 'oggetto/altro_oid' for xml path(''), elements xsinil
)) as xml)



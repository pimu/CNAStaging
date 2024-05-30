select cast(coalesce((
select

e.id_anagrafica aS 'oggetto/OID'
,'PERSONA' as 'oggetto/NomeTabella'
FROM anagrafiche_id E
where e.id_anagrafica=@PERSONA_OID and e.codice_part=@CODICE_PART
--where e.OID=11
		 for xml path(''), elements xsinil),(
--select 11
SELECT @PERSONA_OID 
 as 'oggetto/oid' for xml path(''), elements xsinil
)) as xml)



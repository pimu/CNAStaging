select CONVERT(xml,(

select * from
(SELECT        
	rtrim(e.Ragione_sociale) as ragioneSociale
	,sc.Cod_ufficio as codiceUfficio
	, c.Codice as codiceCliente
	,case 
		when cod_attiv_istat_2007 is not null and len(cod_attiv_istat_2007)<=2 then COD_ATTIV_ISTAT_2007
		when cod_attiv_istat_2007 is not null and len(cod_attiv_istat_2007) > 2 and len(cod_attiv_istat_2007) <= 4 then substring(COD_ATTIV_ISTAT_2007,1,2)+'.'+substring(cod_attiv_istat_2007,3,len(cod_attiv_istat_2007)-2)
		when cod_attiv_istat_2007 is not null and len(cod_attiv_istat_2007) > 4  then substring(COD_ATTIV_ISTAT_2007,1,2)+'.'+substring(cod_attiv_istat_2007,3,2)+'.'+substring(cod_attiv_istat_2007,5,len(cod_attiv_istat_2007)-4)
		else null
	end as codiceAteco
	-- ,case 
		-- when cod_attiv_istat_2007 is not null and len(cod_attiv_istat_2007)<=2 then left(cast(rtrim(COD_ATTIV_ISTAT_2007) as varchar(2))+'00',2)+'.00.00'
		-- when cod_attiv_istat_2007 is not null and len(cod_attiv_istat_2007) > 2 and len(cod_attiv_istat_2007) <= 4 then substring(COD_ATTIV_ISTAT_2007,1,2)+'.'+left(cast( substring(cod_attiv_istat_2007,3,len(cod_attiv_istat_2007)-2) as varchar(2))+'00',2)+'.00'
		-- when cod_attiv_istat_2007 is not null and len(cod_attiv_istat_2007) > 4  then substring(COD_ATTIV_ISTAT_2007,1,2)+'.'+substring(cod_attiv_istat_2007,3,2)+'.'+left(cast(rtrim(substring(cod_attiv_istat_2007,5,len(cod_attiv_istat_2007)-4)) as varchar(2))+'00',2)
		-- else null
	-- end as codiceAteco
	,case
		when se.toponimo_s is null and se.INDIRIZZO_S is null and se.num_civico_s is null then null
		when se.toponimo_s is not null and se.INDIRIZZO_S is null and se.num_civico_s is null then null
		when se.toponimo_s is not null and se.INDIRIZZO_S is not null and se.num_civico_s is null then rtrim(se.toponimo_s)+' '+rtrim(se.indirizzo_s)
		when se.toponimo_s is not null and se.INDIRIZZO_S is not null and se.num_civico_s is not null then rtrim(se.toponimo_s)+' '+rtrim(se.indirizzo_s)+' '+rtrim(se.num_civico_s)
		when se.toponimo_s is  null and se.INDIRIZZO_S is not null and se.num_civico_s is not null then rtrim(se.indirizzo_s)+' '+rtrim(se.num_civico_s)
		when se.toponimo_s is  null and se.INDIRIZZO_S is not null and se.num_civico_s is  null then rtrim(se.indirizzo_s)
		else null
	end as indirizzo	
	, se.Cap_s as cap
	--,isnull(se.LOCALITA_S,'') as localita
	,se.LOCALITA_S as localita
	,(select comune from comuni where C_COMUNE=se.cod_comune) AS comune	
	,(select PROV from comuni where C_COMUNE=se.cod_comune) AS provincia	
	,case
		when e.Pre_telefono is null and e.Num_telefono is null then '  '
		when e.Pre_telefono is null and e.Num_telefono is not null then rtrim(e.Num_telefono)
		when e.Pre_telefono is not null and e.Num_telefono is  null then rtrim(e.Pre_telefono)
		when e.Pre_telefono is not null and e.Num_telefono is not null then rtrim(e.Pre_telefono) +' '+ rtrim(e.Num_telefono)
		else '  '
	end as telefono
	--,isnull(e.Num_cellulare,'')  as cellulare	
	,e.NUM_CELLULARE as cellulare
	--,isnull(e.Sito,'') as sito
	,e.SITO as sito
	--,isnull(e.E_mail,'') as email
	,e.E_MAIL as email
	,case
		when e.Pre_fax is null and e.fax is null then null
		when e.Pre_fax is null and e.fax is not null then rtrim(e.fax)
		when e.Pre_fax is not null and e.fax is  null then e.Pre_fax
		when e.Pre_fax is not null and e.fax is not null then rtrim(e.Pre_fax) +' '+ rtrim(e.fax)
		else null
	end as fax
	--,isnull((SELECT  COUNT(Cod_meccanografico) AS Expr1
    --       FROM            Dipendente d
    --       WHERE        ( d.ENTE=e.OID) AND (Data_lic IS NULL)
    --       GROUP BY d.ente),'') AS numeroAddetti
    --	,'' as fatturato
    --	,'' as movimentiContabili
	,case
		when e.Partita_iva is null and not e.natura_giuridica in ('013','014','015') then substring(e.cod_fiscale,6,11)
		else e.Partita_iva 
	end as partitaIva
	,case
		when e.natura_giuridica in ('013','014','015') then e.cod_fiscale
		else null
	 end as codiceFiscale
	,isnull( rtrim(p.Nome) +' '+ rtrim(p.Cognome),null) as legaleRappresentante
	,case 
	
		when c.FINE_CLIENTE is null then 1
		else 0
	end as cliente
	,case
		when c.fine_cliente is null then cast(nullif(FINE_CLIENTE,'') as date)		
		when c.fine is not null and  c.fine_cliente >='2044-04-01' then null
		else cast(nullif(FINE_CLIENTE,'')as date)
		--isnull(CAST(c.Fine_cliente as date),'') 
	end as dataFineCliente
	,1 as associatoCna
	,null as note
                           
FROM            ente e join cliente_cna c on e.oid=c.ente
join sede se on se.ente=e.oid and se.sl='1'
join servizio_comprato sc on sc.ente=e.oid 
join servizio s on s.CODICE = 'S01000' AND sc.servizio=s.oid 
join DETTAGLI_FUNZIONALITA df on df.SERVIZIO=s.OID
JOIN FUNZIONALITA_SERVIZI FS ON fs.oid=df.FUNZIONALITA_SERVIZI and fs.PRODUTTORE_SOFTWARE='004'
LEFT  JOIN   Indipendente i ON i.ente=e.oid  AND i.Data_recesso IS NULL AND i.Carica IN ('1', '4', '5')
left join persona p on p.oid=i.PERSONA
WHERE
   (c.Fine_cliente IS NULL OR c.Fine_cliente >= '01/10/2014') --AND (Azienda_1.CLIENTE_CNA_Cod_ufficio IN (@cod_Ufficio))
and (sc.Fine_servizio IS NULL OR sc.Fine_servizio >= '01/10/2014')
--and e.oid=@ENTE_OID
and e.oid=@ENTE_OID)  as customerInfo
FOR XML AUTO,ROOT('MD_SICURPLAN'),ELEMENTS
),1)
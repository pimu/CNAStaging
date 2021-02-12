

-- queste select servono a DOMINO come autofill  di dati
-- in questo modo le anagrafiche non restano su MD ma vengono automaticamente importate

select distinct cfimd from teswebabb rm  
join ente e on  e.cod_fiscale=rm.cfimd and  coalesce(e.partita_iva,'')=coalesce(rm.piva,'')
join SERVIZIO_COMPRATO sc on sc.ente=e.oid 
join servizio s on sc.servizio=s.oid 
where s.codice='A01000' 


select count(*) from 
 ente e 
join SERVIZIO_COMPRATO sc on sc.ente=e.oid 
join servizio s on sc.servizio=s.oid 
where s.codice='A01000' 
--11734
select distinct cfimd from teswebabb

select distinct cod from ente e
join SERVIZIO_COMPRATO sc on sc.ente=e.oid 
join servizio s on sc.servizio=s.oid 


--6185

begin transaction
Declare @a int

insert into TES_ISCRITTO (
[CNA_SISTEMA]
      ,[OID]
      ,[DATE_CRE]
      ,[DATE_UPD]
      ,[USER_CRE]
      ,[USER_UPD]
      ,[CLIENTE_CNA]
      ,[ENTE]
      ,[FIRMATO_DELEGA]
      ,[TIPO_TESSERA_CNA]
      ,[DATA_PRIMA_ISCRIZIONE_CNA]
      ,[DATA_ULTIMA_CESSAZIONE_CNA]
      ,[NUM_SOCI]
      ,[NUM_COLLABORATORI]
      ,[NUM_DIPENDENTI]
      ,[DATA_AGG_NUM_DIP]
      ,[CASSA_EDILE]
      ,[NON_PAGA_DM]
      ,[SERVIZIO_COMPRATO]
      ,[COD_ZONA]
      ,[COD_DELEGA]
      ,[RECLUTATO_DA]
      ,[NOTE]
      ,[cod_cliente_inail]
      ,[controcod_cliente_inail]
      ,[RECLUTATO_IL])
SELECT  CNA_SISTEMA -- [CNA_SISTEMA]  
	--	,ROW_NUMBER() OVER ( ORDER BY ENTEOID ) AS [OID]
    , isnull((select max(OID) from TES_ISCRITTO),0) + ROW_NUMBER() OVER (ORDER BY @a) as oid
      ,current_timestamp as date_create 
	  ,current_timestamp as date_upd
      ,'dbauser'
	  ,'dbauser'
      ,clienteoid 
      ,enteoid
      ,null --[FIRMATO_DELEGA]
      ,null -- [TIPO_TESSERA_CNA]
      ,inizio_servizio --[DATA_PRIMA_ISCRIZIONE_CNA]
      ,FINE_SERVIZIO -- [DATA_ULTIMA_CESSAZIONE_CNA]
      ,null --[NUM_SOCI]
      ,null --[NUM_COLLABORATORI]
      ,null --[NUM_DIPENDENTI]
      ,null --[DATA_AGG_NUM_DIP]
      ,0 -- [CASSA_EDILE]
      ,null -- [NON_PAGA_DM]
      ,oidsc -- [SERVIZIO_COMPRATO]
      ,null --[COD_ZONA]
      ,null --[COD_DELEGA]
      ,null --[RECLUTATO_DA]
      ,'creato 09 febbraio 2021 batch' --[NOTE]
      ,null --[cod_cliente_inail]
	  ,null --[controcod_cliente_inail]
      ,null --[RECLUTATO_IL]
	 from
	  (
	  
	  select * from (
	  select distinct e.oid as enteoid,c.oid aS clienteoid,SC.OID AS oidsc,sc.inizio_servizio,sc.fine_servizio,so.CNA_SISTEMA ,
	  row_number() over (partition by e.oid order by sc.fine_servizio ) as conta
               from ente e  join CLIENTE_CNA c on c.ente=e.oid
join SERVIZIO_COMPRATO sc on sc.ente=e.oid and sc.CLIENTE_CNA=c.oid
join servizio_offerto so on so.oid=sc.servizio_offerto and so.codice_ente_erogatore='G1000001' 
join servizio s on sc.servizio=s.oid  and s.oid=so.servizio
where s.codice='A01000'  
 --and sc.fine_servizio is null
and  not exists (select * from tes_iscritto ti where ti.ente=e.oid) 
) as aa where aa.conta=1

) as f
commit
rollback


select * from teswebtmp
select * from abbinatimi
select * from dittedominotmp
select cod,sc.INIZIO_SERVIZIO,sc.fine_servizio from ente e join servizio_comprato sc on e.oid=Sc.ente 
where e.oid in
(select ente from SERVIZIO_COMPRATO group by ente having count(*) > 1)
order by e.oid,fine_servizio 

-- non ci sono doppi
select count(*)
	  --,so.CNA_SISTEMA
              from ente e  join CLIENTE_CNA c on c.ente=e.oid
join SERVIZIO_COMPRATO sc on sc.ente=e.oid  and sc.fine_servizio is null
join servizio_offerto so on so.oid=sc.servizio_offerto and so.codice_ente_erogatore='G1000001' 
join servizio s on sc.servizio=s.oid  and s.oid=so.servizio
where s.codice='A01000'  

and  not exists (select * from tes_iscritto ti where ti.ente=e.oid) 


select e.DATA_AGG,count(*)
               from ente e  join CLIENTE_CNA c on c.ente=e.oid
join SERVIZIO_COMPRATO sc on sc.ente=e.oid and sc.cod_ufficio ='130'
join servizio_offerto so on so.oid=sc.servizio_offerto
join servizio s on sc.servizio=s.oid  and s.oid=so.servizio
where s.codice='A01000'  
and so.codice_ente_erogatore='G1007809' 
and  not exists (select * from tes_iscritto ti where ti.ente=e.oid) 
group by e.DATA_AGG
order by e.DATA_AGG

select ente,count(*) from servizio_comprato  group by ente having count(*) > 1
select ragione_sociale from ente where oid=157918
select ID_SERVIZIO_COMPRATO,* from SERVIZIO_COMPRATO where ente=157918

select ID_SERVIZIO_COMPRATO,* from SERVIZIO_COMPRATO where len(id_servizio_comprato) <> 6
select ente from cliente_cna group by ente having count(*) > 1

select * from SERVIZIO_OFFERTO


select CLIENTE_CNA from servizio_comprato where fine_servizio is null group by CLIENTE_CNA having count(*) > 1

select * from servizio_comprato where ente in
(157919,
157934,
159666,
161050,
162462,
163010,
163848,
164383,
166086,
166396,
167590,
168496,
168712) order by ente

select count(*)
               from ente e  join CLIENTE_CNA c on c.ente=e.oid
join SERVIZIO_COMPRATO sc on sc.ente=e.oid and sc.CLIENTE_CNA=c.oid  and sc.fine_servizio is null
join servizio_offerto so on so.oid=sc.servizio_offerto and so.codice_ente_erogatore='G1000001' 
join servizio s on sc.servizio=s.oid  and s.oid=so.servizio
where s.codice='A01000'  

and  not exists (select * from tes_iscritto ti where ti.ente=e.oid ) group by e.oid,c.OID having count(*) > 1

select distinct oid from ente WHERE NOT EXISTS
select distinct oid from CLIENTE_CNA

   select oifrom ente e  join CLIENTE_CNA c on c.ente=e.oid
SELECT * FROM SERVIZIO_COMPRATO WHERE CLIENTE_CNA IS NULL
-- use PandoraProd10_LauraC

-- select indirizzo from anagrafiche_vr where indirizzo is not null 
-- and like '% N. [0-9]%' 

update anagrafiche_vr 
set indirizzo = UPPER(LTRIM(indirizzo))
where indirizzo is not null

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,', ',' ')
where indirizzo is not null

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,',',' ')
where indirizzo is not null 

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'  ',' ')
where indirizzo is not null and indirizzo LIKE '%  %'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'P.ZZA','PIAZZA')
where indirizzo is not null and indirizzo LIKE 'P.ZZA %'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'V.LE','VIALE')
where indirizzo is not null and indirizzo LIKE 'V.LE %'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'P.ZA ','PIAZZA')
where indirizzo is not null and indirizzo LIKE 'P.ZA %'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'P.ZZALE ','PIAZZALE')
where indirizzo is not null and indirizzo LIKE 'P.ZZALE %'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'LOCALITA''','LOCALITA')
where indirizzo is not null and indirizzo LIKE 'LOCALITA'' %'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'LOC. ','LOCALITA ')
where indirizzo is not null and indirizzo like 'LOC. %'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'LOC.TA''','LOCALITA ')
where indirizzo is not null and indirizzo like 'LOC.TA''%'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'LOC.','LOCALITA ')
where indirizzo is not null and indirizzo like 'LOC.%'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'LOC ','LOCALITA ')
where indirizzo is not null and indirizzo like 'LOC %'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'LOCALIT? ','LOCALITA ')
where indirizzo is not null and indirizzo like 'LOCALIT? %'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'GAL. ','GALLERIA ')
where indirizzo is not null and indirizzo like 'GAL. %'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'V.LO ','VICOLO ')
where indirizzo is not null and indirizzo like 'V.LO %'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'V. ','VIA ')
where indirizzo is not null and indirizzo like 'V. %'
update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'V.','VIA ')
where indirizzo is not null and indirizzo like 'V.%'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'CIRC.NE','CIRCONVALLAZIONE')
where indirizzo is not null and indirizzo like 'CIRC.NE%'
update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'CIRCONV.NE','CIRCONVALLAZIONE')
where indirizzo is not null and indirizzo like 'CIRCONV.NE%'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'PIAZZA','PIAZZA ')
where indirizzo is not null and indirizzo like 'PIAZZA%' and not indirizzo like 'PIAZZALE%' and not indirizzo like 'PIAZZA %'
update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'PZZA ','PIAZZA ')
where indirizzo is not null and indirizzo like 'PZZA %' 

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'L.GO ','LARGO ')
where indirizzo is not null and indirizzo like 'L.GO%'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'L.MARE ','LUNGOMARE ')
where indirizzo is not null and indirizzo like 'L.MARE %'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'L.TEVERE ','LUNGOTEVERE ')
where indirizzo is not null and indirizzo like 'L.TEVERE %'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'L.RE ','LUNGOTEVERE ')
where indirizzo is not null and indirizzo like 'L.RE %'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'C.DA ','CONTRADA ')
where indirizzo is not null and indirizzo like 'C.DA %'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'CSO ','CORSO ')
where indirizzo is not null and indirizzo like 'CSO %'
update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'C.SO ','CORSO ')
where indirizzo is not null and indirizzo like 'C.SO %'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,' GES? ',' GESU'' ')
where indirizzo is not null and indirizzo like '% GES? %'
update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,' GIOSU? ',' GIOSUE'' ')
where indirizzo is not null and indirizzo like '% GIOSU? %'
update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,' N? ','')
where indirizzo is not null and indirizzo like '% N? %'
update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,' N?','')
where indirizzo is not null and indirizzo like '% N?%'
update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,'?','')
where indirizzo is not null and indirizzo like '%?%'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,' N.','')
where indirizzo is not null and indirizzo like '% N.[0-9]%'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,' N. ','')
where indirizzo is not null and indirizzo like '% N. [0-9]%'

update anagrafiche_vr 
set indirizzo = REPLACE(indirizzo,' DEI 4 VENTI',' DEI QUATTRO VENTI')
where indirizzo is not null and indirizzo like '% DEI 4 VENTI%'

-- delete from dati_indirizzi where 

INSERT INTO [dbo].[dati_indirizzi]
           ([codice_part]
           ,[id_anagrafica]
           ,[id_insed]
           ,[cod_insed_md]
           ,[data_ins]
           ,[ute_ins]
           ,[data_upd]
           ,[ute_upd]
           ,[toponimo]
           ,[indirizzo]
           ,[num_civico]
           ,[codice_comune]
           ,[localita]
           ,[localita_estera]
           ,[cap]
           ,[codice_nazione]
           ,[sl_re]
           ,[inizio_sl_re]
           ,[fine_sl_re]
           ,[ue]
           ,[inizio_ue]
           ,[fine_ue]
           ,[df]
           ,[inizio_df]
           ,[fine_df]
           ,[rp]
           ,[inizio_rp]
           ,[fine_rp]
           ,[ul]
           ,[inizio_ul]
           ,[fine_ul]
           ,[up]
           ,[inizio_up]
           ,[fine_up])
     select	
	        ai.codice_part as codice_part
           ,ai.id_anagrafica as id_anagrafica
		   ,1 as id_insed
		   ,null as cod_insed_md
           ,getdate() as data_ins -- chiedere ad Ale se ??? meglio inizializzare a 1/1/2020
           ,'Sixtema' as ute_ins
           ,getdate() as data_upd
           ,'Sixtema' as ute_upd

--	     ,SUBSTRING(av.indirizzo,1,40) as indirizzoCompleto -- varchar(40),>

		,CASE WHEN  (SUBSTRING(av.indirizzo,1,PATINDEX('% %', av.indirizzo)) 
		                IN (select toponimo from toponimi)) 
			THEN SUBSTRING(av.indirizzo,1,PATINDEX('% %', av.indirizzo))
			END as toponimo	   

		,CASE WHEN (SUBSTRING(av.indirizzo,1,PATINDEX('% %', av.indirizzo)) IN (select toponimo from toponimi)) 
			 THEN CASE WHEN (PATINDEX('%[^ .''A-z]%', REPLACE(av.indirizzo,'.','')) != 0)
				      THEN REPLACE(REPLACE(av.indirizzo,SUBSTRING(av.indirizzo,1,PATINDEX('% %', av.indirizzo)),''),
						                LTRIM(SUBSTRING(av.indirizzo, PATINDEX('%[^ .''A-z]%', REPLACE(av.indirizzo,'.','')),Len(REPLACE(av.indirizzo,'.','')))),
										'')
					ELSE REPLACE(av.indirizzo,SUBSTRING(av.indirizzo,1,PATINDEX('% %', av.indirizzo)),'')
					END
			 ELSE CASE WHEN (PATINDEX('%[^ .''A-z]%', REPLACE(av.indirizzo,'.','')) != 0)
				      THEN REPLACE(av.indirizzo,
										LTRIM(SUBSTRING(av.indirizzo, PATINDEX('%[^ .''A-z]%', REPLACE(av.indirizzo,'.','')),Len(REPLACE(av.indirizzo,'.','')))),
										'')            
					ELSE SUBSTRING(av.indirizzo,1,40)
					END
			 END as indirizzo
	
		,CASE WHEN  (PATINDEX('%[^ .''A-z]%', REPLACE(av.indirizzo,'.','')) != 0)
			THEN 	SUBSTRING(LTRIM(SUBSTRING(av.indirizzo, PATINDEX('%[^ .''A-z]%', REPLACE(av.indirizzo,'.','')),Len(REPLACE(av.indirizzo,'.','')))),1,10) 
			ELSE  null
			END as num_civico

           ,SUBSTRING(av.codice_comune,1,6) as codice_comune --, varchar(6),>
           ,SUBSTRING(av.localita,1,50) as localita -- varchar(50),>
           ,null --<localita_estera, varchar(50),>
           ,SUBSTRING(av.cap,1,5) as cap --, varchar(5),>
           ,av.codice_nazione as codice_nazione -- varchar(3),>
           ,'1' as sl_re -- char(1),>
           ,'1900-01-01' as inizio_sl_re -- datetime,>
           ,null --<fine_sl_re, datetime,>
           ,'0' --<ue, char(1),>
           ,null --<inizio_ue, datetime,>
           ,null --<fine_ue, datetime,>
           ,'0' --<df, char(1),>
           ,null --<inizio_df, datetime,>
           ,null --<fine_df, datetime,>
           ,'0' --<rp, char(1),>
           ,null --<inizio_rp, datetime,>
           ,null --<fine_rp, datetime,>
           ,'0' --<ul, char(1),>
           ,null --<inizio_ul, datetime,>
           ,null --<fine_ul, datetime,>
           ,'0' --<up, char(1),>
           ,null --<inizio_up, datetime,>
           ,null --<fine_up, datetime,>

	from anagrafiche_id ai 
	join anagrafiche_vr av on ai.codice_part=av.codice_part  and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
	where av.indirizzo is not null
	      and not exists (select * from dati_indirizzi di1 
	                      where di1.codice_part = ai.codice_part and di1.id_anagrafica=ai.id_anagrafica and di1.sl_re='1') 
		and NOT(av.indirizzo LIKE 'NON PRESENTE') 
		and NOT(av.indirizzo LIKE 'ASS%')
		and av.codice_comune is not null


 update anagrafiche_vr 
 set id_sl_re = DatiIndirizzi.id_insed 
     from ( select id_insed,codice_part,id_anagrafica,sl_re from dati_indirizzi ) as DatiIndirizzi
     where DatiIndirizzi.codice_part = anagrafiche_vr.codice_part 
           and DatiIndirizzi.id_anagrafica=anagrafiche_vr.id_anagrafica 
           and DatiIndirizzi.sl_re='1'


--select * from dati_indirizzi where ute_ins like 'sx_iseppi' 

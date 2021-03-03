select av.codice_fiscale,ai.comune_nascita,sesso, ai.nascita_data,* from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part

and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 where tipo_ente='p' and tipo_soggetto='p' 
 --and codice_fiscale='BTALRA83E64C351V'
 AND COMUNE_NASCITA LIKE '000%'


 select distinct av.codice_fiscale,ai.comune_nascita,sesso, 
 SUBSTRING(codice_fiscale,12,4) as ccfisc
 ,case
	when SUBSTRING(codice_fiscale,12,4) like 'Z%' then (select codice_istat from nazioni where  cc_fisc=SUBSTRING(codice_fiscale,12,4)) 
	when (select count(*) from comuni where cc_fisc=SUBSTRING(codice_fiscale,12,4) AND data_fine_validita is null )  > 0 then (select codice_comune from comuni where cc_fisc=SUBSTRING(codice_fiscale,12,4) AND data_fine_validita is null )
	else (  select codice_comune from comuni where cc_fisc=SUBSTRING(codice_fiscale,12,4) AND data_fine_validita is not null 
	) 
end as codice_comune
 ,ai.nascita_data,ai.codice 
 from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part

and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 where tipo_ente='p' and tipo_soggetto='p' and (comune_nascita is null or ai.sesso is null or nascita_data is null )
 --and exists (select * from indipendenti i where i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica)
 rollback

 select top 100 * from comuni
 select top 100 * from anagrafiche_id

 begin transaction
 update anagrafiche_id set sesso=f.sesso, nascita_data=convert (date,datanascita,112),comune_nascita=f.codice_comune

 --select convert (date,datanascita,112) as datanas, codice_fiscale ,f.sesso, codice_comune,ccfisc,f.id_anagrafica,f.codice_part,f.codice
 from (
 
 select case  when SUBSTRING(codice_fiscale,7,2) >='00' and SUBSTRING(codice_fiscale,7,2) < '10' then '20'+SUBSTRING(codice_fiscale,7,2)
				else  '19' + SUBSTRING(codice_fiscale,7,2)
		end
  +
CASE
	WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'A' THEN '01'
	WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'E' THEN '05'
	WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'P' THEN '09'
	WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'B' THEN '02'
	WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'H' THEN '06'
	WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'R' THEN '10'
	WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'C' THEN '03'
	WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'L' THEN '07'
	WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'S' THEN '11'
	WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'D' THEN '04'
	WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'M' THEN '08'
	WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'T' THEN '12'
END +
case when LEN( cast(CASE WHEN cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int) < 35
							THEN cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int)
							ELSE (cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int) -40) END as nvarchar(255))) =1
	then '0' +cast(CASE WHEN cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int) < 35
						THEN cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int)
						ELSE (cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int) -40) END as nvarchar(255))
	ELSE
		cast(CASE WHEN cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int) < 35
					THEN cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int)
					ELSE (cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int) -40) END as nvarchar(255))
END as dataNascita
,av.codice_fiscale
,case	when (cast (SUBSTRING (codice_fiscale,10,2) as int) -40 ) < 0 then 'M'
		else 'F'
end as sesso
,case
	when SUBSTRING(codice_fiscale,12,4) like 'Z%' then (select codice_istat from nazioni where  cc_fisc=SUBSTRING(codice_fiscale,12,4)) 
	when (select count(*) from comuni where cc_fisc=SUBSTRING(codice_fiscale,12,4) AND data_fine_validita is null )  > 0 then (select codice_comune from comuni where cc_fisc=SUBSTRING(codice_fiscale,12,4) AND data_fine_validita is null )
	else (  select codice_comune from comuni where cc_fisc=SUBSTRING(codice_fiscale,12,4) AND data_fine_validita is not null 
	) 
end as codice_comune
,SUBSTRING(codice_fiscale,12,4) as ccfisc
,ai.id_anagrafica as id_anagrafica
,ai.codice_part
,ai.codice
from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part

and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 where tipo_ente='p' and tipo_soggetto='p' --and codice_fiscale='BTALRA83E64C351V'
 and (ai.sesso is null or nascita_data is null or comune_nascita is null) 
 --and comune_nascita is null
 and len(av.codice_fiscale) =16 
 --and exists (select * from indipendenti i where i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica)
 ) as  f join anagrafiche_id aa on f.codice_part=aa.codice_part and f.id_anagrafica=aa.id_anagrafica
 and aa.tipo_ente='p' and tipo_soggetto='p' 
 where not f.codice_fiscale in ('LMBBBDT76R01C495')
 rollback
 commit
 ----------------------- query




 select * from (
 select f.codice,convert (date,datanascita,112) as datanas, codice_fiscale ,f.sesso, codice_comune,ccfisc,f.id_anagrafica,f.codice_part
 from (
 select ai.codice,case  
 when SUBSTRING(codice_fiscale,7,2) >='00' and SUBSTRING(codice_fiscale,7,2) < '10' then '20'+SUBSTRING(codice_fiscale,7,2)
else  '19' + SUBSTRING(codice_fiscale,7,2)
 end
  +

CASE

WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'A' THEN '01'

WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'E' THEN '05'

WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'P' THEN '09'

WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'B' THEN '02'

WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'H' THEN '06'

WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'R' THEN '10'

WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'C' THEN '03'

WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'L' THEN '07'

WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'S' THEN '11'

WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'D' THEN '04'

WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'M' THEN '08'

WHEN cast (SUBSTRING(codice_fiscale,9,1) as CHAR ) = 'T' THEN '12'

END +

case when LEN(

cast(CASE WHEN cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int) < 35

THEN cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int)

ELSE (cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int) -40) END as nvarchar(255))

) =1

then '0' +

cast(CASE WHEN cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int) < 35

THEN cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int)

ELSE (cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int) -40) END as nvarchar(255))

ELSE

cast(CASE WHEN cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int) < 35

THEN cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int)

ELSE (cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int) -40) END as nvarchar(255))

END as dataNascita

,av.codice_fiscale
,case when (cast (SUBSTRING (codice_fiscale,10,2) as int) -40 ) < 0 then 'M'
else 'F'
end as sesso
,case
	when SUBSTRING(codice_fiscale,12,4) like 'Z%' then (select codice_istat from nazioni where  cc_fisc=SUBSTRING(codice_fiscale,12,4)) 
	else (select codice_comune from comuni where data_fine_validita is null and cc_fisc=SUBSTRING(codice_fiscale,12,4)) 
end as codice_comune
,SUBSTRING(codice_fiscale,12,4) as ccfisc
,ai.id_anagrafica as id_anagrafica
,ai.codice_part
from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part

and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 where tipo_ente='p' and tipo_soggetto='p' --and codice_fiscale='BTALRA83E64C351V'
 and (ai.sesso is null or nascita_data is null or comune_nascita is null)
 and len(av.codice_fiscale) =16 and exists (select * from indipendenti i where i.codice_part=ai.codice_part and i.id_indipendente=ai.id_anagrafica)
 ) as  f join anagrafiche_id aa on f.codice_part=aa.codice_part and f.id_anagrafica=aa.id_anagrafica
 and aa.tipo_ente='p' and tipo_soggetto='p') as g where 
 
 not g.codice_fiscale in ('LMBBBDT76R01C495')

 select --cast(replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') as int),
 SUBSTRING(codice_fiscale,7,2),SUBSTRING (codice_fiscale,10,2),codice_fiscale,* from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part

and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 where tipo_ente='p' and tipo_soggetto='p' --and codice_fiscale='BTALRA83E64C351V'
 and (ai.sesso is null or nascita_data is null or comune_nascita is null)
 and replace(replace(SUBSTRING (codice_fiscale,10,2),'O','0') ,'I','1') ='R0'
--and (len(codice_fiscale) <> 16 or codice_fiscale like '%RO%' or SUBSTRING (codice_fiscale,10,2) ='rO')


LMB BBD T76R01C495

--21380
select *

from anagrafiche_id ai join anagrafiche_vr av on ai.codice_part=av.codice_part

and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
 where tipo_ente='p' and tipo_soggetto='p' --and codice_fiscale='BTALRA83E64C351V'
 and (ai.sesso is null or nascita_data is null or comune_nascita is null)
 
 and not av.codice_fiscale in ('LMBBBDT76R01C495') and len (av.codice_fiscale)=16
 and exists (select * from indipendenti i where i.id_indipendente=ai.id_anagrafica and i.codice_part=ai.codice_part)

 select codice,* from anagrafiche_id where id_anagrafica=16022


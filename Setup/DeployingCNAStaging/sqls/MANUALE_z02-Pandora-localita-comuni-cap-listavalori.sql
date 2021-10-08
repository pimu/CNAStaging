-- script relativi al Gestore Anagrafico     (LauraCavani - Agosto 2020)

/*
	"PA12" = @{
	
		'provincia'			= "Frosinone"
		'typeofprovincia'	= "Alfa"

		'cod_provincia'		= "12"              sostituire  {cod_provincia}
		'dbtag'				= "PA12"            sostituire  {dbtag}
        'Pandora.dbtag'		= "Alfa12"
        'Pandora.Staging.dbtag' = 'PanA12'
		'tipologiaambiente'	= "ALFA"
		'tipologiaamblower'	= "alfa"

		'host'			= '\\broker2'
		'Pandora.host'			= '\\broker2'
        'observed.sqlschema'    = 'obs'

        'servicefolderdisk'		= 'C$'
		'localservicefolderdisk'= 'C:'

	}
	
--	{Pandora.stagingprefixtable}staging_pacchi  MD_PP60   MD_{dbtag}
*/



create table dbo.localita(
	cod_comune_riferimento varchar(6) NOT null,
	denominazione varchar(40) NOT null,
	data_ins datetime NOT NULL,
	ute_ins varchar(30) NOT NULL,
	data_upd datetime NOT NULL,
	ute_upd varchar(30) NOT NULL,
	inizio datetime not null,
	fine datetime null,
	provincia varchar(2) null,
	cap varchar(5) null,
	cap_old varchar(5) null,
	multicap char(1) NOT null DEFAULT(0),
	denominazione_abbrev varchar(25) null,
	localita_pi char(1) NOT null DEFAULT(0),
	cod_localita varchar(2) null,
	cc_fisc_comune varchar(4) null
PRIMARY KEY CLUSTERED 
(
	cod_comune_riferimento ASC,
	denominazione ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY],  
) ON [PRIMARY]
GO
-- riempiamo Località 
INSERT INTO [dbo].[localita]
           ([data_ins]
           ,[ute_ins]
           ,[data_upd]
           ,[ute_upd]
           ,[inizio]
           ,[fine]
           ,[provincia]
           ,[cap]
           ,[cap_old]
           ,[multicap]
           ,[cod_comune_riferimento]
           ,[denominazione]
           ,[denominazione_abbrev]
           ,[localita_pi]
           ,[cod_localita]
           ,[cc_fisc_comune])
select 
            getdate() as [data_ins]
           ,'Sixtema' as [ute_ins]
           ,getdate() as [data_upd]
           ,'Sixtema' as [ute_upd]
           ,inizio as [inizio]
           ,case
            when fine <> '2044-04-01' then fine
            else null
           end as [fine]
           ,provincia as [provincia]
           ,cap as [cap]
           ,cap as [cap_old]
           ,multicap as [multicap]
           , [cod_comune_riferimento]
           ,[denominazione]
           , [denominazione_abbrev]
           , [localita_pi]       
           , [cod_localita]
           , [cc_fisc_comune]
                  from (
     select
           ROW_NUMBER() over (partition by cod_comune_riferimento,denominazione order by cod_comune_riferimento ) as conta
           , getdate() as [data_ins]
           ,'dbauser'  as [ute_ins]
           , getdate() as [data_upd]
           ,'dbauser'  as [ute_upd]
           ,l.inizio   as [inizio]
           ,case
            when l.fine <> '2044-04-01' then l.fine
            else null
           end as [fine]
           ,l.provincia as [provincia]
           ,l.cap as [cap]
           ,l.cap as [cap_old]
           ,l.multicap as [multicap]
           ,l.cod_comune_riferimento as [cod_comune_riferimento]
           ,l.denominazione [denominazione]
           ,l.denominazione_abbrev as [denominazione_abbrev]
           ,case
                when l.localita_pi is null then 0
                else  l.localita_pi
            end as [localita_pi]         
           ,l.cod_localita as [cod_localita]
           ,l.cc_fisc_comune as [cc_fisc_comune]
           from sixdb1.md_Tabelle.dbo.localita l 
           where l.cod_comune is null and l.denominazione is not null
          ) as f where conta =1
          ;





alter table comuni add cod_reg_amm varchar(2) NULL ;
alter table comuni add cod_reg_contrib	varchar(2) NULL ;
alter table comuni add prov	varchar(2) NULL ;
alter table comuni add flag_trasformazione char(1) NOT NULL DEFAULT(0);
alter table comuni add comune_tedesco varchar(80) NULL ;
alter table comuni add multicap	char(1) NOT NULL DEFAULT(0);
GO	

update dbo.comuni 
set multicap=1
where codice_comune collate Latin1_General_CI_AS IN
(SELECT c_comune collate Latin1_General_CI_AS
 FROM sixdb1.md_Tabelle.dbo.COMUNI
 where multicap=1)	
GO	

create view [dbo].[VW_Comuni_Nazioni_Localita] as
select codice_comune as codice_istat,
	   c.descrizione as descrizione,
	   cc_fisc as cc_fisc,
	   p.sigla_provincia as provincia,
	   c.data_fine_validita as fine, 
	   null as localita,
	   c.descrizione as ordin
from comuni c
join province p on c.codice_provincia= p.codice_provincia
union
select codice_istat as codice_istat,
	   descrizione as descrizione,
	   cc_fisc as cc_fisc,
	   null as provincia,
	   data_fine_validita as fine,
	   null  as localita,
	   descrizione as ordin
from nazioni
union
select cod_comune_riferimento as codice_istat,
	   denominazione as descrizione,
	   cc_fisc_comune as cc_fisc,
	   provincia as provincia, 
	   data_fine_validita as fine,
	   descrizione as localita,
	   c.descrizione+denominazione as ordin
from localita l
join comuni c on l.cod_comune_riferimento=c.codice_comune
GO

DROP view [dbo].[vw_comuni_nazioni]
GO
DROP view [dbo].[VW_ComuniNazioni]
GO
CREATE view [dbo].[VW_Comuni_Nazioni] as
	select 	codice_comune as codice_istat,
	   		c.descrizione as descrizione,
	   		cc_fisc as cc_fisc,
	   		p.sigla_provincia as provincia,
	   		c.data_fine_validita as fine,
	   		c.multicap as multicap 
	from comuni c
	join province p on c.codice_provincia= p.codice_provincia
	union
	select 	codice_istat as codice_istat,
	  		descrizione as descrizione,
	   		cc_fisc as cc_fisc,
	   		null as provincia,
	 		data_fine_validita as fine,
	   		'0' as multicap
	from nazioni
GO




CREATE TABLE [dbo].ateco_2007(
	codice varchar(6) NOT NULL,
	descrizione varchar(240) NOT NULL
 CONSTRAINT [ateco2007_pk] PRIMARY KEY CLUSTERED 
(
	codice ASC
) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]

) ON [PRIMARY] 
GO
-- riempio tab.Ateco_2007 prendendola da Md   
INSERT INTO [dbo].[ateco_2007]
           ([codice]
           ,[descrizione])
select codice,descrizione
		   from sixdb1.md_tabelle.dbo.ateco_2007 t
		   where t.fine >= '2019-01-01' and t.codice is not null 
GO





INSERT INTO [dbo].[regole_sequenze]
            ([az_key],[nome_entita],[pattern_chiave],[pattern_valore],[permetti_buchi],[recupero_numeri],[pattern_revisione],[codice_part])
     VALUES ('-','serviziComprati','#cliente.tipoSoggetto#','#cliente.tipoSoggetto#A#%:00000#',1,0,null,'{cod_provincia}')  --> ATTENZIONE: cambiare codPart {cod_provincia}






CREATE TABLE [dbo].[casind](
    codice_part varchar(20) NOT NULL,
	id numeric(12, 0) NOT NULL,
	inizio datetime NOT NULL,
	fine datetime NULL,
	commissione varchar(25) NULL,
	dipartim varchar(25) NULL,
	associazione varchar(50) NULL,
	unione varchar(25) NULL,
	cod_settore varchar(6) NOT NULL,
	cod_sezione varchar(6) NULL,
	cod_commis varchar(6) NULL,
	cod_dipart varchar(6) NULL,
	cod_assoc varchar(2) NULL,
	cod_unione varchar(2) NULL,
	settore varchar(50) NULL,
	sezione varchar(25) NULL
CONSTRAINT [casind_pk] PRIMARY KEY CLUSTERED 
(	codice_part ASC,
	cod_settore ASC
) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO

-- riempio casind prendendola da Md *** CAMBIARE PART  
INSERT INTO [dbo].[casind]
 (	codice_Part,
 	id ,
	inizio ,
	fine ,
	commissione ,
	dipartim ,
	associazione ,
	unione ,
	cod_settore ,
	cod_sezione ,
	cod_commis ,
	cod_dipart ,
	cod_assoc ,
	cod_unione ,
	settore ,
	sezione )
select 
    '{cod_provincia}',
    oid ,
	inizio ,
	fine ,
	commissione ,
	dipartim ,
	associazione ,
	unione ,
	c_settore ,
	c_sezione ,
	c_commis ,
	c_dipart ,
	c_assoc ,
	c_unione ,
	settore ,
	sezione 
 from sixdb1.MD_{dbtag}.dbo.casind t    ---> Attenzione Cod.Prov
 where t.fine >= '2019-01-01'  
GO
 






-- nuova tabella capMultipli
create table dbo.cap_multipli(
	cod_comune_riferimento varchar(6) NOT null,
	cap varchar(5) not null,
	inizio datetime not null,
	fine datetime null,
PRIMARY KEY CLUSTERED 
(	cod_comune_riferimento ASC,
	cap ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY],  
) ON [PRIMARY]
GO
 
INSERT INTO [dbo].[cap_multipli]
           ([cod_comune_riferimento]
           ,[cap]
           ,[inizio]
           ,[fine]
		   )
select 
            cod_comune_riferimento
           ,cap
           ,inizio
           ,case
            when fine <> '2044-04-01' then fine
            else null
            end as [fine]
     from (
     select
           ROW_NUMBER() over (partition by cod_comune_riferimento,cap order by cod_comune_riferimento ) as conta
           ,l.cod_comune_riferimento as [cod_comune_riferimento]
           ,l.cap as [cap]
           ,l.inizio   as [inizio]
           ,case
            when l.fine <> '2044-04-01' then l.fine
            else null
           end as [fine]

           from sixdb1.md_Tabelle.dbo.localita l 
           where l.cod_comune is null and l.denominazione is null and 
                 cod_comune_riferimento is not null and cap is not null
          ) as f where conta =1
          
          
CREATE NONCLUSTERED INDEX [IDX_LOV] ON [dbo].[lista_valori]
(	[codice_part] ASC,
	[id_lista_valori] ASC,
	[nome_campo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO         


-- riempie la tabella lista_valori prendendo da md : select * from liste_valori
INSERT INTO [dbo].[lista_valori]
           ([codice_part]
           ,[id_lista_valori]
           ,[nome_campo]
           ,[descrizione]
           ,[codice])
select 
    '{cod_provincia}',   -- codice_part
     isnull((select MAX(ISNULL(id_lista_valori,0)) from [dbo].[lista_valori]),0) + ROW_NUMBER() OVER (ORDER BY t.oid) , -- id_lista_valori
	lower(tipo) ,  -- nome_campo
	descrizione ,  
	codice  
 from sixdb1.MD_{dbtag}.dbo.liste_valori t                      ---> cambiare CodProv
 where t.prov='{cod_provincia}' and not exists(
	   select * from lista_valori l
	   where l.nome_campo = t.tipo collate SQL_Latin1_General_CP1_CI_AS)
GO

INSERT INTO [dbo].[lista_valori]
           ([codice_part]
           ,[id_lista_valori]
           ,[nome_campo]
           ,[descrizione]
           ,[codice])
select 
    '{cod_provincia}',   -- codice_part
	 isnull((select MAX(ISNULL(id_lista_valori,0)) from [dbo].[lista_valori]),0) + ROW_NUMBER() OVER (ORDER BY t.oid) , -- id_lista_valori
	lower(tipo) ,  -- nome_campo
	descrizione ,  -- descrizione
	codice  --codice
 from sixdb1.MD_{dbtag}.dbo.liste_valori t          ---> cambiare CodProv
 where t.prov is NULL and not exists(
       select * from sixdb1.MD_{dbtag}.dbo.liste_valori t1 
       where t1.tipo=t.tipo and t1.codice=t.codice and t1.prov={cod_provincia})
	   and not exists(
	   select * from lista_valori l
	   where l.nome_campo = t.tipo collate SQL_Latin1_General_CP1_CI_AS)
GO
  


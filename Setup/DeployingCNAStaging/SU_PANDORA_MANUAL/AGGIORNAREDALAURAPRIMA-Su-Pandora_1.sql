-- script relativi al Gestore Anagrafico     (LauraCavani - Agosto 2020)

ricordati di 

INSERT INTO [dbo].[lista_valori]
           ([codice_part]
           ,[id_lista_valori]
           ,[nome_campo]
           ,[descrizione]
           ,[codice])
select 
    '12',   -- codice_part
	 isnull((select MAX(ISNULL(id_lista_valori,0)) from [dbo].[lista_valori]),0) + ROW_NUMBER() OVER (ORDER BY t.oid) , -- id_lista_valori
	lower(tipo) ,  -- nome_campo
	descrizione ,  -- descrizione
	codice  --codice
 from sixdb1.MD_PA12.dbo.liste_valori t          ---> cambiare CodProv
 where t.prov is NULL and not exists(
       select * from sixdb1.MD_PA12.dbo.liste_valori t1 
       where t1.tipo=t.tipo and t1.codice=t.codice and t1.prov='12')
	   and not exists(
	   select * from lista_valori l
	   where l.nome_campo = t.tipo collate SQL_Latin1_General_CP1_CI_AS)
GO


-- creato profilo ANAGUN
INSERT INTO [dbo].[profili]
           ([nome]
           ,[codice_azienda]
           ,[descrizione]
           ,[moduli]
           ,[nome_profilo_doc]
           ,[codice_part])
     VALUES
           ('ANAGUN' --<nome, varchar(30),>
           ,null --<codice_azienda, varchar(30),>
           ,'Anagrafica Unica' --<descrizione, varchar(8000),>
           ,null --<moduli, varchar(8000),>
           ,null --<nome_profilo_doc, varchar(30),>
           ,null ) --<codice_part, varchar(20),>)
GO

--------------------------


            'FR_DECENTRA'
           ,'cambiami'
           ,null --email
           ,'Utente' --nome
           ,'Decentramento' --cognome
           ,'000A0191'--<codice_azienda, varchar(30),>

declare @CodProv varchar(2) = '12';

alter table anagrafiche_id add  cas_prev_cod_fiscale_incaricato varchar(16) NULL;
alter table anagrafiche_id add 	cas_prev_data_firma_delega datetime NULL;
alter table anagrafiche_id add 	cas_prev_data_ritiro_delega datetime NULL;
alter table anagrafiche_id add  note varchar(max) NULL;
alter table anagrafiche_id add 	inizio_cliente datetime NULL;

CREATE TABLE [dbo].[anagrafiche_inf](
	[codice_part] [varchar](20) NOT NULL,
	[id_anagrafica] [numeric](12, 0) NOT NULL,
	id numeric(12, 0) IDENTITY(1,1) NOT NULL,
	[data_ins] [datetime] NOT NULL,
	[data_upd] [datetime] NOT NULL,
	[ute_ins] [varchar](30) NOT NULL,
	[ute_upd] [varchar](30) NOT NULL,
	[progressivo] [numeric](12, 0) NOT NULL,
	[righe_presunte] [numeric](12, 0) NULL,
	[volume_affari_presunto] [numeric](12, 2) NULL,
	[cas_fisc_delega] [char](1) NOT NULL DEFAULT ('0'),
	[cas_fisc_data_attivazione] [datetime] NULL,
	[cas_fisc_data_revoca] [datetime] NULL,
	[fat_elet_delega] [char](1) NOT NULL DEFAULT ('0'),
	[fat_elet_data_attivazione] [datetime] NULL,
	[fat_elet_data_revoca] [datetime] NULL,
	[fat_elet_data_conf_delega] [datetime] NULL,
	[fat_elet_progressivo] [numeric](12, 0) NULL,
	[conai_iscrizione] [varchar](2) NULL,
	[conai_data_iscrizione] [datetime] NULL,
	[conai_importo_iscr_versato] [numeric](12, 2) NULL,
	[conai_codice_socio] [varchar](8) NULL,
	[conai_descrizione] [varchar](20) NULL,
	[conai_importatore] [char](1) NOT NULL  DEFAULT ('0'),
	[conai_esportatore] [char](1) NOT NULL DEFAULT ('0'),
	[conai_produttore] [char](1) NOT NULL DEFAULT ('0'),
	[conai_utilizzatore] [char](1) NOT NULL DEFAULT ('0'),
	[tipo_ini_attiv] [char](1) NULL,
	[start_up] [char](1) NOT NULL DEFAULT ('0'),
	[solo_iscritto_cciaa] [char](1) NOT NULL DEFAULT ('0'),
	[sezione] [char](1) NULL,
	[no_impresa] [char](1) NOT NULL DEFAULT ('0'),
	[pmi] [char](1) NOT NULL DEFAULT ('0'),
	[pratiche_iscr_in_cna] [char](1) NULL,
	[data_adesione_consorzio] [datetime] NULL,
	[id_ditte_no_profit] numeric(12,0) NULL,
	[autotrasp_inizio] [datetime] NULL,
	[autotrasp_fine] [datetime] NULL,
	[autotrasp_prov] [varchar](2) NULL,
	[autotrasp_num] [varchar](8) NULL,
	[autotrasp_portata_carrozz_prev] [numeric](12, 0) NULL,
	[autotrasp_portata_carrozz_sec] [numeric](12, 0) NULL,
	[autotrasp_totale_portata] [numeric](12, 0) NULL,
	[autotrasp_trasporti_internazionali] [char](1) NOT NULL DEFAULT ('0'),
	[autotrasp_tipo_carrozzeria_prev] [varchar](2) NULL,
	[autotrasp_tipo_carrozzeria_sec] [varchar](2) NULL,
	[autotrasp_rinnovo_iscriz_albo] [numeric](12, 2) NULL,
	[societa_stato] [char](1) NULL,
	[societa_situazione] [char](1) NULL,
	[societa_data_costituzione] [datetime] NULL,
	[societa_comune_costituzione] [varchar](6) NULL,
	[societa_data_scadenza] [datetime] NULL,
	[desc_attiv_complessiva] [varchar](80) NULL,
	[doc_ric_tipo] [varchar](2) NULL,
	[doc_ric_numero] [varchar](15) NULL,
	[doc_ric_data_rilascio] [datetime] NULL,
	[doc_ric_data_scadenza] [datetime] NULL,
	[doc_ric_localita_nascita] [varchar](30) NULL,
	[doc_ric_ente_rilascio] [varchar](2) NULL,
	[doc_ric_comune_ente] [varchar](6) NULL,
	[doc_ric_localita_ente] [varchar](30) NULL,
	[inps_data_num_dip] [datetime] NULL,
	[inps_num_dip] [numeric](12, 0) NULL,
	[albo_coop_num_iscriz] [varchar](7) NULL,
	[albo_coop_sezione_iscriz] [char](1) NULL,
 CONSTRAINT [anin_pk] PRIMARY KEY CLUSTERED 
(	[codice_part] ASC,
	[id_anagrafica] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE dbo.anagrafiche_inf WITH CHECK ADD CONSTRAINT [aninf_com_soc_fk] 
FOREIGN KEY (societa_comune_costituzione)
REFERENCES [dbo].[comuni] ([codice_comune])
GO
ALTER TABLE dbo.anagrafiche_inf WITH CHECK ADD CONSTRAINT [aninf_com_doc_fk] 
FOREIGN KEY (doc_ric_comune_ente)
REFERENCES [dbo].[comuni] ([codice_comune])
GO

alter table anagrafiche_vr add 	inizio_trasf_soc date NULL;
alter table anagrafiche_vr add 	fine_trasf_soc   date NULL;
alter table anagrafiche_vr add 	inizio_piccola_impresa date NULL;
alter table anagrafiche_vr add 	fine_piccola_impresa   date NULL;
alter table anagrafiche_vr add 	forzatura_cf char(1) NOT NULL DEFAULT ('0');
alter table anagrafiche_vr add 	stato_civile char(2) NULL ;
alter table anagrafiche_vr add 	inizio_liquidazione date NULL;
alter table anagrafiche_vr add 	fine_liquidazione   date NULL;
alter table anagrafiche_vr add  cod_attiv_sind_prev varchar(6) NULL ;
GO 

CREATE TABLE [dbo].dati_indirizzi(
	codice_part varchar(20) NOT NULL,
	id_anagrafica numeric(12, 0) NOT NULL,
	id_insed numeric(12, 0) NOT NULL,
	id numeric(12, 0) IDENTITY(1,1) NOT NULL,
	cod_insed_md int NULL,
	data_ins datetime NOT NULL,
	ute_ins varchar(30) NOT NULL,
	data_upd datetime NOT NULL,
	ute_upd varchar(30) NOT NULL,
	toponimo varchar(20) NULL,
	indirizzo varchar(40) NULL,
	num_civico varchar(10) NULL,
	codice_comune varchar(6) NOT NULL,
	localita varchar(50) NULL,
	localita_estera varchar(50) NULL,
	cap varchar(5) NULL,
	codice_nazione varchar(3) NULL,
	sl_re char(1) NOT NULL DEFAULT(0),
	inizio_sl_re datetime null,
	fine_sl_re datetime null,
	ue char(1)  NOT NULL DEFAULT(0),
	inizio_ue datetime null,
	fine_ue datetime null,
	df char(1)  NOT NULL DEFAULT(0),
	inizio_df datetime null,
	fine_df datetime null,
	rp char(1)  NOT NULL DEFAULT(0),
	inizio_rp datetime null,
	fine_rp datetime null,
	ul char(1)  NOT NULL DEFAULT(0),
	inizio_ul datetime null,
	fine_ul datetime null,
	up char(1)  NOT NULL DEFAULT(0),
	inizio_up datetime null,
	fine_up datetime null,
 CONSTRAINT [indi_pk] PRIMARY KEY CLUSTERED 
(	codice_part ASC,
	id_anagrafica ASC,
	id_insed ASC
) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]

) ON [PRIMARY] 
GO

alter table anagrafiche_vr add id_sl_re numeric(12, 0) NULL ;
alter table anagrafiche_vr add id_ue numeric(12, 0) NULL ;
alter table anagrafiche_vr add id_df numeric(12, 0) NULL ;
alter table anagrafiche_vr add id_rp numeric(12, 0) NULL ;
GO

CREATE TABLE [dbo].toponimi(
	toponimo varchar(20) NOT NULL,
    cod_toponimo varchar(4) NOT NULL,
PRIMARY KEY CLUSTERED 
(	toponimo ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY],
) ON [PRIMARY]
GO
-- riempiamo la tabellina Toponimi
INSERT INTO [dbo].[toponimi]
           ([toponimo]
           ,[cod_toponimo])
     select
          toponimo
           ,cod_toponimo
		   from sixdb1.md_tabelle.dbo.tab_toponimi t
		   where not exists (select * from toponimi tp where t.toponimo=tp.toponimo collate SQL_Latin1_General_CP1_CI_AS)
GO
		   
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

ALTER TABLE dbo.anagrafiche_vr WITH CHECK ADD CONSTRAINT [anvr_ind_sl_fk] 
FOREIGN KEY([codice_part], [id_anagrafica], [id_sl_re])
REFERENCES [dbo].[dati_indirizzi] ([codice_part], [id_anagrafica], [id_insed])
GO
ALTER TABLE dbo.anagrafiche_vr WITH CHECK ADD CONSTRAINT [anvr_ind_ue_fk] 
FOREIGN KEY([codice_part], [id_anagrafica], [id_ue])
REFERENCES [dbo].[dati_indirizzi] ([codice_part], [id_anagrafica], [id_insed])
GO
ALTER TABLE dbo.anagrafiche_vr WITH CHECK ADD CONSTRAINT [anvr_ind_df_fk] 
FOREIGN KEY([codice_part], [id_anagrafica], [id_df])
REFERENCES [dbo].[dati_indirizzi] ([codice_part], [id_anagrafica], [id_insed])
GO
ALTER TABLE dbo.anagrafiche_vr WITH CHECK ADD CONSTRAINT [anvr_ind_rp_fk] 
FOREIGN KEY([codice_part], [id_anagrafica], [id_rp])
REFERENCES [dbo].[dati_indirizzi] ([codice_part], [id_anagrafica], [id_insed])
GO

alter table indipendenti add data_ins datetime NULL;
alter table indipendenti add ute_ins  varchar(30) NULL;
alter table indipendenti add data_upd datetime NULL;
alter table indipendenti add ute_upd  varchar(30) NULL;
alter table indipendenti add agricolo char(1) not NULL DEFAULT(0);
alter table indipendenti add titolare_per_delega char(1) not NULL DEFAULT(0);
alter table indipendenti add soggetto_inc_controllo char(1) NULL;
alter table indipendenti add tipologia_associato char(1) NULL;
alter table indipendenti add assicurazione_inail numeric(12,0) NULL;
alter table indipendenti add data_inizio_inail datetime NULL;
alter table indipendenti add data_fine_inail datetime NULL;
alter table indipendenti add gruppo_voce_inail numeric(12,0) NULL;
GO
update indipendenti set data_ins = getdate(), data_upd = getdate(), ute_ins = 'Sixtema', ute_upd = 'Sixtema';
GO
alter table indipendenti alter column data_ins datetime  NOT NULL;
alter table indipendenti alter column ute_ins  varchar(30)  NOT NULL;
alter table indipendenti alter column data_upd datetime NOT NULL;
alter table indipendenti alter column ute_upd  varchar(30) NOT NULL;
GO

CREATE TABLE [dbo].attivita_fiscale_2007(
	codice_part varchar(20) NOT NULL,
	id_anagrafica numeric(12, 0) NOT NULL,
	id numeric(12, 0) IDENTITY(1,1) NOT NULL,
	data_ins datetime NOT NULL,
	ute_ins varchar(30) NOT NULL,
	data_upd datetime NOT NULL,
	ute_upd varchar(30) NOT NULL,
	tipo_attivita char(1) NOT NULL,
	codice varchar(6) NOT NULL,
	inizio datetime null,
	fine datetime null,
 CONSTRAINT [atFi2007_pk] PRIMARY KEY CLUSTERED 
(
	id ASC
) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]

) ON [PRIMARY] 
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
     VALUES ('-','serviziComprati','#cliente.tipoSoggetto#','#cliente.tipoSoggetto#A#%:00000#',1,0,null,@CodProv)  --> ATTENZIONE: cambiare codPart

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
    @CodProv,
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
 from sixdb1.MD_PP60.dbo.casind t    ---> Attenzione Cod.Prov
 where t.fine >= '2019-01-01'  
GO
 

CREATE TABLE [dbo].[trasformazioni](
	codice_part varchar(20) NOT NULL,
	id_anagrafica numeric(12, 0) NOT NULL,
	id_altro_ente numeric(12, 0) NOT NULL,
	id numeric(12, 0) IDENTITY(1,1) NOT NULL,
	data_ins datetime NOT NULL,
	ute_ins varchar(30) NOT NULL,
	data_upd datetime NOT NULL,
	ute_upd varchar(30) NOT NULL,
	aaaa_riferimento varchar(4) NULL,
	data_trasformazione date NULL,
	estinzione char(1) NULL DEFAULT(0),
 CONSTRAINT [trask_pk] PRIMARY KEY CLUSTERED 
(	codice_part ASC,
	id_anagrafica ASC,
	id_altro_ente ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

CREATE TABLE dbo.inps(
	codice_part varchar(20) NOT NULL,
	id_anagrafica numeric(12, 0) NOT NULL,
	id numeric(12, 0) IDENTITY(1,1) NOT NULL,
	data_ins datetime NOT NULL,
	ute_ins varchar(30) NOT NULL,
	data_upd datetime NOT NULL,
	ute_upd varchar(30) NOT NULL,
	inizio datetime NOT NULL,
	fine datetime NULL,
	data_apertura datetime NULL,
	data_chiusura datetime NULL,
	motivo_chiusura char(1) NULL,
	matricola varchar(10) NULL,
	csc varchar(5) NULL,
	cod_autorizzazione varchar(10) NULL,
	zona varchar(2) NULL,
	cod_attivita varchar(2) NULL,
	id_cod_attivita numeric(12, 0) NULL,
	cod_particolarita char(1) NULL,
	cod_fiscalizzazione char(1) NULL,
	tipo_azienda varchar(2) NULL,
	num_apprendisti numeric(12,0) NULL,
	num_impiegati numeric(12,0) NULL,
	num_operai numeric(12,0) NULL,
	cod_settore varchar(2) NULL,
	cod_settore_aa_prec varchar(2) NULL,
	no_supporto_magnetico_01M char(1) NULL,
	elaborazione_01M char(1) NULL,
	no_supporto_magnetico_dm char(1) NULL,
	posizione numeric(12, 0) NOT NULL,
	cida varchar(10) NULL,
	zona_tariffaria varchar(2) NULL,
	tipologia_agricola numeric(12,0) NULL,
	contribuzione_agricola numeric(12,0) NULL,
	artigianato_indotto char(1) NULL,
	inibisci_cigs char(1) NULL,
	inibisce_sgravio_edilizia char(1) NULL,
 CONSTRAINT [inps_pk] PRIMARY KEY CLUSTERED 
(	id ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

CREATE TABLE [dbo].incaricati_cass_previdenziale(
	codice_part varchar(20) NOT NULL,
	data_ins datetime NOT NULL,
	ute_ins varchar(30) NOT NULL,
	data_upd datetime NOT NULL,
	ute_upd varchar(30) NOT NULL,
	inizio datetime NOT NULL,
	fine datetime NULL,
	cod_fiscale char(16) NOT NULL,
	cognome varchar(20) NULL,
	nome varchar(20) NULL,
CONSTRAINT [inc_cass_prev_pk] PRIMARY KEY CLUSTERED 
(	cod_fiscale ASC )
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
--- Attenzione: cambiare PART
INSERT INTO [dbo].[incaricati_cass_previdenziale]
           ([codice_part]
           ,[data_ins]
           ,[ute_ins]
           ,[data_upd]
           ,[ute_upd]
           ,[inizio]
           ,[fine]
           ,[cod_fiscale]
           ,[cognome]
           ,[nome])
     select
            @CodProv   -- codice_part
           ,'20210101'--<data_ins, datetime,>
           ,'Sixtema' --ute_ins, varchar(30),>
           ,'20210101'--<data_upd, datetime,>
           ,'Sixtema' --<ute_upd, varchar(30),>
           ,inizio
           ,fine
           ,cod_fiscale
           ,cognome
           ,nome
from sixdb1.MD_PP60.dbo.incaricati_cass_previdenziale   ---> Attenzione Cod.Prov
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
    @CodProv,   -- codice_part
    (select MAX(ISNULL(id_lista_valori,0)) 
	 from [dbo].[lista_valori]) + ROW_NUMBER() 
	 OVER (ORDER BY t.oid),  -- id_lista_valori
	lower(tipo) ,  -- nome_campo
	descrizione ,  
	codice  
 from sixdb1.MD_PP10.dbo.liste_valori t                      ---> cambiare CodProv
 where t.prov=@CodProv and not exists(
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
    @CodProv,   -- codice_part
	(select MAX(ISNULL(id_lista_valori,0)) 
	 from [dbo].[lista_valori]) + ROW_NUMBER() 
	 OVER (ORDER BY t.oid),  -- id_lista_valori
	lower(tipo) ,  -- nome_campo
	descrizione ,  -- descrizione
	codice  --codice
 from sixdb1.MD_PP10.dbo.liste_valori t          ---> cambiare CodProv
 where t.prov is NULL and not exists(
       select * from sixdb1.MD_PP10.dbo.liste_valori t1 
       where t1.tipo=t.tipo and t1.codice=t.codice and t1.prov=@CodProv)
	   and not exists(
	   select * from lista_valori l
	   where l.nome_campo = t.tipo collate SQL_Latin1_General_CP1_CI_AS)
GO
  

-- query che inserisce le anagraficheInf vuote
INSERT INTO [dbo].[anagrafiche_inf]
           (
           [id_anagrafica]
           ,[codice_part]
           ,[data_ins]
           ,[data_upd]
           ,[ute_ins]
           ,[ute_upd]
           ,[progressivo]
           ,[righe_presunte]
           ,[volume_affari_presunto]
           ,[cas_fisc_delega]
           ,[cas_fisc_data_attivazione]
           ,[cas_fisc_data_revoca]
           ,[fat_elet_delega]
           ,[fat_elet_data_attivazione]
           ,[fat_elet_data_revoca]
           ,[fat_elet_data_conf_delega]
           ,[fat_elet_progressivo]
           ,[conai_iscrizione]
           ,[conai_data_iscrizione]
           ,[conai_importo_iscr_versato]
           ,[conai_codice_socio]
           ,[conai_descrizione]
           ,[conai_importatore]
           ,[conai_esportatore]
           ,[conai_produttore]
           ,[conai_utilizzatore]
           ,[tipo_ini_attiv]
           ,[start_up]
           ,[solo_iscritto_cciaa]
           ,[sezione]
           ,[no_impresa]
           ,[pmi]
           ,[pratiche_iscr_in_cna]
           ,[data_adesione_consorzio]
           ,[id_ditte_no_profit]
           ,[autotrasp_inizio]
           ,[autotrasp_fine]
           ,[autotrasp_prov]
           ,[autotrasp_num]
           ,[autotrasp_portata_carrozz_prev]
           ,[autotrasp_portata_carrozz_sec]
           ,[autotrasp_totale_portata]
           ,[autotrasp_trasporti_internazionali]
           ,[autotrasp_tipo_carrozzeria_prev]
           ,[autotrasp_tipo_carrozzeria_sec]
           ,[autotrasp_rinnovo_iscriz_albo]
           ,[societa_stato]
           ,[societa_situazione]
           ,[societa_data_costituzione]
           ,[societa_comune_costituzione]
           ,[societa_data_scadenza]
           ,[desc_attiv_complessiva]
           ,[doc_ric_tipo]
           ,[doc_ric_numero]
           ,[doc_ric_data_rilascio]
           ,[doc_ric_data_scadenza]
           ,[doc_ric_localita_nascita]
           ,[doc_ric_ente_rilascio]
           ,[doc_ric_comune_ente]
           ,[doc_ric_localita_ente]
           ,[inps_data_num_dip]
           ,[inps_num_dip]
           ,[albo_coop_num_iscriz]
           ,[albo_coop_sezione_iscriz])
     select	
            ai.id_anagrafica as [id_anagrafica]
           ,ai.codice_part as [codice_part]
           ,getdate() as [data_ins]
           ,getdate() as [data_upd]
           ,'Sixtema' as [ute_ins]
           ,'Sixtema' as [ute_upd]
           ,'1'  as [progressivo]
           ,null as [righe_presunte]
           ,null as [volume_affari_presunto]
           ,'0'  as [cas_fisc_delega]
           ,null as [cas_fisc_data_attivazione]
           ,null as [cas_fisc_data_revoca]
           ,'0'  as [fat_elet_delega]
           ,null as [fat_elet_data_attivazione]
           ,null as [fat_elet_data_revoca]
           ,null as [fat_elet_data_conf_delega]
           ,null as [fat_elet_progressivo]
           ,null as [conai_iscrizione]
           ,null as [conai_data_iscrizione]
           ,null as [conai_importo_iscr_versato]
           ,null as [conai_codice_socio]
           ,null as [conai_descrizione]
           ,'0'  as [conai_importatore]
           ,'0'  as [conai_esportatore]
           ,'0'  as [conai_produttore]
           ,'0'  as [conai_utilizzatore]
           ,null as [tipo_ini_attiv]
           ,'0'  as [start_up]
           ,'0'  as [solo_iscritto_cciaa]
           ,null as [sezione]
           ,'0'  as [no_impresa]
           ,'0'  as [pmi]
           ,null as [pratiche_iscr_in_cna]
           ,null as [data_adesione_consorzio]
           ,null as [ditte_no_profit]  -- DA CAMBIARE LEGGENDO LISTA VALORI
           ,null as [autotrasp_inizio]
           ,null as [autotrasp_fine]
           ,null as [autotrasp_prov]
           ,null as [autotrasp_num]
           ,null as [autotrasp_portata_carrozz_prev]
           ,null as [autotrasp_portata_carrozz_sec]
           ,null as [autotrasp_totale_portata]
           ,'0'  as [autotrasp_trasporti_internazionali]
           ,null as [autotrasp_tipo_carrozzeria_prev]
           ,null as [autotrasp_tipo_carrozzeria_sec]
           ,null as [autotrasp_rinnovo_iscriz_albo]
           ,null as [societa_stato]
           ,null as [societa_situazione]
           ,null as [societa_data_costituzione]
           ,null as [societa_comune_costituzione]
           ,null as [societa_data_scadenza]
           ,null as [desc_attiv_complessiva]
           ,null as [doc_ric_tipo]
           ,null as [doc_ric_numero]
           ,null as [doc_ric_data_rilascio]
           ,null as [doc_ric_data_scadenza]
           ,null as [doc_ric_localita_nascita]
           ,null as [doc_ric_ente_rilascio]
           ,null as [doc_ric_comune_ente]
           ,null as [doc_ric_localita_ente]
           ,null as [inps_data_num_dip]
           ,null as [inps_num_dip]
           ,null as [albo_coop_num_iscriz]
           ,null as [albo_coop_sezione_iscriz]

	from anagrafiche_id ai 
	join anagrafiche_vr av on ai.codice_part=av.codice_part  and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
	where not exists (select * from anagrafiche_inf af1 where af1.codice_part = ai.codice_part and af1.id_anagrafica=ai.id_anagrafica)


/*
-- query che inserisce le anagraficheInf prendendo i dati da MD
INSERT INTO [dbo].[anagrafiche_inf]
           (
           [id_anagrafica]
           ,[codice_part]
           ,[data_ins]
           ,[data_upd]
           ,[ute_ins]
           ,[ute_upd]
           ,[progressivo]
           ,[righe_presunte]
           ,[volume_affari_presunto]
           ,[cas_fisc_delega]
           ,[cas_fisc_data_attivazione]
           ,[cas_fisc_data_revoca]
           ,[fat_elet_delega]
           ,[fat_elet_data_attivazione]
           ,[fat_elet_data_revoca]
           ,[fat_elet_data_conf_delega]
           ,[fat_elet_progressivo]
           ,[conai_iscrizione]
           ,[conai_data_iscrizione]
           ,[conai_importo_iscr_versato]
           ,[conai_codice_socio]
           ,[conai_descrizione]
           ,[conai_importatore]
           ,[conai_esportatore]
           ,[conai_produttore]
           ,[conai_utilizzatore]
           ,[tipo_ini_attiv]
           ,[start_up]
           ,[solo_iscritto_cciaa]
           ,[sezione]
           ,[no_impresa]
           ,[pmi]
           ,[pratiche_iscr_in_cna]
           ,[data_adesione_consorzio]
           ,[id_ditte_no_profit]
           ,[autotrasp_inizio]
           ,[autotrasp_fine]
           ,[autotrasp_prov]
           ,[autotrasp_num]
           ,[autotrasp_portata_carrozz_prev]
           ,[autotrasp_portata_carrozz_sec]
           ,[autotrasp_totale_portata]
           ,[autotrasp_trasporti_internazionali]
           ,[autotrasp_tipo_carrozzeria_prev]
           ,[autotrasp_tipo_carrozzeria_sec]
           ,[autotrasp_rinnovo_iscriz_albo]
           ,[societa_stato]
           ,[societa_situazione]
           ,[societa_data_costituzione]
           ,[societa_comune_costituzione]
           ,[societa_data_scadenza]
           ,[desc_attiv_complessiva]
           ,[doc_ric_tipo]
           ,[doc_ric_numero]
           ,[doc_ric_data_rilascio]
           ,[doc_ric_data_scadenza]
           ,[doc_ric_localita_nascita]
           ,[doc_ric_ente_rilascio]
           ,[doc_ric_comune_ente]
           ,[doc_ric_localita_ente]
           ,[inps_data_num_dip]
           ,[inps_num_dip]
           ,[albo_coop_num_iscriz]
           ,[albo_coop_sezione_iscriz])
     select	
            ai.id_anagrafica as [id_anagrafica]
           ,ai.codice_part as [codice_part]
           ,getdate() as [data_ins]
           ,getdate() as [data_upd]
           ,'dbauser' as [ute_ins]
           ,'dbauser' as [ute_upd]
           ,'1' as [progressivo]
           ,c.righe_presunte as [righe_presunte]
           ,c.volume_affari_presunto as [volume_affari_presunto]
           ,case when c.DELEGA_CASSETTO_FISCALE is not null then c.DELEGA_CASSETTO_FISCALE 
				else '0'
		   end as [cas_fisc_delega]
           ,c.DATA_ATTIVAZIONE_CASSETTO_FISC as [cas_fisc_data_attivazione]
           ,c.DATA_REVOCA_CASSETTO_FISCALE as [cas_fisc_data_revoca]
           ,case when c.DELEGA_FATTURE_ELETTRONICHE is not null then  c.DELEGA_FATTURE_ELETTRONICHE
				else '0'
		    end as [fat_elet_delega]
           ,c.DATA_ATTIVAZIONE_FATTURE_ELETTRO as  [fat_elet_data_attivazione]
           ,c.DATA_REVOCA_FATTURE_ELETTRONICHE as  [fat_elet_data_revoca]
           ,c.DATA_CONF_DELEGA_FE as [fat_elet_data_conf_delega]
           ,c.PROGRESSIVO_FE as [fat_elet_progressivo]
           ,c.CONAI_ISCRIZIONE as [conai_iscrizione]
           ,c.CONAI_DATA_ISCRIZIONE as [conai_data_iscrizione]
           ,c.CONAI_IMPORTO_ISCRIZ_VERSATO as [conai_importo_iscr_versato]
           ,c.[conai_codice_socio]
           ,c.conai_descrizione as [conai_descrizione]
           ,case when c.conai_importatore is not null then c.conai_importatore 
				else '0' 
			end as [conai_importatore]
           ,case 
				when c.conai_esportatore is not null then c.conai_esportatore 
				else '0'
		   end as [conai_esportatore]
           ,case when c.conai_produttore is not null then c.conai_produttore
				else '0'
		   end  as [conai_produttore]
           ,case when c.conai_utilizzatore  is not null then c.conai_utilizzatore
				 else '0'
		   end as [conai_utilizzatore]
           ,e.tipo_ini_attiv as [tipo_ini_attiv]
           ,case when e.start_up is not null then e.START_UP
				else '0'
		   end as [start_up]
           , case when e.solo_iscritto_cciaa is not null then e.solo_iscritto_cciaa
				else '0'
		   end as [solo_iscritto_cciaa]
           ,e.sezione as [sezione]
           ,case when e.[no_impresa] is not null then e.NO_IMPRESA
				else '0'
			end as NO_IMPRESA
           ,case when e.pmi is not null then e.PMI
				else '0'
		   end as [pmi]
           ,e.pratiche_iscr_in_cna as [pratiche_iscr_in_cna]
           ,e.data_adesione_consorzio as [data_adesione_consorzio]
           ,e.ditte_no_profit as [ditte_no_profit]  -- DA CAMBIARE LEGGENDO LISTA VALORI
           ,au.ini_autotrasp as [autotrasp_inizio]
           ,au.fine_autotrasp as [autotrasp_fine]
           ,au.prov_autotrasp as [autotrasp_prov]
           ,au.num_autotrasp as [autotrasp_num]
           ,au.portata_carroz_prev as [autotrasp_portata_carrozz_prev]
           ,au.portata_carroz_sec as [autotrasp_portata_carrozz_sec]
           ,au.totale_portata as [autotrasp_totale_portata]
           ,case when au.trasporti_internazionali is not null then au.TRASPORTI_INTERNAZIONALI 
				else '0'
		   end as [autotrasp_trasporti_internazionali]
           ,au.tipo_carrozzeria_prev as [autotrasp_tipo_carrozzeria_prev]
           ,au.tipo_carrozzeria_sec as [autotrasp_tipo_carrozzeria_sec]
           ,au.rinnovo_iscriz_albo as [autotrasp_rinnovo_iscriz_albo]
           ,e.stato_societa as [societa_stato]
           ,e.situazione_societa as [societa_situazione]
           ,e.data_costituzione_societa as [societa_data_costituzione]
           ,e.comune_costituzione_societa as [societa_comune_costituzione]
           ,e.data_scadenza_societa as [societa_data_scadenza]
           ,e.desc_attiv_complessiva as [desc_attiv_complessiva]
           ,null as [doc_ric_tipo]
           ,null as  [doc_ric_numero]
           ,null as  [doc_ric_data_rilascio]
           ,null as  [doc_ric_data_scadenza]
           ,null as  [doc_ric_localita_nascita]
           ,null as  [doc_ric_ente_rilascio]
           ,null as  [doc_ric_comune_ente]
           ,null as  [doc_ric_localita_ente]
           ,e.data_num_dip_inps as [inps_data_num_dip]
           ,e.num_dip_inps as [inps_num_dip]
           ,i.num_iscriz_albo_coop as [albo_coop_num_iscriz]
           ,i.sezione_iscriz_albo_coop as [albo_coop_sezione_iscriz]

		   from anagrafiche_id ai 
join anagrafiche_vr av on ai.codice_part=av.codice_part  and ai.id_anagrafica=av.id_anagrafica and ai.prog_vr_corr=av.prog_vr
join sixdb1.md_pp60.dbo.ente e on e.cod=ai.codice collate SQL_Latin1_General_CP1_CI_AS  ---> Attenzione Cod.Prov
join sixdb1.md_pp60.dbo.cliente_cna c on c.ente=e.oid 
left join sixdb1.md_pp60.dbo.impresa i on i.ente=e.oid
left join sixdb1.md_pp60.dbo.autotrasportatore au on au.ente=e.oid 
where ai.flag_ereditato =1 and not exists (select * from anagrafiche_inf af1 where af1.codice_part = ai.codice_part and af1.id_anagrafica=ai.id_anagrafica)
*/

---> Eseguito in PandoraProd10_LauraC
 
--INSERT INTO [dbo].[regole_sequenze]
--           ([az_key],[nome_entita],[pattern_chiave],[pattern_valore],[permetti_buchi],[recupero_numeri],[pattern_revisione],[codice_part])
--     VALUES ('-','datiIndirizzi','#idAnagrafica#','#%#',1,0,null,60)  --ATTENZIONE: cambiare codPart
--GO

-- creato profilo ANAGUN
INSERT INTO [dbo].[profili]
           ([nome]
           ,[codice_azienda]
           ,[descrizione]
           ,[moduli]
           ,[nome_profilo_doc]
           ,[codice_part])
     VALUES
           ('ANAGUN' --<nome, varchar(30),>
           ,null --<codice_azienda, varchar(30),>
           ,'Anagrafica Unica' --<descrizione, varchar(8000),>
           ,null --<moduli, varchar(8000),>
           ,null --<nome_profilo_doc, varchar(30),>
           ,null --<codice_part, varchar(20),>)
GO
-- creato utente nella neb.Utenti con nome <siglaProvincia>_DECENTRA con nome='Utente' e Cognome='Decentramento' 
-- che servirà per rendere modificabili : uff del servizioComprato e fine dei DatiIndirizzi   *** CAMBIARE PROV ***
INSERT INTO [dbo].[utenti]
           ([login]
           ,[pwd]
           ,[email]
           ,[nome]
           ,[cognome]
           ,[codice_azienda]
           ,[id_anagrafica]
           ,[codice_magazzino]
           ,[id_divisione]
           ,[invalid_login_attempts]
           ,[last_login_timestamp]
           ,[last_password_changed]
           ,[last_used_hashes]
           ,[disabled]
           ,[expired]
           ,[id_cassa]
           ,[nome_profilo]
           ,[codice_gruppo_utenti]
           ,[codice_sede]
           ,[codice_part]
           ,[id_comp]
           ,[last_bpm_sync]
           ,[session_token]
           ,[show_menu]
           ,[startup_item]
           ,[codice_reparto]
           ,[one_time_token]
           ,[codice_template_fiscale]
           ,[id_pdc]
           ,[id_sottoconto_cassa])
     VALUES
           ('AN_DECENTRA'
           ,'cambiami'
           ,null --email
           ,'Utente' --nome
           ,'Decentramento' --cognome
           ,'000A0191'--<codice_azienda, varchar(30),>
           ,null --<id_anagrafica, numeric(12,0),>
           ,null --<codice_magazzino, varchar(20),>
           ,null --<id_divisione, numeric(12,0),>
           ,'0' --<invalid_login_attempts, numeric(1,0),>
           ,null --<last_login_timestamp, datetime,>
           ,null --<last_password_changed, datetime,>
           ,null --<last_used_hashes, varchar(240),>
           ,'0' --<disabled, char(1),>
           ,'0' --<expired, char(1),>
           ,null --<id_cassa, numeric(12,0),>
           ,'ANAGUN' --<nome_profilo, varchar(30),>
           ,null --<codice_gruppo_utenti, varchar(20),>
           ,'000' --<codice_sede, varchar(20),>
           ,@CodProv --<codice_part, varchar(20),>    ---> Attenzione Cod.Prov
           ,null --<id_comp, int,>
           ,null --<last_bpm_sync, datetime,>
           ,null --<session_token, varchar(60),>
           ,'1' --<show_menu, char(1),>
           ,null --<startup_item, varchar(60),>
           ,null --<codice_reparto, varchar(20),>
           ,null --<one_time_token, varchar(60),>
           ,null --<codice_template_fiscale, varchar(20),>
           ,null --<id_pdc, numeric(12,0),>
           ,null --<id_sottoconto_cassa, numeric(12,0),>)
GO

--> Ott.2020 eseguito in PandoraProd60_Georgios

--Per le provincie che NON hanno MD : sql che legge la SL dall'anagraficaVr e crea Dati_indirizzi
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
           ,getdate() as data_ins -- chiedere ad Ale se è meglio inizializzare a 1/1/2020
           ,'Sixtema' as ute_ins
           ,getdate() as data_upd
           ,'Sixtema' as ute_upd
		   --,CASE WHEN  (SUBSTRING(av.indirizzo,1,PATINDEX('% %', av.indirizzo)) 
		   --             IN (select toponimo from toponimi)) 
				 --THEN SUBSTRING(av.indirizzo,1,PATINDEX('% %', av.indirizzo))
				 --END as toponimo
		   ,null as toponimo		   
           ,SUBSTRING(av.indirizzo,1,40) as indirizzo -- varchar(40),>
           ,null as num_civico -- varchar(10),>		  
--	     ,PARSENAME(REPLACE(UPPER(av.indirizzo),' ','.'),3) as Toponimo
--	     ,PARSENAME(REPLACE(UPPER(av.indirizzo),' ','.'),2) as Indirizzo 
--          ,PARSENAME(REPLACE(av.indirizzo,' ','.'),1) as num_civico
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
	where not exists (select * from dati_indirizzi di1 
	                  where di1.codice_part = ai.codice_part and di1.id_anagrafica=ai.id_anagrafica and di1.sl_re='1') 
		  and av.indirizzo is not null 
		  and NOT(av.indirizzo LIKE 'NON PRESENTE') 
		  and NOT(av.indirizzo LIKE 'ASS%')
		  and av.codice_comune is not null

 update anagrafiche_vr 
 set id_sl_re = DatiIndirizzi.id_insed 
     from ( select id_insed,codice_part,id_anagrafica,sl_re from dati_indirizzi ) as DatiIndirizzi
     where DatiIndirizzi.codice_part = anagrafiche_vr.codice_part 
           and DatiIndirizzi.id_anagrafica=anagrafiche_vr.id_anagrafica 
           and DatiIndirizzi.sl_re='1'
GO

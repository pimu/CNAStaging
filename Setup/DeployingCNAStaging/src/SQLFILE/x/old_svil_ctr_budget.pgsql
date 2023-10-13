CREATE TABLE centri_attivita_ripa(
	codice_azienda varchar(30) NOT NULL,
	id_centro_attivita_ripa numeric(12, 0) NOT NULL, -- sequenza
    id_centro_attivita numeric(12, 0) NOT NULL,
	id_gestione_periodi numeric (12, 0) NOT NULL,
	id_centro_attivita_dest numeric(12, 0) NOT NULL,
	
	flag_validita char(1)  NOT NULL DEFAULT ('1'),
	percentuale numeric (8, 5) NULL,

	ute_ins varchar(30) NULL,
	data_ins datetime NULL,
	ute_upd varchar(30) NULL,
	data_upd datetime NULL,
 CONSTRAINT centri_attivita_ripa_pk PRIMARY KEY CLUSTERED 
(
	codice_azienda ASC,
	id_centro_attivita_ripa ASC
) )
;
GO
ALTER TABLE centri_attivita_ripa   ADD  CONSTRAINT cear_ceat_fk FOREIGN KEY(codice_azienda, id_centro_attivita)
REFERENCES centri_attivita (codice_azienda, id_centro_attivita)
;
ALTER TABLE centri_attivita_ripa    ADD  CONSTRAINT cear_azie_fk FOREIGN KEY(codice_azienda)
REFERENCES aziende (codice_azienda)
;
ALTER TABLE centri_attivita_ripa   ADD  CONSTRAINT cear_gper_fk FOREIGN KEY(codice_azienda, id_gestione_periodi)
REFERENCES gestione_periodi (codice_azienda, id_gestione_periodi) 
;
CREATE UNIQUE INDEX cear_uq ON centri_attivita_ripa
(
	codice_azienda ,	id_centro_attivita, id_gestione_periodi, id_centro_attivita_dest
)
;
ALTER TABLE  centri_attivita_ripa   ADD  CONSTRAINT cear_ceat_fk2 FOREIGN KEY(codice_azienda, id_centro_attivita_dest)
REFERENCES  centri_attivita(codice_azienda, id_centro_attivita)
;
GO

CREATE TABLE centri_costo_ripa(
	codice_azienda varchar(30) NOT NULL,
	id_centro_costo_ripa numeric(12, 0) NOT NULL, -- sequenza
    id_centro_costo numeric(12, 0) NOT NULL,
	id_gestione_periodi numeric (12, 0) NOT NULL,
	id_centro_costo_dest numeric(12, 0) NOT NULL,
	
	flag_validita char(1)  NOT NULL DEFAULT ('1'),
	percentuale numeric (8, 5) NULL,

	ute_ins varchar(30) NULL,
	data_ins datetime NULL,
	ute_upd varchar(30) NULL,
	data_upd datetime NULL,
 CONSTRAINT centri_costo_ripa_pk PRIMARY KEY CLUSTERED 
(
	codice_azienda ASC,
	id_centro_costo_ripa ASC
) )
;
GO
ALTER TABLE centri_costo_ripa   ADD  CONSTRAINT cecr_ceco_fk FOREIGN KEY(codice_azienda, id_centro_costo)
REFERENCES centri_costo (codice_azienda, id_centro_costo)
;
ALTER TABLE centri_costo_ripa    ADD  CONSTRAINT cecr_azie_fk FOREIGN KEY(codice_azienda)
REFERENCES aziende (codice_azienda)
;
ALTER TABLE centri_costo_ripa   ADD  CONSTRAINT cecr_gper_fk FOREIGN KEY(codice_azienda, id_gestione_periodi)
REFERENCES gestione_periodi (codice_azienda, id_gestione_periodi) 
;
CREATE UNIQUE INDEX cecr_uq ON centri_costo_ripa
(
	codice_azienda ,	id_centro_costo, id_gestione_periodi, id_centro_costo_dest
)
;
ALTER TABLE  centri_costo_ripa   ADD  CONSTRAINT cecr_ceco_fk2 FOREIGN KEY(codice_azienda, id_centro_costo_dest)
REFERENCES  centri_costo(codice_azienda, id_centro_costo)
;
GO

CREATE TABLE centri_gestionali_ripa(
        codice_part varchar(20) NOT NULL,
        id_centro_gest_ripa numeric(12, 0) NOT NULL, -- sequenza
        id_centro_gest numeric(12, 0) NOT NULL,
		id_centro_gest_dest numeric(12, 0) NOT NULL,
		codice_azienda varchar(30) NOT NULL,
        id_gestione_periodi numeric (12, 0) NOT NULL,
        

        flag_validita char(1)  NOT NULL DEFAULT ('1'),
        percentuale numeric (8, 5) NULL,

        ute_ins varchar(30) NULL,
        data_ins datetime NULL,
        ute_upd varchar(30) NULL,
        data_upd datetime NULL,
 CONSTRAINT centri_gestionali_ripa_pk PRIMARY KEY CLUSTERED
(
        codice_part ASC,
        id_centro_gest_ripa ASC
) )
;
GO
ALTER TABLE centri_gestionali_ripa    ADD  CONSTRAINT cegr_prtz_fk FOREIGN KEY(codice_part)
REFERENCES partizioni (codice_part)
;
ALTER TABLE centri_gestionali_ripa   ADD  CONSTRAINT cegr_cege_fk FOREIGN KEY(codice_part, id_centro_gest)
REFERENCES centri_gestionali (codice_part, id_centro_gest)
;
ALTER TABLE centri_gestionali_ripa   ADD  CONSTRAINT cegr_cege_fk2 FOREIGN KEY(codice_part, id_centro_gest_dest)
REFERENCES centri_gestionali (codice_part, id_centro_gest)
;

ALTER TABLE centri_gestionali_ripa    ADD  CONSTRAINT cegr_azie_fk FOREIGN KEY(codice_azienda)
REFERENCES aziende (codice_azienda)
;
ALTER TABLE centri_gestionali_ripa   ADD  CONSTRAINT cegr_gper_fk FOREIGN KEY(codice_azienda, id_gestione_periodi)
REFERENCES gestione_periodi (codice_azienda, id_gestione_periodi)
;

CREATE UNIQUE INDEX cegr_uq ON centri_gestionali_ripa
(
        codice_azienda , id_centro_gest, id_gestione_periodi, id_centro_gest_dest
)
;
GO
ALTER TABLE centri_attivita_ripa ADD  id_esercizio numeric(12,0);
ALTER TABLE centri_costo_ripa ADD  id_esercizio numeric(12,0);
ALTER TABLE centri_gestionali_ripa ADD  id_esercizio numeric(12,0);
GO

CREATE TABLE dbo.zz_periodi_budget(
	card_periodi integer not null,
	PeriodoNr integer not null,
	mese_dal integer not null,
	mese_al integer not null
 CONSTRAINT zz_periodi_budget_pk PRIMARY KEY CLUSTERED 
(
	card_periodi,PeriodoNr
)
)
;
GO
insert into zz_periodi_budget values(1,1,1,12);
insert into zz_periodi_budget values(2,1,1,6);
insert into zz_periodi_budget values(2,2,7,12);
insert into zz_periodi_budget values(3,1,1,4);
insert into zz_periodi_budget values(3,2,5,8);
insert into zz_periodi_budget values(3,3,9,12);
insert into zz_periodi_budget values(4,1,1,3);
insert into zz_periodi_budget values(4,2,4,6);
insert into zz_periodi_budget values(4,3,7,9);
insert into zz_periodi_budget values(4,4,10,12);
insert into zz_periodi_budget values(6,1,1,2);
insert into zz_periodi_budget values(6,2,3,4);
insert into zz_periodi_budget values(6,3,5,6);
insert into zz_periodi_budget values(6,4,7,8);
insert into zz_periodi_budget values(6,5,9,10);
insert into zz_periodi_budget values(6,6,11,12);
insert into zz_periodi_budget values(12,1,1,1);
insert into zz_periodi_budget values(12,2,2,2);
insert into zz_periodi_budget values(12,3,3,3);
insert into zz_periodi_budget values(12,4,4,4);
insert into zz_periodi_budget values(12,5,5,5);
insert into zz_periodi_budget values(12,6,6,6);
insert into zz_periodi_budget values(12,7,7,7);
insert into zz_periodi_budget values(12,8,8,8);
insert into zz_periodi_budget values(12,9,9,9);
insert into zz_periodi_budget values(12,10,10,10);
insert into zz_periodi_budget values(12,11,11,11);
insert into zz_periodi_budget values(12,12,12,12);
GO
 
CREATE  VIEW albero_centri_costo   AS 

select c1.codice_azienda, c5.id_centro_costo as id ,5 as liv
, c1.id_centro_costo as c1_id
, c2.id_centro_costo as c2_id 
, c3.id_centro_costo as c3_id 
, c4.id_centro_costo as c4_id 
, c5.id_centro_costo as c5_id 
from dbo.centri_costo c1 
left join  dbo.centri_costo c2 on c2.id_centro_costo_parent = c1.id_centro_costo and c2.codice_azienda = c1.codice_azienda
left join  dbo.centri_costo c3 on c3.id_centro_costo_parent = c2.id_centro_costo and c3.codice_azienda = c2.codice_azienda
left join  dbo.centri_costo c4 on c4.id_centro_costo_parent = c3.id_centro_costo and c4.codice_azienda = c3.codice_azienda
left join  dbo.centri_costo c5 on c5.id_centro_costo_parent = c4.id_centro_costo and c5.codice_azienda = c4.codice_azienda
where c1.id_centro_costo_parent is null and c5.id_centro_costo is not null
union all
select c1.codice_azienda, c4.id_centro_costo as id ,4 as liv
, c1.id_centro_costo as c1_id
, c2.id_centro_costo as c2_id 
, c3.id_centro_costo as c3_id 
, c4.id_centro_costo as c4_id 
, null
from dbo.centri_costo c1 
left join  dbo.centri_costo c2 on c2.id_centro_costo_parent = c1.id_centro_costo and c2.codice_azienda = c1.codice_azienda
left join  dbo.centri_costo c3 on c3.id_centro_costo_parent = c2.id_centro_costo and c3.codice_azienda = c2.codice_azienda
left join  dbo.centri_costo c4 on c4.id_centro_costo_parent = c3.id_centro_costo and c4.codice_azienda = c3.codice_azienda
where c1.id_centro_costo_parent is null and c4.id_centro_costo is not null
union all
select c1.codice_azienda, c3.id_centro_costo as id ,3 as liv
, c1.id_centro_costo as c1_id
, c2.id_centro_costo as c2_id 
, c3.id_centro_costo as c3_id 
, null
, null
from dbo.centri_costo c1 
left join  dbo.centri_costo c2 on c2.id_centro_costo_parent = c1.id_centro_costo and c2.codice_azienda = c1.codice_azienda
left join  dbo.centri_costo c3 on c3.id_centro_costo_parent = c2.id_centro_costo and c3.codice_azienda = c2.codice_azienda
where c1.id_centro_costo_parent is null and c3.id_centro_costo is not null
union  all
select c1.codice_azienda, c2.id_centro_costo as id ,2 as liv
, c1.id_centro_costo as c1_id
, c2.id_centro_costo as c2_id 
, null
, null
, null
from dbo.centri_costo c1 
left join  dbo.centri_costo c2 on c2.id_centro_costo_parent = c1.id_centro_costo and c2.codice_azienda = c1.codice_azienda
where c1.id_centro_costo_parent is null and c2.id_centro_costo is not null
union all
select c1.codice_azienda, c1.id_centro_costo as id ,1 as liv
, c1.id_centro_costo as c1_id
, null
, null
, null
, null
from dbo.centri_costo c1 
where c1.id_centro_costo_parent is null and c1.id_centro_costo is not null
;
GO

CREATE  VIEW albero_centri_attivita AS 
-- select * from centri_attivita --centri_costo--centri_gestionali;
	
with TT as (
select 
c1.codice_azienda
,c1.id_centro_attivita as c1_id
,c2.id_centro_attivita as c2_id
,c3.id_centro_attivita as c3_id
,c4.id_centro_attivita as c4_id
,c5.id_centro_attivita as c5_id
from dbo.centri_attivita c1 
left join dbo.centri_attivita c2 on c2.id_centro_attivita_parent = c1.id_centro_attivita and c2.codice_azienda = c1.codice_azienda
left join dbo.centri_attivita c3 on c3.id_centro_attivita_parent = c2.id_centro_attivita and c3.codice_azienda = c2.codice_azienda
left join dbo.centri_attivita c4 on c4.id_centro_attivita_parent = c3.id_centro_attivita and c4.codice_azienda = c3.codice_azienda
left join dbo.centri_attivita c5 on c5.id_centro_attivita_parent = c4.id_centro_attivita and c5.codice_azienda = c4.codice_azienda
where c1.id_centro_attivita_parent is null
)
select TT.codice_azienda,c5_id as id ,5 as liv
, c1_id
, c2_id
, c3_id
, c4_id
, c5_id
from TT where c5_id is not null
union 
select TT.codice_azienda,c4_id as id ,4 as liv
, c1_id
, c2_id
, c3_id
, c4_id
,null as c5_id
from TT where c4_id is not null
union 
select TT.codice_azienda,c3_id as id ,3 as liv
, c1_id
, c2_id
, c3_id
,null as c4_id
,null as c5_id
from TT where c3_id is not null
union 
select TT.codice_azienda,c2_id as id ,2 as liv
, c1_id
, c2_id
,null as c3_id
,null as c4_id
,null as c5_id
from TT  where c2_id is not null
union 
select TT.codice_azienda,c1_id as id ,1 as liv
, c1_id
,null as c2_id
,null as c3_id
,null as c4_id
,null as c5_id
from TT  where c1_id is not null;

;
GO

CREATE  VIEW albero_centri_gestionali  AS 
-- select * from centri_attivita --centri_costo--centri_gestionali;
	
with TT as (
select 
c1.codice_part
,c1.id_centro_gest as c1_id
,c2.id_centro_gest as c2_id
,c3.id_centro_gest as c3_id
,c4.id_centro_gest as c4_id
,c5.id_centro_gest as c5_id
from dbo.centri_gestionali c1 
left join dbo.centri_gestionali c2 on c2.id_centro_gest_parent = c1.id_centro_gest and c2.codice_part = c1.codice_part
left join dbo.centri_gestionali c3 on c3.id_centro_gest_parent = c2.id_centro_gest and c3.codice_part = c2.codice_part
left join dbo.centri_gestionali c4 on c4.id_centro_gest_parent = c3.id_centro_gest and c4.codice_part = c3.codice_part
left join dbo.centri_gestionali c5 on c5.id_centro_gest_parent = c4.id_centro_gest and c5.codice_part = c4.codice_part
where c1.id_centro_gest_parent is null
)
select TT.codice_part,c5_id as id ,5 as liv
, c1_id
, c2_id
, c3_id
, c4_id
, c5_id
from TT where c5_id is not null
union
select TT.codice_part,c4_id as id ,4 as liv
, c1_id
, c2_id
, c3_id
, c4_id
,null as c5_id
from TT where c4_id is not null
union
select TT.codice_part,c3_id as id ,3 as liv
, c1_id
, c2_id
, c3_id
,null as c4_id
,null as c5_id
from TT where c3_id is not null
union
select TT.codice_part,c2_id as id ,2 as liv
, c1_id
, c2_id
,null as c3_id
,null as c4_id
,null as c5_id
from TT  where c2_id is not null
union
select TT.codice_part,c1_id as id ,1 as liv
, c1_id
,null as c2_id
,null as c3_id
,null as c4_id
,null as c5_id
from TT  where c1_id is not null;

;
GO
 
CREATE vIEW albero_conti      AS 

with TT as (
select 
c1.id_pdc
,c1.codice_template_fiscale
,c1.codice_part
,c1.id_conto as c1_id
,c2.id_conto as c2_id
,c3.id_conto as c3_id
,c4.id_conto as c4_id
,c5.id_conto as c5_id
from dbo.conti c1 
left join dbo.conti c2 on c2.id_conto_parent = c1.id_conto and c2.id_pdc = c1.id_pdc
left join dbo.conti c3 on c3.id_conto_parent = c2.id_conto and c3.id_pdc = c2.id_pdc
left join dbo.conti c4 on c4.id_conto_parent = c3.id_conto and c4.id_pdc = c3.id_pdc
left join dbo.conti c5 on c5.id_conto_parent = c4.id_conto and c5.id_pdc = c4.id_pdc
where  c1.id_conto_parent is null
)
select TT.id_pdc,c5_id as id ,5 as liv, codice_template_fiscale,codice_part, c1_id, c2_id, c3_id, c4_id, c5_id
from TT where c5_id is not null
union
select TT.id_pdc,c4_id as id ,4 as liv, codice_template_fiscale,codice_part, c1_id, c2_id, c3_id, c4_id, null 
from TT where c4_id is not null
union
select TT.id_pdc,c3_id as id ,3 as liv, codice_template_fiscale,codice_part , c1_id , c2_id , c3_id ,null ,null 
from TT where c3_id is not null
union
select TT.id_pdc,c2_id as id ,2 as liv, codice_template_fiscale,codice_part , c1_id , c2_id , null ,null ,null 
from TT  where c2_id is not null
union
select TT.id_pdc,c1_id as id ,1 as liv, codice_template_fiscale,codice_part , c1_id , null , null ,null ,null
from TT  where c1_id is not null;

;
GO

CREATE  VIEW ctrlbudget_analitica AS 
with BA as (
	select
--ROW_NUMBER() OVER(ORDER BY (SELECT NULL)) AS RN
 ra.id_reg_analitica
, s.tree_path
, s.id_sottoconto
, 'CO' as tipoBU
, ra.codice_azienda
, ra.codice_part
, ra.id_evento
, ra.prog_riclass1
, ra.id_centro_riclass1
, ra.prog_riclass2
, ra.id_centro_riclass2
, ra.id_centro_gest
, ra.id_centro_costo
, ra.id_divisione
, coalesce(c.data_comp_a, d.data_comp_a, d.data_reg, ra.data_rif) as  data_comp_a
, coalesce(c.data_comp_da, d.data_comp_da, d.data_reg, ra.data_rif) as  data_comp_da
,ra.id_centro_attivita
,ra.id_pdc
,ra.importo
,ra.segno
,s.id_conto
,s.codice as codice_sottoconto
,ra.codice_template_fiscale
--, ra.*,'##', rd.*,'###', d.*,'####', c.* 
from reg_analitica ra
left join righe_documento rd  
		  on  ra.codice_azienda=rd.codice_azienda
	      and ra.id_documento=rd.id_documento
	      and ra.id_riga_documento=rd.id_riga_documento
		  and ra.id_reg_analitica_rettificata is null
left join documenti d
		  on  d.codice_azienda=rd.codice_azienda
	      and d.id_documento=rd.id_documento 
left join competenze c
		  on     c.codice_azienda=rd.codice_azienda
			 and c.id_documento=rd.id_documento
			 and c.id_competenza=rd.id_competenza
left join sottoconti s  
		  on ra.codice_part=s.codice_part
			 and ra.id_sottoconto=s.id_sottoconto
)

, AA as (
-- TODO si assume che un budget non sia mai fatto a periodi misti, per cui trovando
-- riempiti solo alcuni periodi si può desumere quali mesi devono andare a riempire

select 
be.id_budget_esercizio
, s.tree_path
, s.id_sottoconto
, 'BU' as tipoBU
, be.codice_azienda
, be.codice_part
, be.id_evento
, be.prog_riclass1
, be.id_centro_riclass1
, be.prog_riclass2
, be.id_centro_riclass2
, be.id_centro_gest
, be.id_centro_costo
, be.id_divisione 
, be.id_centro_attivita
, be.id_pdc
, s.segno
, s.id_conto
, s.codice as codicesottoconto
, case when Periodo_1 is null then 0 else 1 end 
+ case when Periodo_2 is null then 0 else 1 end 
+ case when Periodo_3 is null then 0 else 1 end 
+ case when Periodo_4 is null then 0 else 1 end 
+ case when Periodo_5 is null then 0 else 1 end 
+ case when Periodo_6 is null then 0 else 1 end 
+ case when Periodo_7 is null then 0 else 1 end 
+ case when Periodo_8 is null then 0 else 1 end 
+ case when Periodo_9 is null then 0 else 1 end 
+ case when Periodo_10 is null then 0 else 1 end 
+ case when Periodo_11 is null then 0 else 1 end 
+ case when Periodo_12 is null then 0 else 1 end as card_periodi
,Periodo_1 
,Periodo_2 
,Periodo_3 
,Periodo_4 
,Periodo_5 
,Periodo_6 
,Periodo_7 
,Periodo_8 
,Periodo_9 
,Periodo_10
,Periodo_11
,Periodo_12
, e.anno
,be.codice_template_fiscale
from budget_esercizio be
left join sottoconti s 
	on be.codice_part=s.codice_part and be.id_sottoconto=s.id_sottoconto
left join esercizi e 
	on be.id_esercizio_budget = e.id_esercizio and be.codice_azienda = e.codice_azienda and be.id_divisione = e.id_divisione

) , bb as (select aa.* , zz.PeriodoNr,zz.mese_dal,zz.mese_al,  CONVERT(datetime, convert(varchar ,anno) + '-01-01') as capodanno 
from aa
inner join zz_periodi_budget zz on aa.card_periodi = zz.card_periodi 
), cc as (
          select *, Periodo_1   as importo from bb where PeriodoNr =1
union all select *, Periodo_2   as importo from bb where PeriodoNr =2
union all select *, Periodo_3   as importo from bb where PeriodoNr =3
union all select *, Periodo_4   as importo from bb where PeriodoNr =4
union all select *, Periodo_5   as importo from bb where PeriodoNr =5
union all select *, Periodo_6   as importo from bb where PeriodoNr =6
union all select *, Periodo_7   as importo from bb where PeriodoNr =7
union all select *, Periodo_8   as importo from bb where PeriodoNr =8
union all select *, Periodo_9   as importo from bb where PeriodoNr =9
union all select *, Periodo_10   as importo from bb where PeriodoNr =10
union all select *, Periodo_11   as importo from bb where PeriodoNr =11
union all select *, Periodo_12   as importo from bb where PeriodoNr =12
), dd as(

select
 ba.id_reg_analitica
,ba.tree_path
,ba.id_sottoconto
,ba.tipoBU
,ba.codice_azienda
,ba.codice_part
,ba.id_evento
,ba.prog_riclass1
,ba.id_centro_riclass1
,ba.prog_riclass2
,ba.id_centro_riclass2
,ba.id_centro_gest
,ba.id_centro_costo
,ba.id_divisione
,ba.data_comp_a
,ba.data_comp_da
,ba.id_centro_attivita
,ba.id_pdc
,ba.importo
,ba.segno
,ba.id_conto
,ba.codice_sottoconto
,ba.codice_template_fiscale
from ba
union all
select 
 cc.id_budget_esercizio
,cc.tree_path
,cc.id_sottoconto
,cc.tipoBU
,cc.codice_azienda
,cc.codice_part
,cc.id_evento
,cc.prog_riclass1
,cc.id_centro_riclass1
,cc.prog_riclass2
,cc.id_centro_riclass2
,cc.id_centro_gest
,cc.id_centro_costo
,cc.id_divisione
,DATEADD(month, cc.mese_al , capodanno)-1 AS data_comp_a
,DATEADD(month, cc.mese_dal -1, capodanno) AS data_comp_da
,cc.id_centro_attivita
,cc.id_pdc
,cc.importo
, 1 as segno -- assunzione TODO capire meglio il segno da mettere
,cc.id_conto
,cc.codicesottoconto
,cc.codice_template_fiscale
from cc

)
select 
ROW_NUMBER() OVER(ORDER BY (SELECT NULL)) AS RN
,dd.* from dd;

GO

CREATE TABLE stampe_ctrlbudget(
	codice_azienda varchar(30) NOT NULL,
	id_sb numeric(12, 0) NOT NULL,
	id_divisione numeric(12, 0) NULL,
	id_riclass numeric(12, 0) NULL,
	id_sb_parent numeric(12, 0) NULL,
	id_esercizio numeric(4, 0) NULL,
	data_da datetime NULL,
	data_a datetime NULL,
	descrizione varchar(240) NULL,
	tipo varchar(1) NOT NULL,
	tipo_layout varchar(3) NULL,
	periodo_confronto numeric(1, 0) NULL,
	flag_ctrlbudget char(1) NOT NULL,
	flag_mostra_sottoconti char(1) NOT NULL,
	flag_ec char(1) NOT NULL,
	flag_definitivo char(1) NOT NULL,
	codice_part varchar(20) NULL,
	codice_template_fiscale varchar(20) NULL,
	id_pdc numeric(12, 0) NULL,
	id_centro_gest numeric(12, 0) NULL,
	flag_mostra_cli_for char(1) NOT NULL,
	flag_ctrlbudget_statico char(1) NOT NULL,
	risultato_esercizio numeric(16, 2) NULL,
	keys_centri_gest_sel varchar(240) NULL,
	keys_centri_att_sel varchar(240) NULL,
	keys_centri_costo_sel varchar(240) NULL,
	keys_centri_eventi_sel varchar(240) NULL,
	keys_centri_riclass_1_sel varchar(240) NULL,
	keys_centri_riclass_2_sel varchar(240) NULL,
	flag_ammortamenti char(1) NOT NULL,
	flag_stampa_totali_tipo_mastro char(1) NOT NULL,
	id_esercizio_ec numeric(4, 0) NULL,
	flag_saldi_positivi char(1) NOT NULL,
	codice_tassonomia varchar(50) NULL,
	flag_nascondi_conti_non_movimentati char(1) NOT NULL,
	flag_escludi_aperture char(1) NOT NULL,
	id_centro_costo numeric(12, 0) NULL,
	id_evento numeric(12, 0) NULL,
	id_centro_attivita numeric(12, 0) NULL,
	flag_raggruppa_analitica char(1) NOT NULL,
	flag_esponi_aperture char(1) NOT NULL,
	nome_modello varchar(30) NULL,
	nome_cubo varchar(40) NULL,
	nome_utente varchar(250) NOT NULL,
 CONSTRAINT stcb_pk PRIMARY KEY CLUSTERED 
(
	codice_azienda ASC,
	id_sb ASC
)
);
GO

ALTER TABLE stampe_ctrlbudget ADD  DEFAULT ('0') FOR flag_mostra_cli_for;
ALTER TABLE stampe_ctrlbudget ADD  DEFAULT ('0') FOR flag_ctrlbudget_statico;
ALTER TABLE stampe_ctrlbudget ADD  DEFAULT ('0') FOR flag_ammortamenti;
ALTER TABLE stampe_ctrlbudget ADD  DEFAULT ('0') FOR flag_stampa_totali_tipo_mastro;
ALTER TABLE stampe_ctrlbudget ADD  DEFAULT ('0') FOR flag_saldi_positivi;
ALTER TABLE stampe_ctrlbudget ADD  DEFAULT ('0') FOR flag_nascondi_conti_non_movimentati;
ALTER TABLE stampe_ctrlbudget ADD  DEFAULT ('0') FOR flag_escludi_aperture;
ALTER TABLE stampe_ctrlbudget ADD  DEFAULT ('0') FOR flag_raggruppa_analitica;
ALTER TABLE stampe_ctrlbudget ADD  DEFAULT ('0') FOR flag_esponi_aperture;
ALTER TABLE stampe_ctrlbudget ADD  DEFAULT ('') FOR nome_utente;
GO
ALTER TABLE stampe_ctrlbudget  WITH CHECK ADD  CONSTRAINT stcb_azie_fk FOREIGN KEY(codice_azienda) REFERENCES aziende (codice_azienda);

ALTER TABLE stampe_ctrlbudget  WITH CHECK ADD  CONSTRAINT stcb_ceat_fk FOREIGN KEY(codice_azienda, id_centro_attivita) REFERENCES centri_attivita (codice_azienda, id_centro_attivita);
ALTER TABLE stampe_ctrlbudget  WITH CHECK ADD  CONSTRAINT stcb_ceco_fk FOREIGN KEY(codice_azienda, id_centro_costo) REFERENCES centri_costo (codice_azienda, id_centro_costo);
ALTER TABLE stampe_ctrlbudget  WITH CHECK ADD  CONSTRAINT stcb_cege_fk FOREIGN KEY(codice_part, id_centro_gest) REFERENCES centri_gestionali (codice_part, id_centro_gest);
ALTER TABLE stampe_ctrlbudget  WITH CHECK ADD  CONSTRAINT stcb_cets_fk FOREIGN KEY(codice_tassonomia) REFERENCES cee_tassonomie (codice_tassonomia);
ALTER TABLE stampe_ctrlbudget  WITH CHECK ADD  CONSTRAINT stcb_cubo_fk FOREIGN KEY(codice_azienda, nome_modello, nome_cubo) REFERENCES olap_cubi (codice_azienda, nome_modello, nome_cubo);
ALTER TABLE stampe_ctrlbudget  WITH CHECK ADD  CONSTRAINT stcb_divi_fk FOREIGN KEY(codice_azienda, id_divisione) REFERENCES divisioni (codice_azienda, id_divisione);
ALTER TABLE stampe_ctrlbudget  WITH CHECK ADD  CONSTRAINT stcb_eser_ec_fk FOREIGN KEY(codice_azienda, id_divisione, id_esercizio_ec) REFERENCES esercizi (codice_azienda, id_divisione, id_esercizio);
ALTER TABLE stampe_ctrlbudget  WITH CHECK ADD  CONSTRAINT stcb_eser_fk FOREIGN KEY(codice_azienda, id_divisione, id_esercizio) REFERENCES esercizi (codice_azienda, id_divisione, id_esercizio);
ALTER TABLE stampe_ctrlbudget  WITH CHECK ADD  CONSTRAINT stcb_even_fk FOREIGN KEY(codice_azienda, id_evento) REFERENCES eventi (codice_azienda, id_evento);
ALTER TABLE stampe_ctrlbudget  WITH CHECK ADD  CONSTRAINT stcb_modl_fk FOREIGN KEY(codice_azienda, nome_modello) REFERENCES olap_modelli (codice_azienda, nome_modello);
ALTER TABLE stampe_ctrlbudget  WITH CHECK ADD  CONSTRAINT stcb_part_fk FOREIGN KEY(codice_part) REFERENCES partizioni (codice_part);
ALTER TABLE stampe_ctrlbudget  WITH CHECK ADD  CONSTRAINT stcb_pdc_fk FOREIGN KEY(codice_part, codice_template_fiscale, id_pdc) REFERENCES pdc (codice_part, codice_template_fiscale, id_pdc);
ALTER TABLE stampe_ctrlbudget  WITH CHECK ADD  CONSTRAINT stcb_ricl_fk FOREIGN KEY(codice_part, codice_template_fiscale, id_pdc, id_riclass) REFERENCES riclass (codice_part, codice_template_fiscale, id_pdc, id_riclass)
ON DELETE CASCADE;
GO

CREATE TABLE stampe_ctrlbudget_aziende(
	codice_azienda varchar(30) NOT NULL,
	id_sb numeric(12, 0) NOT NULL,
	codice_azienda_sel varchar(30) NOT NULL,
 CONSTRAINT scba_pk PRIMARY KEY CLUSTERED 
(
	codice_azienda ASC,
	id_sb ASC,
	codice_azienda_sel ASC
)
);
GO
ALTER TABLE stampe_ctrlbudget_aziende  WITH CHECK ADD  CONSTRAINT scba_azie_sel_fk FOREIGN KEY(codice_azienda_sel) REFERENCES aziende (codice_azienda)
ON DELETE CASCADE;

ALTER TABLE stampe_ctrlbudget_aziende  WITH CHECK ADD  CONSTRAINT scba_stcb_fk FOREIGN KEY(codice_azienda, id_sb) REFERENCES stampe_ctrlbudget (codice_azienda, id_sb)
ON DELETE CASCADE;
GO

CREATE TABLE stampe_ctrlbudget_divisioni(
	codice_azienda varchar(30) NOT NULL,
	id_sb numeric(12, 0) NOT NULL,
	id_divisione numeric(12, 0) NOT NULL,
 CONSTRAINT scbd_pk PRIMARY KEY CLUSTERED 
(
	codice_azienda ASC,
	id_sb ASC,
	id_divisione ASC
)
);
GO
ALTER TABLE stampe_ctrlbudget_divisioni  WITH CHECK ADD  CONSTRAINT scbd_divi_fk FOREIGN KEY(codice_azienda, id_divisione) REFERENCES divisioni (codice_azienda, id_divisione);
ALTER TABLE stampe_ctrlbudget_divisioni  WITH CHECK ADD  CONSTRAINT scbd_stcb_fk FOREIGN KEY(codice_azienda, id_sb) REFERENCES stampe_ctrlbudget (codice_azienda, id_sb)
ON DELETE CASCADE;
GO

CREATE TABLE stampe_ctrlbudget_righe(
	codice_azienda varchar(30) NOT NULL,
	id_sb numeric(12, 0) NOT NULL,
	tree_path varchar(240) NOT NULL,
	tipo_ctrl varchar(6) NOT NULL,
	tree_path_parent varchar(240) NULL,
	proxy_key varchar(240) NULL,
	tipo_mastro varchar(3) NULL,
	codice varchar(30) NOT NULL,
	descrizione varchar(240) NULL,
	livello numeric(2, 0) NOT NULL,
	segno numeric(1, 0) NOT NULL,
	dare_1 numeric(16, 2) NOT NULL,
	avere_1 numeric(16, 2) NOT NULL,
	saldo_1 numeric(16, 2) NOT NULL,
	dare_2 numeric(16, 2) NOT NULL,
	avere_2 numeric(16, 2) NOT NULL,
	saldo_2 numeric(16, 2) NOT NULL,
	dare_3 numeric(16, 2) NOT NULL,
	avere_3 numeric(16, 2) NOT NULL,
	saldo_3 numeric(16, 2) NOT NULL,
	flag_sottoconto char(1) NOT NULL,
	flag_sottoconto_normale char(1) NOT NULL,
	flag_conto char(1) NOT NULL,
	flag_non_ricl_per_segno char(1) NOT NULL,
	seq_order varchar(240) NOT NULL,
	flag_totale char(1) NOT NULL,
	flag_stampa_totali char(1) NOT NULL,
	flag_hide char(1) NOT NULL,
	flag_hide_codice char(1) NOT NULL,
	elenco_aggr varchar(240) NULL,
	conto_riclassificazione_negativa varchar(240) NULL,
	conto_riclassificazione_positiva varchar(240) NULL,
	flag_riclassificatore char(1) NOT NULL,
	tipo_visualizzazione varchar(10) NULL,
	codice_esteso varchar(240) NOT NULL,
	saldo_1_c numeric(16, 2) NOT NULL,
	saldo_1_ec numeric(16, 2) NOT NULL,
	dare_1_c numeric(16, 2) NOT NULL,
	dare_1_ec numeric(16, 2) NOT NULL,
	avere_1_c numeric(16, 2) NOT NULL,
	avere_1_ec numeric(16, 2) NOT NULL,
 CONSTRAINT scbr_pk PRIMARY KEY CLUSTERED 
(
	codice_azienda ASC,
	id_sb ASC,
	tree_path ASC,
	tipo_ctrl ASC
)
);
GO

ALTER TABLE stampe_ctrlbudget_righe ADD  DEFAULT ('0') FOR flag_sottoconto;
ALTER TABLE stampe_ctrlbudget_righe ADD  DEFAULT ('0') FOR flag_sottoconto_normale;
ALTER TABLE stampe_ctrlbudget_righe ADD  DEFAULT ('0') FOR flag_conto;
ALTER TABLE stampe_ctrlbudget_righe ADD  DEFAULT ('0') FOR flag_non_ricl_per_segno;
ALTER TABLE stampe_ctrlbudget_righe ADD  DEFAULT ('0') FOR flag_totale;
ALTER TABLE stampe_ctrlbudget_righe ADD  DEFAULT ('0') FOR flag_stampa_totali;
ALTER TABLE stampe_ctrlbudget_righe ADD  DEFAULT ('0') FOR flag_hide;
ALTER TABLE stampe_ctrlbudget_righe ADD  DEFAULT ('0') FOR flag_hide_codice;
ALTER TABLE stampe_ctrlbudget_righe ADD  DEFAULT ('0') FOR flag_riclassificatore;
ALTER TABLE stampe_ctrlbudget_righe ADD  DEFAULT ((0)) FOR saldo_1_c;
ALTER TABLE stampe_ctrlbudget_righe ADD  DEFAULT ((0)) FOR saldo_1_ec;
ALTER TABLE stampe_ctrlbudget_righe ADD  DEFAULT ((0)) FOR dare_1_c;
ALTER TABLE stampe_ctrlbudget_righe ADD  DEFAULT ((0)) FOR dare_1_ec;
ALTER TABLE stampe_ctrlbudget_righe ADD  DEFAULT ((0)) FOR avere_1_c;
ALTER TABLE stampe_ctrlbudget_righe ADD  DEFAULT ((0)) FOR avere_1_ec;
ALTER TABLE stampe_ctrlbudget_righe  WITH CHECK ADD  CONSTRAINT scbr_scbr_fk FOREIGN KEY(codice_azienda, id_sb, tree_path_parent, tipo_ctrl) REFERENCES stampe_ctrlbudget_righe (codice_azienda, id_sb, tree_path, tipo_ctrl);
ALTER TABLE stampe_ctrlbudget_righe  WITH CHECK ADD  CONSTRAINT scbr_stcb_fk FOREIGN KEY(codice_azienda, id_sb) REFERENCES stampe_ctrlbudget (codice_azienda, id_sb)
ON DELETE CASCADE;
GO

CREATE TABLE stampe_ctrlbudget_val_mag(
	codice_azienda varchar(30) NOT NULL,
	id_sb numeric(12, 0) NOT NULL,
	codice_cat_comm varchar(30) NOT NULL,
	valore numeric(16, 2) NOT NULL,
 CONSTRAINT scbm_pk PRIMARY KEY CLUSTERED 
(
	codice_azienda ASC,
	id_sb ASC,
	codice_cat_comm ASC
)
);
GO
ALTER TABLE stampe_ctrlbudget_val_mag  WITH CHECK ADD  CONSTRAINT scbm_ctco_fk FOREIGN KEY(codice_azienda, codice_cat_comm) REFERENCES categorie_commerciali (codice_azienda, codice_cat_comm);
ALTER TABLE stampe_ctrlbudget_val_mag  WITH CHECK ADD  CONSTRAINT scbm_stcb_fk FOREIGN KEY(codice_azienda, id_sb) REFERENCES stampe_ctrlbudget (codice_azienda, id_sb)
ON DELETE CASCADE;
GO

CREATE TABLE dbo.stampe_ctrlbudget_cal(
	codice_azienda varchar(30) NOT NULL,
	id_sbc numeric(12, 0) NOT NULL,
	id_sb numeric(12, 0) NOT NULL,
	tree_path varchar(240) NOT NULL,
	tipo_CtrlBudget varchar(6) NOT NULL,
    codice_part varchar(20) NULL,
	codice_template_fiscale varchar(20) NULL,
	id_pdc numeric(12, 0) NULL,

    prog_riclass1 numeric(2, 0)  NULL,
	id_centro_riclass1 numeric(12, 0)  NULL,
	prog_riclass2 numeric(2, 0)  NULL,
	id_centro_riclass2 numeric(12, 0)  NULL,
	id_evento numeric(12, 0) NULL,
	id_centro_attivita numeric(12, 0) NULL,
	id_centro_costo numeric(12, 0) NULL,
	id_centro_gest numeric(12, 0) NULL,
    
	id_Sottoconto numeric(12, 0) NULL,
	id_Conto numeric(12, 0) NULL,
    id_Divisione numeric(12, 0) NULL,
	id_Esercizio_Budget numeric(4, 0) NULL,
	anno int NULL,
	mese int NULL,
    data_Riferimento datetime NULL,
	segno int NULL,
	importo numeric(16, 2)   NULL,
	importoCO numeric(16, 2)   NULL,
	importoBU numeric(16, 2)   NULL,
    delta numeric(16, 2)   NULL,
    tipo_mastro varchar(3) NULL,
 CONSTRAINT scbc_pk PRIMARY KEY CLUSTERED 
(
	codice_azienda ASC,
	id_sbc ASC
)
)
;
GO

ALTER TABLE dbo.stampe_ctrlbudget_cal  WITH CHECK ADD  CONSTRAINT scbc_stcb_fk FOREIGN KEY(codice_azienda, id_sb)
REFERENCES dbo.stampe_ctrlbudget (codice_azienda, id_sb)
ON DELETE CASCADE
;

ALTER TABLE dbo.stampe_ctrlbudget_cal  WITH CHECK ADD  CONSTRAINT scbc_even_fk FOREIGN KEY(codice_azienda, id_evento)
REFERENCES dbo.eventi (codice_azienda, id_evento)
;

ALTER TABLE dbo.stampe_ctrlbudget_cal  WITH CHECK ADD  CONSTRAINT scbc_ceri_fk1 FOREIGN KEY(codice_Part, prog_Riclass1,id_Centro_Riclass1)
REFERENCES dbo.centri_riclass (codice_Part,prog_Riclass, id_Centro_Riclass)
;

ALTER TABLE dbo.stampe_ctrlbudget_cal  WITH CHECK ADD  CONSTRAINT scbc_ceri_fk2 FOREIGN KEY(codice_Part, prog_Riclass2,id_Centro_Riclass2)
REFERENCES dbo.centri_riclass (codice_Part,prog_Riclass, id_Centro_Riclass)
;

ALTER TABLE dbo.stampe_ctrlbudget_cal  WITH CHECK ADD  CONSTRAINT scbc_cege_fk FOREIGN KEY(codice_Part, id_Centro_Gest)
REFERENCES dbo.centri_Gestionali (codice_Part, id_Centro_Gest)
;

ALTER TABLE dbo.stampe_ctrlbudget_cal  WITH CHECK ADD  CONSTRAINT scbc_ceco_fk FOREIGN KEY(codice_Azienda, id_centro_costo)
REFERENCES dbo.centri_costo (codice_Azienda, id_centro_costo)
;

ALTER TABLE dbo.stampe_ctrlbudget_cal  WITH CHECK ADD  CONSTRAINT scbc_ceat_fk FOREIGN KEY(codice_Azienda, id_Centro_Attivita)
REFERENCES dbo.centri_attivita (codice_Azienda, id_Centro_Attivita)
;

ALTER TABLE dbo.stampe_ctrlbudget_cal  WITH CHECK ADD  CONSTRAINT scbc_cnti_fk FOREIGN KEY(codice_Part, codice_Template_Fiscale,id_Pdc,id_Conto)
REFERENCES dbo.conti (codice_Part, codice_Template_Fiscale,id_Pdc,id_Conto)
;

ALTER TABLE dbo.stampe_ctrlbudget_cal  WITH CHECK ADD  CONSTRAINT scbc_soco_fk FOREIGN KEY(codice_Part, codice_Template_Fiscale,id_Pdc,id_Sottoconto)
REFERENCES dbo.sottoconti (codice_Part, codice_Template_Fiscale,id_Pdc,id_Sottoconto)
;

ALTER TABLE dbo.stampe_ctrlbudget_cal  WITH CHECK ADD  CONSTRAINT scbc_prtz_fk FOREIGN KEY(codice_Part)
REFERENCES dbo.partizioni (codice_Part)
;

ALTER TABLE dbo.stampe_ctrlbudget_cal  WITH CHECK ADD  CONSTRAINT scbc_divi_fk FOREIGN KEY(codice_Azienda,id_Divisione)
REFERENCES dbo.divisioni (codice_Azienda,id_Divisione)
;

ALTER TABLE dbo.stampe_ctrlbudget_cal  WITH CHECK ADD  CONSTRAINT scbc_esre_fk FOREIGN KEY(codice_Azienda,id_Divisione,id_Esercizio_Budget)
REFERENCES dbo.esercizi (codice_Azienda,id_Divisione,id_Esercizio)
;

ALTER TABLE dbo.stampe_ctrlbudget_cal  WITH CHECK ADD  CONSTRAINT scbc_azie_fk FOREIGN KEY(codice_Azienda)
REFERENCES dbo.Aziende (codice_Azienda)
;
GO

CREATE TYPE dbo.TpRigheAnalitiche_IDX AS TABLE(
	CodPart varchar(20) NULL,
	CodAzienda varchar(30) NOT NULL,
	Id_Anagrafica numeric(12, 0)  NULL,
	CodiceAnagrafica varchar(20) NULL,
	ragione_sociale varchar(240) NULL,
	CodiceFiscale varchar(16) NOT NULL,
	PartitaIVA varchar(30) NOT NULL,
	flag_ereditato int NULL,
	SedeEmissioneDoc varchar(20) NULL,
	data_registrazione datetime NOT NULL,
	data_doc varchar(102) NULL,
	num_doc varchar(30) NOT NULL,
	num_prot numeric(13, 1) NOT NULL,
	codice_tipo_doc varchar(10) NOT NULL,
	tipo_doc varchar(10) NOT NULL,
	id_condizione_pagamento numeric(12, 0) NULL,
	CondizioneIncasso varchar(60) NULL,
	id_sottoconto numeric(12, 0) NULL,
	Codice varchar(30) NULL,
	DesSottoconto varchar(120) NOT NULL,
	id_conto numeric(12, 0) NOT NULL,
	tipo_mastro varchar(3) NULL,
	CodiceCee varchar(30) NULL,
	DescrizioneCEE varchar(240) NULL,
	codice_tipo_sottoconto_anag varchar(6) NULL,
	num_riga numeric(10, 0) NOT NULL,
	Voce varchar(30) NOT NULL,
	DescrizioneRiga varchar(8000) NULL,
	DescrizioneArticolo varchar(8000) NOT NULL,
	Quantita numeric(18, 5) NULL,
	QuantitaScaglioni numeric(18, 5) NULL,
	Importo numeric(20, 4) NULL,
	data_comp_Inizio varchar(102) NULL,
	data_comp_Fine varchar(102) NULL,
	CodCentroGest varchar(20) NOT NULL,
	CentroGestionale varchar(120) NOT NULL,
	CodiceOrganizzazione varchar(30) NOT NULL,
	DesOrganizzazione varchar(240) NOT NULL,
	CodiceAttivita varchar(30) NOT NULL,
	DesAttivita varchar(120) NOT NULL,
	CodiceEventoProgetto varchar(20) NOT NULL,
	DesEventoProgetto varchar(240) NOT NULL,
	CodRic1 varchar(30) NOT NULL,
	DesRic1 varchar(120) NOT NULL,
	CodRic2 varchar(30) NOT NULL,
	DesRic2 varchar(120) NOT NULL,
	ImportoGG numeric(29, 13) NULL,
	AnnoIniziocompetenze int NULL,
	AnnoFinecompetenze int NULL,
	data_comp_a datetime NULL,
	data_reg datetime NOT NULL,
	data_comp_da datetime NULL,
	cod_serv varchar(20) NOT NULL,
	descr_serv varchar(120) NOT NULL,
	---------------------------------------------
	id_reg_analitica numeric(12, 0)  NULL,
	tree_path varchar(240) NULL,
	--id_sottoconto numeric(12, 0) NULL,
	tipoBU varchar(2) NOT NULL,
	--codice_azienda varchar(30) NOT NULL,
	--codice_part varchar(20) NOT NULL,
	id_evento numeric(12, 0) NULL,
	prog_riclass1 numeric(2, 0) NULL,
	id_centro_riclass1 numeric(12, 0) NULL,
	prog_riclass2 numeric(2, 0) NULL,
	id_centro_riclass2 numeric(12, 0) NULL,
	id_centro_gest numeric(12, 0) NULL,
	id_centro_costo numeric(12, 0) NULL,
	id_divisione numeric(12, 0) NULL,
	--data_comp_a datetime NULL,
	--data_comp_da datetime NULL,
	id_centro_attivita numeric(12, 0) NULL,
	id_pdc numeric(12, 0) NULL,
	--importo numeric(16, 2) NULL,
	segno numeric(1, 0)  NULL,
	--id_conto numeric(12, 0) NULL,
	--codice_sottoconto varchar(30) NULL, e' CODICE
	codice_template_fiscale varchar(20) NULL
	--, pk0 INT NOT NULL IDENTITY(1,1)
	--, PRIMARY KEY CLUSTERED (pk0)
	--, INDEX IX_TpRigheAnalitiche1 NONCLUSTERED (data_comp_da,data_comp_a)
	--, INDEX IX_TpRigheAnalitiche2 NONCLUSTERED (Id_Anagrafica,CodPart)
)
;
GO

CREATE FUNCTION [dbo].[CtrlBudget_Analitica_BU] (@Anno varchar(4), @CodicePart varchar(10),@CodiceAzienda varchar(10),@InvertiSegno char(1)='N')
RETURNS @CtrlBudget_Analitica_BU TABLE 
(
	[id_reg_analitica] [numeric](12, 0)  NULL,
	[tree_path] [varchar](240) NULL,
	[id_sottoconto] [numeric](12, 0) NULL,
	[tipoBU] [varchar](2) NOT NULL,
	[codice_azienda] [varchar](30) NOT NULL,
	[codice_part] [varchar](20) NOT NULL,
	[id_evento] [numeric](12, 0) NULL,
	[prog_riclass1] [numeric](2, 0) NULL,
	[id_centro_riclass1] [numeric](12, 0) NULL,
	[prog_riclass2] [numeric](2, 0) NULL,
	[id_centro_riclass2] [numeric](12, 0) NULL,
	[id_centro_gest] [numeric](12, 0) NULL,
	[id_centro_costo] [numeric](12, 0) NULL,
	[id_divisione] [numeric](12, 0) NULL,
	[data_comp_a] [datetime] NULL,
	[data_comp_da] [datetime] NULL,
	[id_centro_attivita] [numeric](12, 0) NULL,
	[id_pdc] [numeric](12, 0) NULL,
	[importo] [numeric](16, 2) NULL,
	[segno] [numeric](1, 0)  NULL,
	[id_conto] [numeric](12, 0) NULL,
	[codice_sottoconto] [varchar](30) NULL,
	[codice_template_fiscale] [varchar](20) NULL
	,[RN] INT NOT NULL IDENTITY(1,1)
	, PRIMARY KEY CLUSTERED (rn)
)
AS 
-- Returns 
BEGIN

 -- @Inversione e' usato per invertire (quando vale 'S') il segno_contabile finale di tutti gli importi contabili (importo, importoGG e Importo_mese)
 -- rispetto alle regole con cui normalmente viene interpretato il segno contabile

  declare @Inversione int = 1;
  
  --CASE UPPER(@InvertiSegno)  when 'S' then -1  	else 1	    END ; -- IGNORATO


 with AA as (
-- TODO si assume che un budget non sia mai fatto a periodi misti, per cui trovando
-- riempiti solo alcuni periodi si può desumere quali mesi devono andare a riempire

select 
be.id_budget_esercizio
, s.tree_path
, s.id_sottoconto
, 'BU' as tipoBU
, be.codice_azienda
, be.codice_part
, be.id_evento
, be.prog_riclass1
, be.id_centro_riclass1
, be.prog_riclass2
, be.id_centro_riclass2
, be.id_centro_gest
, be.id_centro_costo
, be.id_divisione 
, be.id_centro_attivita
, be.id_pdc
, s.segno
, s.id_conto
, s.codice as codicesottoconto
, case when Periodo_1 is null then 0 else 1 end 
+ case when Periodo_2 is null then 0 else 1 end 
+ case when Periodo_3 is null then 0 else 1 end 
+ case when Periodo_4 is null then 0 else 1 end 
+ case when Periodo_5 is null then 0 else 1 end 
+ case when Periodo_6 is null then 0 else 1 end 
+ case when Periodo_7 is null then 0 else 1 end 
+ case when Periodo_8 is null then 0 else 1 end 
+ case when Periodo_9 is null then 0 else 1 end 
+ case when Periodo_10 is null then 0 else 1 end 
+ case when Periodo_11 is null then 0 else 1 end 
+ case when Periodo_12 is null then 0 else 1 end as card_periodi
,Periodo_1 
,Periodo_2 
,Periodo_3 
,Periodo_4 
,Periodo_5 
,Periodo_6 
,Periodo_7 
,Periodo_8 
,Periodo_9 
,Periodo_10
,Periodo_11
,Periodo_12
, e.anno
,be.codice_template_fiscale
from budget_esercizio be
left join sottoconti s 
	on be.codice_part=s.codice_part and be.id_sottoconto=s.id_sottoconto
left join esercizi e 
	on be.id_esercizio_budget = e.id_esercizio and be.codice_azienda = e.codice_azienda and be.id_divisione = e.id_divisione
where e.anno = @anno and be.codice_part = @CodicePart and be.codice_azienda = @CodiceAzienda
) , bb as (select aa.* , zz.PeriodoNr,zz.mese_dal,zz.mese_al,  CONVERT(datetime, convert(varchar ,anno) + '-01-01') as capodanno 
from aa
inner join zz_periodi_budget zz on aa.card_periodi = zz.card_periodi 
), cc as (
          select bb.*,
		  CASE 
         WHEN PeriodoNr =1 then Periodo_1
         WHEN PeriodoNr =2 then Periodo_2
		 WHEN PeriodoNr =3 then Periodo_3
		 WHEN PeriodoNr =4 then Periodo_4
		 WHEN PeriodoNr =5 then Periodo_5
		 WHEN PeriodoNr =6 then Periodo_6
		 WHEN PeriodoNr =7 then Periodo_7
		 WHEN PeriodoNr =8 then Periodo_8
		 WHEN PeriodoNr =9 then Periodo_9
		 WHEN PeriodoNr =10 then Periodo_10
		 WHEN PeriodoNr =11 then Periodo_11
		 WHEN PeriodoNr =12 then Periodo_12
          ELSE 0 
        END   as importo from bb 
)

 insert into @CtrlBudget_Analitica_BU (
id_reg_analitica,tree_path,id_sottoconto,tipoBU,codice_azienda,codice_part,id_evento,prog_riclass1,id_centro_riclass1,prog_riclass2,id_centro_riclass2,
id_centro_gest,id_centro_costo,id_divisione,data_comp_a,data_comp_da,id_centro_attivita,id_pdc,importo,segno,id_conto,codice_sottoconto,codice_template_fiscale
 )
select 
ROW_NUMBER() OVER(ORDER BY (SELECT NULL)) AS RN
,cc.tree_path
,cc.id_sottoconto
,cc.tipoBU
,cc.codice_azienda
,cc.codice_part
,cc.id_evento
,cc.prog_riclass1
,cc.id_centro_riclass1
,cc.prog_riclass2
,cc.id_centro_riclass2
,cc.id_centro_gest
,cc.id_centro_costo
,cc.id_divisione
,DATEADD(month, cc.mese_al , capodanno)-1 AS data_comp_a
,DATEADD(month, cc.mese_dal -1, capodanno) AS data_comp_da
,cc.id_centro_attivita
,cc.id_pdc
,cc.importo
, 1 * @Inversione as segno -- assunzione TODO capire meglio il segno da mettere
,cc.id_conto
,cc.codicesottoconto
,cc.codice_template_fiscale
from cc;


   RETURN
END


;
GO

CREATE FUNCTION [dbo].[CtrlBudget_Analitica_CO](@Anno varchar(4), @CodicePart varchar(10),@CodiceAzienda varchar(10),@InvertiSegno char(1)='N')
RETURNS @retRigheAnaliticheCR2M TABLE 
(
    -- Columns returned by the function
 	[CodPart] [varchar](20) NULL,
	[CodAzienda] [varchar](30) NOT NULL,
	[CodiceAnagrafica] [varchar](20) NULL,
	[Ragione_sociale] [varchar](240) NULL,
	[CodiceFiscale] [varchar](16) NOT NULL,
	[PartitaIVA] [varchar](30) NOT NULL,
	[Flag_ereditato] [int] NULL,
	[SedeEmissioneDoc] [varchar](20) NULL,
	[Data_registrazione] [datetime] NOT NULL,
	[Data_doc] [varchar](102) NULL,
	[Num_doc] [varchar](30) NOT NULL,
	[Num_prot] [numeric](13, 1) NOT NULL,
	[Codice_tipo_doc] [varchar](10) NOT NULL,
	[Tipo_doc] [varchar](10) NOT NULL,
	[id_condizione_pagamento] [numeric](12, 0) NULL,
	[CondizioneIncasso] [varchar](60) NULL,
	[Id_sottoconto] [numeric](12, 0) NULL,
	[Codice] [varchar](30) NULL,
	[DesSottoconto] [varchar](120) NOT NULL,
	[Id_conto] [numeric](12, 0) NOT NULL,
	[Tipo_mastro] [varchar](3) NULL,
	[CodiceCee] [varchar](30) NULL,
	[DescrizioneCEE] [varchar](240) NULL,
	[Codice_tipo_sottoconto_anag] [varchar](6) NULL,
	[Num_riga] [numeric](10, 0) NOT NULL,
	[Voce] [varchar](30) NOT NULL,
	[DescrizioneRiga] [varchar](8000) NULL,
	[DescrizioneArticolo] [varchar](8000) NOT NULL,
	[Quantita] [numeric](18,5) NULL,
	[QuantitaScaglioni] [numeric](18,5) NULL,
	[Importo] [numeric](20, 4) NULL,
	[Data_comp_Inizio] [varchar](102) NULL,
	[Data_comp_Fine] [varchar](102) NULL,
	[CodCentroGest] [varchar](20) NOT NULL,
	[CentroGestionale] [varchar](120) NOT NULL,
	[CodiceOrganizzazione] [varchar](30) NOT NULL,
	[DesOrganizzazione] [varchar](240) NOT NULL,
	[CodiceAttivita] [varchar](30) NOT NULL,
	[DesAttivita] [varchar](120) NOT NULL,
	[CodiceEventoProgetto] [varchar](20) NOT NULL,
	[DesEventoProgetto] [varchar](240) NOT NULL,
	[CodRic1] [varchar](30) NOT NULL,
	[DesRic1] [varchar](120) NOT NULL,
	[CodRic2] [varchar](30) NOT NULL,
	[DesRic2] [varchar](120) NOT NULL,
	[ImportoGG] [numeric](29, 13) NULL,
	[AnnoIniziocompetenze] [int] NULL,
	[AnnoFinecompetenze] [int] NULL,
	[Data_comp_a] [datetime] NULL,
	[Data_reg] [datetime] NOT NULL,
	[Data_comp_da] [datetime] NULL,
	[Cod_serv] [varchar](20) NOT NULL,
	[Descr_serv] [varchar](120) NOT NULL,
	[Data_da] [datetime] NULL,
	[Data_a] [datetime] NULL,
	[Mese_1] [int] NULL,
	[Mese_2] [int] NULL,
	[Mese_3] [int] NULL,
	[Mese_4] [int] NULL,
	[Mese_5] [int] NULL,
	[Mese_6] [int] NULL,
	[Mese_7] [int] NULL,
	[Mese_8] [int] NULL,
	[Mese_9] [int] NULL,
	[Mese_10] [int] NULL,
	[Mese_11] [int] NULL,
	[Mese_12] [int] NULL,
	[Importo_Mese] [money] NULL,
	[Anno] [varchar](4) NULL,
	
	[id_reg_analitica] [numeric](12, 0)  NULL,
	[tree_path] [varchar](240) NULL,
	--[id_sottoconto] [numeric](12, 0) NULL,
	[tipoBU] [varchar](2) NOT NULL,
	--[codice_azienda] [varchar](30) NOT NULL,
	--[codice_part] [varchar](20) NOT NULL,
	[id_evento] [numeric](12, 0) NULL,
	[prog_riclass1] [numeric](2, 0) NULL,
	[id_centro_riclass1] [numeric](12, 0) NULL,
	[prog_riclass2] [numeric](2, 0) NULL,
	[id_centro_riclass2] [numeric](12, 0) NULL,
	[id_centro_gest] [numeric](12, 0) NULL,
	[id_centro_costo] [numeric](12, 0) NULL,
	[id_divisione] [numeric](12, 0) NULL,
	--[data_comp_a] [datetime] NULL,
	--[data_comp_da] [datetime] NULL,
	[id_centro_attivita] [numeric](12, 0) NULL,
	[id_pdc] [numeric](12, 0) NULL,
	--[importo] [numeric](16, 2) NULL,
	[segno] [numeric](1, 0)  NULL,
	--[id_conto] [numeric](12, 0) NULL,
	--[codice_sottoconto] [varchar](30) NULL, e' CODICE
	[codice_template_fiscale] [varchar](20) NULL
	,[RN] INT NOT NULL IDENTITY(1,1)
	, PRIMARY KEY CLUSTERED (rn)
)
AS 
-- Returns 
BEGIN
 -- @Inversione e' usato per invertire (quando vale 'S') il segno_contabile finale di tutti gli importi contabili (importo, importoGG e Importo_mese)
 -- rispetto alle regole con cui normalmente viene interpretato il segno contabile

 declare @Inversione int = CASE UPPER(@InvertiSegno) 
							when 'S' then -1 
							else 1
						   END 

----------------------------------ANALITICA1-----------------------------------------------------------------------------------------
 declare @VarANALITICA1   TpRigheAnalitiche_IDX, 
         @VarAnalitica1_1 TpRigheAnalitiche_IDX,
		 @VarAnalitica1_2 TpRigheAnalitiche_IDX,
		 @VarAnalitica1_3 TpRigheAnalitiche_IDX,
		 @VarAnalitica1_4 TpRigheAnalitiche_IDX,
		 @VarAnalitica2   TpRigheAnalitiche_IDX,
		 @VarAnalitica2_1 TpRigheAnalitiche_IDX,
		 @VarAnalitica2_2 TpRigheAnalitiche_IDX,
		 @VarAnalitica11  TpRigheAnalitiche_IDX,
		 @VarAnalitica12  TpRigheAnalitiche_IDX,
		 @VarAnalitica13  TpRigheAnalitiche_IDX,
		 @VarAnalitica6   TpRigheAnalitiche_IDX
		
declare @VarPivotDate3 table(
  	 Data_da datetime
    ,Data_a  datetime
    ,Mese_1  int
	,Mese_2  int
	,Mese_3  int
	,Mese_4  int
	,Mese_5  int
	,Mese_6  int
	,Mese_7  int
	,Mese_8  int
	,Mese_9  int
	,Mese_10 int
	,Mese_11 int
	,Mese_12 int
 )
 declare @VarPivotDate4 table (
  	 Data_da datetime
    ,Data_a  datetime
    ,Mese_1  int
	,Mese_2  int
	,Mese_3  int
	,Mese_4  int
	,Mese_5  int
	,Mese_6  int
	,Mese_7  int
	,Mese_8  int
	,Mese_9  int
	,Mese_10 int
	,Mese_11 int
	,Mese_12 int
 )
 declare @VarPivotDate5 table (
  	 Data_da datetime
    ,Data_a  datetime
    ,Mese_1  int
	,Mese_2  int
	,Mese_3  int
	,Mese_4  int
	,Mese_5  int
	,Mese_6  int
	,Mese_7  int
	,Mese_8  int
	,Mese_9  int
	,Mese_10 int
	,Mese_11 int
	,Mese_12 int
 )
 
 declare @VarPivotdate table (
  	 Data_da datetime
    ,Data_a  datetime
    ,Mese_1  int
	,Mese_2  int
	,Mese_3  int
	,Mese_4  int
	,Mese_5  int
	,Mese_6  int
	,Mese_7  int
	,Mese_8  int
	,Mese_9  int
	,Mese_10 int
	,Mese_11 int
	,Mese_12 int
	,pk0 INT NOT NULL IDENTITY(1,1)
	, PRIMARY KEY CLUSTERED (pk0)
	, INDEX IX_VarPivotdate1 NONCLUSTERED (Data_da,Data_a)
 )

 declare @VarAnagrafica table (
	 codice_part   varchar (20) NOT NULL,
	 id_anagrafica   numeric (12, 0) NOT NULL,
	 codice   varchar (20) NOT NULL,
	 flag_piva_md   char (1) NOT NULL,
	 tipo_soggetto   char (1) NULL,
	 tipo_ente   char (1) NULL,
	 Cognome   varchar (60) NULL,
	 nome   varchar (60) NULL,
	 codice_nazionalita   varchar (20) NULL,
	 ragione_sociale   varchar (240) NULL,
	 denominazione   varchar (240) NULL,
	 partita_iva   varchar (30) NULL,
	 codice_fiscale   varchar (16) NULL,
	 codice_nazione   varchar (20) NULL,
	 provincia   varchar (60) NULL,
	 comune   varchar (120) NULL,
	 cap   varchar (10) NULL,
	 localita   varchar (120) NULL,
	 indirizzo   varchar (120) NULL,
	 email_fatturazione   varchar (120) NULL,
	 flag_ereditato   char (1) NOT NULL,
	 DataFineImpresa   date  NULL,
	 data_cessazione_servizi   date  NULL,
	 fine_iva   date  NULL,
	 DatiIdentificativi   varchar (240) NULL
   , PRIMARY KEY CLUSTERED  (id_anagrafica,codice_part)
 )

 
 insert into @VarAnagrafica (
     codice_part , id_anagrafica , codice , flag_piva_md , tipo_soggetto , tipo_ente , Cognome , nome , codice_nazionalita , ragione_sociale , denominazione , partita_iva ,
	 codice_fiscale , codice_nazione , provincia , comune , cap , localita , indirizzo , email_fatturazione , flag_ereditato , DataFineImpresa , data_cessazione_servizi  ,
	 fine_iva , DatiIdentificativi  
	 )
 select 
	codice_part , id_anagrafica , codice , flag_piva_md , tipo_soggetto , tipo_ente , Cognome , nome , codice_nazionalita , ragione_sociale , denominazione ,  partita_iva ,
	 codice_fiscale , codice_nazione , provincia , comune , cap , localita , indirizzo , email_fatturazione , flag_ereditato , DataFineImpresa , data_cessazione_servizi  ,
	 fine_iva , DatiIdentificativi  
 from VW_AnagraficheVrCorrente where codice_part= @codicePart;
 

 declare @codice_tassonomia varchar(50) = '';
 select @codice_tassonomia = codice_tassonomia  from [dbo].[cee_tassonomie] where data_inizio_validita=(select  max([data_inizio_validita]) from [dbo].[cee_tassonomie] );



--declare @Anno varchar(4)='2015'  
--declare @CodicePart varchar(10) ='41'
--declare @CodiceAzienda varchar(10)='00398958'
--declare @Sottoconto varchar(30)= '110.01.12'
--declare @Periodo varchar(1)= 't'
-- exec SP_RigheAnaliticheCR2M_RPT  '2016' ,'40' ,'00970012'
-- 
-- Nelle Join delle query seguenti, quando sulle tabelle in join non esiste l'anno e' stato impropriamente usata una join diretta con 
-- Id_esercizio (utilizzato come anno perche' di solito e tranne per pochissime ditte coincide).
-- Sarebbe piu' corretto inserire anche la tabella esercizio in join e poi usare anno per andare su esercizio e id_esercizio di esercizio per costruire le altre join)
------------------------------------------------------------------------------------- esposizione per mese-----------------------------------------------------------------------------------------

--print 'Analisi per Mese'
----------------------------------ANALITICA1-----------------------------------------------------------------------------------------
insert into  @VarANALITICA1
(	CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
)
	   select  documenti.codice_part as  CodPart
               ,documenti.codice_azienda as  CodAzienda
               ,VA.codice as  CodiceAnagrafica
               ,case when VA.ragione_sociale='' 
                     then case when VA.denominazione=''
						       then VA.Cognome+' '+VA.nome 
                               else VA.denominazione 
						   end
                     else VA.ragione_sociale 
			    end as  ragione_sociale
               ,isnull(VA.codice_fiscale,'') as  CodiceFiscale
               ,isnull(VA.partita_iva,'') as  PartitaIVA
               ,VA.flag_ereditato
               ,documenti.codice_sede as  SedeEmissioneDoc
               ,documenti.data_reg as  data_registrazione
               ,convert(varchar(102),documenti.data_doc,103) as  data_doc
               ,num_doc
               ,num_prot
               ,documenti.codice_tipo_doc
               ,documenti.codice_tipo_doc_az as  tipo_doc
 			   ,documenti.id_condizione_pagamento
			   ,condizioni_pagamento.descrizione as  CondizioneIncasso
               ,righe_documento.id_sottoconto 
               ,cast(sottoconti.codice as  varchar(30)) as  Codice
               ,sottoconti.descrizione as  DesSottoconto
               ,sottoconti.id_conto
               ,tipo_mastro
			   ,cee.codice_esteso as  CodiceCee
			   ,cee.descrizione as  DescrizioneCEE
               ,sottoconti.codice_tipo_sottoconto_anag  
               ,num_riga
               ,isnull((select articoli.codice_articolo from articoli 
			            where articoli.id_articolo= righe_documento.id_articolo and articoli.codice_azienda=righe_documento.codice_azienda),'') as  Voce
               ,righe_documento.descrizione as  DescrizioneRiga
               ,isnull(articoli.descrizione,'') as  DescrizioneArticolo
			   ,isnull(righe_documento.Qta,0) as  Quantita
			   ,isnull(righe_documento.Qta_scag,0) as  QuantitaScaglioni
               ,cast((case when tipi_doc_az.codice_tipo_doc  in ('ACQ','VEN') 
                           then tipi_doc_az.segno*-1
                           else case when tipo_mastro in ('1PA','3EC') then 1
                                     else  -1 
							    end 
					   end)
                *reg_analitica.importo as  money) as  Importo
               ,convert(varchar(102),coalesce(competenze.data_comp_da,documenti.data_reg),103) as  data_comp_Inizio
               ,convert(varchar(102),coalesce(competenze.data_comp_a,documenti.data_reg),103) as  data_comp_Fine
               ,coalesce(centri_gestionali_reg_analitica.codice,centri_gestionali_documenti.codice,'999') as  CodCentroGest
			   ,coalesce(centri_gestionali_reg_analitica.Descrizione,centri_gestionali_documenti.Descrizione,'DaDefinire') as  CentroGestionale
               ,coalesce(centri_costo_reg_analitica.codice,centri_costo_documenti.codice,'') as  CodiceOrganizzazione
			   ,coalesce(centri_costo_reg_analitica.Descrizione,centri_costo_documenti.Descrizione,'') as  DesOrganizzazione
               ,coalesce(centri_attivita_reg_analitica.codice,centri_attivita_documenti.codice,'') as  CodiceAttivita
			   ,coalesce(centri_attivita_reg_analitica.Descrizione, centri_attivita_documenti.Descrizione,'') as  DesAttivita
				                           
                -- Evento progetto
                ,isnull((select codice from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
                 and eventi.id_evento=reg_analitica.id_evento),'') as  CodiceEventoProgetto
                ,isnull((select Descrizione from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
                 and eventi.id_evento=reg_analitica.id_evento),'') as  DesEventoProgetto
      
                -- RIC1
                ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                 and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  CodRic1
                ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                 and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  DesRic1

                ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                 and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass2 and centri_riclass.prog_riclass=2),'') as  CodRic2
                ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                 and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass2 and centri_riclass.prog_riclass=2),'') as  DesRic2
                ,cast((case when tipi_doc_az.codice_tipo_doc  in ('ACQ','VEN') 
                            then tipi_doc_az.segno*-1
                            else case when tipo_mastro in ('1PA','3EC') then 1
                                      else  -1 
							     end
					    end)
                 *reg_analitica.importo/case isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1) when 0 
										  then 1 
										  else isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1)+1 
										end as  money)  as  ImportoGG
                ,YEAR(coalesce(competenze.data_comp_da,documenti.data_reg)) as  AnnoIniziocompetenze
                ,YEAR(coalesce(competenze.data_comp_a,documenti.data_reg)) as  AnnoFinecompetenze
                ,coalesce(competenze.data_comp_a,documenti.data_reg) as  data_comp_a
				,documenti.data_reg
				,coalesce(competenze.data_comp_da,documenti.data_reg) as  data_comp_da
                ,isnull(SE.codice,'')  as  cod_serv
				,isnull(se.descrizione,'')  as  descr_serv
				,reg_analitica.id_reg_analitica
				,sottoconti.tree_path
				,'CO'
				,reg_analitica.id_evento
				,reg_analitica.id_centro_riclass1
				,reg_analitica.prog_riclass1
				,reg_analitica.id_centro_riclass2
				,reg_analitica.prog_riclass2
				,coalesce(reg_analitica.id_centro_gest ,documenti.id_centro_gest,null)  
				,coalesce(reg_analitica.id_centro_costo ,documenti.id_centro_costo,null) --reg_analitica.id_centro_costo
				,coalesce(reg_analitica.id_divisione ,documenti.id_divisione,null) -- reg_analitica.id_divisione
				,coalesce(reg_analitica.id_centro_attivita ,documenti.id_centro_attivita,null) --reg_analitica.id_centro_attivita
				,coalesce(reg_analitica.id_pdc ,documenti.id_pdc,null) -- reg_analitica.id_pdc
				,reg_analitica.segno -- reg_analitica.segno
				,coalesce(reg_analitica.codice_template_fiscale ,documenti.codice_template_fiscale,null) -- reg_analitica.codice_template_fiscale
        -- into @VarAnalitica1
        from documenti 
		join righe_documento
		  on documenti.codice_part = @CodicePart 
			 and (documenti.codice_azienda=@CodiceAzienda or @CodiceAzienda='ALL') 
			 and documenti.anno=@Anno
			 and documenti.codice_tipo_doc<> 'INCPAG'
			 and documenti.codice_tipo_doc<> 'AA'
		     and documenti.codice_part=righe_documento.codice_part
			 and documenti.codice_azienda=righe_documento.codice_azienda
			 and documenti.id_documento=righe_documento.id_documento
			----
			 and righe_documento.flag_ctb='1'
--						and documenti.codice_part = @CodicePart
--			and documenti.codice_azienda=@CodiceAzienda
		left outer join reg_analitica
		  on reg_analitica.codice_azienda=righe_documento.codice_azienda
			 and reg_analitica.id_documento=righe_documento.id_documento
			 and reg_analitica.id_riga_documento=righe_documento.id_riga_documento
			 and reg_analitica.id_reg_analitica_rettificata is null 
		left outer join competenze
		  on competenze.codice_part=righe_documento.codice_part
			 and competenze.codice_azienda=righe_documento.codice_azienda
			 and competenze.id_documento=righe_documento.id_documento
			 and competenze.id_competenza=righe_documento.id_competenza
		left outer join ratei_risconti RR on rr.codice_azienda=competenze.codice_azienda and rr.id_competenza=competenze.id_competenza and rr.tipo in ('RIPA','RIAT') and rr.id_esercizio=@Anno
		left outer join ratei_risconti_rettifiche RRR on rr.codice_azienda=rrr.codice_azienda and rrr.id_ratei_risconti=rr.id_ratei_risconti and rrr.id_documento is null  and rrr.tipo='C' -- documenti senza rettifica generata 
		join sottoconti
		  on righe_documento.codice_part=sottoconti.codice_part
			 and sottoconti.id_sottoconto=righe_documento.id_sottoconto
		join conti	
		  on sottoconti.codice_part=conti.codice_part
			 and sottoconti.id_conto=conti.id_conto
	    left join cee_raccordo_sottoconti 
		  on sottoconti.[codice_part]=cee_raccordo_sottoconti.[codice_part] 
		     and sottoconti.[codice_template_fiscale]=cee_raccordo_sottoconti.[codice_template_fiscale]
	         and sottoconti.[id_pdc]=cee_raccordo_sottoconti.[id_pdc] 
			 and sottoconti.[id_sottoconto]=cee_raccordo_sottoconti.[id_sottoconto] 
			 and [codice_tassonomia]=(@codice_tassonomia )
	    left outer join cee 
		  on cee_raccordo_sottoconti.id_cee=cee.id_cee 
		     and cee.codice_tassonomia=cee_raccordo_sottoconti.codice_tassonomia
		left outer join @VarAnagrafica VA
		  on documenti.id_anagrafica=VA.id_anagrafica 
			 and documenti.codice_part=VA.codice_part
		left outer join articoli
		  on articoli.codice_azienda=righe_documento.codice_azienda
			 and articoli.id_articolo=righe_documento.id_articolo
		left outer join tipi_doc_az
		  on tipi_doc_az.codice_azienda=documenti.codice_azienda
			 and tipi_doc_az.codice_tipo_doc=documenti.codice_tipo_doc
			 and tipi_doc_az.codice_tipo_doc_az=documenti.codice_tipo_doc_az	
		left outer join servizi SE 
		  on SE.codice_part=articoli.codice_part and se.id_servizio=articoli.id_servizio
	    left outer join condizioni_pagamento
		  on condizioni_pagamento.codice_azienda=documenti.codice_azienda
			and condizioni_pagamento.id_condizione_pagamento=documenti.id_condizione_pagamento
		left outer join centri_attivita as  centri_attivita_reg_analitica 
		  on centri_attivita_reg_analitica.codice_azienda=reg_analitica.codice_azienda 
			 and centri_attivita_reg_analitica.id_centro_attivita=reg_analitica.id_centro_attivita
		left outer join centri_attivita as  centri_attivita_documenti 
		  on centri_attivita_documenti.codice_azienda=documenti.codice_azienda 
			 and centri_attivita_documenti.id_centro_attivita=documenti.id_centro_attivita
		left outer join centri_gestionali as  centri_gestionali_reg_analitica 
		  on centri_gestionali_reg_analitica.codice_part=reg_analitica.codice_part 
			 and centri_gestionali_reg_analitica.id_centro_gest=reg_analitica.id_centro_gest
		left outer join centri_gestionali as  centri_gestionali_documenti 
		  on centri_gestionali_documenti.codice_part=documenti.codice_part 
			 and centri_gestionali_documenti.id_centro_gest=documenti.id_centro_gest
		left outer join centri_costo as  centri_costo_reg_analitica 
		  on centri_costo_reg_analitica.codice_azienda=reg_analitica.codice_azienda
			 and centri_costo_reg_analitica.id_centro_costo=reg_analitica.id_centro_costo
		left outer join centri_costo as  centri_costo_documenti 
		  on centri_costo_documenti.codice_azienda=documenti.codice_azienda
			 and centri_costo_documenti.id_centro_costo=documenti.id_centro_costo
	-- considero solo i ricavi e le righe che contabilizzano
		option(recompile)

insert into  @VarAnalitica1_1
(	CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
)
------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- documenti Ven e Acq che hanno la reg contabile ma non le righe, dovuti a registrazioni manuali o a plus-minus valenze

	   select  documenti.codice_part as  CodPart
              ,documenti.codice_azienda as  CodAzienda
              ,VA.codice as  CodiceAnagrafica
              ,case when VA.ragione_sociale='' 
                    then 
					     case when VA.denominazione='' 
					          then VA.Cognome+' '+VA.nome 
                              else VA.denominazione 
					     end
                    else VA.ragione_sociale 
					end as  ragione_sociale
               ,isnull(VA.codice_fiscale,'') as  CodiceFiscale
               ,isnull(VA.partita_iva,'') as  PartitaIVA
               ,VA.flag_ereditato
               ,documenti.codice_sede as  SedeEmissioneDoc
               ,documenti.data_reg as  data_registrazione
               ,convert(varchar(102),documenti.data_doc,103) as  data_doc
               ,num_doc
               ,num_prot
               ,documenti.codice_tipo_doc
               ,documenti.codice_tipo_doc_az as  tipo_doc
               ,documenti.id_condizione_pagamento
			   ,condizioni_pagamento.descrizione as  CondizioneIncasso
               ,sottoconti.id_sottoconto 
               ,cast(sottoconti.codice as  varchar(30)) as  Codice
               ,sottoconti.descrizione as  DesSottoconto
               ,sottoconti.id_conto
               ,tipo_mastro
               ,cee.codice_esteso as  CodiceCee
               ,cee.descrizione as  DescrizioneCEE
               ,sottoconti.codice_tipo_sottoconto_anag  
               ,1 as  num_riga
               ,'' as  Voce
               ,reg_contabili.descrizione as  DescrizioneRiga
               ,'' as  DescrizioneArticolo
               ,0 as  Quantita
			   ,0 as  QuantitaScaglioni
               ,cast((case when tipi_doc_az.codice_tipo_doc  in ('ACQ','VEN') 
                           then tipi_doc_az.segno*-1
                           else case when tipo_mastro in ('1PA','3EC')
						             then 1
                                     else -1 end 
					  end)*reg_analitica.importo as  money) as  Importo
               ,convert(varchar(102),coalesce(competenze.data_comp_da,documenti.data_reg),103) as  data_comp_Inizio
               ,convert(varchar(102),coalesce(competenze.data_comp_a,documenti.data_reg),103) as  data_comp_Fine
               ,coalesce(centri_gestionali_reg_analitica.codice,centri_gestionali_documenti.codice,'999') as  CodCentroGest
			   ,coalesce(centri_gestionali_reg_analitica.Descrizione,centri_gestionali_documenti.Descrizione,'DaDefinire') as  CentroGestionale
               ,coalesce(centri_costo_reg_analitica.codice,centri_costo_documenti.codice,'') as  CodiceOrganizzazione
			   ,coalesce(centri_costo_reg_analitica.Descrizione,centri_costo_documenti.Descrizione,'') as  DesOrganizzazione
               ,coalesce(centri_attivita_reg_analitica.codice,centri_attivita_documenti.codice,'') as  CodiceAttivita
			   ,coalesce(centri_attivita_reg_analitica.Descrizione, centri_attivita_documenti.Descrizione,'') as  DesAttivita
				
                                        -- Evento progetto
               ,isnull((select codice from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
                        and eventi.id_evento=reg_analitica.id_evento),'') as  CodiceEventoProgetto
               ,isnull((select Descrizione from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
                        and eventi.id_evento=reg_analitica.id_evento),'') as  DesEventoProgetto
      
                                        -- RIC1
               ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                        and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  CodRic1
               ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                        and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  DesRic1

               ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                        and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass2 and centri_riclass.prog_riclass=2),'') as  CodRic2
               ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                        and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass2 and centri_riclass.prog_riclass=2),'') as  DesRic2
                                        --,cast((case 
                                        --when tipi_doc_az.codice_tipo_doc  in ('ACQ','VEN') 
                                        --then tipi_doc_az.segno*-1
                                        --else case when tipo_mastro in ('1PA','3EC') then 1
                                        --else  -1 end end)
                ,cast(reg_analitica.segno*reg_analitica.importo/case isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1) when 0 then 1 else isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1)+1 end as  money)  as  ImportoGG
                ,YEAR(coalesce(competenze.data_comp_da,documenti.data_reg)) as  AnnoIniziocompetenze
                ,YEAR(coalesce(competenze.data_comp_a,documenti.data_reg)) as  AnnoFinecompetenze
                ,coalesce(competenze.data_comp_a,documenti.data_reg) as  data_comp_a
	            ,documenti.data_reg
			    ,coalesce(competenze.data_comp_da,documenti.data_reg) as  data_comp_da
			    ,'' as  cod_serv
				,'' as  descr_serv
				 ,reg_analitica.id_reg_analitica
				,sottoconti.tree_path
				,'CO'
				,reg_analitica.id_evento
				,reg_analitica.id_centro_riclass1
				,reg_analitica.prog_riclass1
				,reg_analitica.id_centro_riclass2
				,reg_analitica.prog_riclass2
				,coalesce(reg_analitica.id_centro_gest ,documenti.id_centro_gest,null)  
				,coalesce(reg_analitica.id_centro_costo ,documenti.id_centro_costo,null) --reg_analitica.id_centro_costo
				,coalesce(reg_analitica.id_divisione ,documenti.id_divisione,null) -- reg_analitica.id_divisione
				,coalesce(reg_analitica.id_centro_attivita ,documenti.id_centro_attivita,null) --reg_analitica.id_centro_attivita
				,coalesce(reg_analitica.id_pdc ,documenti.id_pdc,null) -- reg_analitica.id_pdc
				,reg_analitica.segno -- reg_analitica.segno
				,coalesce(reg_analitica.codice_template_fiscale ,documenti.codice_template_fiscale,null) -- reg_analitica.codice_template_fiscale
        
        -- into @VarAnalitica1_1
        from documenti join reg_contabili
		  on documenti.codice_part = @CodicePart and 
			 (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
			 and documenti.anno=@Anno 
		     and documenti.codice_tipo_doc in ('VEN','ACQ')
			 and documenti.codice_tipo_doc<> 'AA'
		     and documenti.codice_part=reg_contabili.codice_part
			 and documenti.codice_azienda=reg_contabili.codice_azienda
			 and documenti.id_documento=reg_contabili.id_documento
			 and reg_contabili.extra_contabile='0'
		join reg_analitica
		  on reg_analitica.codice_azienda=reg_contabili.codice_azienda
			 and reg_analitica.id_documento=reg_contabili.id_documento
			 and reg_analitica.id_reg_contabile=reg_contabili.id_reg_contabile
			 and reg_analitica.id_reg_analitica_rettificata is null 
			 and reg_analitica.id_riga_documento is null
		left outer join competenze
		  on competenze.codice_part=reg_contabili.codice_part
			 and competenze.codice_azienda=reg_contabili.codice_azienda
			 and competenze.id_documento=reg_contabili.id_documento
			 and competenze.id_competenza=reg_contabili.id_competenza
		left outer join ratei_risconti RR 
		  on rr.codice_azienda=competenze.codice_azienda 
		     and rr.id_competenza=competenze.id_competenza 
			 and rr.tipo in ('RIPA','RIAT') 
			 and rr.id_esercizio=@Anno
		left outer join ratei_risconti_rettifiche RRR 
		  on rr.codice_azienda=rrr.codice_azienda 
		     and rrr.id_ratei_risconti=rr.id_ratei_risconti 
			 and rrr.id_documento is null  
			 and rrr.tipo='C' -- documenti senza rettifica generata 
		join sottoconti
		  on reg_contabili.codice_part=sottoconti.codice_part
			 and sottoconti.id_sottoconto=reg_contabili.id_sottoconto
		join conti	
		  on sottoconti.codice_part=conti.codice_part
			 and sottoconti.id_conto=conti.id_conto
	    left join cee_raccordo_sottoconti 
	      on sottoconti.[codice_part]=cee_raccordo_sottoconti.[codice_part] 
	         and sottoconti.[codice_template_fiscale]=cee_raccordo_sottoconti.[codice_template_fiscale]
	         and sottoconti.[id_pdc]=cee_raccordo_sottoconti.[id_pdc] 
			 and sottoconti.[id_sottoconto]=cee_raccordo_sottoconti.[id_sottoconto] 
			 and  [codice_tassonomia]=(@codice_tassonomia)
	    left outer join cee 
		  on cee_raccordo_sottoconti.id_cee=cee.id_cee 
		     and cee.codice_tassonomia=cee_raccordo_sottoconti.codice_tassonomia
		left outer join @VarAnagrafica VA
		  on documenti.id_anagrafica=VA.id_anagrafica 
			 and documenti.codice_part=VA.codice_part
		left outer join tipi_doc_az
		  on tipi_doc_az.codice_azienda=documenti.codice_azienda
			 and tipi_doc_az.codice_tipo_doc=documenti.codice_tipo_doc
			 and tipi_doc_az.codice_tipo_doc_az=documenti.codice_tipo_doc_az	
	--left outer join servizi SE on SE.codice_part=articoli.codice_part and se.id_servizio=articoli.id_servizio
	    left outer join condizioni_pagamento
		  on condizioni_pagamento.codice_azienda=documenti.codice_azienda
			 and condizioni_pagamento.id_condizione_pagamento=documenti.id_condizione_pagamento
		left outer join centri_attivita as  centri_attivita_reg_analitica 
		  on centri_attivita_reg_analitica.codice_azienda=reg_analitica.codice_azienda 
			 and centri_attivita_reg_analitica.id_centro_attivita=reg_analitica.id_centro_attivita
		left outer join centri_attivita as  centri_attivita_documenti 
		  on centri_attivita_documenti.codice_azienda=documenti.codice_azienda 
			 and centri_attivita_documenti.id_centro_attivita=documenti.id_centro_attivita
		left outer join centri_gestionali as  centri_gestionali_reg_analitica 
		  on centri_gestionali_reg_analitica.codice_part=reg_analitica.codice_part 
			 and centri_gestionali_reg_analitica.id_centro_gest=reg_analitica.id_centro_gest
		left outer join centri_gestionali as  centri_gestionali_documenti 
		  on centri_gestionali_documenti.codice_part=documenti.codice_part 
			 and centri_gestionali_documenti.id_centro_gest=documenti.id_centro_gest
		left outer join centri_costo as  centri_costo_reg_analitica 
		  on centri_costo_reg_analitica.codice_azienda=reg_analitica.codice_azienda
			 and centri_costo_reg_analitica.id_centro_costo=reg_analitica.id_centro_costo
		left outer join centri_costo as  centri_costo_documenti 
		  on centri_costo_documenti.codice_azienda=documenti.codice_azienda
			 and centri_costo_documenti.id_centro_costo=documenti.id_centro_costo
	-- considero solo i ricavi e le righe che contabilizzano
	option(recompile)
	
------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- documenti futuri che non hanno generato ancora il rateo                                      
insert into @VarAnalitica1_2
(	CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
)
	   select documenti.codice_part as  CodPart
             ,documenti.codice_azienda as  CodAzienda
             ,VA.codice as  CodiceAnagrafica
             ,case when VA.ragione_sociale='' 
                   then case when VA.denominazione='' 
				             then VA.Cognome+' '+VA.nome 
                             else VA.denominazione 
						end
                   else VA.ragione_sociale
			  end as  ragione_sociale
             ,isnull(VA.codice_fiscale,'') as  CodiceFiscale
             ,isnull(VA.partita_iva,'') as  PartitaIVA
             ,VA.flag_ereditato
             ,documenti.codice_sede as  SedeEmissioneDoc
             ,documenti.data_reg as  data_registrazione
             ,convert(varchar(102),documenti.data_doc,103) as  data_doc
             ,num_doc
             ,num_prot
             ,documenti.codice_tipo_doc
             ,documenti.codice_tipo_doc_az as  tipo_doc
             ,documenti.id_condizione_pagamento
             ,condizioni_pagamento.descrizione as  CondizioneIncasso
             ,righe_documento.id_sottoconto 
             ,cast(sottoconti.codice as  varchar(30)) as  Codice
             ,sottoconti.descrizione as  DesSottoconto
             ,sottoconti.id_conto
             ,tipo_mastro
             ,cee.codice_esteso as  CodiceCee
			 ,cee.descrizione as  DescrizioneCEE
             ,sottoconti.codice_tipo_sottoconto_anag                            
             ,num_riga                           
             ,isnull((select articoli.codice_articolo from articoli where articoli.id_articolo= righe_documento.id_articolo and articoli.codice_azienda=righe_documento.codice_azienda),'') as  Voce
             ,righe_documento.descrizione as  DescrizioneRiga                                                      
			 ,isnull(articoli.descrizione,'') as  DescrizioneArticolo
			 ,isnull(righe_documento.Qta,0) as  Quantita
			 ,isnull(righe_documento.Qta_scag,0) as  QuantitaScaglioni
			 ,cast((case when tipi_doc_az.codice_tipo_doc  in ('ACQ','VEN') 
                         then tipi_doc_az.segno*-1
                         else case when tipo_mastro in ('1PA','3EC') 
						           then 1
                                   else  -1 
							  end 
					end)*reg_analitica.importo as  money) as  Importo
			,convert(varchar(102),coalesce(competenze.data_comp_da,documenti.data_reg),103) as  data_comp_Inizio
			,convert(varchar(102),coalesce(competenze.data_comp_a,documenti.data_reg),103) as  data_comp_Fine
            ,coalesce(centri_gestionali_reg_analitica.codice,centri_gestionali_documenti.codice,'999') as  CodCentroGest
		    ,coalesce(centri_gestionali_reg_analitica.Descrizione,centri_gestionali_documenti.Descrizione,'DaDefinire') as  CentroGestionale
            ,coalesce(centri_costo_reg_analitica.codice,centri_costo_documenti.codice,'') as  CodiceOrganizzazione
			,coalesce(centri_costo_reg_analitica.Descrizione,centri_costo_documenti.Descrizione,'') as  DesOrganizzazione
            ,coalesce(centri_attivita_reg_analitica.codice,centri_attivita_documenti.codice,'') as  CodiceAttivita
			,coalesce(centri_attivita_reg_analitica.Descrizione, centri_attivita_documenti.Descrizione,'') as  DesAttivita

                                        -- Evento progetto
            ,isnull((select codice from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
                     and eventi.id_evento=reg_analitica.id_evento),'') as  CodiceEventoProgetto
            ,isnull((select Descrizione from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
                     and eventi.id_evento=reg_analitica.id_evento),'') as  DesEventoProgetto
      
                                        -- RIC1
            ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                     and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  CodRic1
            ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                     and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  DesRic1

            ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                     and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass2 and centri_riclass.prog_riclass=2),'') as  CodRic2
            ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                     and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass2 and centri_riclass.prog_riclass=2),'') as  DesRic2
                                        --,cast((case 
                                        --when tipi_doc_az.codice_tipo_doc  in ('ACQ','VEN') 
                                        --then tipi_doc_az.segno*-1
                                        --else case when tipo_mastro in ('1PA','3EC') then 1
                                        --else  -1 end end)
             ,cast(reg_analitica.segno*reg_analitica.importo/case isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1) when 0 then 1 else isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1)+1 end as  money)  as  ImportoGG
             ,YEAR(coalesce(competenze.data_comp_da,documenti.data_reg)) as  AnnoIniziocompetenze
             ,YEAR(coalesce(competenze.data_comp_a,documenti.data_reg)) as  AnnoFinecompetenze
             ,coalesce(competenze.data_comp_a,documenti.data_reg) as  data_comp_a
			 ,documenti.data_reg
			 ,coalesce(competenze.data_comp_da,documenti.data_reg) as  data_comp_da
			 ,isnull(SE.codice,'')  as  cod_serv
			 ,isnull(se.descrizione,'')  as  descr_serv
			    ,reg_analitica.id_reg_analitica
				,sottoconti.tree_path
				,'CO'
				,reg_analitica.id_evento
				,reg_analitica.id_centro_riclass1
				,reg_analitica.prog_riclass1
				,reg_analitica.id_centro_riclass2
				,reg_analitica.prog_riclass2
				,coalesce(reg_analitica.id_centro_gest ,documenti.id_centro_gest,null)  
				,coalesce(reg_analitica.id_centro_costo ,documenti.id_centro_costo,null) --reg_analitica.id_centro_costo
				,coalesce(reg_analitica.id_divisione ,documenti.id_divisione,null) -- reg_analitica.id_divisione
				,coalesce(reg_analitica.id_centro_attivita ,documenti.id_centro_attivita,null) --reg_analitica.id_centro_attivita
				,coalesce(reg_analitica.id_pdc ,documenti.id_pdc,null) -- reg_analitica.id_pdc
				,reg_analitica.segno -- reg_analitica.segno
				,coalesce(reg_analitica.codice_template_fiscale ,documenti.codice_template_fiscale,null) -- reg_analitica.codice_template_fiscale
										       
        --into @VarAnalitica1_2            
        from documenti 
		join righe_documento
		  on  
			documenti.codice_part = @CodicePart 
			and (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
			and documenti.anno>@Anno 
			and documenti.codice_tipo_doc<> 'INCPAG'
			and documenti.codice_tipo_doc<> 'AA'
			and documenti.codice_part=righe_documento.codice_part
			and documenti.codice_azienda=righe_documento.codice_azienda
			and documenti.id_documento=righe_documento.id_documento
			and righe_documento.flag_ctb='1'
		left outer join reg_analitica
		  on reg_analitica.codice_azienda=righe_documento.codice_azienda
			 and reg_analitica.id_documento=righe_documento.id_documento
			 and reg_analitica.id_riga_documento=righe_documento.id_riga_documento
			 and reg_analitica.id_reg_analitica_rettificata is null 
		left outer join competenze
		  on competenze.codice_part=righe_documento.codice_part
			 and competenze.codice_azienda=righe_documento.codice_azienda
			 and competenze.id_documento=righe_documento.id_documento
			 and competenze.id_competenza=righe_documento.id_competenza
		join ratei_risconti RR 
		  on rr.codice_azienda=competenze.codice_azienda and rr.id_competenza=competenze.id_competenza and rr.tipo in('RAPA','RAAT')
		left outer join ratei_risconti_rettifiche RRR 
		  on rr.codice_azienda=rrr.codice_azienda and rrr.id_ratei_risconti=rr.id_ratei_risconti and rrr.id_documento<>documenti.id_documento
		join sottoconti
		  on righe_documento.codice_part=sottoconti.codice_part
			 and sottoconti.id_sottoconto=righe_documento.id_sottoconto
		join conti	
		  on sottoconti.codice_part=conti.codice_part
			 and sottoconti.id_conto=conti.id_conto
		left join cee_raccordo_sottoconti 
		  on sottoconti.[codice_part]=cee_raccordo_sottoconti.[codice_part] and sottoconti.[codice_template_fiscale]=cee_raccordo_sottoconti.[codice_template_fiscale]
			 and sottoconti.[id_pdc]=cee_raccordo_sottoconti.[id_pdc] and sottoconti.[id_sottoconto]=cee_raccordo_sottoconti.[id_sottoconto] 
			 and  [codice_tassonomia]=(@codice_tassonomia)
		left outer join cee 
		  on cee_raccordo_sottoconti.id_cee=cee.id_cee and cee.codice_tassonomia=cee_raccordo_sottoconti.codice_tassonomia
		left outer join @VarAnagrafica VA
		  on documenti.id_anagrafica=VA.id_anagrafica 
			 and documenti.codice_part=VA.codice_part
		left outer join articoli
		  on articoli.codice_azienda=righe_documento.codice_azienda
			 and articoli.id_articolo=righe_documento.id_articolo
		left outer join servizi SE 
		  on SE.codice_part=articoli.codice_part 
		     and se.id_servizio=articoli.id_servizio
		left outer join tipi_doc_az
		  on tipi_doc_az.codice_azienda=documenti.codice_azienda
			 and tipi_doc_az.codice_tipo_doc=documenti.codice_tipo_doc
			 and tipi_doc_az.codice_tipo_doc_az=documenti.codice_tipo_doc_az	
		left outer join condizioni_pagamento
		  on condizioni_pagamento.codice_azienda=documenti.codice_azienda
			 and condizioni_pagamento.id_condizione_pagamento=documenti.id_condizione_pagamento
		left outer join centri_attivita as  centri_attivita_reg_analitica 
		  on centri_attivita_reg_analitica.codice_azienda=reg_analitica.codice_azienda 
			 and centri_attivita_reg_analitica.id_centro_attivita=reg_analitica.id_centro_attivita
		left outer join centri_attivita as  centri_attivita_documenti 
		  on centri_attivita_documenti.codice_azienda=documenti.codice_azienda 
			 and centri_attivita_documenti.id_centro_attivita=documenti.id_centro_attivita
		left outer join centri_gestionali as  centri_gestionali_reg_analitica 
		  on centri_gestionali_reg_analitica.codice_part=reg_analitica.codice_part 
			 and centri_gestionali_reg_analitica.id_centro_gest=reg_analitica.id_centro_gest
		left outer join centri_gestionali as  centri_gestionali_documenti 
		  on centri_gestionali_documenti.codice_part=documenti.codice_part 
			 and centri_gestionali_documenti.id_centro_gest=documenti.id_centro_gest
		left outer join centri_costo as  centri_costo_reg_analitica 
		  on centri_costo_reg_analitica.codice_azienda=reg_analitica.codice_azienda
			 and centri_costo_reg_analitica.id_centro_costo=reg_analitica.id_centro_costo
		left outer join centri_costo as  centri_costo_documenti 
		  on centri_costo_documenti.codice_azienda=documenti.codice_azienda
			 and centri_costo_documenti.id_centro_costo=documenti.id_centro_costo
	-- considero solo i ricavi e le righe che contabilizzano
		where 
		--righe_documento.flag_ctb=1
		--	and documenti.codice_part = @CodicePart
		--	and documenti.codice_azienda=@CodiceAzienda
		--	--and sottoconti.codice = @Sottoconto
		--	and documenti.anno>@Anno
		--	and
		 rrr.id_documento is null -- silvia: prendo i documenti futuri che non hanno ancora generato la rettifica di rateo
		 option(recompile)

insert into @VarAnalitica1_3
(	CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
)
-- pezzetto dei risconti generati dai documementi anni precedenti che prendo rispetto all'anno attuale ricostruendoli dal documento originale sempre
	   select documenti.codice_part as  CodPart
             ,documenti.codice_azienda as  CodAzienda
             ,VA.codice as  CodiceAnagrafica
             ,case when VA.ragione_sociale='' 
				   then case when VA.denominazione='' 
							 then VA.Cognome+' '+VA.nome 
                             else VA.denominazione 
						end
                   else VA.ragione_sociale 
			  end as  ragione_sociale
             ,isnull(VA.codice_fiscale,'') as  CodiceFiscale
             ,isnull(VA.partita_iva,'') as  PartitaIVA
             ,VA.flag_ereditato
             ,documenti.codice_sede as  SedeEmissioneDoc
             ,documenti.data_reg as  data_registrazione
             ,convert(varchar(102),documenti.data_doc,103) as  data_doc
             ,num_doc
             ,num_prot
             ,documenti.codice_tipo_doc
             ,documenti.codice_tipo_doc_az as  tipo_doc
			 ,documenti.id_condizione_pagamento
			 ,condizioni_pagamento.descrizione as  CondizioneIncasso
             ,righe_documento.id_sottoconto 
             ,cast(sottoconti.codice as  varchar(30)) as  Codice
             ,sottoconti.descrizione as  DesSottoconto
             ,sottoconti.id_conto
             ,tipo_mastro
			 ,cee.codice_esteso as  CodiceCee
			 ,cee.descrizione as  DescrizioneCEE
             ,sottoconti.codice_tipo_sottoconto_anag  
             ,num_riga
             ,isnull((select articoli.codice_articolo from articoli where articoli.id_articolo= righe_documento.id_articolo and articoli.codice_azienda=righe_documento.codice_azienda),'') as  Voce
             ,righe_documento.descrizione as  DescrizioneRiga
             ,isnull(articoli.descrizione,'') as  DescrizioneArticolo
			 ,isnull(righe_documento.Qta,0) as  Quantita
			 ,isnull(righe_documento.Qta_scag,0) as  QuantitaScaglioni
             ,cast((case when tipi_doc_az.codice_tipo_doc  in ('ACQ','VEN') 
                         then tipi_doc_az.segno*-1
                         else case when tipo_mastro in ('1PA','3EC') 
								   then 1
                                   else -1 
							  end 
					end)*reg_analitica.importo as  money) as  Importo
			 ,convert(varchar(102),coalesce(competenze.data_comp_da,documenti.data_reg),103) as  data_comp_Inizio
             ,convert(varchar(102),coalesce(competenze.data_comp_a,documenti.data_reg),103) as  data_comp_Fine
             ,coalesce(centri_gestionali_reg_analitica.codice,centri_gestionali_documenti.codice,'999') as  CodCentroGest
			 ,coalesce(centri_gestionali_reg_analitica.Descrizione,centri_gestionali_documenti.Descrizione,'DaDefinire') as  CentroGestionale
             ,coalesce(centri_costo_reg_analitica.codice,centri_costo_documenti.codice,'') as  CodiceOrganizzazione
			 ,coalesce(centri_costo_reg_analitica.Descrizione,centri_costo_documenti.Descrizione,'') as  DesOrganizzazione
             ,coalesce(centri_attivita_reg_analitica.codice,centri_attivita_documenti.codice,'') as  CodiceAttivita
			 ,coalesce(centri_attivita_reg_analitica.Descrizione, centri_attivita_documenti.Descrizione,'') as  DesAttivita
                           
                                        -- Evento progetto
             ,isnull((select codice from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
                      and eventi.id_evento=reg_analitica.id_evento),'') as  CodiceEventoProgetto
             ,isnull((select Descrizione from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
					  and eventi.id_evento=reg_analitica.id_evento),'') as  DesEventoProgetto
      
                                        -- RIC1
			 ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                      and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  CodRic1
             ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                      and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  DesRic1

			,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                     and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass2 and centri_riclass.prog_riclass=2),'') as  CodRic2
            ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                     and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass2 and centri_riclass.prog_riclass=2),'') as  DesRic2
                                        --,cast((case 
                                        --when tipi_doc_az.codice_tipo_doc  in ('ACQ','VEN') 
                                        --then tipi_doc_az.segno*-1
                                        --else case when tipo_mastro in ('1PA','3EC') then 1
                                        --else  -1 end end)
			,cast(reg_analitica.segno*reg_analitica.importo/case isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1) when 0 then 1 else isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1)+1 end as  money)  as  ImportoGG
			,YEAR(coalesce(competenze.data_comp_da,documenti.data_reg)) as  AnnoIniziocompetenze
            ,YEAR(coalesce(competenze.data_comp_a,documenti.data_reg)) as  AnnoFinecompetenze
            ,coalesce(competenze.data_comp_a,documenti.data_reg) as  data_comp_a
			,documenti.data_reg
			,coalesce(competenze.data_comp_da,documenti.data_reg) as  data_comp_da
			,isnull(SE.codice,'')  as  cod_serv
			,isnull(se.descrizione,'')  as  descr_serv
			
			    ,reg_analitica.id_reg_analitica
				,sottoconti.tree_path
				,'CO'
				,reg_analitica.id_evento
				,reg_analitica.id_centro_riclass1
				,reg_analitica.prog_riclass1
				,reg_analitica.id_centro_riclass2
				,reg_analitica.prog_riclass2
				,coalesce(reg_analitica.id_centro_gest ,documenti.id_centro_gest,null)  
				,coalesce(reg_analitica.id_centro_costo ,documenti.id_centro_costo,null) --reg_analitica.id_centro_costo
				,coalesce(reg_analitica.id_divisione ,documenti.id_divisione,null) -- reg_analitica.id_divisione
				,coalesce(reg_analitica.id_centro_attivita ,documenti.id_centro_attivita,null) --reg_analitica.id_centro_attivita
				,coalesce(reg_analitica.id_pdc ,documenti.id_pdc,null) -- reg_analitica.id_pdc
				,reg_analitica.segno -- reg_analitica.segno
				,coalesce(reg_analitica.codice_template_fiscale ,documenti.codice_template_fiscale,null) -- reg_analitica.codice_template_fiscale
										
        --into @VarAnalitica1_3       
        from documenti 
		join righe_documento
		  on documenti.codice_part = @CodicePart 
		     and (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
			 and documenti.codice_part=righe_documento.codice_part
			 and documenti.codice_azienda=righe_documento.codice_azienda
			 and documenti.id_documento=righe_documento.id_documento
		     and documenti.codice_tipo_doc<> 'INCPAG'
			 and documenti.codice_tipo_doc<> 'AA'
			 and righe_documento.flag_ctb='1'
		left outer join reg_analitica
		  on reg_analitica.codice_azienda=righe_documento.codice_azienda
			 and reg_analitica.id_documento=righe_documento.id_documento
			 and reg_analitica.id_riga_documento=righe_documento.id_riga_documento
			 and reg_analitica.id_reg_analitica_rettificata is null 
		join competenze
		  on competenze.codice_part=righe_documento.codice_part
			 and competenze.codice_azienda=righe_documento.codice_azienda
			 and competenze.id_documento=righe_documento.id_documento
			 and competenze.id_competenza=righe_documento.id_competenza
		join ratei_risconti RR 
		  on  rr.id_esercizio=@Anno and rr.codice_azienda=competenze.codice_azienda and rr.id_competenza=competenze.id_competenza and rr.tipo in ('RIPA','RIAT')
		--left outer join ratei_risconti_rettifiche RRR on rr.codice_azienda=rrr.codice_azienda and rrr.id_ratei_risconti=rr.id_ratei_risconti and rrr.id_documento is null and rrr.tipo='C' -- commento non dovrebbe servire a nulla
		join sottoconti
		  on righe_documento.codice_part=sottoconti.codice_part
			 and sottoconti.id_sottoconto=righe_documento.id_sottoconto
		join conti	
		  on sottoconti.codice_part=conti.codice_part
			 and sottoconti.id_conto=conti.id_conto
	    left join cee_raccordo_sottoconti 
		  on sottoconti.[codice_part]=cee_raccordo_sottoconti.[codice_part] 
		     and sottoconti.[codice_template_fiscale]=cee_raccordo_sottoconti.[codice_template_fiscale]
	         and sottoconti.[id_pdc]=cee_raccordo_sottoconti.[id_pdc] 
			 and sottoconti.[id_sottoconto]=cee_raccordo_sottoconti.[id_sottoconto] 
			 and  [codice_tassonomia]=(@codice_tassonomia)
	    left outer join cee 
		  on cee_raccordo_sottoconti.id_cee=cee.id_cee 
		     and cee.codice_tassonomia=cee_raccordo_sottoconti.codice_tassonomia
		left outer join @VarAnagrafica VA
		  on documenti.id_anagrafica=VA.id_anagrafica 
			 and documenti.codice_part=VA.codice_part
		left outer join articoli
		  on articoli.codice_azienda=righe_documento.codice_azienda
			 and articoli.id_articolo=righe_documento.id_articolo
		left outer join servizi SE 
		  on SE.codice_part=articoli.codice_part 
		     and se.id_servizio=articoli.id_servizio
		left outer join tipi_doc_az
		  on tipi_doc_az.codice_azienda=documenti.codice_azienda
			 and tipi_doc_az.codice_tipo_doc=documenti.codice_tipo_doc
			 and tipi_doc_az.codice_tipo_doc_az=documenti.codice_tipo_doc_az
		left outer join condizioni_pagamento
		  on condizioni_pagamento.codice_azienda=documenti.codice_azienda
			 and condizioni_pagamento.id_condizione_pagamento=documenti.id_condizione_pagamento
		left outer join centri_attivita as  centri_attivita_reg_analitica 
		  on centri_attivita_reg_analitica.codice_azienda=reg_analitica.codice_azienda 
			 and centri_attivita_reg_analitica.id_centro_attivita=reg_analitica.id_centro_attivita
		left outer join centri_attivita as  centri_attivita_documenti 
		  on centri_attivita_documenti.codice_azienda=documenti.codice_azienda 
			 and centri_attivita_documenti.id_centro_attivita=documenti.id_centro_attivita
		left outer join centri_gestionali as  centri_gestionali_reg_analitica 
		  on centri_gestionali_reg_analitica.codice_part=reg_analitica.codice_part 
			 and centri_gestionali_reg_analitica.id_centro_gest=reg_analitica.id_centro_gest
		left outer join centri_gestionali as  centri_gestionali_documenti 
		  on centri_gestionali_documenti.codice_part=documenti.codice_part 
			 and centri_gestionali_documenti.id_centro_gest=documenti.id_centro_gest
		left outer join centri_costo as  centri_costo_reg_analitica 
		  on centri_costo_reg_analitica.codice_azienda=reg_analitica.codice_azienda
			 and centri_costo_reg_analitica.id_centro_costo=reg_analitica.id_centro_costo
		left outer join centri_costo as  centri_costo_documenti 
		  on centri_costo_documenti.codice_azienda=documenti.codice_azienda
			 and centri_costo_documenti.id_centro_costo=documenti.id_centro_costo
	-- considero solo i ricavi e le righe che contabilizzano
		option(recompile)

------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- documenti Ven e Acq che hanno la reg analitiche da ammortamenti
insert into @VarAnalitica1_4
(	CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
)

	   select documenti.codice_part as  CodPart
             ,documenti.codice_azienda as  CodAzienda
             ,VA.codice as  CodiceAnagrafica
             ,case when VA.ragione_sociale='' 
                   then case when VA.denominazione='' 
				             then VA.Cognome+' '+VA.nome 
                             else VA.denominazione 
					    end
                   else VA.ragione_sociale 
			  end as  ragione_sociale
             ,isnull(VA.codice_fiscale,'') as  CodiceFiscale
             ,isnull(VA.partita_iva,'') as  PartitaIVA
             ,VA.flag_ereditato
             ,documenti.codice_sede as  SedeEmissioneDoc
             ,documenti.data_reg as  data_registrazione
             ,convert(varchar(102),documenti.data_doc,103) as  data_doc
             ,num_doc
             ,num_prot
             ,documenti.codice_tipo_doc
             ,documenti.codice_tipo_doc_az as  tipo_doc
			 ,documenti.id_condizione_pagamento
			 ,condizioni_pagamento.descrizione as  CondizioneIncasso
             ,sottoconti.id_sottoconto 
             ,cast(sottoconti.codice as  varchar(30)) as  Codice
             ,sottoconti.descrizione as  DesSottoconto
             ,sottoconti.id_conto
             ,tipo_mastro
			 ,cee.codice_esteso as  CodiceCee
			 ,cee.descrizione as  DescrizioneCEE
             ,sottoconti.codice_tipo_sottoconto_anag  
             ,0 as  ordinamento
             ,'' as  Voce
             ,'' as  DescrizioneRiga
             ,'' as  DescrizioneArticolo
			 ,0 as  Quantita
			 ,0 as  QuantitaScaglioni
             ,cast((case when tipi_doc_az.codice_tipo_doc  in ('ACQ','VEN') 
                         then tipi_doc_az.segno*-1
                         else case when tipo_mastro in ('1PA','3EC')
						           then 1
                                   else -1 
							end 
					end)*reg_analitica.importo as  money) as  Importo
             ,convert(varchar(102),documenti.data_reg,103) as  data_comp_Inizio
             ,convert(varchar(102),documenti.data_reg,103) as  data_comp_Fine
             ,coalesce(centri_gestionali_reg_analitica.codice,centri_gestionali_documenti.codice,'999') as  CodCentroGest
			 ,coalesce(centri_gestionali_reg_analitica.Descrizione,centri_gestionali_documenti.Descrizione,'DaDefinire') as  CentroGestionale
             ,coalesce(centri_costo_reg_analitica.codice,centri_costo_documenti.codice,'') as  CodiceOrganizzazione
			 ,coalesce(centri_costo_reg_analitica.Descrizione,centri_costo_documenti.Descrizione,'') as  DesOrganizzazione
             ,coalesce(centri_attivita_reg_analitica.codice,centri_attivita_documenti.codice,'') as  CodiceAttivita
			 ,coalesce(centri_attivita_reg_analitica.Descrizione, centri_attivita_documenti.Descrizione,'') as  DesAttivita
                           
                                        -- Evento progetto
             ,isnull((select codice from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
					  and eventi.id_evento=reg_analitica.id_evento),'') as  CodiceEventoProgetto
             ,isnull((select Descrizione from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
                      and eventi.id_evento=reg_analitica.id_evento),'') as  DesEventoProgetto
      
                                        -- RIC1
            ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                     and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  CodRic1
            ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                     and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  DesRic1

            ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
					 and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass2 and centri_riclass.prog_riclass=2),'') as  CodRic2
            ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                     and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass2 and centri_riclass.prog_riclass=2),'') as  DesRic2
                                        --,cast((case 
                                        --when tipi_doc_az.codice_tipo_doc  in ('ACQ','VEN') 
                                        --then tipi_doc_az.segno*-1
                                        --else case when tipo_mastro in ('1PA','3EC') then 1
                                        --else  -1 end end)
            ,cast(reg_analitica.segno*reg_analitica.importo/case isnull(DATEDIFF(day,documenti.data_reg,documenti.data_reg),1) when 0 then 1 else isnull(DATEDIFF(day,documenti.data_reg,documenti.data_reg),1)+1 end as  money)  as  ImportoGG
            ,YEAR(documenti.data_reg) as  AnnoIniziocompetenze
            ,YEAR(documenti.data_reg) as  AnnoFinecompetenze
            ,documenti.data_reg as  data_comp_a
			,documenti.data_reg
			,documenti.data_reg as  data_comp_da
			,'' as  cod_serv
			,'' as  descr_serv
			
			    ,reg_analitica.id_reg_analitica
				,sottoconti.tree_path
				,'CO'
				,reg_analitica.id_evento
				,reg_analitica.id_centro_riclass1
				,reg_analitica.prog_riclass1
				,reg_analitica.id_centro_riclass2
				,reg_analitica.prog_riclass2
				,coalesce(reg_analitica.id_centro_gest ,documenti.id_centro_gest,null)  
				,coalesce(reg_analitica.id_centro_costo ,documenti.id_centro_costo,null) --reg_analitica.id_centro_costo
				,coalesce(reg_analitica.id_divisione ,documenti.id_divisione,null) -- reg_analitica.id_divisione
				,coalesce(reg_analitica.id_centro_attivita ,documenti.id_centro_attivita,null) --reg_analitica.id_centro_attivita
				,coalesce(reg_analitica.id_pdc ,documenti.id_pdc,null) -- reg_analitica.id_pdc
				,reg_analitica.segno -- reg_analitica.segno
				,coalesce(reg_analitica.codice_template_fiscale ,documenti.codice_template_fiscale,null) -- reg_analitica.codice_template_fiscale
        
        -- into @VarAnalitica1_4
        from documenti 
			 join reg_analitica
		  on  
			documenti.codice_part = @CodicePart 
			and (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
			and documenti.anno=@Anno
			and documenti.codice_tipo_doc in ('VEN','ACQ')
			and documenti.codice_tipo_doc<> 'AA'
			and reg_analitica.codice_azienda=documenti.codice_azienda
			and reg_analitica.id_documento=documenti.id_documento
			and reg_analitica.id_reg_contabile is null
			and reg_analitica.id_reg_analitica_rettificata is null 
			and reg_analitica.id_riga_documento is null
			and reg_analitica.id_ammortamento is not null
		join sottoconti
		  on reg_analitica.codice_part=sottoconti.codice_part
			 and sottoconti.id_sottoconto=reg_analitica.id_sottoconto
		join conti	
		  on sottoconti.codice_part=conti.codice_part
			 and sottoconti.id_conto=conti.id_conto
		left join cee_raccordo_sottoconti 
		  on sottoconti.[codice_part]=cee_raccordo_sottoconti.[codice_part] and sottoconti.[codice_template_fiscale]=cee_raccordo_sottoconti.[codice_template_fiscale]
			 and sottoconti.[id_pdc]=cee_raccordo_sottoconti.[id_pdc] 
			 and sottoconti.[id_sottoconto]=cee_raccordo_sottoconti.[id_sottoconto] 
			 and  [codice_tassonomia]=(@codice_tassonomia)
		left outer join cee 
		  on cee_raccordo_sottoconti.id_cee=cee.id_cee and cee.codice_tassonomia=cee_raccordo_sottoconti.codice_tassonomia
		left outer join @VarAnagrafica VA
		  on documenti.id_anagrafica=VA.id_anagrafica 
			 and documenti.codice_part=VA.codice_part
		left outer join tipi_doc_az
		  on tipi_doc_az.codice_azienda=documenti.codice_azienda
			 and tipi_doc_az.codice_tipo_doc=documenti.codice_tipo_doc
			 and tipi_doc_az.codice_tipo_doc_az=documenti.codice_tipo_doc_az	
		left outer join condizioni_pagamento
		  on condizioni_pagamento.codice_azienda=documenti.codice_azienda
			 and condizioni_pagamento.id_condizione_pagamento=documenti.id_condizione_pagamento
		left outer join centri_attivita as  centri_attivita_reg_analitica 
		  on centri_attivita_reg_analitica.codice_azienda=reg_analitica.codice_azienda 
			 and centri_attivita_reg_analitica.id_centro_attivita=reg_analitica.id_centro_attivita
		left outer join centri_attivita as  centri_attivita_documenti 
		  on centri_attivita_documenti.codice_azienda=documenti.codice_azienda 
			 and centri_attivita_documenti.id_centro_attivita=documenti.id_centro_attivita
		left outer join centri_gestionali as  centri_gestionali_reg_analitica 
		  on centri_gestionali_reg_analitica.codice_part=reg_analitica.codice_part 
			 and centri_gestionali_reg_analitica.id_centro_gest=reg_analitica.id_centro_gest
		left outer join centri_gestionali as  centri_gestionali_documenti 
		  on centri_gestionali_documenti.codice_part=documenti.codice_part 
			 and centri_gestionali_documenti.id_centro_gest=documenti.id_centro_gest
		left outer join centri_costo as  centri_costo_reg_analitica 
		  on centri_costo_reg_analitica.codice_azienda=reg_analitica.codice_azienda
			 and centri_costo_reg_analitica.id_centro_costo=reg_analitica.id_centro_costo
		left outer join centri_costo as  centri_costo_documenti 
		  on centri_costo_documenti.codice_azienda=documenti.codice_azienda
			 and centri_costo_documenti.id_centro_costo=documenti.id_centro_costo
	-- considero solo i ricavi e le righe che contabilizzano
	option(recompile)
------------------------------------------------------------------------ANALITICA2---------------------------------------------------------------------------------
-- sezione dei documenti diversi da VEN e ACQ
insert into @VarAnalitica2
(	CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
)

       select documenti.codice_part as  CodPart
             ,documenti.codice_azienda as  CodAzienda
             ,'' as  codiceAnagrafica
             ,'' as  ragione_sociale
             ,'' as  CodiceFiscale
             ,'' as  PartitaIVA
             ,0 as  flag_ereditato
             ,documenti.codice_sede as  SedeEmissioneDoc
             ,documenti.data_reg as  data_registrazione
             ,convert(varchar(102), documenti.data_doc, 103) as  data_doc
             ,documenti.num_doc
             ,documenti.num_prot
             ,documenti.codice_tipo_doc
             ,documenti.codice_tipo_doc_az
			 ,documenti.id_condizione_pagamento
			 ,condizioni_pagamento.descrizione as  CondizioneIncasso
             ,reg_contabili.id_sottoconto
             ,cast(sottoconti.codice as  varchar(30)) as  Codice
             ,sottoconti.descrizione as  DesSottoconto
                           --,PianoContiCompleto.codiceCee
                           --,PianoContiCompleto.descrizioneCEE
             ,sottoconti.id_conto
             ,conti.tipo_mastro 
			 ,cee.codice_esteso as  CodiceCee
			 ,cee.descrizione as  DescrizioneCEE 
             ,sottoconti.codice_tipo_sottoconto_anag
             ,0 as  Num_riga
             ,'' as  voce
             ,isnull(reg_contabili.descrizione,'') as  DescrizioneRiga
			 ,'' as  desArticolo
			 ,0  as   Quantita
			 ,0  as   QuantitaScaglioni
                           --,isnull(reg_analitica.segno,reg_contabili.Segno) as  Segno
             ,cast(isnull(reg_analitica.segno,reg_contabili.Segno) * isnull(reg_analitica.importo,reg_contabili.importo) as  money) as  Importo
             ,convert(varchar(102), coalesce(competenze.data_comp_da,reg_contabili.data_comp_da), 103) as  data_comp_Inizio
             ,convert(varchar(102), coalesce(competenze.data_comp_a,reg_contabili.data_comp_a), 103) as  data_comp_Fine 
             ,coalesce(centri_gestionali_reg_analitica.codice,centri_gestionali_documenti.codice,'999') as  CodCentroGest
			 ,coalesce(centri_gestionali_reg_analitica.Descrizione,centri_gestionali_documenti.Descrizione,'DaDefinire') as  CentroGestionale
             ,coalesce(centri_costo_reg_analitica.codice,centri_costo_documenti.codice,'') as  CodiceOrganizzazione
			 ,coalesce(centri_costo_reg_analitica.Descrizione,centri_costo_documenti.Descrizione,'') as  DesOrganizzazione
             ,coalesce(centri_attivita_reg_analitica.codice,centri_attivita_documenti.codice,'') as  CodiceAttivita
			 ,coalesce(centri_attivita_reg_analitica.Descrizione, centri_attivita_documenti.Descrizione,'') as  DesAttivita                   

                           -- Evento progetto
             ,isnull((select codice from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
                      and eventi.id_evento=reg_analitica.id_evento),'') as  CodiceEventoProgetto
             ,isnull((select Descrizione from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
                      and eventi.id_evento=reg_analitica.id_evento),'') as  DesEventoProgetto
             
                           -- RIC1
             ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                      and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  CodRic1
             ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                      and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  DesRic1
                    
             ,isnull((select codice from centri_riclass where (codice_part = reg_analitica.codice_part) and (id_centro_riclass = reg_analitica.id_centro_riclass2) and (prog_riclass = 2)), '') as  CodRic2 
             ,isnull((select descrizione from centri_riclass as  centri_riclass_1 where (codice_part = reg_analitica.codice_part) and (id_centro_riclass = reg_analitica.id_centro_riclass2) and (prog_riclass = 2)), '') as  DesRic2
             ,isnull(reg_analitica.segno,reg_contabili.Segno)*isnull(reg_analitica.importo,reg_contabili.importo) / CASE isnull(DATEDIFF(day, competenze.data_comp_da,competenze.data_comp_a), 1) WHEN 1 THEN 1 ELSE isnull(DATEDIFF(day,competenze.data_comp_da,competenze.data_comp_a), 1) + 1 END as  ImportoGG
             ,YEAR(coalesce(competenze.data_comp_da,reg_contabili.data_comp_da)) as  AnnoIniziocompetenze
             ,YEAR(coalesce(competenze.data_comp_a,reg_contabili.data_comp_a)) as  AnnoFinecompetenze
             ,coalesce(competenze.data_comp_a,documenti.data_reg) as  data_comp_a
			 ,documenti.data_reg
			 ,coalesce(competenze.data_comp_da,documenti.data_reg) as  data_comp_da
			 ,'' as  cod_serv
			 ,'' as  descr_serv
			 
			    ,reg_analitica.id_reg_analitica
				,sottoconti.tree_path
				,'CO'
				,reg_analitica.id_evento
				,reg_analitica.id_centro_riclass1
				,reg_analitica.prog_riclass1
				,reg_analitica.id_centro_riclass2
				,reg_analitica.prog_riclass2
				,coalesce(reg_analitica.id_centro_gest ,documenti.id_centro_gest,null)  
				,coalesce(reg_analitica.id_centro_costo ,documenti.id_centro_costo,null) --reg_analitica.id_centro_costo
				,coalesce(reg_analitica.id_divisione ,documenti.id_divisione,null) -- reg_analitica.id_divisione
				,coalesce(reg_analitica.id_centro_attivita ,documenti.id_centro_attivita,null) --reg_analitica.id_centro_attivita
				,coalesce(reg_analitica.id_pdc ,documenti.id_pdc,null) -- reg_analitica.id_pdc
				,reg_analitica.segno -- reg_analitica.segno
				,coalesce(reg_analitica.codice_template_fiscale ,documenti.codice_template_fiscale,null) -- reg_analitica.codice_template_fiscale

      -- into @VarAnalitica2
 			from    documenti 
			join reg_contabili 
			ON documenti.codice_part = @CodicePart 
			   and (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
			   and documenti.codice_tipo_doc='PN'
			   and documenti.anno=@Anno
			   and documenti.codice_part=reg_contabili.codice_part
			   and documenti.codice_azienda = reg_contabili.codice_azienda 
			   and documenti.id_documento = reg_contabili.id_documento 
			   and reg_contabili.extra_contabile=0
			   and reg_contabili.flag_ins_manuale=1 -- solo le righe inserite a mano, escludo quelle automatiche dei giroconti ma solo per questa sezione di primanota
			left outer join reg_analitica 
			  ON reg_analitica.codice_azienda = reg_contabili.codice_azienda 
			     and reg_analitica.id_documento = reg_contabili.id_documento 
			     and reg_analitica.id_reg_contabile = reg_contabili.id_reg_contabile 
			     and reg_analitica.id_reg_analitica_rettificata is null 
			left outer join competenze 
			  on competenze.codice_part=reg_contabili.codice_part
			     and competenze.codice_azienda=reg_contabili.codice_azienda
			     and competenze.id_documento=reg_contabili.id_documento
			     and competenze.id_competenza=reg_contabili.id_competenza
			join sottoconti 
			  on reg_contabili.codice_part=sottoconti.codice_part
			     and sottoconti.id_sottoconto=reg_contabili.id_sottoconto
			join conti	
			  on sottoconti.codice_part=conti.codice_part
			     and sottoconti.id_conto=conti.id_conto
			left join cee_raccordo_sottoconti 
			  on sottoconti.[codice_part]=cee_raccordo_sottoconti.[codice_part] 
				 and sottoconti.[codice_template_fiscale]=cee_raccordo_sottoconti.[codice_template_fiscale]
				 and sottoconti.[id_pdc]=cee_raccordo_sottoconti.[id_pdc] 
				 and sottoconti.[id_sottoconto]=cee_raccordo_sottoconti.[id_sottoconto]
				 and  [codice_tassonomia]=(@codice_tassonomia)
			left outer join cee
			  on cee_raccordo_sottoconti.id_cee=cee.id_cee 
				 and cee.codice_tassonomia=cee_raccordo_sottoconti.codice_tassonomia
			left outer join condizioni_pagamento
			  on condizioni_pagamento.codice_azienda=documenti.codice_azienda
				 and condizioni_pagamento.id_condizione_pagamento=documenti.id_condizione_pagamento
			left outer join centri_attivita as  centri_attivita_reg_analitica 
			  on centri_attivita_reg_analitica.codice_azienda=reg_analitica.codice_azienda 
				 and centri_attivita_reg_analitica.id_centro_attivita=reg_analitica.id_centro_attivita
			left outer join centri_attivita as  centri_attivita_documenti 
			  on centri_attivita_documenti.codice_azienda=documenti.codice_azienda 
				 and centri_attivita_documenti.id_centro_attivita=documenti.id_centro_attivita
			left outer join centri_gestionali as  centri_gestionali_reg_analitica 
			  on centri_gestionali_reg_analitica.codice_part=reg_analitica.codice_part 
				 and centri_gestionali_reg_analitica.id_centro_gest=reg_analitica.id_centro_gest
			left outer join centri_gestionali as  centri_gestionali_documenti 
			  on centri_gestionali_documenti.codice_part=documenti.codice_part 
				 and centri_gestionali_documenti.id_centro_gest=documenti.id_centro_gest
			left outer join centri_costo as  centri_costo_reg_analitica 
			  on centri_costo_reg_analitica.codice_azienda=reg_analitica.codice_azienda
				 and centri_costo_reg_analitica.id_centro_costo=reg_analitica.id_centro_costo
			left outer join centri_costo as  centri_costo_documenti 
			  on centri_costo_documenti.codice_azienda=documenti.codice_azienda
				 and centri_costo_documenti.id_centro_costo=documenti.id_centro_costo
	-- considero solo i ricavi e le righe che contabilizzano
	option(recompile)
-------------------------------------------------------------------------
-- parte diversa dalla primantoa INCPAG e CHAP
insert into @VarAnalitica2_1
(	CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
)

       select documenti.codice_part as  CodPart
             ,documenti.codice_azienda as  CodAzienda
             ,'' as  codiceAnagrafica
             ,'' as  ragione_sociale
             ,'' as  CodiceFiscale
             ,'' as  PartitaIVA
             ,0 as  flag_ereditato
             ,documenti.codice_sede as  SedeEmissioneDoc
             ,documenti.data_reg as  data_registrazione
             ,convert(varchar(102), documenti.data_doc, 103) as  data_doc
             ,documenti.num_doc
             ,documenti.num_prot
             ,documenti.codice_tipo_doc
             ,documenti.codice_tipo_doc_az
  			 ,documenti.id_condizione_pagamento
			 ,condizioni_pagamento.descrizione as  CondizioneIncasso
			 ,reg_contabili.id_sottoconto
             ,cast(sottoconti.codice as  varchar(30)) as  Codice
             ,sottoconti.descrizione as  DesSottoconto
                           --,PianoContiCompleto.codiceCee
                           --,PianoContiCompleto.descrizioneCEE
             ,sottoconti.id_conto
             ,conti.tipo_mastro 
			 ,cee.codice_esteso as  CodiceCee
			 ,cee.descrizione as  DescrizioneCEE 
             ,sottoconti.codice_tipo_sottoconto_anag
             ,0 as Num_riga
             ,'' as  voce
             ,isnull(reg_contabili.descrizione,'') as  DescrizioneRiga
             ,'' as  desArticolo
			 ,0  as   Quantita
			 ,0  as   QuantitaScaglioni
                           --,isnull(reg_analitica.segno,reg_contabili.Segno) as  Segno
             ,cast(isnull(reg_analitica.segno,reg_contabili.Segno) * isnull(reg_analitica.importo,reg_contabili.importo) as  money) as  Importo
             ,convert(varchar(102), coalesce(competenze.data_comp_da,reg_contabili.data_comp_da), 103) as  data_comp_Inizio
             ,convert(varchar(102), coalesce(competenze.data_comp_a,reg_contabili.data_comp_a), 103) as  data_comp_Fine 
             ,coalesce(centri_gestionali_reg_analitica.codice,centri_gestionali_documenti.codice,'999') as  CodCentroGest
			 ,coalesce(centri_gestionali_reg_analitica.Descrizione,centri_gestionali_documenti.Descrizione,'DaDefinire') as  CentroGestionale
             ,coalesce(centri_costo_reg_analitica.codice,centri_costo_documenti.codice,'') as  CodiceOrganizzazione
			 ,coalesce(centri_costo_reg_analitica.Descrizione,centri_costo_documenti.Descrizione,'') as  DesOrganizzazione
             ,coalesce(centri_attivita_reg_analitica.codice,centri_attivita_documenti.codice,'') as  CodiceAttivita
			 ,coalesce(centri_attivita_reg_analitica.Descrizione, centri_attivita_documenti.Descrizione,'') as  DesAttivita
				
                           -- Evento progetto
             ,isnull((select codice from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
                      and eventi.id_evento=reg_analitica.id_evento),'') as  CodiceEventoProgetto
             ,isnull((select Descrizione from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
                      and eventi.id_evento=reg_analitica.id_evento),'') as  DesEventoProgetto
             
                           -- RIC1
             ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                      and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  CodRic1
             ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                      and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  DesRic1
                    
             ,isnull((select codice from centri_riclass where (codice_part = reg_analitica.codice_part) and (id_centro_riclass = reg_analitica.id_centro_riclass2) and (prog_riclass = 2)), '') as  CodRic2 
             ,isnull((select descrizione from centri_riclass as  centri_riclass_1 where (codice_part = reg_analitica.codice_part) and (id_centro_riclass = reg_analitica.id_centro_riclass2) and (prog_riclass = 2)), '') as  DesRic2
             ,isnull(reg_analitica.segno,reg_contabili.Segno)*isnull(reg_analitica.importo,reg_contabili.importo) / CASE isnull(DATEDIFF(day, competenze.data_comp_da,competenze.data_comp_a), 1) WHEN 1 THEN 1 ELSE isnull(DATEDIFF(day,competenze.data_comp_da,competenze.data_comp_a), 1) + 1 END as  ImportoGG
             ,YEAR(coalesce(competenze.data_comp_da,reg_contabili.data_comp_da)) as  AnnoIniziocompetenze
             ,YEAR(coalesce(competenze.data_comp_a,reg_contabili.data_comp_a)) as  AnnoFinecompetenze
             ,coalesce(competenze.data_comp_a,documenti.data_reg) as  data_comp_a
			 ,documenti.data_reg
			 ,coalesce(competenze.data_comp_da,documenti.data_reg) as  data_comp_da
			 ,'' as  cod_serv
			 ,'' as  descr_serv
			 
			    ,reg_analitica.id_reg_analitica
				,sottoconti.tree_path
				,'CO'
				,reg_analitica.id_evento
				,reg_analitica.id_centro_riclass1
				,reg_analitica.prog_riclass1
				,reg_analitica.id_centro_riclass2
				,reg_analitica.prog_riclass2
				,coalesce(reg_analitica.id_centro_gest ,documenti.id_centro_gest,null)  
				,coalesce(reg_analitica.id_centro_costo ,documenti.id_centro_costo,null) --reg_analitica.id_centro_costo
				,coalesce(reg_analitica.id_divisione ,documenti.id_divisione,null) -- reg_analitica.id_divisione
				,coalesce(reg_analitica.id_centro_attivita ,documenti.id_centro_attivita,null) --reg_analitica.id_centro_attivita
				,coalesce(reg_analitica.id_pdc ,documenti.id_pdc,null) -- reg_analitica.id_pdc
				,reg_analitica.segno -- reg_analitica.segno
				,coalesce(reg_analitica.codice_template_fiscale ,documenti.codice_template_fiscale,null) -- reg_analitica.codice_template_fiscale

       -- into @VarAnalitica2_1
 			from    documenti 
			join reg_contabili 
			  ON documenti.codice_part = @CodicePart 
				 and (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
				 and documenti.anno=@Anno
				 and documenti.codice_tipo_doc in ('INCPAG','CHAP') and documenti.codice_tipo_doc_az <>'CH'
				 and documenti.codice_part=reg_contabili.codice_part
				 and documenti.codice_azienda = reg_contabili.codice_azienda 
				 and documenti.id_documento = reg_contabili.id_documento 
				 and reg_contabili.extra_contabile=0
			left outer join reg_analitica 
			  on reg_analitica.codice_azienda = reg_contabili.codice_azienda 
				 and reg_analitica.id_documento = reg_contabili.id_documento 
				 and reg_analitica.id_reg_contabile = reg_contabili.id_reg_contabile 
				 and reg_analitica.id_reg_analitica_rettificata is null 
			left outer join competenze 
			  on competenze.codice_part=reg_contabili.codice_part
				 and competenze.codice_azienda=reg_contabili.codice_azienda
				 and competenze.id_documento=reg_contabili.id_documento
				 and competenze.id_competenza=reg_contabili.id_competenza
			join sottoconti 
			  on reg_contabili.codice_part=sottoconti.codice_part
				 and sottoconti.id_sottoconto=reg_contabili.id_sottoconto
			join conti	
			  on sottoconti.codice_part=conti.codice_part
				 and sottoconti.id_conto=conti.id_conto
			left join cee_raccordo_sottoconti 
			  on sottoconti.[codice_part]=cee_raccordo_sottoconti.[codice_part] 
				 and sottoconti.[codice_template_fiscale]=cee_raccordo_sottoconti.[codice_template_fiscale]
				 and sottoconti.[id_pdc]=cee_raccordo_sottoconti.[id_pdc] 
				 and sottoconti.[id_sottoconto]=cee_raccordo_sottoconti.[id_sottoconto] 
				 and  [codice_tassonomia]=(@codice_tassonomia)
			left outer join cee 
			  on cee_raccordo_sottoconti.id_cee=cee.id_cee and cee.codice_tassonomia=cee_raccordo_sottoconti.codice_tassonomia
			left outer join condizioni_pagamento
			  on condizioni_pagamento.codice_azienda=documenti.codice_azienda
				 and condizioni_pagamento.id_condizione_pagamento=documenti.id_condizione_pagamento
			left outer join centri_attivita as  centri_attivita_reg_analitica 
			  on centri_attivita_reg_analitica.codice_azienda=reg_analitica.codice_azienda 
				 and centri_attivita_reg_analitica.id_centro_attivita=reg_analitica.id_centro_attivita
			left outer join centri_attivita as  centri_attivita_documenti 
			  on centri_attivita_documenti.codice_azienda=documenti.codice_azienda 
				 and centri_attivita_documenti.id_centro_attivita=documenti.id_centro_attivita
			left outer join centri_gestionali as  centri_gestionali_reg_analitica 
			  on centri_gestionali_reg_analitica.codice_part=reg_analitica.codice_part 
				 and centri_gestionali_reg_analitica.id_centro_gest=reg_analitica.id_centro_gest
			left outer join centri_gestionali as  centri_gestionali_documenti 
			  on centri_gestionali_documenti.codice_part=documenti.codice_part 
				 and centri_gestionali_documenti.id_centro_gest=documenti.id_centro_gest
			left outer join centri_costo as  centri_costo_reg_analitica 
			  on centri_costo_reg_analitica.codice_azienda=reg_analitica.codice_azienda
				 and centri_costo_reg_analitica.id_centro_costo=reg_analitica.id_centro_costo
			left outer join centri_costo as  centri_costo_documenti 
			  on centri_costo_documenti.codice_azienda=documenti.codice_azienda
				 and centri_costo_documenti.id_centro_costo=documenti.id_centro_costo
	-- considero solo i ricavi e le righe che contabilizzano
	option(recompile)

-- parte dei risconti di dettaglio
Insert into @VarAnalitica2_2
(	CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
)

	   select documenti.codice_part as  CodPart
             ,documenti.codice_azienda as  CodAzienda
             ,'' as  codiceAnagrafica
             ,'' as  ragione_sociale
             ,'' as  CodiceFiscale
             ,'' as  PartitaIVA
             ,0 as  flag_ereditato
             ,documenti.codice_sede as  SedeEmissioneDoc
             ,documenti.data_reg as  data_registrazione
             ,convert(varchar(102), documenti.data_doc, 103) as  data_doc
             ,documenti.num_doc
             ,documenti.num_prot
             ,documenti.codice_tipo_doc
             ,documenti.codice_tipo_doc_az
			 ,documenti.id_condizione_pagamento
			 ,condizioni_pagamento.descrizione as  CondizioneIncasso
             ,reg_contabili.id_sottoconto
             ,cast(sottoconti.codice as  varchar(30)) as  Codice
             ,sottoconti.descrizione as  DesSottoconto
                           --,PianoContiCompleto.codiceCee
                           --,PianoContiCompleto.descrizioneCEE
             ,sottoconti.id_conto
             ,conti.tipo_mastro  
			 ,cee.codice_esteso as  CodiceCee
			 ,cee.descrizione as  DescrizioneCEE
             ,sottoconti.codice_tipo_sottoconto_anag
             ,0 as  Num_riga
             ,'' as  voce
             ,isnull(reg_contabili.descrizione,'') as  DescrizioneRiga
             ,'' as  desArticolo
			 ,0  as   Quantita
			 ,0  as   QuantitaScaglioni
                           --,isnull(reg_analitica.segno,reg_contabili.Segno) as  Segno
             ,cast(isnull(reg_analitica.segno,reg_contabili.Segno) * isnull(reg_analitica.importo,reg_contabili.importo) as  money) as  Importo
             ,convert(varchar(102), coalesce(competenze.data_comp_da,reg_contabili.data_comp_da), 103) as  data_comp_Inizio
             ,convert(varchar(102), coalesce(competenze.data_comp_a,reg_contabili.data_comp_a), 103) as  data_comp_Fine 
             ,coalesce(centri_gestionali_reg_analitica.codice,centri_gestionali_documenti.codice,'999') as  CodCentroGest
			 ,coalesce(centri_gestionali_reg_analitica.Descrizione,centri_gestionali_documenti.Descrizione,'DaDefinire') as  CentroGestionale
             ,coalesce(centri_costo_reg_analitica.codice,centri_costo_documenti.codice,'') as  CodiceOrganizzazione
			 ,coalesce(centri_costo_reg_analitica.Descrizione,centri_costo_documenti.Descrizione,'') as  DesOrganizzazione
             ,coalesce(centri_attivita_reg_analitica.codice,centri_attivita_documenti.codice,'') as  CodiceAttivita
			 ,coalesce(centri_attivita_reg_analitica.Descrizione, centri_attivita_documenti.Descrizione,'') as  DesAttivita
				     
                           -- Evento progetto
             ,isnull((select codice from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
                      and eventi.id_evento=reg_analitica.id_evento),'') as  CodiceEventoProgetto
             ,isnull((select Descrizione from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
                      and eventi.id_evento=reg_analitica.id_evento),'') as  DesEventoProgetto
             
                           -- RIC1
             ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                      and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  CodRic1
             ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
                      and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  DesRic1
                    
             ,isnull((select codice from centri_riclass where (codice_part = reg_analitica.codice_part) and (id_centro_riclass = reg_analitica.id_centro_riclass2) and (prog_riclass = 2)), '') as  CodRic2 
             ,isnull((select descrizione from centri_riclass as  centri_riclass_1 where (codice_part = reg_analitica.codice_part) and (id_centro_riclass = reg_analitica.id_centro_riclass2) and (prog_riclass = 2)), '') as  DesRic2
             ,isnull(reg_analitica.segno,reg_contabili.Segno)*isnull(reg_analitica.importo,reg_contabili.importo) / CASE isnull(DATEDIFF(day, competenze.data_comp_da,competenze.data_comp_a), 1) WHEN 1 THEN 1 ELSE isnull(DATEDIFF(day,competenze.data_comp_da,competenze.data_comp_a), 1) + 1 END as  ImportoGG
             ,YEAR(coalesce(competenze.data_comp_da,reg_contabili.data_comp_da)) as  AnnoIniziocompetenze
             ,YEAR(coalesce(competenze.data_comp_a,reg_contabili.data_comp_a)) as  AnnoFinecompetenze
             ,coalesce(competenze.data_comp_a,documenti.data_reg) as  data_comp_a
			 ,documenti.data_reg
			 ,coalesce(competenze.data_comp_da,documenti.data_reg) as  data_comp_da
			 ,'' as  cod_serv
			 ,'' as  descr_serv
			 
			    ,reg_analitica.id_reg_analitica
				,sottoconti.tree_path
				,'CO'
				,reg_analitica.id_evento
				,reg_analitica.id_centro_riclass1
				,reg_analitica.prog_riclass1
				,reg_analitica.id_centro_riclass2
				,reg_analitica.prog_riclass2
				,coalesce(reg_analitica.id_centro_gest ,documenti.id_centro_gest,null)  
				,coalesce(reg_analitica.id_centro_costo ,documenti.id_centro_costo,null) --reg_analitica.id_centro_costo
				,coalesce(reg_analitica.id_divisione ,documenti.id_divisione,null) -- reg_analitica.id_divisione
				,coalesce(reg_analitica.id_centro_attivita ,documenti.id_centro_attivita,null) --reg_analitica.id_centro_attivita
				,coalesce(reg_analitica.id_pdc ,documenti.id_pdc,null) -- reg_analitica.id_pdc
				,reg_analitica.segno -- reg_analitica.segno
				,coalesce(reg_analitica.codice_template_fiscale ,documenti.codice_template_fiscale,null) -- reg_analitica.codice_template_fiscale

       -- into @VarAnalitica2_2
 			from    documenti 
			join reg_contabili 
			  ON documenti.codice_part = @CodicePart 
			     and (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
			     and documenti.codice_tipo_doc in('PN','INCPAG','CHAP') 
			     and documenti.codice_tipo_doc_az <>'CH'
			     and documenti.codice_part=reg_contabili.codice_part
			     and documenti.codice_azienda = reg_contabili.codice_azienda 
			     and documenti.id_documento = reg_contabili.id_documento 
			     and reg_contabili.extra_contabile=0
			     and reg_contabili.flag_ins_manuale=1 -- solo le righe inserite a mano, escludo quelle automatiche dei giroconti
			left outer join reg_analitica 
			  ON reg_analitica.codice_azienda = reg_contabili.codice_azienda 
				 and reg_analitica.id_documento = reg_contabili.id_documento 
				 and reg_analitica.id_reg_contabile = reg_contabili.id_reg_contabile 
				 and reg_analitica.id_reg_analitica_rettificata is null 
			left outer join competenze 
			  on competenze.codice_part=reg_contabili.codice_part
				 and competenze.codice_azienda=reg_contabili.codice_azienda
				 and competenze.id_documento=reg_contabili.id_documento
				 and competenze.id_competenza=reg_contabili.id_competenza
			join ratei_risconti RR 
			  on rr.id_esercizio=@Anno 
			     and rr.codice_azienda=competenze.codice_azienda 
				 and rr.id_competenza=competenze.id_competenza 
				 and rr.tipo in ('RIPA','RIAT')
			join sottoconti 
			  on reg_contabili.codice_part=sottoconti.codice_part
				 and sottoconti.id_sottoconto=reg_contabili.id_sottoconto
			join conti	
			  on sottoconti.codice_part=conti.codice_part
				 and sottoconti.id_conto=conti.id_conto
			left join cee_raccordo_sottoconti 
			  on sottoconti.[codice_part]=cee_raccordo_sottoconti.[codice_part] 
			     and sottoconti.[codice_template_fiscale]=cee_raccordo_sottoconti.[codice_template_fiscale]
				 and sottoconti.[id_pdc]=cee_raccordo_sottoconti.[id_pdc] 
				 and sottoconti.[id_sottoconto]=cee_raccordo_sottoconti.[id_sottoconto] 
				 and  [codice_tassonomia]=(@codice_tassonomia)
			left outer join cee 
			  on cee_raccordo_sottoconti.id_cee=cee.id_cee 
			     and cee.codice_tassonomia=cee_raccordo_sottoconti.codice_tassonomia
			left outer join condizioni_pagamento
			  on condizioni_pagamento.codice_azienda=documenti.codice_azienda
				 and condizioni_pagamento.id_condizione_pagamento=documenti.id_condizione_pagamento
			left outer join centri_attivita as  centri_attivita_reg_analitica 
			  on centri_attivita_reg_analitica.codice_azienda=reg_analitica.codice_azienda 
				 and centri_attivita_reg_analitica.id_centro_attivita=reg_analitica.id_centro_attivita
			left outer join centri_attivita as  centri_attivita_documenti 
			  on centri_attivita_documenti.codice_azienda=documenti.codice_azienda 
				 and centri_attivita_documenti.id_centro_attivita=documenti.id_centro_attivita
			left outer join centri_gestionali as  centri_gestionali_reg_analitica 
			  on centri_gestionali_reg_analitica.codice_part=reg_analitica.codice_part 
				 and centri_gestionali_reg_analitica.id_centro_gest=reg_analitica.id_centro_gest
			left outer join centri_gestionali as  centri_gestionali_documenti 
			  on centri_gestionali_documenti.codice_part=documenti.codice_part 
				 and centri_gestionali_documenti.id_centro_gest=documenti.id_centro_gest
			left outer join centri_costo as  centri_costo_reg_analitica 
			  on centri_costo_reg_analitica.codice_azienda=reg_analitica.codice_azienda
				 and centri_costo_reg_analitica.id_centro_costo=reg_analitica.id_centro_costo
			left outer join centri_costo as  centri_costo_documenti 
			  on centri_costo_documenti.codice_azienda=documenti.codice_azienda
				 and centri_costo_documenti.id_centro_costo=documenti.id_centro_costo
	-- considero solo i ricavi e le righe che contabilizzano
	option(recompile)
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- altre operazioni di fine esercizio: ratei attivi e passivi tutti anno vecchio
insert into @VarAnalitica11
(	CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
)

	   select documenti.codice_part as  CodPart
			 ,documenti.codice_azienda as  CodAzienda
			 ,isnull(VA.codice,'') as  CodiceAnagrafica
			 ,case when VA.ragione_sociale='' 
			       then case when VA.denominazione='' 
							 then isnull(VA.Cognome+' '+VA.nome ,'')
							 else isnull(VA.denominazione,'') 
						end
					else isnull(VA.ragione_sociale,'') 
			  end as  ragione_sociale
			 ,'' as  CodiceFiscale
			 ,'' as  PartitaIVA
			 ,0 as  flag_ereditato
			 ,documenti.codice_sede as  SedeEmissioneDoc
			 ,documenti.data_reg as  data_registrazione
			 ,convert(varchar(102),documenti.data_doc,103) as  data_doc
			 ,documenti.num_doc
			 ,documenti.num_prot
			 ,documenti.codice_tipo_doc
			 ,documenti.codice_tipo_doc_az as  tipo_doc
			 ,documenti.id_condizione_pagamento
			 ,condizioni_pagamento.descrizione as  CondizioneIncasso
			 ,sottoconti.id_sottoconto as  id_sottoconto
			 ,cast(sottoconti.codice as  varchar(30)) as  Codice
			 ,sottoconti.descrizione as  DesSottoconto
		--,cee.codice_esteso as  CodiceCee
		--,cee.descrizione as  DescrizioneCEE
			 ,sottoconti.id_conto
			 ,tipo_mastro
			 ,cee.codice_esteso as  CodiceCee
			 ,cee.descrizione as  DescrizioneCEE
			 ,sottoconti.codice_tipo_sottoconto_anag
			 ,0 as  num_riga
			 ,isnull((select articoli.codice_articolo from articoli where articoli.id_articolo= rd.id_articolo and articoli.codice_azienda=rd.codice_azienda),'') as Voce
			 ,rd.descrizione AS DescrizioneRiga
			 ,'' as  desArticolo
			 ,0  as   Quantita
			 ,0  as   QuantitaScaglioni
			 ,reg_analitica.segno * reg_analitica.importo as  Importo
			 ,'' as  data_comp_Inizio
			 ,'' as  data_comp_Fine 
             ,coalesce(centri_gestionali_reg_analitica.codice,centri_gestionali_documenti.codice,'999') as  CodCentroGest
			 ,coalesce(centri_gestionali_reg_analitica.Descrizione,centri_gestionali_documenti.Descrizione,'DaDefinire') as  CentroGestionale
             ,coalesce(centri_costo_reg_analitica.codice,centri_costo_documenti.codice,'') as  CodiceOrganizzazione
			 ,coalesce(centri_costo_reg_analitica.Descrizione,centri_costo_documenti.Descrizione,'') as  DesOrganizzazione
             ,coalesce(centri_attivita_reg_analitica.codice,centri_attivita_documenti.codice,'') as  CodiceAttivita
			 ,coalesce(centri_attivita_reg_analitica.Descrizione, centri_attivita_documenti.Descrizione,'') as  DesAttivita
				
								-- Evento progetto
			 ,isnull((select codice from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
					  and eventi.id_evento=reg_analitica.id_evento),'') as  CodiceEventoProgetto
			 ,isnull((select Descrizione from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
					  and eventi.id_evento=reg_analitica.id_evento),'') as  DesEventoProgetto
	
								-- RIC1
			 ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
					  and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  CodRic1
			 ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
					  and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  DesRic1

			 ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
					  and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass2 and centri_riclass.prog_riclass=2),'') as  CodRic2
			 ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
					  and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass2 and centri_riclass.prog_riclass=2),'') as  DesRic2
		
			 ,reg_analitica.segno*reg_analitica.importo / CASE isnull(DATEDIFF(day, competenze.data_comp_da,competenze.data_comp_a), 1) WHEN 1 THEN 1 ELSE isnull(DATEDIFF(day,competenze.data_comp_da,competenze.data_comp_a), 1) + 1 END as  ImportoGG
             ,YEAR(coalesce(competenze.data_comp_da,documenti.data_comp_da)) as  AnnoIniziocompetenze
             ,YEAR(coalesce(competenze.data_comp_a,documenti.data_comp_a)) as  AnnoFinecompetenze
             ,coalesce(competenze.data_comp_a,documenti.data_comp) as  data_comp_a
			 ,documenti.data_reg
			 ,coalesce(competenze.data_comp_da,documenti.data_comp) as  data_comp_da
			 ,'' as  cod_serv
			 ,'' as  descr_serv
			 
			    ,reg_analitica.id_reg_analitica
				,sottoconti.tree_path
				,'CO'
				,reg_analitica.id_evento
				,reg_analitica.id_centro_riclass1
				,reg_analitica.prog_riclass1
				,reg_analitica.id_centro_riclass2
				,reg_analitica.prog_riclass2
				,coalesce(reg_analitica.id_centro_gest ,documenti.id_centro_gest,null)  
				,coalesce(reg_analitica.id_centro_costo ,documenti.id_centro_costo,null) --reg_analitica.id_centro_costo
				,coalesce(reg_analitica.id_divisione ,documenti.id_divisione,null) -- reg_analitica.id_divisione
				,coalesce(reg_analitica.id_centro_attivita ,documenti.id_centro_attivita,null) --reg_analitica.id_centro_attivita
				,coalesce(reg_analitica.id_pdc ,documenti.id_pdc,null) -- reg_analitica.id_pdc
				,reg_analitica.segno -- reg_analitica.segno
				,coalesce(reg_analitica.codice_template_fiscale ,documenti.codice_template_fiscale,null) -- reg_analitica.codice_template_fiscale

		--into @VarAnalitica11
		from documenti 
		join reg_analitica 
		  ON documenti.codice_part = @CodicePart 
		     and (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
		     and documenti.anno=@Anno
		--and sottoconti.codice = @Sottoconto
	         and documenti.codice_tipo_doc ='RARI'
		     and documenti.codice_tipo_doc_az not in ('RIAT','RIPA')
	         and isnull(documenti.tipo_rettifica,'')<>'RRAE'
		     and reg_analitica.codice_azienda = documenti.codice_azienda 
		     and reg_analitica.id_documento = documenti.id_documento
		left outer join reg_analitica RegAnaliticaRettificata 
		  on reg_analitica.codice_azienda=RegAnaliticaRettificata.codice_azienda 
		     and reg_analitica.id_reg_analitica_rettificata=RegAnaliticaRettificata.id_reg_analitica
		left outer join righe_documento rd 
		  on RegAnaliticaRettificata.codice_azienda=rd.codice_azienda
		     and RegAnaliticaRettificata.id_documento=rd.id_documento 
			 and rd.id_riga_documento=RegAnaliticaRettificata.id_riga_documento -- vado a cercare la riga originale che ha creato il movimento del rateo se c'è
		left outer join reg_contabili rc 
		  on RegAnaliticaRettificata.codice_azienda=rc.codice_azienda 
		     and RegAnaliticaRettificata.id_documento=rc.id_documento 
			 and rc.id_reg_contabile=RegAnaliticaRettificata.id_reg_contabile -- vado a cercare la riga originale che ha creato il movimento del rateo se c'è
		left outer join competenze 
		  on competenze.codice_azienda=RegAnaliticaRettificata.codice_azienda 
		     and competenze.id_documento=RegAnaliticaRettificata.id_documento 
			 and competenze.id_competenza=isnull(rd.id_competenza,rc.id_competenza) -- della riga originale o dalla reg_contabile originale prendo la competenza di origine
		left outer join centri_gestionali CG 
		  on CG.codice_part=reg_analitica.codice_part 
		     and CG.id_centro_gest=reg_analitica.id_centro_gest
		left outer join centri_attivita CATT 
		  on CATT.codice_azienda=reg_analitica.codice_azienda 
		     and CATT.id_centro_attivita=reg_analitica.id_centro_attivita
		left outer join centri_gestionali CGT 
		  on CGT.codice_part=documenti.codice_part 
		     and CGT.id_centro_gest=documenti.id_centro_gest
		join sottoconti 
		  on reg_analitica.codice_part=sottoconti.codice_part
		     and sottoconti.id_sottoconto=reg_analitica.id_sottoconto
		join conti	
		  on sottoconti.codice_part=conti.codice_part
		     and sottoconti.id_conto=conti.id_conto
		left outer join reg_analitica AnaRET 
		  on AnaRet.codice_part=reg_analitica.codice_part 
		     and AnaRet.codice_azienda=reg_analitica.codice_azienda 
			 and AnaRet.id_reg_analitica=reg_analitica.id_reg_analitica_rettificata
		left outer join Documenti ARD 
		  on AnaRet.codice_part=ARD.codice_part 
		     and AnaRet.codice_azienda=ARD.codice_azienda 
			 and AnaRet.id_documento=ARD.id_documento
		left outer join righe_documento ARRD 
		  on AnaRet.codice_part=ARRD.codice_part 
		     and AnaRet.codice_azienda=ARRD.codice_azienda 
			 and AnaRet.id_documento=ARRD.id_documento 
			 and AnaRet.id_riga_documento=ARRD.id_riga_documento
		left outer join @VarAnagrafica VA 
		  on ARD.id_anagrafica=VA.id_anagrafica 
		     and ARD.codice_part=VA.codice_part
		left outer join articoli 
		  on articoli.id_articolo= ARRD.id_articolo 
		     and articoli.codice_azienda=ARRD.codice_azienda
		left outer join tipi_doc_az 
		  on tipi_doc_az.codice_azienda=documenti.codice_azienda
		     and tipi_doc_az.codice_tipo_doc=documenti.codice_tipo_doc
		     and tipi_doc_az.codice_tipo_doc_az=documenti.codice_tipo_doc_az	
		left join cee_raccordo_sottoconti 
		  on sottoconti.[codice_part]=cee_raccordo_sottoconti.[codice_part] 
			 and sottoconti.[codice_template_fiscale]=cee_raccordo_sottoconti.[codice_template_fiscale]
	         and sottoconti.[id_pdc]=cee_raccordo_sottoconti.[id_pdc] 
			 and sottoconti.[id_sottoconto]=cee_raccordo_sottoconti.[id_sottoconto] 
			 and  [codice_tassonomia]=(@codice_tassonomia)
	    left outer join cee 
		  on cee_raccordo_sottoconti.id_cee=cee.id_cee 
		     and cee.codice_tassonomia=cee_raccordo_sottoconti.codice_tassonomia
	    left outer join condizioni_pagamento
		  on condizioni_pagamento.codice_azienda=documenti.codice_azienda
		     and condizioni_pagamento.id_condizione_pagamento=documenti.id_condizione_pagamento
		left outer join centri_attivita as  centri_attivita_reg_analitica 
		  on centri_attivita_reg_analitica.codice_azienda=reg_analitica.codice_azienda 
			 and centri_attivita_reg_analitica.id_centro_attivita=reg_analitica.id_centro_attivita
		left outer join centri_attivita as  centri_attivita_documenti 
		  on centri_attivita_documenti.codice_azienda=documenti.codice_azienda 
			 and centri_attivita_documenti.id_centro_attivita=documenti.id_centro_attivita
		left outer join centri_gestionali as  centri_gestionali_reg_analitica 
		  on centri_gestionali_reg_analitica.codice_part=reg_analitica.codice_part 
			 and centri_gestionali_reg_analitica.id_centro_gest=reg_analitica.id_centro_gest
		left outer join centri_gestionali as  centri_gestionali_documenti 
		  on centri_gestionali_documenti.codice_part=documenti.codice_part 
			 and centri_gestionali_documenti.id_centro_gest=documenti.id_centro_gest
		left outer join centri_costo as  centri_costo_reg_analitica 
		  on centri_costo_reg_analitica.codice_azienda=reg_analitica.codice_azienda
			 and centri_costo_reg_analitica.id_centro_costo=reg_analitica.id_centro_costo
		left outer join centri_costo as  centri_costo_documenti 
		  on centri_costo_documenti.codice_azienda=documenti.codice_azienda
			 and centri_costo_documenti.id_centro_costo=documenti.id_centro_costo
	-- considero solo i ricavi e le righe che contabilizzano			
		WHERE year(competenze.data_comp_a)=@Anno
	option(recompile)

-- altre operazioni di fine esercizio: ratei attivi e passivi parte anno vecchio e parte anno nuovo
insert into @VarAnalitica12
(	CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
)

	   select  documenti.codice_part as  CodPart
			  ,documenti.codice_azienda as  CodAzienda
			  ,isnull(VA.codice,'') as  CodiceAnagrafica
			  ,case when VA.ragione_sociale='' 
					then case when VA.denominazione='' 
					          then isnull(VA.Cognome+' '+VA.nome ,'')
							  else isnull(VA.denominazione,'') 
						  end
					else isnull(VA.ragione_sociale,'') 
			   end as  ragione_sociale
			 ,'' as  CodiceFiscale
			 ,'' as  PartitaIVA
			 ,0 as  flag_ereditato
			 ,documenti.codice_sede as  SedeEmissioneDoc
			 ,documenti.data_reg as  data_registrazione
			 ,convert(varchar(102),documenti.data_doc,103) as  data_doc
			 ,documenti.num_doc
			 ,documenti.num_prot
			 ,documenti.codice_tipo_doc
			 ,documenti.codice_tipo_doc_az as  tipo_doc
			 ,documenti.id_condizione_pagamento
			 ,condizioni_pagamento.descrizione as  CondizioneIncasso
			 ,sottoconti.id_sottoconto as  id_sottoconto
			 ,cast(sottoconti.codice as  varchar(30)) as  Codice
			 ,sottoconti.descrizione as  DesSottoconto
		--,cee.codice_esteso as  CodiceCee
		--,cee.descrizione as  DescrizioneCEE
			 ,sottoconti.id_conto
			 ,tipo_mastro
			 ,cee.codice_esteso as  CodiceCee
			 ,cee.descrizione as  DescrizioneCEE
			 ,sottoconti.codice_tipo_sottoconto_anag
			 ,0 as  num_riga
			 ,isnull((select articoli.codice_articolo from articoli where articoli.id_articolo= rd.id_articolo and articoli.codice_azienda=rd.codice_azienda),'') as Voce
			 ,rd.descrizione AS DescrizioneRiga
			 ,'' as  desArticolo
			 ,0  as   Quantita
			 ,0  as   QuantitaScaglioni
			 ,reg_analitica.segno * reg_analitica.importo as  Importo
			 ,'' as  data_comp_Inizio
			 ,'' as  data_comp_Fine 
             ,coalesce(centri_gestionali_reg_analitica.codice,centri_gestionali_documenti.codice,'999') as  CodCentroGest
			 ,coalesce(centri_gestionali_reg_analitica.Descrizione,centri_gestionali_documenti.Descrizione,'DaDefinire') as  CentroGestionale
             ,coalesce(centri_costo_reg_analitica.codice,centri_costo_documenti.codice,'') as  CodiceOrganizzazione
			 ,coalesce(centri_costo_reg_analitica.Descrizione,centri_costo_documenti.Descrizione,'') as  DesOrganizzazione
             ,coalesce(centri_attivita_reg_analitica.codice,centri_attivita_documenti.codice,'') as  CodiceAttivita
			 ,coalesce(centri_attivita_reg_analitica.Descrizione, centri_attivita_documenti.Descrizione,'') as  DesAttivita
				
												-- Evento progetto
			 ,isnull((select codice from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
					  and eventi.id_evento=reg_analitica.id_evento),'') as  CodiceEventoProgetto
			 ,isnull((select Descrizione from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
					  and eventi.id_evento=reg_analitica.id_evento),'') as  DesEventoProgetto
	
												-- RIC1
			 ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
					  and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  CodRic1
			 ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
					  and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  DesRic1

			 ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
					  and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass2 and centri_riclass.prog_riclass=2),'') as  CodRic2
			 ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
					  and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass2 and centri_riclass.prog_riclass=2),'') as  DesRic2
		
			 ,reg_analitica.segno*reg_analitica.importo / CASE isnull(DATEDIFF(day, competenze.data_comp_da,@Anno+'-12-31'), 1) WHEN 1 THEN 1 ELSE isnull(DATEDIFF(day,competenze.data_comp_da,@Anno+'-12-31'), 1) + 1 END as  ImportoGG
             ,YEAR(coalesce(competenze.data_comp_da,documenti.data_comp_da)) as  AnnoIniziocompetenze
             ,YEAR(coalesce(@Anno+'-12-31',documenti.data_comp_a)) as  AnnoFinecompetenze
             ,coalesce(@Anno+'-12-31',documenti.data_comp) as  data_comp_a
			 ,documenti.data_reg
			 ,coalesce(competenze.data_comp_da,documenti.data_comp) as  data_comp_da
			 ,'' as  cod_serv
			 ,'' as  descr_serv
			 
			    ,reg_analitica.id_reg_analitica
				,sottoconti.tree_path
				,'CO'
				,reg_analitica.id_evento
				,reg_analitica.id_centro_riclass1
				,reg_analitica.prog_riclass1
				,reg_analitica.id_centro_riclass2
				,reg_analitica.prog_riclass2
				,coalesce(reg_analitica.id_centro_gest ,documenti.id_centro_gest,null)  
				,coalesce(reg_analitica.id_centro_costo ,documenti.id_centro_costo,null) --reg_analitica.id_centro_costo
				,coalesce(reg_analitica.id_divisione ,documenti.id_divisione,null) -- reg_analitica.id_divisione
				,coalesce(reg_analitica.id_centro_attivita ,documenti.id_centro_attivita,null) --reg_analitica.id_centro_attivita
				,coalesce(reg_analitica.id_pdc ,documenti.id_pdc,null) -- reg_analitica.id_pdc
				,reg_analitica.segno -- reg_analitica.segno
				,coalesce(reg_analitica.codice_template_fiscale ,documenti.codice_template_fiscale,null) -- reg_analitica.codice_template_fiscale

		--into @VarAnalitica12
		from    documenti 
		join reg_analitica
		  ON documenti.codice_part = @CodicePart 
		     and (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
			 and documenti.anno=@Anno
		--and sottoconti.codice = @Sottoconto
			 and documenti.codice_tipo_doc ='RARI'
			 and documenti.codice_tipo_doc_az not in ('RIAT','RIPA')
			 and isnull(documenti.tipo_rettifica,'')<>'RRAE'
			 and reg_analitica.codice_azienda = documenti.codice_azienda 
			 and reg_analitica.id_documento = documenti.id_documento
		left outer join reg_analitica RegAnaliticaRettificata 
		  on reg_analitica.codice_azienda=RegAnaliticaRettificata.codice_azienda 
		     and reg_analitica.id_reg_analitica_rettificata=RegAnaliticaRettificata.id_reg_analitica
		left outer join righe_documento rd 
		  on RegAnaliticaRettificata.codice_azienda=rd.codice_azienda 
		     and RegAnaliticaRettificata.id_documento=rd.id_documento 
			 and rd.id_riga_documento=RegAnaliticaRettificata.id_riga_documento -- vado a cercare la riga originale che ha creato il movimento del rateo se c'è
		left outer join reg_contabili rc 
		  on RegAnaliticaRettificata.codice_azienda=rc.codice_azienda 
		     and RegAnaliticaRettificata.id_documento=rc.id_documento 
			 and rc.id_reg_contabile=RegAnaliticaRettificata.id_reg_contabile -- vado a cercare la riga originale che ha creato il movimento del rateo se c'è
		left outer join competenze 
		  on competenze.codice_azienda=RegAnaliticaRettificata.codice_azienda 
		     and competenze.id_documento=RegAnaliticaRettificata.id_documento 
			 and competenze.id_competenza=isnull(rd.id_competenza,rc.id_competenza) -- della riga originale o dalla reg_contabile originale prendo la competenza di origine

		left outer join centri_gestionali CG 
		  on CG.codice_part=reg_analitica.codice_part 
		     and CG.id_centro_gest=reg_analitica.id_centro_gest
		left outer join centri_attivita CATT 
		  on CATT.codice_azienda=reg_analitica.codice_azienda 
		     and CATT.id_centro_attivita=reg_analitica.id_centro_attivita
		left outer join centri_gestionali CGT 
		  on CGT.codice_part=documenti.codice_part 
		     and CGT.id_centro_gest=documenti.id_centro_gest
		
		join sottoconti 
		  on reg_analitica.codice_part=sottoconti.codice_part
			 and sottoconti.id_sottoconto=reg_analitica.id_sottoconto
		
		join conti	
		  on sottoconti.codice_part=conti.codice_part
			 and sottoconti.id_conto=conti.id_conto
		left outer join reg_analitica AnaRET 
		  on AnaRet.codice_part=reg_analitica.codice_part 
			 and AnaRet.codice_azienda=reg_analitica.codice_azienda 
			 and AnaRet.id_reg_analitica=reg_analitica.id_reg_analitica_rettificata
		left outer join Documenti ARD 
		  on AnaRet.codice_part=ARD.codice_part 
		     and AnaRet.codice_azienda=ARD.codice_azienda 
			 and AnaRet.id_documento=ARD.id_documento
		left outer join righe_documento ARRD 
		  on AnaRet.codice_part=ARRD.codice_part 
		     and AnaRet.codice_azienda=ARRD.codice_azienda 
			 and AnaRet.id_documento=ARRD.id_documento 
			 and AnaRet.id_riga_documento=ARRD.id_riga_documento
		left outer join @VarAnagrafica VA 
		  on ARD.id_anagrafica=VA.id_anagrafica 
			 and ARD.codice_part=VA.codice_part
		left outer join articoli 
		  on articoli.id_articolo= ARRD.id_articolo 
		     and articoli.codice_azienda=ARRD.codice_azienda
		left outer join tipi_doc_az 
		  on tipi_doc_az.codice_azienda=documenti.codice_azienda
			 and tipi_doc_az.codice_tipo_doc=documenti.codice_tipo_doc
		     and tipi_doc_az.codice_tipo_doc_az=documenti.codice_tipo_doc_az	
		left join cee_raccordo_sottoconti 
		  on sottoconti.[codice_part]=cee_raccordo_sottoconti.[codice_part] 
		     and sottoconti.[codice_template_fiscale]=cee_raccordo_sottoconti.[codice_template_fiscale]
		     and sottoconti.[id_pdc]=cee_raccordo_sottoconti.[id_pdc] 
			 and sottoconti.[id_sottoconto]=cee_raccordo_sottoconti.[id_sottoconto] 
			 and  [codice_tassonomia]=(@codice_tassonomia)
		left outer join cee 
		  on cee_raccordo_sottoconti.id_cee=cee.id_cee 
		     and cee.codice_tassonomia=cee_raccordo_sottoconti.codice_tassonomia
		left outer join condizioni_pagamento
		  on condizioni_pagamento.codice_azienda=documenti.codice_azienda
			 and condizioni_pagamento.id_condizione_pagamento=documenti.id_condizione_pagamento
		left outer join centri_attivita as  centri_attivita_reg_analitica 
		  on centri_attivita_reg_analitica.codice_azienda=reg_analitica.codice_azienda 
			 and centri_attivita_reg_analitica.id_centro_attivita=reg_analitica.id_centro_attivita
		left outer join centri_attivita as  centri_attivita_documenti 
		  on centri_attivita_documenti.codice_azienda=documenti.codice_azienda 
			 and centri_attivita_documenti.id_centro_attivita=documenti.id_centro_attivita
		left outer join centri_gestionali as  centri_gestionali_reg_analitica 
		  on centri_gestionali_reg_analitica.codice_part=reg_analitica.codice_part 
			 and centri_gestionali_reg_analitica.id_centro_gest=reg_analitica.id_centro_gest
		left outer join centri_gestionali as  centri_gestionali_documenti 
		  on centri_gestionali_documenti.codice_part=documenti.codice_part 
			 and centri_gestionali_documenti.id_centro_gest=documenti.id_centro_gest
		left outer join centri_costo as  centri_costo_reg_analitica 
		  on centri_costo_reg_analitica.codice_azienda=reg_analitica.codice_azienda
			 and centri_costo_reg_analitica.id_centro_costo=reg_analitica.id_centro_costo
		left outer join centri_costo as  centri_costo_documenti 
		  on centri_costo_documenti.codice_azienda=documenti.codice_azienda
			 and centri_costo_documenti.id_centro_costo=documenti.id_centro_costo
	-- considero solo i ricavi e le righe che contabilizzano
		WHERE year(competenze.data_comp_a)>@Anno
	option(recompile)
-- altre operazioni di fine esercizio: cespiti  senz comptetenza
insert into @VarAnalitica13
(	CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
)

	   select documenti.codice_part as  CodPart
			 ,documenti.codice_azienda as  CodAzienda
			 ,isnull(VA.codice,'') as  CodiceAnagrafica
			 ,case when VA.ragione_sociale='' 
				   then case when VA.denominazione='' 
							 then isnull(VA.Cognome+' '+VA.nome ,'')
							 else isnull(VA.denominazione,'') 
					    end
				   else isnull(VA.ragione_sociale,'') 
			  end as  ragione_sociale
			 ,'' as  CodiceFiscale
			 ,'' as  PartitaIVA
			 ,0 as  flag_ereditato
			 ,documenti.codice_sede as  SedeEmissioneDoc
			 ,documenti.data_reg as  data_registrazione
			 ,convert(varchar(102),documenti.data_doc,103) as  data_doc
			 ,documenti.num_doc
			 ,documenti.num_prot
			 ,documenti.codice_tipo_doc
			 ,documenti.codice_tipo_doc_az as  tipo_doc
			 ,documenti.id_condizione_pagamento
			 ,condizioni_pagamento.descrizione as  CondizioneIncasso
			 ,sottoconti.id_sottoconto as  id_sottoconto
			 ,cast(sottoconti.codice as  varchar(30)) as  Codice
			 ,sottoconti.descrizione as  DesSottoconto
		--,cee.codice_esteso as  CodiceCee
		--,cee.descrizione as  DescrizioneCEE
			 ,sottoconti.id_conto
			 ,tipo_mastro
			 ,cee.codice_esteso as  CodiceCee
			 ,cee.descrizione as  DescrizioneCEE
			 ,sottoconti.codice_tipo_sottoconto_anag
			 ,0 as  num_riga
			 ,''as voce
			 ,'' as  DescrizioneRiga
			 ,'' as  desArticolo
			 ,0  as   Quantita
			 ,0  as   QuantitaScaglioni
			 ,reg_analitica.segno * reg_analitica.importo as  Importo
			 ,'' as  data_comp_Inizio
			 ,'' as  data_comp_Fine 
             ,coalesce(centri_gestionali_reg_analitica.codice,centri_gestionali_documenti.codice,'999') as  CodCentroGest
			 ,coalesce(centri_gestionali_reg_analitica.Descrizione,centri_gestionali_documenti.Descrizione,'DaDefinire') as  CentroGestionale
             ,coalesce(centri_costo_reg_analitica.codice,centri_costo_documenti.codice,'') as  CodiceOrganizzazione
			 ,coalesce(centri_costo_reg_analitica.Descrizione,centri_costo_documenti.Descrizione,'') as  DesOrganizzazione
             ,coalesce(centri_attivita_reg_analitica.codice,centri_attivita_documenti.codice,'') as  CodiceAttivita
			 ,coalesce(centri_attivita_reg_analitica.Descrizione, centri_attivita_documenti.Descrizione,'') as  DesAttivita
				
												 -- Evento progetto
			 ,isnull((select codice from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
					  and eventi.id_evento=reg_analitica.id_evento),'') as  CodiceEventoProgetto
			 ,isnull((select Descrizione from eventi where eventi.codice_azienda=reg_analitica.codice_azienda 
					  and eventi.id_evento=reg_analitica.id_evento),'') as  DesEventoProgetto
	
												 -- RIC1
			 ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
					  and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  CodRic1
			 ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
					  and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass1 and centri_riclass.prog_riclass=1),'') as  DesRic1

			 ,isnull((select codice from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
					  and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass2 and centri_riclass.prog_riclass=2),'') as  CodRic2
			 ,isnull((select descrizione from centri_riclass  where centri_riclass.codice_part=reg_analitica.codice_part 
					  and centri_riclass.id_centro_riclass=reg_analitica.id_centro_riclass2 and centri_riclass.prog_riclass=2),'') as  DesRic2
			 ,reg_analitica.segno*reg_analitica.importo as  ImportoGG
			 ,YEAR(documenti.data_comp) as  AnnoIniziocompetenze
			 ,YEAR(documenti.data_comp) as  AnnoFinecompetenze
			 ,documenti.data_comp as  data_comp_a
			 ,documenti.data_reg as  data_reg
			 ,documenti.data_comp as  data_comp_da
			 ,'' as  cod_serv
			 ,'' as  descr_serv
			 
			    ,reg_analitica.id_reg_analitica
				,sottoconti.tree_path
				,'CO'
				,reg_analitica.id_evento
				,reg_analitica.id_centro_riclass1
				,reg_analitica.prog_riclass1
				,reg_analitica.id_centro_riclass2
				,reg_analitica.prog_riclass2
				,coalesce(reg_analitica.id_centro_gest ,documenti.id_centro_gest,null)  
				,coalesce(reg_analitica.id_centro_costo ,documenti.id_centro_costo,null) --reg_analitica.id_centro_costo
				,coalesce(reg_analitica.id_divisione ,documenti.id_divisione,null) -- reg_analitica.id_divisione
				,coalesce(reg_analitica.id_centro_attivita ,documenti.id_centro_attivita,null) --reg_analitica.id_centro_attivita
				,coalesce(reg_analitica.id_pdc ,documenti.id_pdc,null) -- reg_analitica.id_pdc
				, reg_analitica.segno
				,coalesce(reg_analitica.codice_template_fiscale ,documenti.codice_template_fiscale,null) -- reg_analitica.codice_template_fiscale

		--into @VarAnalitica13
		from documenti 
		join reg_analitica 
		  on documenti.codice_part = @CodicePart 
		     and (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
			 and documenti.anno=@Anno
			 and documenti.codice_tipo_doc ='CSPT'
			 and reg_analitica.codice_azienda = documenti.codice_azienda 
			 and reg_analitica.id_documento = documenti.id_documento
		left outer join centri_gestionali CG 
		  on CG.codice_part=reg_analitica.codice_part 
		     and CG.id_centro_gest=reg_analitica.id_centro_gest
		left outer join centri_attivita CATT 
		  on CATT.codice_azienda=reg_analitica.codice_azienda 
		     and CATT.id_centro_attivita=reg_analitica.id_centro_attivita
		left outer join centri_gestionali CGT 
		  on CGT.codice_part=documenti.codice_part 
		     and CGT.id_centro_gest=documenti.id_centro_gest
		join sottoconti 
		  on reg_analitica.codice_part=sottoconti.codice_part
			 and sottoconti.id_sottoconto=reg_analitica.id_sottoconto
		join conti	
		  on sottoconti.codice_part=conti.codice_part
			 and sottoconti.id_conto=conti.id_conto
		left outer join reg_analitica AnaRET 
		  on AnaRet.codice_part=reg_analitica.codice_part 
		     and AnaRet.codice_azienda=reg_analitica.codice_azienda 
			 and AnaRet.id_reg_analitica=reg_analitica.id_reg_analitica_rettificata
		left outer join Documenti ARD 
		  on AnaRet.codice_part=ARD.codice_part 
		     and AnaRet.codice_azienda=ARD.codice_azienda 
			 and AnaRet.id_documento=ARD.id_documento
		left outer join righe_documento ARRD 
		  on AnaRet.codice_part=ARRD.codice_part 
		     and AnaRet.codice_azienda=ARRD.codice_azienda 
			 and AnaRet.id_documento=ARRD.id_documento 
			 and AnaRet.id_riga_documento=ARRD.id_riga_documento
		left outer join @VarAnagrafica VA
		  on ARD.id_anagrafica=VA.id_anagrafica 
		     and ARD.codice_part=VA.codice_part
		left outer join articoli 
		  on  articoli.id_articolo= ARRD.id_articolo 
		      and articoli.codice_azienda=ARRD.codice_azienda
		left outer join tipi_doc_az 
		  on tipi_doc_az.codice_azienda=documenti.codice_azienda
			 and tipi_doc_az.codice_tipo_doc=documenti.codice_tipo_doc
			 and tipi_doc_az.codice_tipo_doc_az=documenti.codice_tipo_doc_az	
		left join cee_raccordo_sottoconti 
		  on sottoconti.[codice_part]=cee_raccordo_sottoconti.[codice_part] 
			 and sottoconti.[codice_template_fiscale]=cee_raccordo_sottoconti.[codice_template_fiscale]
			 and sottoconti.[id_pdc]=cee_raccordo_sottoconti.[id_pdc] 
			 and sottoconti.[id_sottoconto]=cee_raccordo_sottoconti.[id_sottoconto] 
			 and  [codice_tassonomia]=(@codice_tassonomia)
		left outer join cee 
		  on cee_raccordo_sottoconti.id_cee=cee.id_cee 
			 and cee.codice_tassonomia=cee_raccordo_sottoconti.codice_tassonomia
		left outer join condizioni_pagamento
		  on condizioni_pagamento.codice_azienda=documenti.codice_azienda
			 and condizioni_pagamento.id_condizione_pagamento=documenti.id_condizione_pagamento
		left outer join centri_attivita as  centri_attivita_reg_analitica 
		  on centri_attivita_reg_analitica.codice_azienda=reg_analitica.codice_azienda 
			 and centri_attivita_reg_analitica.id_centro_attivita=reg_analitica.id_centro_attivita
		left outer join centri_attivita as  centri_attivita_documenti 
		  on centri_attivita_documenti.codice_azienda=documenti.codice_azienda 
			 and centri_attivita_documenti.id_centro_attivita=documenti.id_centro_attivita
		left outer join centri_gestionali as  centri_gestionali_reg_analitica 
		  on centri_gestionali_reg_analitica.codice_part=reg_analitica.codice_part 
			 and centri_gestionali_reg_analitica.id_centro_gest=reg_analitica.id_centro_gest
		left outer join centri_gestionali as  centri_gestionali_documenti 
		  on centri_gestionali_documenti.codice_part=documenti.codice_part 
			 and centri_gestionali_documenti.id_centro_gest=documenti.id_centro_gest
		left outer join centri_costo as  centri_costo_reg_analitica 
		  on centri_costo_reg_analitica.codice_azienda=reg_analitica.codice_azienda
			 and centri_costo_reg_analitica.id_centro_costo=reg_analitica.id_centro_costo
		left outer join centri_costo as  centri_costo_documenti 
		  on centri_costo_documenti.codice_azienda=documenti.codice_azienda
			 and centri_costo_documenti.id_centro_costo=documenti.id_centro_costo
	-- considero solo i ricavi e le righe che contabilizzano
	option(recompile)




-----------------------------------------------------------------------------CAlendario Pivot------------------------------------------------------------------------
--   declare @Anno varchar(4)='2015'  
-- parto dalla Analitica1
insert into @VarPivotDate3
	   select distinct
			  Data_da
			 ,Data_a
			 ,[1] as  Mese_1 
			 ,[2] as  Mese_2 
			 ,[3] as  Mese_3 
			 ,[4] as  Mese_4
			 ,[5] as  Mese_5
			 ,[6] as  Mese_6
		     ,[7] as  Mese_7
			 ,[8] as  Mese_8
			 ,[9] as  Mese_9
			 ,[10] as  Mese_10
			 ,[11] as  Mese_11
			 ,[12] as  Mese_12
 --     into @VarPivotDate3
		 from (
               select distinct
                      coalesce(V.data_comp_da,V.data_registrazione) as  Data_da
                     ,coalesce(V.data_comp_a,V.data_registrazione)  as  Data_a
                     ,CalendarDate,[CalendarMonth] 
               from @VarAnalitica1 V
               left join calendario  
			     on CalendarDate>=V.data_comp_da 
				    and CalendarDate<= V.data_comp_a 
					and calendaryear=@Anno 
				) p
		PIVOT   (
				 COUNT (CalendarDate)
				 FOR [CalendarMonth] IN ([1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11],[12])
				) as  pvt
	 -- unisco con la analitica1_1
		union all
			  select distinct
					 Data_da
					,Data_a
					,[1] as Mese_1
					,[2] as Mese_2
					,[3] as Mese_3
					,[4] as Mese_4
					,[5] as Mese_5
					,[6] as Mese_6
					,[7] as Mese_7
					,[8] as Mese_8
					,[9] as Mese_9
					,[10] as Mese_10
					,[11] as Mese_11
					,[12] as Mese_12
               from (
                     select distinct
							coalesce(V.data_comp_da,V.data_registrazione) as  Data_da
						   ,coalesce(V.data_comp_a,V.data_registrazione) as  Data_a
						   ,CalendarDate,
						   [CalendarMonth] 
					  from @VarAnalitica1_1 V
					  left join calendario  
						on CalendarDate>=V.data_comp_da  
						   and CalendarDate<= V.data_comp_a 
						   and  calendaryear=@Anno  
					) p
				PIVOT (
					   COUNT (CalendarDate)
					   FOR [CalendarMonth] IN ([1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11],[12])
					  ) as  pvt
		-- unisco con la analitica1_2
		union all
			  select distinct
					 Data_da
					,Data_a
					,[1] as  Mese_1
					,[2] as  Mese_2
					,[3] as  Mese_3
					,[4] as  Mese_4
					,[5] as  Mese_5
					,[6] as  Mese_6
					,[7] as  Mese_7
					,[8] as  Mese_8
					,[9] as  Mese_9
					,[10] as  Mese_10
					,[11] as  Mese_11
					,[12] as  Mese_12
              from (
                    select distinct
						   V.data_comp_da as  Data_da
						  ,V.data_comp_a as  Data_a
						  ,CalendarDate,
						   [CalendarMonth] 
					 from @VarAnalitica1_2 V
                     left join calendario  
					   on CalendarDate>=V.data_comp_da 
					      and CalendarDate<= V.data_comp_a 
						  and calendaryear=@Anno 
					) p
			   PIVOT (
					  COUNT (CalendarDate)
					  FOR [CalendarMonth] IN ([1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11],[12])
					 ) as  pvt
	-- unisco con la analitica1_3
	   union all
	         select distinct
					Data_da
				   ,Data_a
				   ,[1] as Mese_1
				   ,[2] as Mese_2
				   ,[3] as Mese_3
				   ,[4] as Mese_4
				   ,[5] as Mese_5
				   ,[6] as Mese_6
				   ,[7] as Mese_7
				   ,[8] as Mese_8
				   ,[9] as Mese_9
				   ,[10] as Mese_10
				   ,[11] as Mese_11
				   ,[12] as  Mese_12
              from (
                    select  distinct
							V.data_comp_da as  Data_da
						   ,V.data_comp_a as  Data_a
						   ,CalendarDate
						   ,[CalendarMonth] 
					from @VarAnalitica1_3 V
                    left join calendario  
					  on CalendarDate>=V.data_comp_da 
					     and CalendarDate<= V.data_comp_a 
						 and  calendaryear=@Anno 
				    ) p
			  PIVOT (
				     COUNT (CalendarDate)
					 FOR [CalendarMonth] IN ([1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11],[12])
				    ) as  pvt
		-- unisco con la analitica1_4
	   union all
	         select distinct
					Data_da
				   ,Data_a
				   ,[1] as Mese_1
				   ,[2] as Mese_2
				   ,[3] as Mese_3
				   ,[4] as Mese_4
				   ,[5] as Mese_5
				   ,[6] as Mese_6
				   ,[7] as Mese_7
				   ,[8] as Mese_8
				   ,[9] as Mese_9
				   ,[10] as Mese_10
				   ,[11] as Mese_11
				   ,[12] as  Mese_12
              from (
                    select distinct
						   V.data_comp_da as  Data_da
						  ,V.data_comp_a as  Data_a
						  ,CalendarDate
						  ,[CalendarMonth] 
					from @VarAnalitica1_4 V
                    left join calendario  
					  on CalendarDate>=V.data_comp_da 
					     and CalendarDate<= V.data_comp_a 
						 and  calendaryear=@Anno 
					) p
			  PIVOT (
					 COUNT (CalendarDate)
					 FOR [CalendarMonth] IN ([1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11],[12])
					 ) as  pvt
--	option(recompile) 

-- seconda PIVOT di Analitica2 che metto in analitica4
insert into @VarPivotDate4
       select distinct
              Data_da
             ,Data_a
             ,[1] as Mese_1 
			 ,[2] as Mese_2 
			 ,[3] as Mese_3
			 ,[4] as Mese_4
			 ,[5] as Mese_5
			 ,[6] as Mese_6
			 ,[7] as Mese_7
			 ,[8] as Mese_8
			 ,[9] as Mese_9
			 ,[10] as Mese_10
			 ,[11] as Mese_11
			 ,[12] as Mese_12
    --                into @VarPivotDate4                        
         from (
			   select distinct
                      coalesce(V.data_comp_da,V.data_registrazione) as Data_da
                     ,coalesce(V.data_comp_a,V.data_registrazione)  as Data_a
                     ,CalendarDate
					 ,[CalendarMonth] 
                from @VarAnalitica2 V
                Left join calendario  
				  on CalendarDate>=coalesce(V.data_comp_da,V.data_registrazione)  
				     and CalendarDate<= coalesce(V.data_comp_a,V.data_registrazione) 
					 and calendaryear=@Anno 
			   ) p
		  PIVOT (
				 COUNT (CalendarDate)
				 FOR [CalendarMonth] IN ([1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11],[12])
				) as  pvt
	   union all
	         select distinct
					Data_da
				   ,Data_a
                   ,[1] as Mese_1
				   ,[2] as Mese_2
				   ,[3] as Mese_3
				   ,[4] as Mese_4
				   ,[5] as Mese_5
				   ,[6] as Mese_6
				   ,[7] as Mese_7
				   ,[8] as Mese_8
				   ,[9] as Mese_9
				   ,[10] as Mese_10
				   ,[11] as Mese_11
				   ,[12] as  Mese_12              
			   from (
                     select distinct
							V.data_comp_da as Data_da
						   ,V.data_comp_a as  Data_a
						   ,CalendarDate,[CalendarMonth] 
                      from @VarAnalitica2_1 V
                      Left join calendario 
					    on CalendarDate>=V.data_comp_da 
					       and CalendarDate<= V.data_comp_a 
						   and  calendaryear=@Anno 
					) p
			   PIVOT (
					  COUNT (CalendarDate)
					  FOR [CalendarMonth] IN ([1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11],[12])
					 ) as  pvt
	   union all
	         select distinct
					Data_da
				   ,Data_a
                   ,[1] as Mese_1
				   ,[2] as Mese_2
				   ,[3] as Mese_3
				   ,[4] as Mese_4
				   ,[5] as Mese_5
				   ,[6] as Mese_6
				   ,[7] as Mese_7
				   ,[8] as Mese_8
				   ,[9] as Mese_9
				   ,[10] as Mese_10
				   ,[11] as Mese_11
				   ,[12] as  Mese_12  
			  from (
                    select distinct
						   V.data_comp_da as  Data_da
						  ,V.data_comp_a as  Data_a
						  ,CalendarDate
						  ,[CalendarMonth] 
                      from @VarAnalitica2_2 V
                      Left join calendario  
					    on CalendarDate>=V.data_comp_da  
						   and CalendarDate<= V.data_comp_a 
						   and calendaryear=@Anno 
					) p
				PIVOT (
				       COUNT (CalendarDate)
					   FOR [CalendarMonth] IN ([1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11],[12])
					  ) as  pvt
--	option(recompile)

-- terza PIVOT di Analitica11
insert into @VarPivotDate5
       select distinct
              Data_da
             ,Data_a
             ,[1] as Mese_1
			 ,[2] as Mese_2
			 ,[3] as Mese_3
			 ,[4] as Mese_4
			 ,[5] as Mese_5
			 ,[6] as Mese_6
			 ,[7] as Mese_7
			 ,[8] as Mese_8
			 ,[9] as Mese_9
			 ,[10] as Mese_10
			 ,[11] as Mese_11
			 ,[12] as  Mese_12  
			  from (
                    select distinct
						   V.data_comp_da as  Data_da
						  ,V.data_comp_a as  Data_a
						  ,CalendarDate,[CalendarMonth] 
                      from @VarAnalitica11 V
                      Left join calendario  
					    on CalendarDate>=V.data_comp_da  
						   and CalendarDate<= V.data_comp_a 
						   and  calendaryear=@Anno 
					) p
				PIVOT (
					   COUNT (CalendarDate)
					   FOR [CalendarMonth] IN ([1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11],[12])
					  ) as  pvt

		   union all
	         select distinct
					Data_da
				   ,Data_a
				   ,[1] as Mese_1
				   ,[2] as Mese_2
				   ,[3] as Mese_3
				   ,[4] as Mese_4
				   ,[5] as Mese_5
				   ,[6] as Mese_6
				   ,[7] as Mese_7
				   ,[8] as Mese_8
				   ,[9] as Mese_9
			   	   ,[10] as Mese_10
				   ,[11] as Mese_11
				   ,[12] as  Mese_12  
			  from (
                    select distinct
						   V.data_comp_da as  Data_da
                          ,V.data_comp_a as  Data_a
                          ,CalendarDate,[CalendarMonth] 
                      from @VarAnalitica12 V
                      Left join calendario  
					    on CalendarDate>=V.data_comp_da  
						   and CalendarDate<= V.data_comp_a 
						   and  calendaryear=@Anno 
				   ) p
			   PIVOT (
					  COUNT (CalendarDate)
					  FOR [CalendarMonth] IN ([1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11],[12])
					  ) as  pvt

		   union all
	         select distinct
					Data_da
				   ,Data_a
				   ,[1] as Mese_1
				   ,[2] as Mese_2
				   ,[3] as Mese_3
				   ,[4] as Mese_4
				   ,[5] as Mese_5
				   ,[6] as Mese_6
				   ,[7] as Mese_7
				   ,[8] as Mese_8
				   ,[9] as Mese_9
			   	   ,[10] as Mese_10
				   ,[11] as Mese_11
				   ,[12] as  Mese_12  
			   from (
                     select distinct
						    V.data_comp_da as  Data_da
						   ,V.data_comp_a as  Data_a
						   ,CalendarDate
						   ,[CalendarMonth] 
                       from @VarAnalitica13 V
                       Left join calendario  
					     on CalendarDate>=V.data_comp_da  
						    and CalendarDate<= V.data_comp_a 
							and  calendaryear=@Anno 
					) p
				PIVOT (
					  COUNT (CalendarDate)
					  FOR [CalendarMonth] IN ([1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11],[12])
					  ) as  pvt

       ---------------------------------------------------------------------------------union-----------------------------------------------------------------
      -- tolte le distinct, le union (al contrario delle union all) sono già distinct.
		insert into @VarPivotdate ( Data_da, Data_a ,Mese_1 ,Mese_2 ,Mese_3 ,Mese_4 ,Mese_5, Mese_6 ,Mese_7 ,Mese_8 ,Mese_9 ,Mese_10 ,Mese_11 ,Mese_12 )
		select               		Data_da, Data_a ,Mese_1 ,Mese_2 ,Mese_3 ,Mese_4 ,Mese_5, Mese_6 ,Mese_7 ,Mese_8 ,Mese_9 ,Mese_10 ,Mese_11 ,Mese_12
		from @VarPivotDate3
		union 
		select						Data_da, Data_a ,Mese_1 ,Mese_2 ,Mese_3 ,Mese_4 ,Mese_5, Mese_6 ,Mese_7 ,Mese_8 ,Mese_9 ,Mese_10 ,Mese_11 ,Mese_12
		from @VarPivotDate4
		union 
		select						Data_da, Data_a ,Mese_1 ,Mese_2 ,Mese_3 ,Mese_4 ,Mese_5, Mese_6 ,Mese_7 ,Mese_8 ,Mese_9 ,Mese_10 ,Mese_11 ,Mese_12
		from @VarPivotDate5;

	   insert into @VarAnalitica6
	   (	CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
	)
			  select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
				from @VarAnalitica1
					 union all
					   select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
						 from @VarAnalitica1_1
					 union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv  ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
						  from @VarAnalitica1_2
					 union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
						  from @VarAnalitica1_3
					 union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
						  from @VarAnalitica1_4
					 union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv  ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
						  from @VarAnalitica2
					 union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
						  from @VarAnalitica2_1
					 union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv  ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
						  from @VarAnalitica2_2
					 union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv  ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
						  from @VarAnalitica11
					 union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv  ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale 
						  from @VarAnalitica12
					union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale  
						  from @VarAnalitica13
	   --;
	   --option(recompile)
       ---------------------------------------------------------------------------------altricampi-------------------------------------------------------------------
	   update @VarAnalitica6  set data_comp_da=coalesce( data_comp_da, data_registrazione) 
			   , data_comp_a=coalesce( data_comp_a,data_registrazione);

 insert into @retRigheAnaliticheCR2M
		select [CodPart]
			  ,[CodAzienda]
			  ,[CodiceAnagrafica]
			  ,[ragione_sociale]
			  ,[CodiceFiscale]
			  ,[PartitaIVA]
			  ,[flag_ereditato]
			  ,[SedeEmissioneDoc]
			  ,[data_registrazione]
			  ,[data_doc]
			  ,[num_doc]
			  ,[num_prot]
			  ,[codice_tipo_doc]
			  ,[tipo_doc]
			  ,[id_condizione_pagamento]
			  ,[CondizioneIncasso]
			  ,[id_sottoconto]
			  ,[Codice]
			  ,[DesSottoconto]
			  ,[id_conto]
			  ,[tipo_mastro]
			  ,[CodiceCee]
			  ,[DescrizioneCEE]
			  ,[codice_tipo_sottoconto_anag]
			  ,[num_riga]
			  ,[Voce]
			  ,replace(replace(replace(isnull([DescrizioneRiga],' '),CHAR(13),' '),CHAR(10),' '),';',',')  as  [DescrizioneRiga]
      --,[DescrizioneRiga]
			  ,replace(replace(replace(isnull([DescrizioneArticolo],' '),CHAR(13),' '),CHAR(10),' '),';',',')  as  [DescrizioneArticolo]
     --,[DescrizioneArticolo]
			  ,[Quantita]
			  ,[QuantitaScaglioni]
			  ,[Importo]*@Inversione
			  ,[data_comp_Inizio]
			  ,[data_comp_Fine]
		 	  ,[CodCentroGest]
			  ,[CentroGestionale]
			  ,[CodiceOrganizzazione]
			  ,[DesOrganizzazione]
			  ,[CodiceAttivita]
	  --,[DesAttivita]
			  ,replace(replace(replace(isnull([DesAttivita],' '),CHAR(13),' '),CHAR(10),' '),';',',')  as  [DesAttivita]
			  ,[CodiceEventoProgetto]
	  --,[DesEventoProgetto]
			  ,replace(replace(replace(isnull([DesEventoProgetto],' '),CHAR(13),' '),CHAR(10),' '),';',',')  as  [DesEventoProgetto]
			  ,[CodRic1]
		      ,[DesRic1]
		      ,[CodRic2]
			  ,[DesRic2]
			  ,[ImportoGG]*@Inversione
			  ,[AnnoIniziocompetenze]
			  ,[AnnoFinecompetenze]
		      ,[data_comp_a]
			  ,[data_reg]
			  ,[data_comp_da]
			  ,[cod_serv]
			  ,[descr_serv]
			  ,[Data_da]
			  ,[Data_a]
			  ,[Mese_1]
			  ,[Mese_2]
			  ,[Mese_3]
			  ,[Mese_4]
			  ,[Mese_5]
			  ,[Mese_6]
			  ,[Mese_7]
			  ,[Mese_8]
			  ,[Mese_9]
			  ,[Mese_10]
			  ,[Mese_11]
			  ,[Mese_12]
			  ,(cast((importogg*Mese_1) as  money)  +
			    cast((importogg*Mese_2) as  money)  +
			    cast((importogg*Mese_3) as  money)  +
			    cast((importogg*Mese_4) as  money)  +
			    cast((importogg*Mese_5) as  money)  +
			    cast((importogg*Mese_6) as  money)  +
			    cast((importogg*Mese_7) as  money)  +
			    cast((importogg*Mese_8) as  money)  +
			    cast((importogg*Mese_9) as  money)  +
			    cast((importogg*Mese_10) as  money)  +
			    cast((importogg*Mese_11) as  money) +
			    cast((importogg*Mese_12) as  money))*@Inversione as  Importo_Mese
			  ,@anno as  Anno		
			    ,id_reg_analitica
				,tree_path
				,tipoBU
				,id_evento
				,id_centro_riclass1
				,prog_riclass1
				,id_centro_riclass2
				,prog_riclass2
				,id_centro_gest
				,id_centro_costo
				,id_divisione
				,id_centro_attivita
				,id_pdc
				,segno
				,codice_template_fiscale

          from @VarAnalitica6 V
		  left join @VarPivotdate 
		    on Data_da=data_comp_da
			   and Data_a=data_comp_a
		  where tipo_mastro in ('3EC','4ER') 
		        and Mese_1+Mese_2+Mese_3+Mese_4+Mese_5+Mese_6+Mese_7+Mese_8+Mese_9+Mese_10+Mese_11+Mese_12 > 0
		--option(recompile)
   RETURN
END



;
GO




create FUNCTION [dbo].[CtrlBudget_Analitica_ALL] (@Anno varchar(4), @CodicePart varchar(10),@CodiceAzienda varchar(10),@InvertiSegno char(1)='N')
RETURNS @CtrlBudget_Analitica_ALL TABLE 
(
	[id_reg_analitica] [numeric](12, 0)  NULL,
	[tree_path] [varchar](240) NULL,
	[id_sottoconto] [numeric](12, 0) NULL,
	[tipoBU] [varchar](2) NOT NULL,
	[codice_azienda] [varchar](30) NOT NULL,
	[codice_part] [varchar](20) NOT NULL,
    [codice_sede] [varchar](20) NOT NULL,
	[id_evento] [numeric](12, 0) NULL,
	[prog_riclass1] [numeric](2, 0) NULL,
	[id_centro_riclass1] [numeric](12, 0) NULL,
	[prog_riclass2] [numeric](2, 0) NULL,
	[id_centro_riclass2] [numeric](12, 0) NULL,
	[id_centro_gest] [numeric](12, 0) NULL,
	[id_centro_costo] [numeric](12, 0) NULL,
	[id_divisione] [numeric](12, 0) NULL,
	[data_comp_a] [datetime] NULL,
	[data_comp_da] [datetime] NULL,
	[id_centro_attivita] [numeric](12, 0) NULL,
	[id_pdc] [numeric](12, 0) NULL,
	[importo] [numeric](16, 2) NULL,
	[segno] [numeric](1, 0)  NULL,
	[id_conto] [numeric](12, 0) NULL,
	[codice_sottoconto] [varchar](30) NULL,
	[codice_template_fiscale] [varchar](20) NULL,
	descrizione_riga_budget  [varchar](60) NULL,
	ImportoGG numeric(29, 13) NULL,
	Mese_1 int NULL,
	Mese_2 int NULL,
	Mese_3 int NULL,
	Mese_4 int NULL,
	Mese_5 int NULL,
	Mese_6 int NULL,
	Mese_7 int NULL,
	Mese_8 int NULL,
	Mese_9 int NULL,
	Mese_10 int NULL,
	Mese_11 int NULL,
	Mese_12 int NULL,
	Importo_Periodo money NULL
	,[RN] INT NOT NULL IDENTITY(1,1)
	, PRIMARY KEY CLUSTERED (rn)
)
AS 
-- Returns 
BEGIN
 -- @Inversione e' usato per invertire (quando vale 'S') il segno_contabile finale di tutti gli importi contabili (importo, importoGG e Importo_mese)
 -- rispetto alle regole con cui normalmente viene interpretato il segno contabile

 declare @abilitaBU as varchar(200),@abilitaSF as varchar(200);

set @abilitaBU =  coalesce(
(select cv.valore from configurazioni_valori cv where cv.chiave = 'contabilita.gestioneBudget.abilitaBudget' and cv.codice_azienda = @CodiceAzienda),
(select cp.valore from configurazioni_valori_part cp where cp.chiave = 'contabilita.gestioneBudget.abilitaBudget' and cp.codice_part = @CodicePart),
(select c.valore_iniziale from configurazioni c where c.chiave = 'contabilita.gestioneBudget.abilitaBudget')
) 

set @abilitaSF =  coalesce(
(select cv.valore from configurazioni_valori cv where cv.chiave = 'contabilita.gestioneBudget.abilitaServiziFatturazione' and cv.codice_azienda = @CodiceAzienda),
(select cp.valore from configurazioni_valori_part cp where cp.chiave = 'contabilita.gestioneBudget.abilitaServiziFatturazione' and cp.codice_part = @CodicePart),
(select c.valore_iniziale from configurazioni c where c.chiave = 'contabilita.gestioneBudget.abilitaServiziFatturazione')
) 


 insert into @CtrlBudget_Analitica_ALL (
id_reg_analitica,tree_path,id_sottoconto,tipoBU,codice_azienda,codice_part,codice_sede,id_evento,prog_riclass1,id_centro_riclass1,prog_riclass2,id_centro_riclass2,
id_centro_gest,id_centro_costo,id_divisione,data_comp_a,data_comp_da,id_centro_attivita,id_pdc,importo,segno,id_conto,codice_sottoconto,codice_template_fiscale,descrizione_riga_budget,
 ImportoGG, Mese_1,Mese_2 ,Mese_3,Mese_4 ,Mese_5 ,Mese_6 ,Mese_7 ,Mese_8 ,Mese_9 ,Mese_10 ,Mese_11,Mese_12 ,Importo_Periodo )
select 
	id_reg_analitica,tree_path,id_sottoconto,tipoBU,codice_azienda,codice_part,codice_sede,id_evento,prog_riclass1,id_centro_riclass1,prog_riclass2,id_centro_riclass2,
	id_centro_gest,id_centro_costo,id_divisione,data_comp_a,data_comp_da,id_centro_attivita,id_pdc,importo,segno,id_conto,codice_sottoconto,codice_template_fiscale,descrizione_riga_budget,
	 s.ImportoGG,  s.Mese_1, s.Mese_2 , s.Mese_3, s.Mese_4 , s.Mese_5 , s.Mese_6 , s.Mese_7 , s.Mese_8 , s.Mese_9 , s.Mese_10 , s.Mese_11, s.Mese_12 , s.Importo_Periodo
	from CtrlBudget_Analitica_BU (@Anno , @CodicePart,@CodiceAzienda,@InvertiSegno) b 
	cross apply 
    CtrlBudget_Analitica_BUdiv (@Anno,b.data_comp_da,b.data_comp_a,b.importo) s
	where @abilitaBU ='1'
union all
select 
	id_reg_analitica,tree_path,id_sottoconto,tipoBU,codazienda,codpart,SedeEmissioneDoc,id_evento,prog_riclass1,id_centro_riclass1,prog_riclass2,id_centro_riclass2,
	id_centro_gest,id_centro_costo,id_divisione,
	--case when year(data_comp_a) > @anno then cast(cast(@anno as varchar(4)) + '-12-31' as date) else data_comp_a end  ,
	--case when year(data_comp_da) < @anno then cast(cast(@anno as varchar(4)) + '-01-01' as date) else data_comp_da end  , 
	data_comp_a,
	data_comp_da,
	id_centro_attivita,id_pdc,importo,segno,id_conto,codice,codice_template_fiscale,'',
	ImportoGG, Mese_1,Mese_2 ,Mese_3,Mese_4 ,Mese_5 ,Mese_6 ,Mese_7 ,Mese_8 ,Mese_9 ,Mese_10 ,Mese_11,Mese_12 ,Importo_mese
	from CtrlBudget_Analitica_CO (@Anno , @CodicePart,@CodiceAzienda,@InvertiSegno) where importo <> 0
union all
select 
	id_reg_analitica,tree_path,id_sottoconto,tipoBU,codice_azienda,codice_part,codice_sede,id_evento,prog_riclass1,id_centro_riclass1,prog_riclass2,id_centro_riclass2,
	id_centro_gest,id_centro_costo,id_divisione,data_comp_a,data_comp_da,id_centro_attivita,id_pdc,importo,segno,id_conto,codice_sottoconto,codice_template_fiscale,descrizione_riga_budget,
	 s.ImportoGG,  s.Mese_1, s.Mese_2 , s.Mese_3, s.Mese_4 , s.Mese_5 , s.Mese_6 , s.Mese_7 , s.Mese_8 , s.Mese_9 , s.Mese_10 , s.Mese_11, s.Mese_12 , s.Importo_Periodo
	from CtrlBudget_Analitica_SF (@Anno , @CodicePart,@CodiceAzienda,@InvertiSegno) b
	cross apply 
    CtrlBudget_Analitica_BUdiv (@Anno,b.data_comp_da,b.data_comp_a,b.importo) s
	where @abilitaSF ='1'
RETURN
END
;




GO


alter table stampe_ctrlbudget_cal add importoCO1PA numeric (16, 2) NULL;
alter table stampe_ctrlbudget_cal add importoCO2PP numeric (16, 2) NULL;
alter table stampe_ctrlbudget_cal add importoCO3EC numeric (16, 2) NULL;
alter table stampe_ctrlbudget_cal add importoCO4ER numeric (16, 2) NULL;
alter table stampe_ctrlbudget_cal add importoCO_PM numeric (16, 2) NULL;
alter table stampe_ctrlbudget_cal add importoCO_EM numeric (16, 2) NULL;
alter table stampe_ctrlbudget_cal add importoBU1PA numeric (16, 2) NULL;
alter table stampe_ctrlbudget_cal add importoBU2PP numeric (16, 2) NULL;
alter table stampe_ctrlbudget_cal add importoBU3EC numeric (16, 2) NULL;
alter table stampe_ctrlbudget_cal add importoBU4ER numeric (16, 2) NULL;
alter table stampe_ctrlbudget_cal add importoBU_PM numeric (16, 2) NULL;
alter table stampe_ctrlbudget_cal add importoBU_EM numeric (16, 2) NULL;

alter table stampe_ctrlbudget_cal alter column  prog_riclass1 numeric(2, 0)  NULL;
alter table stampe_ctrlbudget_cal alter column  id_centro_riclass1 numeric(12, 0)   NULL;
alter table stampe_ctrlbudget_cal alter column  prog_riclass2 numeric(2, 0)  NULL;
alter table stampe_ctrlbudget_cal alter column  id_centro_riclass2 numeric(12, 0) NULL;

ALTER TABLE stampe_ctrlbudget ADD flag_inverti_segno char  (1) not  NULL default 0;
-- Aggiunta da applicare al common in futuro
ALTER TABLE olap_modelli ADD nome_report varchar(120)
;
ALTER TABLE olap_cubi ADD nome_report varchar(120)
;
GO
INSERT INTO OLAP_MODELLI(CODICE_AZIENDA, NOME_MODELLO, DESCRIZIONE, NOME_BUSINESS_OBJECT, FILTRO_DATI)
select codice_azienda, 'stampeCtrlBudgetCal1', 'Controllo Budget', 'stampeCtrlBudgetCal', NULL from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centroAttivitaLIV1', 'Centro Attivita LIV 1', 'coalesce(alberoCentroAttivita.centroAttivitaLiv1.codice,'''') + '' '' + coalesce(alberoCentroAttivita.centroAttivitaLiv1.descrizione,'''')' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centroAttivitaLIV2', 'Centro Attivita LIV 2', 'coalesce(alberoCentroAttivita.centroAttivitaLiv2.codice,'''') + '' '' + coalesce(alberoCentroAttivita.centroAttivitaLiv2.descrizione,'''')' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centroAttivitaLIV3', 'Centro Attivita LIV 3', 'coalesce(alberoCentroAttivita.centroAttivitaLiv3.codice,'''') + '' '' + coalesce(alberoCentroAttivita.centroAttivitaLiv3.descrizione,'''')' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centroAttivitaLIV4', 'Centro Attivita LIV 4', 'coalesce(alberoCentroAttivita.centroAttivitaLiv4.codice,'''') + '' '' + coalesce(alberoCentroAttivita.centroAttivitaLiv4.descrizione,'''')' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centroAttivitaLIV5', 'Centro Attivita LIV 5', 'coalesce(alberoCentroAttivita.centroAttivitaLiv5.codice,'''') + '' '' + coalesce(alberoCentroAttivita.centroAttivitaLiv5.descrizione,'''')' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centroCostoLIV1', 'Centro Costo LIV 1', 'coalesce(alberoCentroCosto.centroCostoLiv1.codice,'''') + '' '' + coalesce(alberoCentroCosto.centroCostoLiv1.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centroCostoLIV2', 'Centro Costo LIV 2', 'coalesce(alberoCentroCosto.centroCostoLiv2.codice,'''') + '' '' + coalesce(alberoCentroCosto.centroCostoLiv2.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centroCostoLIV3', 'Centro Costo LIV 3', 'coalesce(alberoCentroCosto.centroCostoLiv3.codice,'''') + '' '' + coalesce(alberoCentroCosto.centroCostoLiv3.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centroCostoLIV4', 'Centro Costo LIV 4', 'coalesce(alberoCentroCosto.centroCostoLiv4.codice,'''') + '' '' + coalesce(alberoCentroCosto.centroCostoLiv4.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centroCostoLIV5', 'Centro Costo LIV 5', 'coalesce(alberoCentroCosto.centroCostoLiv5.codice,'''') + '' '' + coalesce(alberoCentroCosto.centroCostoLiv5.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centrogestionaleLIV1', 'Centro Gestionale LIV 1', 'coalesce(alberoCentroGestionale.centroGestionaleLiv1.codice,'''') + '' '' + coalesce(alberoCentroGestionale.centroGestionaleLiv1.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centrogestionaleLIV2', 'Centro Gestionale LIV 2', 'coalesce(alberoCentroGestionale.centroGestionaleLiv2.codice,'''') + '' '' + coalesce(alberoCentroGestionale.centroGestionaleLiv2.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centrogestionaleLIV3', 'Centro Gestionale LIV 3', 'coalesce(alberoCentroGestionale.centroGestionaleLiv3.codice,'''') + '' '' + coalesce(alberoCentroGestionale.centroGestionaleLiv3.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centrogestionaleLIV4', 'Centro Gestionale LIV 4', 'coalesce(alberoCentroGestionale.centroGestionaleLiv4.codice,'''') + '' '' + coalesce(alberoCentroGestionale.centroGestionaleLiv4.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centrogestionaleLIV5', 'Centro Gestionale LIV 5', 'coalesce(alberoCentroGestionale.centroGestionaleLiv5.codice,'''') + '' '' + coalesce(alberoCentroGestionale.centroGestionaleLiv5.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centroRiclass1', 'Centro Riclassificazione 1', 'coalesce(centroRiclass1.codice,'''') + '' ''+ coalesce(centroRiclass1.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'centroRiclass2', 'Centro Riclassificazione 2', 'coalesce(centroRiclass2.codice,'''') + '' ''+ coalesce(centroRiclass2.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'contoLIV1', 'Conto LIV 1', 'coalesce(alberoConto.contoLiv1.codice,'''') + '' '' + coalesce(alberoConto.contoLiv1.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'contoLIV2', 'Conto LIV 2', 'coalesce(alberoConto.contoLiv2.codice,'''') + '' '' + coalesce(alberoConto.contoLiv2.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'contoLIV3', 'Conto LIV 3', 'coalesce(alberoConto.contoLiv3.codice,'''') + '' '' + coalesce(alberoConto.contoLiv3.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'contoLIV4', 'Conto LIV 4', 'coalesce(alberoConto.contoLiv4.codice,'''') + '' '' + coalesce(alberoConto.contoLiv4.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'contoLIV5', 'Conto LIV 5', 'coalesce(alberoConto.contoLiv5.codice,'''') + '' '' + coalesce(alberoConto.contoLiv5.descrizione,'''') ' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'evento', 'Evento', 'coalesce(evento.codice,'''') + '' '' + coalesce(evento.descrizione,'''')' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'sottoconto', 'Sottoconto', 'coalesce(sottoconto.codice,'''') + '' '' + coalesce(sottoconto.descrizione,'''')' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'tipoCtrlBudget', 'Tipo', 'coalesce(tipoCtrlBudget,'''')' from aziende
;
GO
INSERT INTO OLAP_DIMENSIONI(CODICE_AZIENDA, NOME_MODELLO, NOME_DIMENSIONE, DESCRIZIONE, ESPRESSIONE)
select codice_azienda, 'stampeCtrlBudgetCal1', 'tipoMastro', 'Tipo Mastro', 'right(coalesce(conto.tipoMastro,''''),1)' from aziende
;
GO
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'delta', 'Disponibilità', 'coalesce(importoBU_EM,0) -coalesce(importoCO_EM,0)', 'SUM', NULL, '###,##0.00', NULL from aziende
;
GO
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'deltaperc', 'Disponibilità Perc.', NULL, NULL, NULL, '###,##0.00', 'round((delta / importoBU_EM  ) * 100,2) ' from aziende
;
GO
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoBU', 'Budget', 'coalesce(importoBU,0)', 'SUM', NULL, '###,##0.00', NULL from aziende
;
GO
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoBU_EM', 'BU Margine', 'coalesce(importoBU_EM,0)', 'SUM', NULL, '###,##0.00', NULL from aziende
;
GO
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoBU_PM', 'BU Patr.Utile', 'coalesce(importoBU_PM,0)', 'SUM', NULL, '###,##0.00', NULL from aziende
;
GO
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoBU1PA', 'BU Patr.Attivo', 'coalesce(importoBU1PA,0)', 'SUM', NULL, '###,##0.00', NULL from aziende
;
GO
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoBU2PP', 'BU Patr.Passivo', 'coalesce(importoBU2PP,0)', 'SUM', NULL, '###,##0.00', NULL from aziende
;
GO
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoBU3EC', 'BU Costi', 'coalesce(importoBU3EC,0)', 'SUM', NULL, '###,##0.00', NULL from aziende
;
GO
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoBU4ER', 'BU Ricavi', 'coalesce(importoBU4ER,0)', 'SUM', NULL, '###,##0.00', NULL from aziende
;
GO
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoCO', 'Consuntivo', 'coalesce(importoCO,0)', 'SUM', NULL, '###,##0.00', NULL from aziende
;
GO
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoCO_EM', 'CO Margine', 'coalesce(importoCO_EM,0)', 'SUM', NULL, '###,##0.00', NULL from aziende
;
GO
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoCO_PM', 'CO Patr.Utile', 'coalesce(importoCO_PM,0)', 'SUM', NULL, '###,##0.00', NULL from aziende
;
GO
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoCO1PA', 'CO Patr.Attivo', 'coalesce(importoCO1PA,0)', 'SUM', NULL, '###,##0.00', NULL from aziende
;
GO
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoCO2PP', 'CO Patr.Passivo', 'coalesce(importoCO2PP,0)', 'SUM', NULL, '###,##0.00', NULL from aziende
;
GO
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoCO3EC', 'CO Costi', 'coalesce(importoCO3EC,0)', 'SUM', NULL, '###,##0.00', NULL from aziende
;
GO
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoCO4ER', 'CO Ricavi', 'coalesce(importoCO4ER,0)', 'SUM', NULL, '###,##0.00', NULL from aziende
;
GO
INSERT INTO OLAP_CUBI(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, DESCRIZIONE, FILTRO_DATI, NOME_VISTA, FLAG_POPOLA_IPERCUBO, FLAG_SPLITTA_CELLE, NOME_REPORT)
select codice_azienda, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'Stampa Controllo Budget', NULL, NULL, '1', '1', 'ctrlBudgetOlap' from aziende
;
GO
INSERT INTO OLAP_CUBI_DIM(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_DIMENSIONE, POSIZIONE, SEQUENZA, ATTIVA, ORDINE_CANONICO, NOME_DIM_DRILL_DOWN)
select codice_azienda, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'centroAttivitaLIV1', 'X', 2, '1', 1, NULL from aziende
;
GO
INSERT INTO OLAP_CUBI_DIM(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_DIMENSIONE, POSIZIONE, SEQUENZA, ATTIVA, ORDINE_CANONICO, NOME_DIM_DRILL_DOWN)
select codice_azienda, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'centroAttivitaLIV2', 'X', 3, '1', 2, NULL from aziende
;
GO
INSERT INTO OLAP_CUBI_DIM(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_DIMENSIONE, POSIZIONE, SEQUENZA, ATTIVA, ORDINE_CANONICO, NOME_DIM_DRILL_DOWN)
select codice_azienda, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'centrogestionaleLIV1', 'X', 1, '1', 0, NULL from aziende
;
GO
INSERT INTO OLAP_CUBI_DIM(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_DIMENSIONE, POSIZIONE, SEQUENZA, ATTIVA, ORDINE_CANONICO, NOME_DIM_DRILL_DOWN)
select codice_azienda, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'contoLIV1', 'X', 4, '1', 3, NULL from aziende
;
GO
INSERT INTO OLAP_CUBI_DIM(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_DIMENSIONE, POSIZIONE, SEQUENZA, ATTIVA, ORDINE_CANONICO, NOME_DIM_DRILL_DOWN)
select codice_azienda, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'contoLIV2', 'X', 5, '1', 4, NULL from aziende
;
GO
INSERT INTO OLAP_CUBI_DIM(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_DIMENSIONE, POSIZIONE, SEQUENZA, ATTIVA, ORDINE_CANONICO, NOME_DIM_DRILL_DOWN)
select codice_azienda, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'sottoconto', 'X', 6, '1', 5, NULL from aziende
;
GO
INSERT INTO OLAP_CUBI_MIS(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_MISURA, SEQUENZA, ATTIVA, ORDINE_CANONICO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'delta', 3, '1', 2 from aziende
;
GO
INSERT INTO OLAP_CUBI_MIS(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_MISURA, SEQUENZA, ATTIVA, ORDINE_CANONICO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'deltaperc', 4, '1', 3 from aziende
;
GO
INSERT INTO OLAP_CUBI_MIS(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_MISURA, SEQUENZA, ATTIVA, ORDINE_CANONICO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'importoBU_EM', 1, '1', 0 from aziende
;
GO
INSERT INTO OLAP_CUBI_MIS(CODICE_AZIENDA, NOME_MODELLO, NOME_CUBO, NOME_MISURA, SEQUENZA, ATTIVA, ORDINE_CANONICO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'Stampa Controllo Budget', 'importoCO_EM', 2, '1', 1 from aziende
;
GO
update db_version
set db_version = '1.350.90.30b'
where branch = 'svil'
;
GO
create procedure dbo.CtrlBudget_stampe_RIPA (@idSb numeric, @codice_azienda varchar(30))
AS 
-- Returns 
BEGIN

DECLARE @L TABLE 
(
	codice_azienda varchar(30) NOT NULL,
	id_sbc numeric(12, 0) NOT NULL,
	id_sb numeric(12, 0) NOT NULL,
	tree_path varchar(240) NOT NULL,
	tipo_CtrlBudget varchar(6) NOT NULL,
	codice_part varchar(20) NULL,
	codice_template_fiscale varchar(20) NULL,
	id_pdc numeric(12, 0) NULL,
	prog_riclass1 numeric(2, 0) NULL,
	id_centro_riclass1 numeric(12, 0) NULL,
	prog_riclass2 numeric(2, 0) NULL,
	id_centro_riclass2 numeric(12, 0) NULL,
	id_evento numeric(12, 0) NULL,
	id_centro_attivita numeric(12, 0) NULL		,--INDEX idx_tmp_L_id_centro_attivita NONCLUSTERED,
	id_centro_costo numeric(12, 0) NULL			,--INDEX idx_tmp_L_id_centro_costo NONCLUSTERED,
	id_centro_gest numeric(12, 0) NULL			,--INDEX idx_tmp_L_id_centro_gest NONCLUSTERED,
	id_Sottoconto numeric(12, 0) NULL,
	id_Conto numeric(12, 0) NULL,
	id_Divisione numeric(12, 0) NULL,
	id_Esercizio_Budget numeric(4, 0) NULL,
	anno int NULL,
	mese int NULL,
	data_Riferimento datetime NULL,
	segno int NULL,
	importo numeric(16, 2) NULL				INDEX idx_tmp_L_importo NONCLUSTERED,
	importoCO numeric(16, 2) NULL,
	importoBU numeric(16, 2) NULL,
	delta numeric(16, 2) NULL,
	tipo_mastro varchar(3) NULL,
	importoCO1PA numeric(16, 2) NULL,
	importoCO2PP numeric(16, 2) NULL,
	importoCO3EC numeric(16, 2) NULL,
	importoCO4ER numeric(16, 2) NULL,
	importoCO_PM numeric(16, 2) NULL,
	importoCO_EM numeric(16, 2) NULL,
	importoBU1PA numeric(16, 2) NULL,
	importoBU2PP numeric(16, 2) NULL,
	importoBU3EC numeric(16, 2) NULL,
	importoBU4ER numeric(16, 2) NULL,
	importoBU_PM numeric(16, 2) NULL,
	importoBU_EM numeric(16, 2) NULL,
	chiave int null							INDEX idx_tmp_L_chiave NONCLUSTERED,
											INDEX idx_tmp_L_chiaveimporto NONCLUSTERED (chiave,importo),
	padre numeric(12, 0)  NULL				INDEX idx_tmp_L_padre NONCLUSTERED,		 
	percentuale numeric(12, 2)  NULL,
	importo_nuovo  numeric(16, 2) null,
	chiave2 int null						INDEX idx_tmp_L_chiave2 NONCLUSTERED,
	rn3 int,
	RN  INT NOT NULL IDENTITY(1,1)
	, PRIMARY KEY CLUSTERED (rn)
);
declare @ni int, @rn int,  @diffe numeric(12, 2) ,@maxidsbc numeric(12,2);



 insert into @L (
	codice_azienda ,	id_sbc,	id_sb ,	tree_path,	tipo_CtrlBudget,	codice_part,	codice_template_fiscale,	id_pdc,	prog_riclass1,	id_centro_riclass1 ,
	prog_riclass2 ,	id_centro_riclass2,	id_evento ,	id_centro_attivita,	id_centro_costo ,	id_centro_gest ,	id_Sottoconto,	id_Conto ,	id_Divisione ,
	id_Esercizio_Budget,	anno ,	mese,	data_Riferimento,	segno ,	importo ,	importoCO ,	importoBU ,	delta ,	tipo_mastro ,	importoCO1PA ,
	importoCO2PP ,	importoCO3EC,	importoCO4ER ,	importoCO_PM ,	importoCO_EM ,	importoBU1PA ,	importoBU2PP ,	importoBU3EC ,	importoBU4ER ,	importoBU_PM ,	importoBU_EM ,
	chiave ,	padre ,	percentuale ,importo_nuovo,chiave2
 )
select 
		codice_azienda ,	id_sbc,	id_sb ,	tree_path,	tipo_CtrlBudget,	codice_part,	codice_template_fiscale,	id_pdc,	prog_riclass1,	id_centro_riclass1 ,
	prog_riclass2 ,	id_centro_riclass2,	id_evento ,	id_centro_attivita,	id_centro_costo ,	id_centro_gest ,	id_Sottoconto,	id_Conto ,	id_Divisione ,
	id_Esercizio_Budget,	anno ,	mese,	data_Riferimento,	segno ,	importo ,	importoCO ,	importoBU ,	delta ,	tipo_mastro ,	importoCO1PA ,
	importoCO2PP ,	importoCO3EC,	importoCO4ER ,	importoCO_PM ,	importoCO_EM ,	importoBU1PA ,	importoBU2PP ,	importoBU3EC ,	importoBU4ER ,	importoBU_PM ,	importoBU_EM ,
	0 ,	0 ,	0 , importo, 0
from stampe_ctrlbudget_cal s where id_sb = @idSb and codice_azienda = @codice_azienda;



set @ni =1;
WHILE @ni < 6
BEGIN

-- raiserror ('CA', 10, 1) WITH NOWAIT;

	insert into @L (
		codice_azienda ,	id_sbc,	id_sb ,	tree_path,	tipo_CtrlBudget,	codice_part,	codice_template_fiscale,	id_pdc,	prog_riclass1,	id_centro_riclass1 ,
		prog_riclass2 ,	id_centro_riclass2,	id_evento ,	id_centro_attivita,	id_centro_costo ,	id_centro_gest ,	id_Sottoconto,	id_Conto ,	id_Divisione ,
		id_Esercizio_Budget,	anno ,	mese,	data_Riferimento,	segno ,	importo ,	importoCO ,	importoBU ,	delta ,	tipo_mastro ,	importoCO1PA ,
		importoCO2PP ,	importoCO3EC,	importoCO4ER ,	importoCO_PM ,	importoCO_EM ,	importoBU1PA ,	importoBU2PP ,	importoBU3EC ,	importoBU4ER ,	importoBU_PM ,	importoBU_EM ,
		chiave ,	padre ,	percentuale ,importo_nuovo,chiave2
	 )
	select 
			c.codice_azienda ,	id_sbc,	id_sb ,	tree_path,	tipo_CtrlBudget,	codice_part,	codice_template_fiscale,	id_pdc,	prog_riclass1,	id_centro_riclass1 ,
		prog_riclass2 ,	id_centro_riclass2,	id_evento ,	c.id_centro_attivita_dest,	id_centro_costo ,	id_centro_gest ,	id_Sottoconto,	id_Conto ,	id_Divisione ,
		id_Esercizio_Budget,	anno ,	mese,	data_Riferimento,	segno ,	importo ,	importoCO ,	importoBU ,	delta ,	tipo_mastro ,	importoCO1PA ,
		importoCO2PP ,	importoCO3EC,	importoCO4ER ,	importoCO_PM ,	importoCO_EM ,	importoBU1PA ,	importoBU2PP ,	importoBU3EC ,	importoBU4ER ,	importoBU_PM ,	importoBU_EM ,
		@ni ,	rn , c.percentuale , round(importo * c.percentuale /100,2),2
	from @L l
	inner join (
		select cc.*, gp.data_inizio, gp.data_fine from centri_attivita_ripa cc inner join gestione_periodi gp on gp.codice_azienda = cc.codice_azienda and gp.id_gestione_periodi = cc.id_gestione_periodi and gp.id_esercizio = cc.id_esercizio
		where cc.codice_azienda = @codice_azienda
	)  c on c.codice_azienda = l.codice_azienda 
	and c.id_centro_attivita = l.id_centro_attivita 
	and c.id_Esercizio = l.id_Esercizio_Budget 
	and l.data_Riferimento between c.data_inizio and c.data_fine
	where l.chiave = @ni-1 and importo <> 0;

	if @@ROWCOUNT  =0 break;

	-- raiserror ('imp0', 10, 1) WITH NOWAIT;
		update l set  l.importo = 0 from 
	@L l inner join (
		SELECT  distinct padre from @L  where chiave = @ni 
	) m on l.rn = m.padre;

	-- raiserror ('diffe', 10, 1) WITH NOWAIT;
	update l set  l.importo_nuovo = l.importo_nuovo + m.diffee  from 
	@L l inner join (
		SELECT  ll.rnamx,   mImporto -sImporti as diffee
		FROM (select padre, max(importo) as mImporto, sum(importo_nuovo) as sImporti , max(rn) as rnamx from @L where chiave = @ni group by padre) ll
	) m on l.rn = m.rnamx;

	-- raiserror ('importonuovo', 10, 1) WITH NOWAIT;
	update @l set
	importo = importo_nuovo
	,importoCO = case when importoCO = importo then importo_nuovo else case when importoCO = -importo then -importo_nuovo else 0 end end
	,importoBU = case when importoBU = importo then importo_nuovo else case when importoBU = -importo then -importo_nuovo else 0 end end
	,delta = case when delta = importo then importo_nuovo else case when delta = -importo then -importo_nuovo else 0 end end
	,importoCO1PA = case when importoCO1PA = importo then importo_nuovo else case when importoCO1PA = -importo then -importo_nuovo else 0 end end
	,importoCO2PP = case when importoCO2PP = importo then importo_nuovo else case when importoCO2PP = -importo then -importo_nuovo else 0 end end
	,importoCO3EC = case when importoCO3EC = importo then importo_nuovo else case when importoCO3EC = -importo then -importo_nuovo else 0 end end
	,importoCO4ER = case when importoCO4ER = importo then importo_nuovo else case when importoCO4ER = -importo then -importo_nuovo else 0 end end
	,importoCO_PM = case when importoCO_PM = importo then importo_nuovo else case when importoCO_PM = -importo then -importo_nuovo else 0 end end
	,importoCO_EM = case when importoCO_EM = importo then importo_nuovo else case when importoCO_EM = -importo then -importo_nuovo else 0 end end
	,importoBU1PA = case when importoBU1PA = importo then importo_nuovo else case when importoBU1PA = -importo then -importo_nuovo else 0 end end
	,importoBU2PP = case when importoBU2PP = importo then importo_nuovo else case when importoBU2PP = -importo then -importo_nuovo else 0 end end
	,importoBU3EC = case when importoBU3EC = importo then importo_nuovo else case when importoBU3EC = -importo then -importo_nuovo else 0 end end
	,importoBU4ER = case when importoBU4ER = importo then importo_nuovo else case when importoBU4ER = -importo then -importo_nuovo else 0 end end
	,importoBU_PM = case when importoBU_PM = importo then importo_nuovo else case when importoBU_PM = -importo then -importo_nuovo else 0 end end
	,importoBU_EM = case when importoBU_EM = importo then importo_nuovo else case when importoBU_EM = -importo then -importo_nuovo else 0 end end
	where chiave = @ni;

   SET @ni = @ni + 1;
END;


update @l set chiave =0 where chiave >0;

set @ni =1;
WHILE @ni < 6
BEGIN

-- raiserror ('CG', 10, 1) WITH NOWAIT;

	insert into @L (
		codice_azienda ,	id_sbc,	id_sb ,	tree_path,	tipo_CtrlBudget,	codice_part,	codice_template_fiscale,	id_pdc,	prog_riclass1,	id_centro_riclass1 ,
		prog_riclass2 ,	id_centro_riclass2,	id_evento ,	id_centro_attivita,	id_centro_costo ,	id_centro_gest ,	id_Sottoconto,	id_Conto ,	id_Divisione ,
		id_Esercizio_Budget,	anno ,	mese,	data_Riferimento,	segno ,	importo ,	importoCO ,	importoBU ,	delta ,	tipo_mastro ,	importoCO1PA ,
		importoCO2PP ,	importoCO3EC,	importoCO4ER ,	importoCO_PM ,	importoCO_EM ,	importoBU1PA ,	importoBU2PP ,	importoBU3EC ,	importoBU4ER ,	importoBU_PM ,	importoBU_EM ,
		chiave ,	padre ,	percentuale  ,importo_nuovo,chiave2
	 )
	select 
			c.codice_azienda ,	id_sbc,	id_sb ,	tree_path,	tipo_CtrlBudget,	c.codice_part,	codice_template_fiscale,	id_pdc,	prog_riclass1,	id_centro_riclass1 ,
		prog_riclass2 ,	id_centro_riclass2,	id_evento ,	id_centro_attivita,	id_centro_costo ,	c.id_centro_gest_dest ,	id_Sottoconto,	id_Conto ,	id_Divisione ,
		id_Esercizio_Budget,	anno ,	mese,	data_Riferimento,	segno ,	importo ,	importoCO ,	importoBU ,	delta ,	tipo_mastro ,	importoCO1PA ,
		importoCO2PP ,	importoCO3EC,	importoCO4ER ,	importoCO_PM ,	importoCO_EM ,	importoBU1PA ,	importoBU2PP ,	importoBU3EC ,	importoBU4ER ,	importoBU_PM ,	importoBU_EM ,
		@ni ,	rn , c.percentuale , round(importo * c.percentuale /100,2),2
	from @L l
	inner join (
		select cc.*, gp.data_inizio, gp.data_fine from centri_gestionali_ripa cc inner join gestione_periodi gp on gp.codice_azienda = cc.codice_azienda and gp.id_gestione_periodi = cc.id_gestione_periodi and gp.id_esercizio = cc.id_esercizio and gp.codice_part = cc.codice_part
		where cc.codice_azienda = @codice_azienda
	)  c on c.codice_azienda = l.codice_azienda 
	and c.id_centro_gest = l.id_centro_gest 
	and c.id_Esercizio = l.id_Esercizio_Budget 
	and l.data_Riferimento between c.data_inizio and c.data_fine
	where l.chiave =@ni-1 and importo <>0;

	if @@ROWCOUNT  =0 break;

	-- raiserror ('imp0', 10, 1) WITH NOWAIT;
		update l set  l.importo = 0 from 
	@L l inner join (
		SELECT  distinct padre from @L  where chiave = @ni 
	) m on l.rn = m.padre;

	-- raiserror ('diffe', 10, 1) WITH NOWAIT;
	update l set  l.importo_nuovo = l.importo_nuovo + m.diffee  from 
	@L l inner join (
		SELECT  ll.rnamx,   mImporto -sImporti as diffee
		FROM (select padre, max(importo) as mImporto, sum(importo_nuovo) as sImporti , max(rn) as rnamx from @L where chiave = @ni group by padre) ll
	) m on l.rn = m.rnamx;

	-- raiserror ('importonuovo', 10, 1) WITH NOWAIT;
	update @l set
	importo = importo_nuovo
	,importoCO = case when importoCO = importo then importo_nuovo else case when importoCO = -importo then -importo_nuovo else 0 end end
	,importoBU = case when importoBU = importo then importo_nuovo else case when importoBU = -importo then -importo_nuovo else 0 end end
	,delta = case when delta = importo then importo_nuovo else case when delta = -importo then -importo_nuovo else 0 end end
	,importoCO1PA = case when importoCO1PA = importo then importo_nuovo else case when importoCO1PA = -importo then -importo_nuovo else 0 end end
	,importoCO2PP = case when importoCO2PP = importo then importo_nuovo else case when importoCO2PP = -importo then -importo_nuovo else 0 end end
	,importoCO3EC = case when importoCO3EC = importo then importo_nuovo else case when importoCO3EC = -importo then -importo_nuovo else 0 end end
	,importoCO4ER = case when importoCO4ER = importo then importo_nuovo else case when importoCO4ER = -importo then -importo_nuovo else 0 end end
	,importoCO_PM = case when importoCO_PM = importo then importo_nuovo else case when importoCO_PM = -importo then -importo_nuovo else 0 end end
	,importoCO_EM = case when importoCO_EM = importo then importo_nuovo else case when importoCO_EM = -importo then -importo_nuovo else 0 end end
	,importoBU1PA = case when importoBU1PA = importo then importo_nuovo else case when importoBU1PA = -importo then -importo_nuovo else 0 end end
	,importoBU2PP = case when importoBU2PP = importo then importo_nuovo else case when importoBU2PP = -importo then -importo_nuovo else 0 end end
	,importoBU3EC = case when importoBU3EC = importo then importo_nuovo else case when importoBU3EC = -importo then -importo_nuovo else 0 end end
	,importoBU4ER = case when importoBU4ER = importo then importo_nuovo else case when importoBU4ER = -importo then -importo_nuovo else 0 end end
	,importoBU_PM = case when importoBU_PM = importo then importo_nuovo else case when importoBU_PM = -importo then -importo_nuovo else 0 end end
	,importoBU_EM = case when importoBU_EM = importo then importo_nuovo else case when importoBU_EM = -importo then -importo_nuovo else 0 end end
	where chiave = @ni;

   SET @ni = @ni + 1;
END;

update @l set chiave =0 where chiave >0;


set @ni =1;
WHILE @ni < 6
BEGIN

-- raiserror ('CC', 10, 1) WITH NOWAIT;

	insert into @L (
		codice_azienda ,	id_sbc,	id_sb ,	tree_path,	tipo_CtrlBudget,	codice_part,	codice_template_fiscale,	id_pdc,	prog_riclass1,	id_centro_riclass1 ,
		prog_riclass2 ,	id_centro_riclass2,	id_evento ,	id_centro_attivita,	id_centro_costo ,	id_centro_gest ,	id_Sottoconto,	id_Conto ,	id_Divisione ,
		id_Esercizio_Budget,	anno ,	mese,	data_Riferimento,	segno ,	importo ,	importoCO ,	importoBU ,	delta ,	tipo_mastro ,	importoCO1PA ,
		importoCO2PP ,	importoCO3EC,	importoCO4ER ,	importoCO_PM ,	importoCO_EM ,	importoBU1PA ,	importoBU2PP ,	importoBU3EC ,	importoBU4ER ,	importoBU_PM ,	importoBU_EM ,
		chiave ,	padre ,	percentuale ,importo_nuovo,chiave2
	 )
	select 
			c.codice_azienda ,	id_sbc,	id_sb ,	tree_path,	tipo_CtrlBudget,	codice_part,	codice_template_fiscale,	id_pdc,	prog_riclass1,	id_centro_riclass1 ,
		prog_riclass2 ,	id_centro_riclass2,	id_evento ,	id_centro_attivita,	c.id_centro_costo_dest ,	id_centro_gest ,	id_Sottoconto,	id_Conto ,	id_Divisione ,
		id_Esercizio_Budget,	anno ,	mese,	data_Riferimento,	segno ,	importo ,	importoCO ,	importoBU ,	delta ,	tipo_mastro ,	importoCO1PA ,
		importoCO2PP ,	importoCO3EC,	importoCO4ER ,	importoCO_PM ,	importoCO_EM ,	importoBU1PA ,	importoBU2PP ,	importoBU3EC ,	importoBU4ER ,	importoBU_PM ,	importoBU_EM ,
		@ni ,	id_sbc , c.percentuale , round(importo * c.percentuale /100,2),2
	from @L l
	inner join (
		select cc.*, gp.data_inizio, gp.data_fine from centri_costo_ripa cc inner join gestione_periodi gp on gp.codice_azienda = cc.codice_azienda and gp.id_gestione_periodi = cc.id_gestione_periodi and gp.id_esercizio = cc.id_esercizio 
		where cc.codice_azienda = @codice_azienda
	)  c on c.codice_azienda = l.codice_azienda 
	and c.id_centro_costo = l.id_centro_costo 
	and c.id_Esercizio = l.id_Esercizio_Budget 
	and l.data_Riferimento between c.data_inizio and c.data_fine
	where l.chiave =@ni-1 and importo <>0;
	
	if @@ROWCOUNT  =0 break;

	-- raiserror ('imp0', 10, 1) WITH NOWAIT;
		update l set  l.importo = 0 from 
	@L l inner join (
		SELECT  distinct padre from @L  where chiave = @ni 
	) m on l.rn = m.padre;

	-- raiserror ('diffe', 10, 1) WITH NOWAIT;
	update l set  l.importo_nuovo = l.importo_nuovo + m.diffee  from 
	@L l inner join (
		SELECT  ll.rnamx,   mImporto -sImporti as diffee
		FROM (select padre, max(importo) as mImporto, sum(importo_nuovo) as sImporti , max(rn) as rnamx from @L where chiave = @ni group by padre) ll
	) m on l.rn = m.rnamx;

	-- raiserror ('importonuovo', 10, 1) WITH NOWAIT;
	update @l set
	importo = importo_nuovo
	,importoCO = case when importoCO = importo then importo_nuovo else case when importoCO = -importo then -importo_nuovo else 0 end end
	,importoBU = case when importoBU = importo then importo_nuovo else case when importoBU = -importo then -importo_nuovo else 0 end end
	,delta = case when delta = importo then importo_nuovo else case when delta = -importo then -importo_nuovo else 0 end end
	,importoCO1PA = case when importoCO1PA = importo then importo_nuovo else case when importoCO1PA = -importo then -importo_nuovo else 0 end end
	,importoCO2PP = case when importoCO2PP = importo then importo_nuovo else case when importoCO2PP = -importo then -importo_nuovo else 0 end end
	,importoCO3EC = case when importoCO3EC = importo then importo_nuovo else case when importoCO3EC = -importo then -importo_nuovo else 0 end end
	,importoCO4ER = case when importoCO4ER = importo then importo_nuovo else case when importoCO4ER = -importo then -importo_nuovo else 0 end end
	,importoCO_PM = case when importoCO_PM = importo then importo_nuovo else case when importoCO_PM = -importo then -importo_nuovo else 0 end end
	,importoCO_EM = case when importoCO_EM = importo then importo_nuovo else case when importoCO_EM = -importo then -importo_nuovo else 0 end end
	,importoBU1PA = case when importoBU1PA = importo then importo_nuovo else case when importoBU1PA = -importo then -importo_nuovo else 0 end end
	,importoBU2PP = case when importoBU2PP = importo then importo_nuovo else case when importoBU2PP = -importo then -importo_nuovo else 0 end end
	,importoBU3EC = case when importoBU3EC = importo then importo_nuovo else case when importoBU3EC = -importo then -importo_nuovo else 0 end end
	,importoBU4ER = case when importoBU4ER = importo then importo_nuovo else case when importoBU4ER = -importo then -importo_nuovo else 0 end end
	,importoBU_PM = case when importoBU_PM = importo then importo_nuovo else case when importoBU_PM = -importo then -importo_nuovo else 0 end end
	,importoBU_EM = case when importoBU_EM = importo then importo_nuovo else case when importoBU_EM = -importo then -importo_nuovo else 0 end end
	where chiave = @ni;

   SET @ni = @ni + 1;
END;

-- da qui si finalizza
-- raiserror ('final delete stampe_ctrlbudget_cal', 10, 1) WITH NOWAIT;

DELETE s
from stampe_ctrlbudget_cal s
inner join @l l on s.id_sbc = l.id_sbc 
where s.id_sb = @idSb and s.codice_azienda = @codice_azienda and l.chiave2 =0 and l.importo=0;

---- raiserror ('final delete chiave2=0', 10, 1) WITH NOWAIT;
--delete from @l where chiave2=0;

---- raiserror ('final delete importo=0', 10, 1) WITH NOWAIT;
--delete from @l where importo=0;

-- raiserror ('final insert', 10, 1) WITH NOWAIT;
select @maxidsbc = max(id_sbc) from stampe_ctrlbudget_cal;

 insert into stampe_ctrlbudget_cal (
	codice_azienda ,	id_sbc,	id_sb ,	tree_path,	tipo_CtrlBudget,	codice_part,	codice_template_fiscale,	id_pdc,	prog_riclass1,	id_centro_riclass1 ,
	prog_riclass2 ,	id_centro_riclass2,	id_evento ,	id_centro_attivita,	id_centro_costo ,	id_centro_gest ,	id_Sottoconto,	id_Conto ,	id_Divisione ,
	id_Esercizio_Budget,	anno ,	mese,	data_Riferimento,	segno ,	importo ,	importoCO ,	importoBU ,	delta ,	tipo_mastro ,	importoCO1PA ,
	importoCO2PP ,	importoCO3EC,	importoCO4ER ,	importoCO_PM ,	importoCO_EM ,	importoBU1PA ,	importoBU2PP ,	importoBU3EC ,	importoBU4ER ,	importoBU_PM ,	importoBU_EM 
 )
select 
	codice_azienda ,	@maxidsbc + ROW_NUMBER() OVER (order by @idSb) ,	id_sb ,	tree_path,	tipo_CtrlBudget,	codice_part,	codice_template_fiscale,	id_pdc,	prog_riclass1,	id_centro_riclass1 ,
	prog_riclass2 ,	id_centro_riclass2,	id_evento ,	id_centro_attivita,	id_centro_costo ,	id_centro_gest ,	id_Sottoconto,	id_Conto ,	id_Divisione ,
	id_Esercizio_Budget,	anno ,	mese,	data_Riferimento,	segno ,	importo ,	importoCO ,	importoBU ,	delta ,	tipo_mastro ,	importoCO1PA ,
	importoCO2PP ,	importoCO3EC,	importoCO4ER ,	importoCO_PM ,	importoCO_EM ,	importoBU1PA ,	importoBU2PP ,	importoBU3EC ,	importoBU4ER ,	importoBU_PM ,	importoBU_EM 
from @L where chiave2>0 and importo<>0;


/*
declare @prova1 numeric(12,2), @prova2 numeric(12,2), @prova3 numeric(12,2);

select @prova2 = sum(importo_nuovo) from @L where chiave2 = 0 and importo =0 ;
select @prova3 = sum(importo) from @L where chiave2 = 2;

print '[Importo padri:' + cast(@prova2 as varchar(30)) + '][Importo figli:' +  cast(@prova3 as varchar(30)) + ']'
   
select @prova1 = sum(importo_nuovo) from @L where chiave2 = 0;
select @prova3 = sum(importo) from @L where chiave2 >= 0;

print '[Importo 0:' + cast(@prova1 as varchar(30)) + '][Importo 1:' +  cast(@prova3 as varchar(30)) + ']'
*/
END
; 








 

INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'deltaSF', 'Disponibilità', 'coalesce(importoBU_EM,0) -coalesce(importoCO_EM,0) -coalesce(importoSF_EM,0)', 'SUM', NULL, '###,##0.00', NULL  from aziende
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'deltaSFperc', 'Disponibilità Perc.', NULL, NULL, NULL, '###,##0.00', 'round((deltaSF / importoBU_EM  ) * 100,2) '  from aziende
;


INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoSF', 'Fatturabili', 'coalesce(importoSF,0)', 'SUM', NULL, '###,##0.00', NULL  from aziende
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda,'stampeCtrlBudgetCal1', 'importoSF_EM', 'SF Margine', 'coalesce(importoSF_EM,0)', 'SUM', NULL, '###,##0.00', NULL  from aziende
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoSF_PM', 'SF Patr.Utile', 'coalesce(importoSF_PM,0)', 'SUM', NULL, '###,##0.00', NULL  from aziende
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoSF1PA', 'SF Patr.Attivo', 'coalesce(importoSF1PA,0)', 'SUM', NULL, '###,##0.00', NULL  from aziende
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoSF2PP', 'SF Patr.Passivo', 'coalesce(importoSF2PP,0)', 'SUM', NULL, '###,##0.00', NULL  from aziende
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoSF3EC', 'SF Costi', 'coalesce(importoSF3EC,0)', 'SUM', NULL, '###,##0.00', NULL  from aziende
;
INSERT INTO OLAP_MISURE(CODICE_AZIENDA, NOME_MODELLO, NOME_MISURA, DESCRIZIONE, ESPRESSIONE, TIPO_AGGREGATO, CONDIZIONE, FORMATO, CALCOLO)
select codice_azienda, 'stampeCtrlBudgetCal1', 'importoSF4ER', 'SF Ricavi', 'coalesce(importoSF4ER,0)', 'SUM', NULL, '###,##0.00', NULL  from aziende
;







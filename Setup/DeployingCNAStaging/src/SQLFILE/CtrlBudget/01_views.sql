
GO
/****** Object:  View [dbo].[albero_centri_attivita]    Script Date: 16/02/2023 18:59:40 ******/

drop type TpRigheAnalitiche_IDX;
drop view albero_centri_attivita;
drop view albero_centri_costo;
drop view albero_centri_gestionali;
drop view albero_conti;
drop view ctrlbudget_analitica;


GO
;

CREATE TYPE [dbo].[TpRigheAnalitiche_IDX] AS TABLE(
	[CodPart] [varchar](20) NULL,
	[CodAzienda] [varchar](30) NOT NULL,
	[Id_Anagrafica] [numeric](12, 0) NULL,
	[CodiceAnagrafica] [varchar](20) NULL,
	[ragione_sociale] [varchar](240) NULL,
	[CodiceFiscale] [varchar](16) NOT NULL,
	[PartitaIVA] [varchar](30) NOT NULL,
	[flag_ereditato] [int] NULL,
	[SedeEmissioneDoc] [varchar](20) NULL,
	[data_registrazione] [datetime] NOT NULL,
	[data_doc] [varchar](102) NULL,
	[num_doc] [varchar](30) NOT NULL,
	[num_prot] [numeric](13, 1) NOT NULL,
	[codice_tipo_doc] [varchar](10) NOT NULL,
	[tipo_doc] [varchar](10) NOT NULL,
	[id_condizione_pagamento] [numeric](12, 0) NULL,
	[CondizioneIncasso] [varchar](60) NULL,
	[id_sottoconto] [numeric](12, 0) NULL,
	[Codice] [varchar](30) NULL,
	[DesSottoconto] [varchar](120) NOT NULL,
	[id_conto] [numeric](12, 0) NOT NULL,
	[tipo_mastro] [varchar](3) NULL,
	[CodiceCee] [varchar](30) NULL,
	[DescrizioneCEE] [varchar](240) NULL,
	[codice_tipo_sottoconto_anag] [varchar](6) NULL,
	[num_riga] [numeric](10, 0) NOT NULL,
	[Voce] [varchar](30) NOT NULL,
	[DescrizioneRiga] [varchar](8000) NULL,
	[DescrizioneArticolo] [varchar](8000) NOT NULL,
	[Quantita] [numeric](18, 5) NULL,
	[QuantitaScaglioni] [numeric](18, 5) NULL,
	[Importo] [numeric](20, 4) NULL,
	[data_comp_Inizio] [varchar](102) NULL,
	[data_comp_Fine] [varchar](102) NULL,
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
	[data_comp_a] [datetime] NULL,
	[data_reg] [datetime] NOT NULL,
	[data_comp_da] [datetime] NULL,
	[cod_serv] [varchar](20) NOT NULL,
	[descr_serv] [varchar](120) NOT NULL,
	[id_reg_analitica] [numeric](12, 0) NULL,
	[tree_path] [varchar](240) NULL,
	[tipoBU] [varchar](2) NOT NULL,
	[id_evento] [numeric](12, 0) NULL,
	[prog_riclass1] [numeric](2, 0) NULL,
	[id_centro_riclass1] [numeric](12, 0) NULL,
	[prog_riclass2] [numeric](2, 0) NULL,
	[id_centro_riclass2] [numeric](12, 0) NULL,
	[id_centro_gest] [numeric](12, 0) NULL,
	[id_centro_costo] [numeric](12, 0) NULL,
	[id_divisione] [numeric](12, 0) NULL,
	[id_centro_attivita] [numeric](12, 0) NULL,
	[id_pdc] [numeric](12, 0) NULL,
	[segno] [numeric](1, 0) NULL,
	[codice_template_fiscale] [varchar](20) NULL,
	[importo_pro_rata_fisico] [numeric](20, 4) NULL,
	[importo_pro_rata_aass] [numeric](22, 8) NULL,
	[provenienzaselect] [varchar](4) NULL
)
GO
/****** Object:  View [dbo].[albero_centri_attivita]    Script Date: 06/10/2023 18:34:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE  VIEW [dbo].[albero_centri_attivita] AS 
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
/****** Object:  View [dbo].[albero_centri_costo]    Script Date: 06/10/2023 18:34:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

 
CREATE  VIEW [dbo].[albero_centri_costo]   AS 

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
/****** Object:  View [dbo].[albero_centri_gestionali]    Script Date: 06/10/2023 18:34:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE  VIEW [dbo].[albero_centri_gestionali]  AS 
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

GO
/****** Object:  View [dbo].[albero_conti]    Script Date: 06/10/2023 18:34:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE vIEW [dbo].[albero_conti]      AS 
  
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
left join dbo.conti c2 on c2.id_conto_parent = c1.id_conto and c2.id_pdc = c1.id_pdc and c2.codice_template_fiscale = c1.codice_template_fiscale and c2.codice_part = c1.codice_part
left join dbo.conti c3 on c3.id_conto_parent = c2.id_conto and c3.id_pdc = c2.id_pdc and c3.codice_template_fiscale = c2.codice_template_fiscale and c3.codice_part = c2.codice_part
left join dbo.conti c4 on c4.id_conto_parent = c3.id_conto and c4.id_pdc = c3.id_pdc and c4.codice_template_fiscale = c3.codice_template_fiscale and c4.codice_part = c3.codice_part
left join dbo.conti c5 on c5.id_conto_parent = c4.id_conto and c5.id_pdc = c4.id_pdc and c5.codice_template_fiscale = c4.codice_template_fiscale and c5.codice_part = c4.codice_part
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
/****** Object:  View [dbo].[ctrlbudget_analitica]    Script Date: 06/10/2023 18:34:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  VIEW [dbo].[ctrlbudget_analitica] AS 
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

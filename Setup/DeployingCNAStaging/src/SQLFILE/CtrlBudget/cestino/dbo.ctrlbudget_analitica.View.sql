USE [PandoraProd10]
GO
/****** Object:  View [dbo].[ctrlbudget_analitica]    Script Date: 16/02/2023 18:59:40 ******/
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

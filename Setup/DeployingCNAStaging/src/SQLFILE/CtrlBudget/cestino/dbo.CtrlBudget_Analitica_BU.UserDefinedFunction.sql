USE [PandoraProd10]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_BU]    Script Date: 17/02/2023 07:54:22 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




create FUNCTION [dbo].[CtrlBudget_Analitica_BU] (@Anno varchar(4), @CodicePart varchar(10),@CodiceAzienda varchar(10),@InvertiSegno char(1)='N')
RETURNS @CtrlBudget_Analitica_BU TABLE 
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
	descrizione_riga_budget [varchar](30) NULL,
	[codice_template_fiscale] [varchar](60) NULL
	,[RN] INT NOT NULL IDENTITY(1,1)
	, PRIMARY KEY CLUSTERED (rn)
)
AS 
-- Returns 
BEGIN


  declare @Inversione int = 1;

  
 -- @Inversione e' IGNORATO


 with AA as (
-- TODO si assume che un budget non sia mai fatto a periodi misti, per cui trovando
-- riempiti solo alcuni periodi si può desumere quali mesi devono andare a riempire

select 
be.id_budget_esercizio
, be.id_esercizio_budget
, isnull( s.tree_path, c.tree_path) as tree_path
, s.id_sottoconto
, 'BU' as tipoBU
, be.codice_azienda
, be.codice_part
, be.codice_sede
,be.descrizione_riga_budget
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
, isnull( be.id_conto, s.id_conto) as  id_conto  
, s.codice as codicesottoconto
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
	on be.codice_part=s.codice_part and be.id_sottoconto=s.id_sottoconto and be.codice_template_fiscale=s.codice_template_fiscale and be.id_pdc=s.id_pdc 
left join conti c
	on be.codice_part=c.codice_part and be.id_conto=c.id_conto and be.codice_template_fiscale=c.codice_template_fiscale and be.id_pdc=c.id_pdc 
left join esercizi e 
	on be.id_esercizio_budget = e.id_esercizio and be.codice_azienda = e.codice_azienda and be.id_divisione = e.id_divisione
where e.anno = @anno and be.codice_part = @CodicePart and be.codice_azienda = @CodiceAzienda
) , bb as (
	select aa.* , z.PeriodoNr,z.mese_dal,z.mese_al,  CONVERT(datetime, convert(varchar ,anno) + '-01-01') as capodanno 
	from aa
	join gestione_periodi e on aa.id_esercizio_budget = e.id_esercizio and aa.codice_part = e.codice_part  and aa.id_divisione = e.id_divisione and aa.codice_azienda = e.codice_azienda 
	join zz_periodi_budget z on e.periodo = z.periodoconfig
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
id_reg_analitica,tree_path,id_sottoconto,tipoBU,codice_azienda,codice_part,codice_sede,descrizione_riga_budget,id_evento,prog_riclass1,id_centro_riclass1,prog_riclass2,id_centro_riclass2,
id_centro_gest,id_centro_costo,id_divisione,data_comp_a,data_comp_da,id_centro_attivita,id_pdc,importo,segno,id_conto,codice_sottoconto,codice_template_fiscale
 )
select 
ROW_NUMBER() OVER(ORDER BY (SELECT NULL)) AS RN
,cc.tree_path
,cc.id_sottoconto
,cc.tipoBU
,cc.codice_azienda
,cc.codice_part
,cc.codice_sede
,cc.descrizione_riga_budget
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
from cc
where importo <>0;


   RETURN
END


GO

USE [PandoraProd10]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_DOC]    Script Date: 17/02/2023 07:54:22 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
CREATE FUNCTION [dbo].[CtrlBudget_Analitica_DOC] (@nAnno varchar(4), @CodicePart varchar(10),@CodiceAzienda varchar(10),@InvertiSegno char(1)='N')
RETURNS @CtrlBudget_Analitica_DOC TABLE 
(
	[Anno] [int] NULL,
	[codice_azienda] [varchar](30) NULL,
	[delta] [numeric](13, 2) NULL,
	[importo_reg_analitica] [numeric](12, 2) NULL,
	[Importo_calcolato] [numeric](12, 2) NULL,
	[codice] [varchar](30) NULL,
	[id_reg_anaref] [numeric](12, 0) NULL,
	[deltacod] [numeric](38, 2) NULL,
	[num_prot] [numeric](13, 1) NOT NULL,
	[data_doc] [datetime] NOT NULL,
	[codice_tipo_doc_az] [varchar](10) NOT NULL
	,[RN] INT NOT NULL IDENTITY(1,1)
	, PRIMARY KEY CLUSTERED (rn)
)
AS 
-- Returns 
BEGIN
 -- @Inversione e' usato per invertire (quando vale 'S') il segno_contabile finale di tutti gli importi contabili (importo, importoGG e Importo_mese)
 -- rispetto alle regole con cui normalmente viene interpretato il segno contabile


 with  CA as (
select cast(sum(importo_reg_analitica) as numeric(12,2)) as importo_reg_analitica,id_reg_anaref, ra.codice, codice_azienda    from (
	select  round(cast(rad.importo*rad.segno as float(53)),2) as importo_reg_analitica, rad.*,
	d.num_prot,d.data_doc,d.codice_tipo_doc_az
	,s.codice , coalesce(id_reg_analitica_rettificata,id_reg_analitica) as id_reg_anaref   from reg_analitica rad
	join documenti d on rad.codice_azienda = d.codice_azienda and rad.id_documento = d.id_documento and rad.codice_part = d.codice_part
	join sottoconti s on rad.id_sottoconto = s.id_sottoconto
	where rad.codice_azienda = @CodiceAzienda and  year(d.data_comp)=@nAnno  and rad.codice_part = @CodicePart  --and  s.codice = '4.02.130'
)ra  group by ra.codice, id_reg_anaref ,codice_azienda
), CO as (
select cast(sum(Importo_calcolato)as numeric(12,2)) as Importo_calcolato, cc.codice, id_reg_analitica,null as id_reg_analitica_rettificata     from (
	select bb.*,round(cast(bb.giorni * bb.ImportoGG as float(53)),2) as Importo_calcolato   from (
	select aa.*,  (mese_1+mese_2+mese_3+mese_4+mese_5+mese_6+mese_7+mese_8+mese_9+Mese_10+Mese_11+Mese_12) as giorni from (
	SELECT qq.*  FROM [dbo].[CtrlBudget_Analitica_CO] (
	@nAnno
	,@CodicePart
	,@CodiceAzienda
	,'N')qq
	--where id_sottoconto = 182121 and tipobu = 'CO'
	)aa
	)bb
) cc group by cc.codice, id_reg_analitica  
), CD as (
select importo_reg_analitica , Importo_calcolato, CA.codice ,CA.id_reg_anaref  from CA left join  CO on CA.codice = CO.codice and ( CA.id_reg_anaref = CO.id_reg_analitica )
union 
select importo_reg_analitica , Importo_calcolato, CO.codice ,CO.id_reg_analitica   from CA right join  CO on CA.codice = CO.codice  and ( CA.id_reg_anaref = CO.id_reg_analitica)
where CA.codice is null
), m1 as (
select max(ca.codice_azienda) as codice_azienda from ca 
),CE as (
select m1.*, (coalesce(importo_reg_analitica,0)-coalesce(Importo_calcolato,0)) as delta, CD.* 
, sum(coalesce(importo_reg_analitica,0)-coalesce(Importo_calcolato,0)) over ( partition by codice) as deltacod
from CD ,m1    -- where codice like '5.%' or codice like '6.%' or codice like '7.%' or codice like '8.%'
where (coalesce(importo_reg_analitica,0)-coalesce(Importo_calcolato,0)) <>0
)
insert into @CtrlBudget_Analitica_DOC (
 [Anno]  ,[codice_azienda]      ,[delta]      ,[importo_reg_analitica]      ,[Importo_calcolato]      ,[codice]      ,[id_reg_anaref]      ,[deltacod]      ,[num_prot]      ,[data_doc]      ,[codice_tipo_doc_az]
)
select @nAnno as Anno, ce.*, d.num_prot,d.data_doc,d.codice_tipo_doc_az  from ce join reg_analitica rad on ce.id_reg_anaref = rad.id_reg_analitica and ce.codice_azienda = rad.codice_azienda
join documenti d on rad.codice_azienda = d.codice_azienda and rad.id_documento = d.id_documento and rad.codice_part = d.codice_part
where deltacod <> 0
order by ce.codice,ce.id_reg_anaref






   RETURN
END
;
GO

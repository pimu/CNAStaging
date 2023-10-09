USE [PandoraProd10]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_ALL]    Script Date: 17/02/2023 07:54:22 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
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
   RETURN
END
;




GO

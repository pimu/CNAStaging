USE [PandoraProd10]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Cal_GROUP]    Script Date: 17/02/2023 07:54:22 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [dbo].[CtrlBudget_Cal_GROUP] ( @codice_azienda varchar(30),@id_sb numeric(12, 0))
RETURNS TABLE
AS
RETURN
select 
  max(	codice_azienda	) as	codice_azienda
, max(	id_sb	) as	id_sb
, ROW_NUMBER () OVER(ORDER BY @id_sb) AS RN
, cast(sum(1) as int) as card
, max(	id_sbc	) as	id_sbc
, max(	tree_path	) as	tree_path
, max(	tipo_CtrlBudget	) as	tipo_CtrlBudget
, max(	codice_part	) as	codice_part
, max(	codice_template_fiscale	) as	codice_template_fiscale
, max(	id_pdc	) as	id_pdc
, max(	prog_riclass1	) as	prog_riclass1
, max(	id_centro_riclass1	) as	id_centro_riclass1
, max(	prog_riclass2	) as	prog_riclass2
, max(	id_centro_riclass2	) as	id_centro_riclass2
, max(	id_evento	) as	id_evento
, max(	id_centro_attivita	) as	id_centro_attivita
, max(	id_centro_costo	) as	id_centro_costo
, max(	id_centro_gest	) as	id_centro_gest
, max(	id_Sottoconto	) as	id_Sottoconto
, max(	id_Conto	) as	id_Conto
, max(	id_Divisione	) as	id_Divisione
, max(	id_Esercizio_Budget	) as	id_Esercizio_Budget
, max(	anno	) as	anno
, max(	mese	) as	mese
, max(	data_Riferimento	) as	data_Riferimento
, max(	segno	) as	segno
, sum(	importo	) as	importo
, sum(	importoCO	) as	importoCO
, sum(	importoBU	) as	importoBU
, sum(	delta	) as	delta
, max(	tipo_mastro	) as	tipo_mastro
, sum(	importoCO1PA	) as	importoCO1PA
, sum(	importoCO2PP	) as	importoCO2PP
, sum(	importoCO3EC	) as	importoCO3EC
, sum(	importoCO4ER	) as	importoCO4ER
, sum(	importoCO_PM	) as	importoCO_PM
, sum(	importoCO_EM	) as	importoCO_EM
, sum(	importoBU1PA	) as	importoBU1PA
, sum(	importoBU2PP	) as	importoBU2PP
, sum(	importoBU3EC	) as	importoBU3EC
, sum(	importoBU4ER	) as	importoBU4ER
, sum(	importoBU_PM	) as	importoBU_PM
, sum(	importoBU_EM	) as	importoBU_EM
, max(	documento	) as	documento
, max(	id_reg_analitica	) as	id_reg_analitica

from [stampe_ctrlbudget_cal]
where tipo_CtrlBudget='CO' and codice_azienda = @codice_azienda and id_sb = @id_sb
group by codice_azienda,id_sb,id_reg_analitica,anno,id_sottoconto, id_conto,id_divisione
GO

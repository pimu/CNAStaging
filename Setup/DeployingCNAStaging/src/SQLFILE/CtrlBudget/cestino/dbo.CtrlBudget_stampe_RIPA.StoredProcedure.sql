USE [PandoraProd10]
GO
/****** Object:  StoredProcedure [dbo].[CtrlBudget_stampe_RIPA]    Script Date: 17/02/2023 07:54:22 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create procedure [dbo].[CtrlBudget_stampe_RIPA] (@idSb numeric, @codice_azienda varchar(30))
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
GO

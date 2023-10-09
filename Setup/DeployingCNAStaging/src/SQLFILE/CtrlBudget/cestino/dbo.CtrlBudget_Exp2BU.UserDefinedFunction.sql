USE [PandoraProd10]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Exp2BU]    Script Date: 17/02/2023 07:54:22 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

create FUNCTION [dbo].[CtrlBudget_Exp2BU] (@cTipo varchar(2), @Anno varchar(4), @CodicePart varchar(10),@CodiceAzienda varchar(10),@nPeriodi int,@SeSottoconti char(1)='S',@SeSedi char(1)='N',@SeClienti char(1)='N')
RETURNS @CtrlBudget_Exp2BU TABLE 
(
	[codice_azienda] [varchar](30) NOT NULL,
	[anno] [int] NULL,
	[cod_conto] [varchar](30) NULL,
	[des_conto] [varchar](240) NULL,
	[cod_sottoconto] [varchar](30) NULL,
	[des_sottoconto] [varchar](240) NULL,
	[cod_sede] [varchar](20) NULL,
	[des_sede] [varchar](240) NULL,
	[cod_centrogest] [varchar](20) NULL,
	[des_centrogest] [varchar](240) NULL,
	[cod_centrodicosto] [varchar](30) NULL,
	[des_centrodicosto] [varchar](240) NULL,
	[cod_centroattivita] [varchar](30) NULL,
	[des_centroattivita] [varchar](240) NULL,
	[cod_evento] [varchar](20) NULL,
	[des_evento] [varchar](240) NULL,
	[cod_riclass1] [varchar](30) NULL,
	[des_riclass1] [varchar](240) NULL,
	[cod_riclass2] [varchar](30) NULL,
	[des_riclass2] [varchar](240) NULL,
	[descrizione_riga_budget] [varchar](240) NULL,
	[p1] [numeric](18, 2) NULL,
	[p2] [numeric](18, 2) NULL,
	[p3] [numeric](18, 2) NULL,
	[p4] [numeric](18, 2) NULL,
	[p5] [numeric](18, 2) NULL,
	[p6] [numeric](18, 2) NULL,
	[p7] [numeric](18, 2) NULL,
	[p8] [numeric](18, 2) NULL,
	[p9] [numeric](18, 2) NULL,
	[p10] [numeric](18, 2) NULL,
	[p11] [numeric](18, 2) NULL,
	[p12] [numeric](18, 2) NULL,
	[Cod_cliente] [varchar](20) NULL,
	[Des_cliente] [varchar](240) NULL,
	[RN] INT NOT NULL IDENTITY(1,1)
	, PRIMARY KEY CLUSTERED (rn)
)
AS 
-- Returns 
BEGIN


declare @TT1 Table
(
	[codice_azienda] [varchar](30) NOT NULL,
	[anno] [int] NULL,
	[cod_conto] [varchar](30) NULL,
	[des_conto] [varchar](240) NULL,
	[cod_sottoconto] [varchar](30) NULL,
	[des_sottoconto] [varchar](240) NULL,
	[cod_sede] [varchar](20) NULL,
	[des_sede] [varchar](240) NULL,
	[cod_centrogest] [varchar](20) NULL,
	[des_centrogest] [varchar](240) NULL,
	[cod_centrodicosto] [varchar](30) NULL,
	[des_centrodicosto] [varchar](240) NULL,
	[cod_centroattivita] [varchar](30) NULL,
	[des_centroattivita] [varchar](240) NULL,
	[cod_evento] [varchar](20) NULL,
	[des_evento] [varchar](240) NULL,
	[cod_riclass1] [varchar](30) NULL,
	[des_riclass1] [varchar](240) NULL,
	[cod_riclass2] [varchar](30) NULL,
	[des_riclass2] [varchar](240) NULL,
	[descrizione_riga_budget] [varchar](240) NULL,
	[p0] [numeric](38, 11) NULL,
	[p1] [numeric](38, 11) NULL,
	[p2] [numeric](38, 11) NULL,
	[p3] [numeric](38, 11) NULL,
	[p4] [numeric](38, 11) NULL,
	[p5] [numeric](38, 11) NULL,
	[p6] [numeric](38, 11) NULL,
	[p7] [numeric](38, 11) NULL,
	[p8] [numeric](38, 11) NULL,
	[p9] [numeric](38, 11) NULL,
	[p10] [numeric](38, 11) NULL,
	[p11] [numeric](38, 11) NULL,
	[p12] [numeric](38, 11) NULL,
	[Cod_cliente] [varchar](20) NULL,
	[Des_cliente] [varchar](240) NULL
);

  declare @cardperiodi int = 0;

if @cTipo = 'CO' begin

 set @cardperiodi =12;

  insert into @TT1 (codice_azienda,anno
,cod_conto,des_conto
,cod_sottoconto,des_sottoconto
,cod_sede,des_sede
,cod_centrogest,des_centrogest
,cod_centrodicosto,des_centrodicosto
,cod_centroattivita,des_centroattivita
,cod_evento,des_evento
,cod_riclass1,des_riclass1
,cod_riclass2,des_riclass2
,descrizione_riga_budget
,p1,p2,p3,p4,p5,p6,p7,p8,p9,p10,p11,p12
,Cod_cliente,Des_cliente)

select z.codice_azienda, @anno as anno
, c.codice as cod_conto ,c.descrizione as des_conto
, s.codice as cod_sottoconto ,s.descrizione as des_sottoconto
,se.codice_sede as cod_sede,se.descrizione as des_sede
,cg.codice as cod_centrogest ,cg.descrizione as des_centrogest
,cc.codice as cod_centrodicosto ,cc.descrizione as des_centrodicosto
,ca.codice as cod_centroattivita ,ca.descrizione as des_centroattivita
,e.codice as cod_evento ,e.descrizione as des_evento
,cr1.codice as cod_riclass1 ,cr1.descrizione as des_riclass1
,cr2.codice as cod_riclass2 ,cr2.descrizione as des_riclass2
,'' as descrizione_riga_budget
,cast(mese_1 as numeric(29,13))*isnull(z.segno*importogg,0) as p1
,cast(mese_2 as numeric(29,13))*isnull(z.segno*importogg,0) as p2
,cast(mese_3 as numeric(29,13))*isnull(z.segno*importogg,0) as p3
,cast(mese_4 as numeric(29,13))*isnull(z.segno*importogg,0) as p4
,cast(mese_5 as numeric(29,13))*isnull(z.segno*importogg,0) as p5
,cast(mese_6 as numeric(29,13))*isnull(z.segno*importogg,0) as p6
,cast(mese_7 as numeric(29,13))*isnull(z.segno*importogg,0) as p7
,cast(mese_8 as numeric(29,13))*isnull(z.segno*importogg,0) as p8
,cast(mese_9 as numeric(29,13))*isnull(z.segno*importogg,0) as p9
,cast(mese_10 as numeric(29,13))*isnull(z.segno*importogg,0) as p10
,cast(mese_11 as numeric(29,13))*isnull(z.segno*importogg,0) as p11
,cast(mese_12 as numeric(29,13))*isnull(z.segno*importogg,0) as p12
,codiceAnagrafica as Cod_cliente
,Ragione_Sociale as Des_cliente
 from 
(
 SELECT codazienda as codice_azienda, codpart as codice_part , v.* from dbo.CtrlBudget_Analitica_CO (
 @Anno , @CodicePart ,@CodiceAzienda,'N')v
) z
left join conti c on z.id_conto = c.id_conto and z.codice_template_fiscale = c.codice_template_fiscale and z.id_pdc = c.id_pdc and z.codice_part = c.codice_part
left join sottoconti s on z.id_sottoconto = s.id_sottoconto and z.codice_template_fiscale = s.codice_template_fiscale and z.id_pdc = s.id_pdc and z.codice_part = s.codice_part
left join sedi se on z.SedeEmissioneDoc = se.codice_sede  and z.codice_part = s.codice_part
left join centri_gestionali cg on z.id_centro_gest = cg.id_centro_gest  and z.codice_part = cg.codice_part
left join centri_costo cc on z.id_centro_costo = cc.id_centro_costo  and z.codice_azienda = cc.codice_azienda
left join centri_attivita ca on z.id_centro_attivita = ca.id_centro_attivita  and z.codice_azienda = ca.codice_azienda
left join eventi  e on z.id_evento = e.id_evento  and z.codice_azienda = e.codice_azienda
left join centri_riclass  cr1 on z.id_centro_riclass1 = cr1.id_centro_riclass and z.prog_riclass1 = cr1.prog_riclass  and z.codice_part = cr1.codice_part
left join centri_riclass  cr2 on z.id_centro_riclass2 = cr2.id_centro_riclass and z.prog_riclass2 = cr2.prog_riclass  and z.codice_part = cr2.codice_part;
end;

if @cTipo = 'BU' begin

	select @cardperiodi= max(card_periodi) 
	from budget_esercizio be 
	join gestione_periodi e on be.id_esercizio_budget = e.id_esercizio and be.codice_part = e.codice_part  and be.id_divisione = e.id_divisione and be.codice_azienda = e.codice_azienda 
	join zz_periodi_budget z on e.periodo = z.periodoconfig
	where year(e.data_inizio) = @anno  and  be.codice_part = @CodicePart and be.codice_azienda = @CodiceAzienda   ;
  

	insert into @TT1 (codice_azienda,anno
	,cod_conto,des_conto
	,cod_sottoconto,des_sottoconto
	,cod_sede,des_sede
	,cod_centrogest,des_centrogest
	,cod_centrodicosto,des_centrodicosto
	,cod_centroattivita,des_centroattivita
	,cod_evento,des_evento
	,cod_riclass1,des_riclass1
	,cod_riclass2,des_riclass2
	,descrizione_riga_budget
	,p1,p2,p3,p4,p5,p6,p7,p8,p9,p10,p11,p12
	,Cod_cliente,Des_cliente)


	select z.codice_azienda, @anno as anno
	, c.codice as cod_conto ,c.descrizione as des_conto
	, s.codice as cod_sottoconto ,s.descrizione as des_sottoconto
	,se.codice_sede as cod_sede,se.descrizione as des_sede
	,cg.codice as cod_centrogest ,cg.descrizione as des_centrogest
	,cc.codice as cod_centrodicosto ,cc.descrizione as des_centrodicosto
	,ca.codice as cod_centroattivita ,ca.descrizione as des_centroattivita
	,e.codice as cod_evento ,e.descrizione as des_evento
	,cr1.codice as cod_riclass1 ,cr1.descrizione as des_riclass1
	,cr2.codice as cod_riclass2 ,cr2.descrizione as des_riclass2
	,'' as descrizione_riga_budget
	,isnull(Periodo_1,0) as p1
	,isnull(Periodo_2,0) as p2
	,isnull(Periodo_3,0) as p3
	,isnull(Periodo_4,0) as p4
	,isnull(Periodo_5,0) as p5
	,isnull(Periodo_6,0) as p6
	,isnull(Periodo_7,0) as p7
	,isnull(Periodo_8,0) as p8
	,isnull(Periodo_9,0) as p9
	,isnull(Periodo_10,0) as p10
	,isnull(Periodo_11,0) as p11
	,isnull(Periodo_12,0) as p12
	,ai.codice as Cod_cliente
	,isnull(vr.ragione_sociale,vr.denominazione) as Des_cliente
	from 
	(
		select be.* from budget_esercizio be 
		join gestione_periodi e on be.id_esercizio_budget = e.id_esercizio and be.codice_part = e.codice_part  and be.id_divisione = e.id_divisione and be.codice_azienda = e.codice_azienda 
		where year(e.data_inizio) = @anno and be.codice_part = @CodicePart and be.codice_azienda = @CodiceAzienda 
	) z
	left join conti c on z.id_conto = c.id_conto and z.codice_template_fiscale = c.codice_template_fiscale and z.id_pdc = c.id_pdc and z.codice_part = c.codice_part
	left join sottoconti s on z.id_sottoconto = s.id_sottoconto and z.codice_template_fiscale = s.codice_template_fiscale and z.id_pdc = s.id_pdc and z.codice_part = s.codice_part
	left join sedi se on z.codice_sede = se.codice_sede  and z.codice_part = s.codice_part
	left join centri_gestionali cg on z.id_centro_gest = cg.id_centro_gest  and z.codice_part = cg.codice_part
	left join centri_costo cc on z.id_centro_costo = cc.id_centro_costo  and z.codice_azienda = cc.codice_azienda
	left join centri_attivita ca on z.id_centro_attivita = ca.id_centro_attivita  and z.codice_azienda = ca.codice_azienda
	left join eventi  e on z.id_evento = e.id_evento  and z.codice_azienda = e.codice_azienda
	left join centri_riclass  cr1 on z.id_centro_riclass1 = cr1.id_centro_riclass and z.prog_riclass1 = cr1.prog_riclass  and z.codice_part = cr1.codice_part
	left join centri_riclass  cr2 on z.id_centro_riclass2 = cr2.id_centro_riclass and z.prog_riclass2 = cr2.prog_riclass  and z.codice_part = cr2.codice_part
	left join anagrafiche_id ai on   z.codice_part = ai.codice_part  and z.id_cliente = ai.id_anagrafica 
	left join anagrafiche_vr vr on   vr.codice_part = ai.codice_part  and vr.id_anagrafica = ai.id_anagrafica and vr.prog_vr = ai.prog_vr_corr;
end;

  
if (@SeSedi='N' or @SeSedi='0') begin
	update @TT1 set cod_sede = null , des_sede = null;
end 

if (@SeSottoconti='N' or @SeSottoconti='0') begin
	update @TT1 set cod_sottoconto = null , des_sottoconto = null;
end 
 
if (@SeClienti='N' or @SeClienti='0') begin
	update @TT1 set cod_cliente = null , des_cliente = null;
end 


if @nPeriodi <> @cardperiodi begin
    -- se la cardinalità periodi cambia allora prima devo mensilizzare il budget precedente e poi raggruppare di nuovo nella nuova forma
	if @cardperiodi = 1 begin 
		update @TT1 set p0=round(p1+p2+p3+p4+p5+p6+p7+p8+p9+p10+p11+p12,2),  p1=round((p1+p2+p3+p4+p5+p6+p7+p8+p9+p10+p11+p12)/12,2); 
		update @TT1 set p2=p1, p3=p1, p4=p1, p5=p1, p6=p1, p7=p1, p8=p1, p9=p1, p10=p1, p11=p1, p12=p1+(p0-p1*12); 
	end;

	if @cardperiodi = 2 begin 
		update @TT1 set p0=round(p1+p2+p3+p4+p5+p6,2), p1=round((p1+p2+p3+p4+p5+p6)/6,2);
		update @TT1 set p2=p1, p3=p1, p4=p1, p5=p1, p6=p1+(p0-p1*6);

		update @TT1 set p0=round(p7+p8+p9+p10+p11+p12,2), p7=round((p7+p8+p9+p10+p11+p12)/6,2);
		update @TT1 set p8=p7, p9=p7, p10=p7, p11=p7, p12=p7+(p0-p7*6);
	end;   

	if @cardperiodi = 3 begin 
		update @TT1 set p0=round(p1+p2+p3+p4,2), p1=round((p1+p2+p3+p4)/4,2); 
		update @TT1 set p2=p1, p3=p1, p4=p1+(p0-p1*4)   ;

		update @TT1 set p0=round(p5+p6+p7+p8,2), p5=round((p5+p6+p7+p8)/4,2);		 
		update @TT1 set p6=p5, p7=p5, p8=p5+(p0-p5*4)	
		
		update @TT1 set p0=round(p9+p10+p11+p12,2), p9=round((p9+p10+p11+p12)/4,2); 
		update @TT1 set p10=p9, p11=p9, p12=p9+(p0-p9*4)   
	end;

	if @cardperiodi = 4 begin 
		update @TT1 set p0=round(p1+p2+p3,2), p1=round((p1+p2+p3)/3,2)  ;
		update @TT1 set p2=p1, p3=p1+(p0-p1*3)  ; 

		update @TT1 set p0=round(p4+p5+p6,2), p4=round((p4+p5+p6)/3,2)  ; 
		update @TT1 set p5=p4, p6=p4+(p0-p4*3)  ;  
		
		update @TT1 set p0=round(p7+p8+p9,2), p7=round((p7+p8+p9)/3,2)  ; 
		update @TT1 set p8=p7, p9=p7+(p0-p7*3)  ;  

		update @TT1 set p0=round(p10+p11+p12,2), p10=round((p10+p11+p12)/3,2)  ; 
		update @TT1 set p11=p10, p12=p10+(p0-p10*3)  ;   
	end;

	if @cardperiodi = 6 begin 
		update @TT1 set p0=round(p1+p2,2), p1=round((p1+p2)/2,2);   
		update @TT1 set p2=p1+(p0-p1*2) ;  

		update @TT1 set p0=round(p3+p4,2), p3=round((p3+p4)/2,2);   
		update @TT1 set p4=p3+(p0-p2*2) ;    

		update @TT1 set p0=round(p5+p6,2), p5=round((p5+p6)/2,2);   
		update @TT1 set p6=p5+(p0-p5*2) ;   

		update @TT1 set p0=round(p7+p8,2), p7=round((p7+p8)/2,2);   
		update @TT1 set p8=p7+(p0-p7*2) ; 
		
		update @TT1 set p0=round(p9+p10,2), p9=round((p9+p10)/2,2);   
		update @TT1 set p10=p9+(p0-p9*2) ;  

		update @TT1 set p0=round(p11+p12,2), p11=round((p11+p12)/2,2);   
		update @TT1 set p12=p11+(p0-p11*2) ;  
	end;

	if @nPeriodi = 1  update @TT1 set p1 = p1+p2+p3+p4+p5+p6+p7+p8+p9+p10+p11+p12, p2=0, p3=0, p4=0, p5=0, p6=0, p7=0, p8=0, p9=0, p10=0, p11=0, p12=0;
	if @nPeriodi = 2  update @TT1 set p1 = p1+p2+p3+p4+p5+p6, p2=p7+p8+p9+p10+p11+p12, p3=0, p4=0, p5=0, p6=0, p7=0, p8=0, p9=0, p10=0, p11=0, p12=0;
	if @nPeriodi = 3  update @TT1 set p1 = p1+p2+p3+p4, p2=p5+p6+p7+p8, p3=p9+p10+p11+p12, p4=0, p5=0, p6=0, p7=0, p8=0, p9=0, p10=0, p11=0, p12=0;
	if @nPeriodi = 4  update @TT1 set p1 = p1+p2+p3, p2=p4+p5+p6, p3=p7+p8+p9, p4=p10+p11+p12, p5=0, p6=0, p7=0, p8=0, p9=0, p10=0, p11=0, p12=0;
	if @nPeriodi = 6  update @TT1 set p1 = p1+p2, p2=p3+p4 , p3=p5+p6 , p4=p7+p8, p5=p9+p10, p6=p11+p12 , p7=0, p8=0, p9=0, p10=0, p11=0, p12=0;
end

 insert into @CtrlBudget_Exp2BU (codice_azienda,anno
,cod_conto,des_conto
,cod_sottoconto,des_sottoconto
,cod_sede,des_sede
,cod_centrogest,des_centrogest
,cod_centrodicosto,des_centrodicosto
,cod_centroattivita,des_centroattivita
,cod_evento,des_evento
,cod_riclass1,des_riclass1
,cod_riclass2,des_riclass2
,descrizione_riga_budget
,p1,p2,p3,p4,p5,p6,p7,p8,p9,p10,p11,p12
,Cod_cliente,Des_cliente)
select 
codice_azienda,anno
,cod_conto,max(des_conto)
,cod_sottoconto,max(des_sottoconto)
,cod_sede,max(des_sede)
,cod_centrogest,max(des_centrogest)
,cod_centrodicosto,max(des_centrodicosto)
,cod_centroattivita,max(des_centroattivita)
,cod_evento,max(des_evento)
,cod_riclass1,max(des_riclass1)
,cod_riclass2,max(des_riclass2)
,max(descrizione_riga_budget)
,sum(p1),sum(p2),sum(p3),sum(p4),sum(p5),sum(p6),sum(p7),sum(p8),sum(p9),sum(p10),sum(p11),sum(p12)
,Cod_cliente,max(Des_cliente) from @TT1
where p1+p2+p3+p4+p5+p6+p7+p8+p9+p10+p11+p12<>0
group by 
codice_azienda,anno,cod_conto,cod_sottoconto,cod_sede,cod_centrogest,cod_centrodicosto
,cod_centroattivita,cod_evento,cod_riclass1,cod_riclass2,Cod_cliente

 return 
END

GO

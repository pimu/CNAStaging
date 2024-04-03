 
DROP PROCEDURE [dbo].[CtrlBudget_stampe_CAL]
GO
/****** Object:  StoredProcedure [dbo].[CtrlBudget_stampe_RIPA]    Script Date: 06/10/2023 18:44:07 ******/
DROP PROCEDURE [dbo].[CtrlBudget_stampe_RIPA]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Cal_GROUP]    Script Date: 06/10/2023 18:44:07 ******/
DROP FUNCTION [dbo].[CtrlBudget_Cal_GROUP]
GO
/****** Object:  UserDefinedFunction [dbo].[SplitCerca]    Script Date: 06/10/2023 18:44:07 ******/
DROP FUNCTION [dbo].[SplitCerca]
GO
/****** Object:  UserDefinedFunction [dbo].[Split]    Script Date: 06/10/2023 18:44:07 ******/
DROP FUNCTION [dbo].[Split]
GO
/****** Object:  UserDefinedFunction [dbo].[GiorniDifferenza]    Script Date: 06/10/2023 18:44:07 ******/
DROP FUNCTION [dbo].[GiorniDifferenza]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Exp2BU]    Script Date: 06/10/2023 18:44:07 ******/
DROP FUNCTION [dbo].[CtrlBudget_Exp2BU]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Confronto]    Script Date: 06/10/2023 18:44:07 ******/
DROP FUNCTION [dbo].[CtrlBudget_Confronto]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_SF]    Script Date: 06/10/2023 18:44:07 ******/
DROP FUNCTION [dbo].[CtrlBudget_Analitica_SF]
GO
DROP FUNCTION [dbo].[CtrlBudget_Analitica_SF2]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_MIN]    Script Date: 06/10/2023 18:44:07 ******/
DROP FUNCTION [dbo].[CtrlBudget_Analitica_MIN]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_DOC]    Script Date: 06/10/2023 18:44:07 ******/
DROP FUNCTION [dbo].[CtrlBudget_Analitica_DOC]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_CO]    Script Date: 06/10/2023 18:44:07 ******/
DROP FUNCTION [dbo].[CtrlBudget_Analitica_CO]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_BUdiv]    Script Date: 06/10/2023 18:44:07 ******/
DROP FUNCTION [dbo].[CtrlBudget_Analitica_BUdiv]
GO
DROP FUNCTION [dbo].[CtrlBudget_Analitica_BUdivRighe]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_BU]    Script Date: 06/10/2023 18:44:07 ******/
DROP FUNCTION [dbo].[CtrlBudget_Analitica_BU]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_ALL]    Script Date: 06/10/2023 18:44:07 ******/
DROP FUNCTION [dbo].[CtrlBudget_Analitica_ALL]
GO

 
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_ALL]    Script Date: 06/10/2023 18:44:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




create FUNCTION  [dbo].[GiorniDifferenza]
 ( @data_da datetime ,	@data_a datetime , @dataB_da datetime ,	@dataB_a datetime ) 
RETURNS int
AS
BEGIN
declare @ngiorni int;
declare @date_max_da datetime = Case When @data_da > @dataB_da  Then @data_da Else @dataB_da End ;
declare @date_min_a datetime = Case When @data_a < @dataB_a  Then @data_a Else @dataB_a End ;
set @ngiorni = datediff(DAY,@date_max_da,@date_min_a)+1
if (@ngiorni <0)  set @ngiorni =0;
RETURN @ngiorni;
--    |-----------------------------|
--         |----------------|
END

GO
/****** Object:  UserDefinedFunction [dbo].[Split]    Script Date: 06/10/2023 18:44:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


create FUNCTION [dbo].[Split](@String varchar(8000), @Delimiter char(1))     
returns @temptable TABLE (items varchar(8000))     
as     
begin     
	declare @idx int     
	declare @slice varchar(8000)     
    
	select @idx = 1     
		if len(@String)<1 or @String is null  return     
    
	while @idx!= 0     
	begin     
		set @idx = charindex(@Delimiter,@String)     
		if @idx!=0     
			set @slice = left(@String,@idx - 1)     
		else     
			set @slice = @String     
		
		if(len(@slice)>0)
			insert into @temptable(Items) values(@slice)     

		set @String = right(@String,len(@String) - @idx )     
		if len(@String) = 0 break     
	end 
return     
end





GO
/****** Object:  UserDefinedFunction [dbo].[SplitCerca]    Script Date: 06/10/2023 18:44:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- restituisce una sottostringa che, a partire dal punto in viene trovata la stringa @cosacerco, toglie fino alla fine il testo
-- ad esempio
-- @stringainiziale = SERVIZI CED: canone periodo 01/01/2011
-- @cosacerco = : canone
-- risultato --> SERVIZI CED

 
CREATE  FUNCTION [dbo].[SplitCerca](@StringaIniziale varchar(8000),@cosacerco varchar(200))     

returns    varchar(5000)       
as   


begin 


    declare @StringaFinale varchar(500) 
    declare @StringaMozzata varchar(500)   
	declare @idx int
    declare @idx2 int 
    declare @PosizioneUltimoSpazio int    
	declare @slice varchar(8000)     
    
	select @idx = 1
	select @idx2 = 1
	select @PosizioneUltimoSpazio = 0
     
		if len(@StringaIniziale)<1 or @StringaIniziale is null  return     null
    
	     set @idx = PATINDEX ( @cosacerco , @StringaIniziale )
	     --set @idx = PATINDEX ( '%: canone%' , @StringaIniziale )

		 --set @idx = charindex('canone',@StringaIniziale)     
        if @idx = 0  set @StringaFinale=@StringaIniziale	
		if @idx <= 40 and @idx <> 0   set @StringaFinale = left(@StringaIniziale,@idx -1)    
		else 
		 begin 
		   
		    --set @StringaFinale = substring(@StringaIniziale,1,40)  
		    select  @StringaMozzata=substring(@StringaIniziale,1,40)
		    if ( substring(@StringaMozzata,40,1)= '') set @StringaFinale=@StringaMozzata
		      else
		         begin
	  				 while @idx2 != 41   
					 begin
					  if( SUBSTRING( @StringaIniziale,@idx2,1) = '') set @PosizioneUltimoSpazio =@idx2
					  set @idx2 =@idx2+1     
					 end
			         
		              if @PosizioneUltimoSpazio <> 0 set @StringaFinale = left(@StringaIniziale,@PosizioneUltimoSpazio - 1)   
		              else set @StringaFinale = left(@StringaIniziale,40) 
		          end   
		  end
return  @StringaFinale 
end

GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Cal_GROUP]    Script Date: 06/10/2023 18:44:07 ******/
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
	id_reg_analitica,tree_path,id_sottoconto,tipoBU,codazienda,codpart,SedeEmissioneDoc,id_evento,prog_riclass1,id_centro_riclass1,prog_riclass2,id_centro_riclass2,
	id_centro_gest,id_centro_costo,id_divisione,
	--case when year(data_comp_a) > @anno then cast(cast(@anno as varchar(4)) + '-12-31' as date) else data_comp_a end  ,
	--case when year(data_comp_da) < @anno then cast(cast(@anno as varchar(4)) + '-01-01' as date) else data_comp_da end  , 
	data_comp_a,
	data_comp_da,
	id_centro_attivita,id_pdc,importo,segno,id_conto,codice,codice_template_fiscale,'',
	ImportoGG, Mese_1,Mese_2 ,Mese_3,Mese_4 ,Mese_5 ,Mese_6 ,Mese_7 ,Mese_8 ,Mese_9 ,Mese_10 ,Mese_11,Mese_12 ,Importo_mese
	from CtrlBudget_Analitica_CO (@Anno , @CodicePart,@CodiceAzienda,@InvertiSegno) where importo <> 0

if ( @abilitaBU ='1') begin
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
end

if ( @abilitaSF ='1') begin
 insert into @CtrlBudget_Analitica_ALL (
id_reg_analitica,tree_path,id_sottoconto,tipoBU,codice_azienda,codice_part,codice_sede,id_evento,prog_riclass1,id_centro_riclass1,prog_riclass2,id_centro_riclass2,
id_centro_gest,id_centro_costo,id_divisione,data_comp_a,data_comp_da,id_centro_attivita,id_pdc,importo,segno,id_conto,codice_sottoconto,codice_template_fiscale,descrizione_riga_budget,
 ImportoGG, Mese_1,Mese_2 ,Mese_3,Mese_4 ,Mese_5 ,Mese_6 ,Mese_7 ,Mese_8 ,Mese_9 ,Mese_10 ,Mese_11,Mese_12 ,Importo_Periodo )
select 
	id_reg_analitica,tree_path,id_sottoconto,tipoBU,codice_azienda,codice_part,codice_sede,id_evento,prog_riclass1,id_centro_riclass1,prog_riclass2,id_centro_riclass2,
	id_centro_gest,id_centro_costo,id_divisione,data_comp_a,data_comp_da,id_centro_attivita,id_pdc,importo,segno,id_conto,codice_sottoconto,codice_template_fiscale,descrizione_riga_budget,
	 s.ImportoGG,  s.Mese_1, s.Mese_2 , s.Mese_3, s.Mese_4 , s.Mese_5 , s.Mese_6 , s.Mese_7 , s.Mese_8 , s.Mese_9 , s.Mese_10 , s.Mese_11, s.Mese_12 , s.Importo_Periodo
	from CtrlBudget_Analitica_SF (@Anno , @CodicePart,@CodiceAzienda,@InvertiSegno) b
	cross apply 
    CtrlBudget_Analitica_BUdiv (@Anno,b.data_comp_da,b.data_comp_a,b.importo) s
end

RETURN
END
;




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
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_BUdiv]    Script Date: 06/10/2023 18:44:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create FUNCTION [dbo].[CtrlBudget_Analitica_BUdiv] (@Anno varchar(4), @data_comp_da datetime, @data_comp_a datetime ,	 @importo numeric(16, 2) )
RETURNS @CtrlBudget_Analitica_BUdiv TABLE 
(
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
	 
)
AS 
-- Returns 
BEGIN


  declare @giorni int =  DATEDIFF(day, @data_comp_da, @data_comp_a)+1;
  declare @importogg  float =  cast(@importo as float) / cast(@giorni as float);
  declare @dDatacur datetime;

set @dDatacur =cast(@anno+'-01-01' as datetime); declare @mese1 int = dbo.GiorniDifferenza (@data_comp_da,@data_comp_a,@dDatacur, EOMONTH(@dDatacur) );
set @dDatacur =cast(@anno+'-02-01' as datetime); declare @mese2 int = dbo.GiorniDifferenza (@data_comp_da,@data_comp_a,@dDatacur, EOMONTH(@dDatacur) );
set @dDatacur =cast(@anno+'-03-01' as datetime); declare @mese3 int = dbo.GiorniDifferenza (@data_comp_da,@data_comp_a,@dDatacur, EOMONTH(@dDatacur) );
set @dDatacur =cast(@anno+'-04-01' as datetime); declare @mese4 int = dbo.GiorniDifferenza (@data_comp_da,@data_comp_a,@dDatacur, EOMONTH(@dDatacur) );
set @dDatacur =cast(@anno+'-05-01' as datetime); declare @mese5 int = dbo.GiorniDifferenza (@data_comp_da,@data_comp_a,@dDatacur, EOMONTH(@dDatacur) );
set @dDatacur =cast(@anno+'-06-01' as datetime); declare @mese6 int = dbo.GiorniDifferenza (@data_comp_da,@data_comp_a,@dDatacur, EOMONTH(@dDatacur) );
set @dDatacur =cast(@anno+'-07-01' as datetime); declare @mese7 int = dbo.GiorniDifferenza (@data_comp_da,@data_comp_a,@dDatacur, EOMONTH(@dDatacur) );
set @dDatacur =cast(@anno+'-08-01' as datetime); declare @mese8 int = dbo.GiorniDifferenza (@data_comp_da,@data_comp_a,@dDatacur, EOMONTH(@dDatacur) );
set @dDatacur =cast(@anno+'-09-01' as datetime); declare @mese9 int = dbo.GiorniDifferenza (@data_comp_da,@data_comp_a,@dDatacur, EOMONTH(@dDatacur) );
set @dDatacur =cast(@anno+'-10-01' as datetime); declare @mese10 int = dbo.GiorniDifferenza (@data_comp_da,@data_comp_a,@dDatacur, EOMONTH(@dDatacur) );
set @dDatacur =cast(@anno+'-11-01' as datetime); declare @mese11 int = dbo.GiorniDifferenza (@data_comp_da,@data_comp_a,@dDatacur, EOMONTH(@dDatacur) );
set @dDatacur =cast(@anno+'-12-01' as datetime); declare @mese12 int = dbo.GiorniDifferenza (@data_comp_da,@data_comp_a,@dDatacur, EOMONTH(@dDatacur) );
declare @importo_periodo  float  = cast(@mese1+@mese2+@mese3+@mese4+@mese5+@mese6+@mese7+@mese8+@mese9+@mese10+@mese11+@mese12 as float) * @importogg;

 insert into @CtrlBudget_Analitica_BUdiv 
values  (
@importogg,
@mese1,
@mese2,
@mese3,
@mese4,
@mese5,
@mese6,
@mese7,
@mese8,
@mese9,
@mese10,
@mese11,
@mese12,
@importo_periodo
)
   RETURN
END


GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_CO]    Script Date: 06/10/2023 18:44:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


--drop function [dbo].[CtrlBudget_Analitica_CO]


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
	[codice_template_fiscale] [varchar](20) NULL,
	importo_pro_rata_fisico  [numeric](16, 4) NULL,
	importo_pro_rata_aass  [numeric](16, 4) NULL,
	provenienzaselect varchar(4)
	,[RN] INT NOT NULL IDENTITY(1,1)
	, PRIMARY KEY CLUSTERED (rn)
)
AS 
-- Returns 
BEGIN
 -- @Inversione e' usato per invertire (quando vale 'S') il segno_contabile finale di tutti gli importi contabili (importo, importoGG e Importo_mese)
 -- rispetto alle regole con cui normalmente viene interpretato il segno contabile

 declare @bNoProvvisori INT = 1;

 declare @Inversione FLOAT(53) = CASE UPPER(@InvertiSegno) 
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

 declare @dInizioAnno datetime = cast(@Anno + '-01-01' as datetime);
 declare @dFineAnno datetime = cast(@Anno + '-01-01' as datetime);
 declare @bCompetenzadoc bit = 1;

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

-- 4/8/2020 nella coalesce di data_comp_Inizio e data_comp_fine, dove in caso di assenza delle competenze prendeva la data_registrazione, 
--          è stata introdotta anche la data_comp della testata del documento su richiesta di CF. 
--          La disposizione generale è di non compilare questa data ma quella sulle righe, se queste istruzioni vengono rispettate la modifica è 
--          ininfluente. La spalmatura nei mesi e il calcolo dei giorni non è stato modificato e non tiene quindi conto della data_comp di testata.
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
	id_centro_riclass1,	prog_riclass1,	id_centro_riclass2 , prog_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico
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
                *isnull(reg_analitica.importo,righe_documento.importo) as  money) as  Importo
               ,convert(varchar(102),coalesce(competenze.data_comp_da,documenti.data_comp,documenti.data_reg),103) as  data_comp_Inizio
               ,convert(varchar(102),coalesce(competenze.data_comp_a,documenti.data_comp,documenti.data_reg),103) as  data_comp_Fine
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
                ,cast( cast(case when tipi_doc_az.codice_tipo_doc  in ('ACQ','VEN') 
                            then tipi_doc_az.segno*-1
                            else case when tipo_mastro in ('1PA','3EC') then 1
                                      else  -1 
							     end
					    end as FLOAT(53))
                 *cast(isnull(reg_analitica.importo,righe_documento.importo)as  FLOAT(53))/case isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1) when 0 
										  then 1 
										  else isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1)+1 
										end as   FLOAT(53) )  as  ImportoGG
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
				,righe_documento.importo_pro_rata_fisico
        -- into @VarAnalitica1
        from documenti 
		join righe_documento
		  on documenti.codice_part = @CodicePart 
			 and (documenti.codice_azienda=@CodiceAzienda or @CodiceAzienda='ALL') 
			 and documenti.anno=@Anno
			 and documenti.codice_tipo_doc<> 'INCPAG'
			 and documenti.codice_tipo_doc<> 'AA'
			 and (documenti.stato<> 'P' and @bNoProvvisori =1)
		     and documenti.codice_part=righe_documento.codice_part
			 and documenti.codice_azienda=righe_documento.codice_azienda
			 and documenti.id_documento=righe_documento.id_documento
			-- and (@bCompetenzadoc = 1 or ( @dInizioAnno <= documenti.data_comp  and @dFineAnno >= documenti.data_comp  )) -- se comp # Andrea 20220408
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
	id_centro_riclass1,	prog_riclass1,	id_centro_riclass2 , prog_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico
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
               ,convert(varchar(102),coalesce(competenze.data_comp_da,documenti.data_comp,documenti.data_reg),103) as  data_comp_Inizio
               ,convert(varchar(102),coalesce(competenze.data_comp_a,documenti.data_comp,documenti.data_reg),103) as  data_comp_Fine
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
                ,cast(reg_analitica.segno*cast(reg_analitica.importo as FLOAT(53))/case isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1) when 0 then 1 else isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1)+1 end as  FLOAT(53))  as  ImportoGG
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
				,0
        
        -- into @VarAnalitica1_1
        from documenti join reg_contabili
		  on documenti.codice_part = @CodicePart and 
			 (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
			 and documenti.anno=@Anno 
		     and documenti.codice_tipo_doc in ('VEN','ACQ')
			 and documenti.codice_tipo_doc<> 'AA'
			  and (documenti.stato<> 'P' and @bNoProvvisori =1)
		     and documenti.codice_part=reg_contabili.codice_part
			 and documenti.codice_azienda=reg_contabili.codice_azienda
			 and documenti.id_documento=reg_contabili.id_documento
			 and reg_contabili.extra_contabile='0'
			 		--	 and (@bCompetenzadoc = 1 or ( @dInizioAnno <= documenti.data_comp  and @dFineAnno >= documenti.data_comp  ) )-- se comp # Andrea 20220408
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
	id_centro_riclass1,	prog_riclass1,	id_centro_riclass2 , prog_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico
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
					end)*isnull(reg_analitica.importo,righe_documento.importo) as  money) as  Importo
			,convert(varchar(102),coalesce(competenze.data_comp_da,documenti.data_comp,documenti.data_reg),103) as  data_comp_Inizio
			,convert(varchar(102),coalesce(competenze.data_comp_a,documenti.data_comp,documenti.data_reg),103) as  data_comp_Fine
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
             ,cast(isnull(reg_analitica.segno,tipi_doc_az.segno)*isnull(reg_analitica.importo,righe_documento.importo)/case isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1) when 0 then 1 else isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1)+1 end as  FLOAT(53))  as  ImportoGG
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
							,righe_documento.importo_pro_rata_fisico			       
        --into @VarAnalitica1_2            
        from documenti 
		join righe_documento
		  on  
			documenti.codice_part = @CodicePart 
			and (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
			and documenti.anno>@Anno 
			and documenti.codice_tipo_doc<> 'INCPAG'
			and documenti.codice_tipo_doc<> 'AA'
			 and (documenti.stato<> 'P' and @bNoProvvisori =1)
			and documenti.codice_part=righe_documento.codice_part
			and documenti.codice_azienda=righe_documento.codice_azienda
			and documenti.id_documento=righe_documento.id_documento
		--	 and (@bCompetenzadoc = 1 or ( @dInizioAnno <= documenti.data_comp  and @dFineAnno >= documenti.data_comp  ) )-- se comp # Andrea 20220408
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
	id_centro_riclass1,	prog_riclass1,	id_centro_riclass2 , prog_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico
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
					end)*isnull(reg_analitica.importo,righe_documento.importo) as  money) as  Importo
			 ,convert(varchar(102),coalesce(competenze.data_comp_da,documenti.data_comp,documenti.data_reg),103) as  data_comp_Inizio
             ,convert(varchar(102),coalesce(competenze.data_comp_a,documenti.data_comp,documenti.data_reg),103) as  data_comp_Fine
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
			,cast(isnull(reg_analitica.segno,tipi_doc_az.segno)*isnull(reg_analitica.importo,righe_documento.importo)/case isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1) when 0 then 1 else isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1)+1 end as  FLOAT(53))  as  ImportoGG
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
						,righe_documento.importo_pro_rata_fisico				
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
			  and (documenti.stato<> 'P' and @bNoProvvisori =1)
			 and righe_documento.flag_ctb='1'
	--		  and (@bCompetenzadoc = 1 or ( @dInizioAnno <= documenti.data_comp  and @dFineAnno >= documenti.data_comp  ) )-- se comp # Andrea 20220408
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
	id_centro_riclass1,	prog_riclass1,	id_centro_riclass2 , prog_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico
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
             ,convert(varchar(102),coalesce(documenti.data_comp,documenti.data_reg),103) as  data_comp_Inizio
             ,convert(varchar(102),coalesce(documenti.data_comp,documenti.data_reg),103) as  data_comp_Fine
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
            ,cast(reg_analitica.segno*reg_analitica.importo/case isnull(DATEDIFF(day,documenti.data_reg,documenti.data_reg),1) when 0 then 1 else isnull(DATEDIFF(day,documenti.data_reg,documenti.data_reg),1)+1 end as  FLOAT(53))  as  ImportoGG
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
        ,0
        -- into @VarAnalitica1_4
        from documenti 
			 join reg_analitica
		  on  
			documenti.codice_part = @CodicePart 
			and (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
			and documenti.anno=@Anno
			and documenti.codice_tipo_doc in ('VEN','ACQ')
			and documenti.codice_tipo_doc<> 'AA'
			 and (documenti.stato<> 'P' and @bNoProvvisori =1)
			and reg_analitica.codice_azienda=documenti.codice_azienda
			and reg_analitica.id_documento=documenti.id_documento
			and reg_analitica.id_reg_contabile is null
			and reg_analitica.id_reg_analitica_rettificata is null 
			and reg_analitica.id_riga_documento is null
			and reg_analitica.id_ammortamento is not null
		--	 and (@bCompetenzadoc = 1 or ( @dInizioAnno <= documenti.data_comp  and @dFineAnno >= documenti.data_comp  ) )-- se comp # Andrea 20220408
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
	id_centro_riclass1,	prog_riclass1,	id_centro_riclass2 , prog_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico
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
--             ,isnull(reg_analitica.segno,reg_contabili.Segno)*isnull(reg_analitica.importo,reg_contabili.importo) / CASE isnull(DATEDIFF(day, competenze.data_comp_da,competenze.data_comp_a), 1) WHEN 1 THEN 1 ELSE isnull(DATEDIFF(day,competenze.data_comp_da,competenze.data_comp_a), 1) + 1 END as  ImportoGG
             ,cast(isnull(reg_analitica.segno,reg_contabili.Segno)*isnull(reg_analitica.importo,reg_contabili.importo) / CASE isnull(DATEDIFF(day, competenze.data_comp_da,competenze.data_comp_a), 1) WHEN 1 THEN 1 ELSE isnull(DATEDIFF(day,competenze.data_comp_da,competenze.data_comp_a), 1) + 1 END as FLOAT(53)) as  ImportoGG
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
				,0
      -- into @VarAnalitica2
 			from    documenti 
			join reg_contabili 
			ON documenti.codice_part = @CodicePart 
			   and  (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
			   and  (documenti.codice_tipo_doc='PN') 
			   and documenti.anno=@Anno
			    and (documenti.stato<> 'P' and @bNoProvvisori =1)
			   and documenti.codice_part=reg_contabili.codice_part
			   and documenti.codice_azienda = reg_contabili.codice_azienda 
			   and documenti.id_documento = reg_contabili.id_documento 
			   and reg_contabili.extra_contabile=0
			   and reg_contabili.flag_ins_manuale=1  -- solo le righe inserite a mano, escludo quelle automatiche dei giroconti ma solo per questa sezione di primanota
			 --  or (documenti.num_doc='1388' and documenti.codice_azienda = 'G1000001' and documenti.codice_tipo_doc_az='RIPA'  and documenti.anno = 2021))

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






	
if @CodicePart = '10' and  @CodiceAzienda = 'G1000001' and @anno = 2021 begin
			


insert into @VarAnalitica2
(	CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	id_centro_riclass1,	prog_riclass1,	id_centro_riclass2 , prog_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico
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
--             ,isnull(reg_analitica.segno,reg_contabili.Segno)*isnull(reg_analitica.importo,reg_contabili.importo) / CASE isnull(DATEDIFF(day, competenze.data_comp_da,competenze.data_comp_a), 1) WHEN 1 THEN 1 ELSE isnull(DATEDIFF(day,competenze.data_comp_da,competenze.data_comp_a), 1) + 1 END as  ImportoGG
             ,cast(isnull(reg_analitica.segno,reg_contabili.Segno)*isnull(reg_analitica.importo,reg_contabili.importo) / CASE isnull(DATEDIFF(day, competenze.data_comp_da,competenze.data_comp_a), 1) WHEN 1 THEN 1 ELSE isnull(DATEDIFF(day,competenze.data_comp_da,competenze.data_comp_a), 1) + 1 END as FLOAT(53)) as  ImportoGG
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
				,coalesce(reg_analitica.id_pdc ,documenti.id_pdc,sottoconti.id_pdc,null) -- reg_analitica.id_pdc
				,coalesce(reg_analitica.segno ,-1,null)  -- reg_analitica.segno
				,coalesce(reg_analitica.codice_template_fiscale ,documenti.codice_template_fiscale,sottoconti.codice_template_fiscale,null) -- reg_analitica.codice_template_fiscale
				,0
      -- into @VarAnalitica2
 			from    documenti 
			join reg_contabili 
			ON documenti.codice_part = @CodicePart 
			   and  (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
			   and  (documenti.num_doc='1388'  and documenti.codice_tipo_doc_az='RIPA' and @CodicePart = '10' and  @CodiceAzienda = 'G1000001' and @anno = 2021  )
			   and documenti.codice_part=reg_contabili.codice_part
			   and documenti.codice_azienda = reg_contabili.codice_azienda 
			    and (documenti.stato<> 'P' and @bNoProvvisori =1)
			   and documenti.id_documento = reg_contabili.id_documento 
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

end;


-------------------------------------------------------------------------
-- parte diversa dalla primantoa INCPAG e CHAP
insert into @VarAnalitica2_1
(	CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	id_centro_riclass1,	prog_riclass1,	id_centro_riclass2 , prog_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico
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
             ,cast(isnull(reg_analitica.segno,reg_contabili.Segno)*isnull(reg_analitica.importo,reg_contabili.importo) / CASE isnull(DATEDIFF(day, competenze.data_comp_da,competenze.data_comp_a), 1) WHEN 1 THEN 1 ELSE isnull(DATEDIFF(day,competenze.data_comp_da,competenze.data_comp_a), 1) + 1 END as FLOAT(53)) as  ImportoGG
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
				,0
       -- into @VarAnalitica2_1
 			from    documenti 
			join reg_contabili 
			  ON documenti.codice_part = @CodicePart 
				 and (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
				 and documenti.anno=@Anno
				 and documenti.codice_tipo_doc in ('INCPAG','CHAP') and documenti.codice_tipo_doc_az <>'CH'
				 and documenti.codice_part=reg_contabili.codice_part
				  and (documenti.stato<> 'P' and @bNoProvvisori =1)
				 and documenti.codice_azienda = reg_contabili.codice_azienda 
				 and documenti.id_documento = reg_contabili.id_documento 
		--		  and (@bCompetenzadoc = 1 or ( @dInizioAnno <= documenti.data_comp  and @dFineAnno >= documenti.data_comp  ) )-- se comp # Andrea 20220408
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
	id_centro_riclass1,	prog_riclass1,	id_centro_riclass2 , prog_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico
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
             ,cast(isnull(reg_analitica.segno,reg_contabili.Segno)*isnull(reg_analitica.importo,reg_contabili.importo) / CASE isnull(DATEDIFF(day, competenze.data_comp_da,competenze.data_comp_a), 1) WHEN 1 THEN 1 ELSE isnull(DATEDIFF(day,competenze.data_comp_da,competenze.data_comp_a), 1) + 1 END as FLOAT(53)) as  ImportoGG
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
				,0
       -- into @VarAnalitica2_2
 			from    documenti 
			join reg_contabili 
			  ON documenti.codice_part = @CodicePart 
			     and (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
			     and documenti.codice_tipo_doc in('PN','INCPAG','CHAP') 
			     and documenti.codice_tipo_doc_az <>'CH'
				  and (documenti.stato<> 'P' and @bNoProvvisori =1)
			     and documenti.codice_part=reg_contabili.codice_part
			     and documenti.codice_azienda = reg_contabili.codice_azienda 
			     and documenti.id_documento = reg_contabili.id_documento 
			--	  and (@bCompetenzadoc = 1 or ( @dInizioAnno <= documenti.data_comp  and @dFineAnno >= documenti.data_comp  ) )-- se comp # Andrea 20220408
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
	id_centro_riclass1,	prog_riclass1,	id_centro_riclass2 , prog_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico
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
			 --,0  as   Quantita							le quantità sono state prese dalle righe per i RARI	a fronte di una richiesta di MO il 30/3/2020
			 --,0  as   QuantitaScaglioni				
		     ,isnull(rd.Qta,0) as  Quantita
			 ,isnull(rd.Qta_scag,0) as  QuantitaScaglioni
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
		
			 ,reg_analitica.segno*cast(reg_analitica.importo as FLOAT(53)) / CASE isnull(DATEDIFF(day, competenze.data_comp_da,competenze.data_comp_a), 1) WHEN 1 THEN 1 ELSE isnull(DATEDIFF(day,competenze.data_comp_da,competenze.data_comp_a), 1) + 1 END as  ImportoGG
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
				,0
		--into @VarAnalitica11
		from documenti 
		join reg_analitica 
		  ON documenti.codice_part = @CodicePart 
		     and (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
		     and documenti.anno=@Anno
		--and sottoconti.codice = @Sottoconto
	         and documenti.codice_tipo_doc ='RARI'
			  and (documenti.stato<> 'P' and @bNoProvvisori =1)
		     and documenti.codice_tipo_doc_az not in ('RIAT','RIPA')
	         and isnull(documenti.tipo_rettifica,'')<>'RRAE'
		     and reg_analitica.codice_azienda = documenti.codice_azienda 
		     and reg_analitica.id_documento = documenti.id_documento
		--	  and (@bCompetenzadoc = 1 or ( @dInizioAnno <= documenti.data_comp  and @dFineAnno >= documenti.data_comp  ) )-- se comp # Andrea 20220408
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
	id_centro_riclass1,	prog_riclass1,	id_centro_riclass2 , prog_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico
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
			 --,0  as   Quantita							le quantità sono state prese dalle righe per i RARI	a fronte di una richiesta di MO il 30/3/2020
			 --,0  as   QuantitaScaglioni				
		     ,isnull(rd.Qta,0) as  Quantita
			 ,isnull(rd.Qta_scag,0) as  QuantitaScaglioni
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
		
			 ,reg_analitica.segno* cast(reg_analitica.importo as FLOAT(53)) / CASE isnull(DATEDIFF(day, competenze.data_comp_da,@Anno+'-12-31'), 1) WHEN 1 THEN 1 ELSE isnull(DATEDIFF(day,competenze.data_comp_da,@Anno+'-12-31'), 1) + 1 END as  ImportoGG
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
				,0
		--into @VarAnalitica12
		from    documenti 
		join reg_analitica
		  ON documenti.codice_part = @CodicePart 
		     and (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
			 and documenti.anno=@Anno
		--and sottoconti.codice = @Sottoconto
			 and documenti.codice_tipo_doc ='RARI'
			  and (documenti.stato<> 'P' and @bNoProvvisori =1)
			 and documenti.codice_tipo_doc_az not in ('RIAT','RIPA')
			 and isnull(documenti.tipo_rettifica,'')<>'RRAE'
			 and reg_analitica.codice_azienda = documenti.codice_azienda 
			 and reg_analitica.id_documento = documenti.id_documento
		--	  and (@bCompetenzadoc = 1 or ( @dInizioAnno <= documenti.data_comp  and @dFineAnno >= documenti.data_comp  ) )-- se comp # Andrea 20220408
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
	id_centro_riclass1,	prog_riclass1,	id_centro_riclass2 , prog_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico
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
				,0
		--into @VarAnalitica13
		from documenti 
		join reg_analitica 
		  on documenti.codice_part = @CodicePart 
		     and (@CodiceAzienda='ALL' or documenti.codice_azienda=@CodiceAzienda) 
			 and documenti.anno=@Anno
			  and (documenti.stato<> 'P' and @bNoProvvisori =1)
			 and documenti.codice_tipo_doc ='CSPT'
			 and reg_analitica.codice_azienda = documenti.codice_azienda 
			 and reg_analitica.id_documento = documenti.id_documento
	--		  and (@bCompetenzadoc = 1 or ( @dInizioAnno <= documenti.data_comp  and @dFineAnno >= documenti.data_comp  ) )-- se comp # Andrea 20220408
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

		if @CodicePart = '10' and  @CodiceAzienda = 'G1000001' and @anno = 2021 begin
			delete from @VarAnalitica1_3  where tipo_doc = 'VEN01'   ;
			delete from @VarAnalitica1_3  where tipo_doc = 'FA'   ;
			delete from @VarAnalitica2_2  where tipo_doc = 'PN'   ;
		end;

		if @CodicePart = '10'   begin
			delete from @VarAnalitica1  where tipo_doc = 'NPF' ;
		end;



	   insert into @VarAnalitica6
	   (	CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico, provenienzaselect
	)
			  select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico,'1'
				from @VarAnalitica1
					 union all
					   select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico,'1_1'
						 from @VarAnalitica1_1
					 union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv  ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico,'1_2'
						  from @VarAnalitica1_2
					 union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico,'1_3'
						  from @VarAnalitica1_3
					 union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico,'1_4'
						  from @VarAnalitica1_4
					 union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv  ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico,'2'
						  from @VarAnalitica2
					 union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico,'2_1'
						  from @VarAnalitica2_1
					 union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv  ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico,'2_2'
						  from @VarAnalitica2_2
					 union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv  ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico,'11'
						  from @VarAnalitica11
					 union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv  ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico,'12'
						  from @VarAnalitica12
					union all
						select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale  ,importo_pro_rata_fisico,'13'
						  from @VarAnalitica13
	   --;
	   --option(recompile)
       ---------------------------------------------------------------------------------altricampi-------------------------------------------------------------------





	   update @VarAnalitica6  set data_comp_da=coalesce( data_comp_da, data_registrazione)   , data_comp_a=coalesce( data_comp_a,data_registrazione), importo_pro_rata_aass=0;

	   update @VarAnalitica6  set importo_pro_rata_fisico=0   --where AnnoIniziocompetenze = AnnoFinecompetenze;
		-- importo_pro_rata_fisico azzerato (non si sa mai) per tutte le registrazioni che hanno anno inizo = anno fine
	   
	    update @VarAnalitica6  set importo_pro_rata_aass= cast(importo_pro_rata_fisico as float(53)) * 
		(( cast(DATEDIFF(DAY, DATEADD(yy, DATEDIFF(yy, 0, data_comp_a), 0) , data_comp_a)+1  as float(53))  )
		 / cast(DATEDIFF(DAY, data_comp_da, data_comp_a)+1 as float(53)))
		where importo_pro_rata_fisico <> 0 ;

		update @VarAnalitica6  set importo_pro_rata_aass= importo_pro_rata_aass * -1 
		where importo_pro_rata_fisico <> 0 and provenienzaselect = '1_3';

		--update @VarAnalitica6  set importo_pro_rata_aass= 0
		--where importo_pro_rata_fisico <> 0 and provenienzaselect = '1';

	--   update @VarAnalitica6  set 
	--       importo= importo + importo_pro_rata_aass    ,
   	--     importogg= importogg + (cast(importo_pro_rata_aass as float)/  cast(DATEDIFF(DAY, data_comp_da, data_comp_a)+1 as float) - cast(DATEDIFF(DAY, DATEADD(yy, DATEDIFF(yy, 0, data_comp_a), 0) , data_comp_a)+1  as float)  )
	--	 where importo_pro_rata_fisico <> 0 ;


	   /*
	   update @VarAnalitica6  set importo= importo + case when  (DATEDIFF(DAY, data_comp_da, data_comp_a)+1) =0  then 0 
							else  ( DATEDIFF(DAY, DATEADD(yy, DATEDIFF(yy, 0, data_comp_a), 0) , data_comp_a)+1   ) 
		        * (importo_pro_rata_fisico / (DATEDIFF(DAY, data_comp_da, data_comp_a)+1)) end    
				, importogg = importogg+ (case when  (DATEDIFF(DAY, data_comp_da, data_comp_a)+1) =0  then 0 
							else  ( DATEDIFF(DAY, DATEADD(yy, DATEDIFF(yy, 0, data_comp_a), 0) , data_comp_a)+1   ) 
		        * (importo_pro_rata_fisico / (DATEDIFF(DAY, data_comp_da, data_comp_a)+1)) / (DATEDIFF(DAY, data_comp_da, data_comp_a)+1) end) 
	  where importo_pro_rata_fisico <> 0 ;
	  
	  */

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
			  ,([Importo]+ importo_pro_rata_aass )*@Inversione -- +importo_pro_rata_fisico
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
			  ,(cast([ImportoGG] as  FLOAT(53) ) + (cast(importo_pro_rata_aass as   FLOAT(53) ) / cast(Mese_1+Mese_2+Mese_3+Mese_4+Mese_5+Mese_6+Mese_7+Mese_8+Mese_9+Mese_10+Mese_11+Mese_12 as  FLOAT(53) ) ))*@Inversione --  +(importo_pro_rata_fisico / (DATEDIFF(DAY, Data_comp_da, Data_comp_a)+1))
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
			  ,(cast (importo_pro_rata_aass as money )+
			    cast((importogg*Mese_1) as  money)  + 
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
				,prog_riclass1
				,id_centro_riclass1
				,prog_riclass2
				,id_centro_riclass2
				,id_centro_gest
				,id_centro_costo
				,id_divisione
				,id_centro_attivita
				,id_pdc
				,segno
				,codice_template_fiscale
				,importo_pro_rata_fisico
				,importo_pro_rata_aass
				,provenienzaselect

          from @VarAnalitica6 V
		  left join @VarPivotdate 
		    on Data_da=data_comp_da
			   and Data_a=data_comp_a
		  where tipo_mastro in ('3EC','4ER') 
		        and Mese_1+Mese_2+Mese_3+Mese_4+Mese_5+Mese_6+Mese_7+Mese_8+Mese_9+Mese_10+Mese_11+Mese_12 > 0
		--option(recompile)
   RETURN

   
/*
 with aa As(
SELECT * FROM [dbo].[CtrlBudget_Analitica_CO] (
2020
,'1N'
,'AZNAZ2'
,'N')
),
bb as(
select (mese_1+mese_2+mese_3+mese_4+mese_5+mese_6+mese_7+mese_8+mese_9+Mese_10+Mese_11+Mese_12) as giorni
, aa.* from aa
), cc as(
select round(cast(bb.giorni * bb.ImportoGG as float),2) as Importo_calcolato , bb.* from bb
),ra as (
select  cast(rad.importo*rad.segno as float) as importo_reg_analitica, rad.id_sottoconto, s.codice    from reg_analitica rad
join documenti d on rad.codice_azienda = d.codice_azienda and rad.id_documento = d.id_documento and rad.codice_part = d.codice_part
join sottoconti s on rad.id_sottoconto = s.id_sottoconto
where rad.codice_azienda = 'AZNAZ2' and  year(d.data_comp)=2020  and rad.codice_part = '1N' -- and  s.codice = '6.52.000'
)
, CA as (
select sum(importo_reg_analitica) as importo_reg_analitica, ra.codice   from ra group by ra.codice
), CB as (
select sum(Importo_calcolato) as Importo_calcolato, cc.codice  from cc group by cc.codice
), CD as (
select importo_reg_analitica, Importo_calcolato, CA.codice   from CA left join  CB on CA.codice = CB.codice
union all
select importo_reg_analitica, Importo_calcolato, CB.codice   from CA right join  CB on CA.codice = CB.codice where CA.codice is null)
select round(importo_reg_analitica-Importo_calcolato,2) as delta, CD.* from CD where codice like '5.%' or codice like '6.%' or codice like '7.%' or codice like '8.%' order by 1 desc, 2
*/ 


END



 
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_DOC]    Script Date: 06/10/2023 18:44:07 ******/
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
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_MIN]    Script Date: 06/10/2023 18:44:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




CREATE FUNCTION [dbo].[CtrlBudget_Analitica_MIN](@Anno varchar(4), @CodicePart varchar(10),@CodiceAzienda varchar(10),@InvertiSegno char(1)='N')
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
	[codice_template_fiscale] [varchar](20) NULL,
	importo_pro_rata_fisico  [numeric](16, 4) NULL,
	importo_pro_rata_aass  [numeric](16, 4) NULL,
	provenienzaselect varchar(4)
	,[RN] INT NOT NULL IDENTITY(1,1)
	, PRIMARY KEY CLUSTERED (rn)
)
AS 
-- Returns 
BEGIN
 -- @Inversione e' usato per invertire (quando vale 'S') il segno_contabile finale di tutti gli importi contabili (importo, importoGG e Importo_mese)
 -- rispetto alle regole con cui normalmente viene interpretato il segno contabile

 declare @Inversione FLOAT(53) = CASE UPPER(@InvertiSegno) 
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

  declare @dInizioAnno datetime = cast(@Anno + '-01-01' as datetime);
 declare @dFineAnno datetime = cast(@Anno + '-12-31' as datetime);
 declare @bCompetenzadoc bit = 1;
 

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

-- 4/8/2020 nella coalesce di data_comp_Inizio e data_comp_fine, dove in caso di assenza delle competenze prendeva la data_registrazione, 
--          è stata introdotta anche la data_comp della testata del documento su richiesta di CF. 
--          La disposizione generale è di non compilare questa data ma quella sulle righe, se queste istruzioni vengono rispettate la modifica è 
--          ininfluente. La spalmatura nei mesi e il calcolo dei giorni non è stato modificato e non tiene quindi conto della data_comp di testata.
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
	id_centro_riclass1,	prog_riclass1,	id_centro_riclass2 , prog_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico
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
                *isnull(reg_analitica.importo,righe_documento.importo) as  money) as  Importo
               ,convert(varchar(102),coalesce(competenze.data_comp_da,documenti.data_comp,documenti.data_reg),103) as  data_comp_Inizio
               ,convert(varchar(102),coalesce(competenze.data_comp_a,documenti.data_comp,documenti.data_reg),103) as  data_comp_Fine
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
                ,cast( cast(case when tipi_doc_az.codice_tipo_doc  in ('ACQ','VEN') 
                            then tipi_doc_az.segno*-1
                            else case when tipo_mastro in ('1PA','3EC') then 1
                                      else  -1 
							     end
					    end as FLOAT(53))
                 *cast(isnull(reg_analitica.importo,righe_documento.importo)as  FLOAT(53))/case isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1) when 0 
										  then 1 
										  else isnull(DATEDIFF(day,coalesce(competenze.data_comp_da,documenti.data_reg),coalesce(competenze.data_comp_a,documenti.data_reg)),1)+1 
										end as   FLOAT(53) )  as  ImportoGG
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
				,righe_documento.importo_pro_rata_fisico
        -- into @VarAnalitica1
        from documenti 
		join righe_documento
		  on documenti.codice_part = @CodicePart 
			 and (documenti.codice_azienda=@CodiceAzienda or @CodiceAzienda='ALL') 
			 --and documenti.anno=@Anno
			 
		     and documenti.codice_part=righe_documento.codice_part
			 and documenti.codice_azienda=righe_documento.codice_azienda
			 and documenti.id_documento=righe_documento.id_documento
			 and ( @dInizioAnno <= documenti.data_comp  and @dFineAnno >= documenti.data_comp  ) -- se comp # Andrea 20220408
			----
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
	


       ---------------------------------------------------------------------------------union-----------------------------------------------------------------
      -- tolte le distinct, le union (al contrario delle union all) sono già distinct.
		insert into @VarPivotdate ( Data_da, Data_a ,Mese_1 ,Mese_2 ,Mese_3 ,Mese_4 ,Mese_5, Mese_6 ,Mese_7 ,Mese_8 ,Mese_9 ,Mese_10 ,Mese_11 ,Mese_12 )
		select               		Data_da, Data_a ,Mese_1 ,Mese_2 ,Mese_3 ,Mese_4 ,Mese_5, Mese_6 ,Mese_7 ,Mese_8 ,Mese_9 ,Mese_10 ,Mese_11 ,Mese_12
		from @VarPivotDate3
		


	   insert into @VarAnalitica6
	   (	CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico, provenienzaselect
	)
			  select CodPart 	,CodAzienda 	,CodiceAnagrafica 	,ragione_sociale 	,CodiceFiscale 	,PartitaIVA 	,flag_ereditato 	,SedeEmissioneDoc 	,data_registrazione 
	,data_doc 	,num_doc 	,num_prot 	,codice_tipo_doc 	,tipo_doc 	,id_condizione_pagamento 	,CondizioneIncasso 	,id_sottoconto 	,Codice 	,DesSottoconto 
	,id_conto 	,tipo_mastro 	,CodiceCee 	,DescrizioneCEE 	,codice_tipo_sottoconto_anag 	,num_riga 	,Voce 	,DescrizioneRiga 	,DescrizioneArticolo 	
	,Quantita 	,QuantitaScaglioni 	,Importo 	,data_comp_Inizio 	,data_comp_Fine 	,CodCentroGest 	,CentroGestionale 	,CodiceOrganizzazione 	,DesOrganizzazione 
	,CodiceAttivita 	,DesAttivita 	,CodiceEventoProgetto 	,DesEventoProgetto 	,CodRic1 	,DesRic1 	,CodRic2 	,DesRic2 	,ImportoGG 	,AnnoIniziocompetenze 
	,AnnoFinecompetenze 	,data_comp_a 	,data_reg 	,data_comp_da 	,cod_serv 	,descr_serv ,	id_reg_analitica ,	tree_path ,	tipoBU,	id_evento,
	prog_riclass1,	id_centro_riclass1,	prog_riclass2 ,	id_centro_riclass2 ,	id_centro_gest ,	id_centro_costo ,	id_divisione ,	id_centro_attivita ,
	id_pdc ,	segno , 	codice_template_fiscale ,importo_pro_rata_fisico,'1'
				from @VarAnalitica1
					
	   --;
	   --option(recompile)
       ---------------------------------------------------------------------------------altricampi-------------------------------------------------------------------



	   update @VarAnalitica6  set data_comp_da=coalesce( data_comp_da, data_registrazione)   , data_comp_a=coalesce( data_comp_a,data_registrazione), importo_pro_rata_aass=0;

	   update @VarAnalitica6  set importo_pro_rata_fisico=0   where AnnoIniziocompetenze = AnnoFinecompetenze;
		-- importo_pro_rata_fisico azzerato (non si sa mai) per tutte le registrazioni che hanno anno inizo = anno fine
	   
	  --  update @VarAnalitica6  set importo_pro_rata_aass= cast(importo_pro_rata_fisico as float(53)) * (( cast(DATEDIFF(DAY, DATEADD(yy, DATEDIFF(yy, 0, data_comp_a), 0) , data_comp_a)+1  as float(53))  ) / cast(DATEDIFF(DAY, data_comp_da, data_comp_a)+1 as float(53)))
	--	where importo_pro_rata_fisico <> 0 ;

	--	update @VarAnalitica6  set importo_pro_rata_aass= importo_pro_rata_aass * -1 
	--	where importo_pro_rata_fisico <> 0 and provenienzaselect = '1_3';
		 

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
			  ,([Importo]+ importo_pro_rata_aass )*@Inversione -- +importo_pro_rata_fisico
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
			  ,(cast([ImportoGG] as  FLOAT(53) ) + (cast(importo_pro_rata_aass as   FLOAT(53) ) / cast(Mese_1+Mese_2+Mese_3+Mese_4+Mese_5+Mese_6+Mese_7+Mese_8+Mese_9+Mese_10+Mese_11+Mese_12 as  FLOAT(53) ) ))*@Inversione --  +(importo_pro_rata_fisico / (DATEDIFF(DAY, Data_comp_da, Data_comp_a)+1))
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
			  ,(cast (importo_pro_rata_aass as money )+
			    cast((importogg*Mese_1) as  money)  + 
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
				,prog_riclass1
				,id_centro_riclass1
				,prog_riclass2
				,id_centro_riclass2
				,id_centro_gest
				,id_centro_costo
				,id_divisione
				,id_centro_attivita
				,id_pdc
				,segno
				,codice_template_fiscale
				,importo_pro_rata_fisico
				,importo_pro_rata_aass
				,provenienzaselect

          from @VarAnalitica6 V
		  left join @VarPivotdate 
		    on Data_da=data_comp_da
			   and Data_a=data_comp_a
		  where tipo_mastro in ('3EC','4ER') 
		        and Mese_1+Mese_2+Mese_3+Mese_4+Mese_5+Mese_6+Mese_7+Mese_8+Mese_9+Mese_10+Mese_11+Mese_12 > 0
		--option(recompile)
   RETURN




END



 
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_SF]    Script Date: 06/10/2023 18:44:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- cerco il sottoconto nell'atricolo e se non lo trovo nella categoria commerciale

 


CREATE FUNCTION [dbo].[CtrlBudget_Analitica_SF] (@Anno varchar(4), @CodicePart varchar(10),@CodiceAzienda varchar(10),@InvertiSegno char(1)='N')
RETURNS @CtrlBudget_Analitica_SF TABLE 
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
	[codice_template_fiscale] [varchar](60) NULL,
	uuid_sf varchar (64) null
	,[RN] INT NOT NULL IDENTITY(1,1)
	, PRIMARY KEY CLUSTERED (rn)
)
AS 
-- Returns 
BEGIN

  declare @Inversione int = case when @InvertiSegno in ('S','T','V','1') then -1 else 1 end;
  declare @dInizioanno datetime = CONVERT(DATETIME, @anno +'-01-01', 102) ;
  declare @dFineanno datetime = CONVERT(DATETIME, @anno +'-12-31', 102) ;


set @CodicePart = right(db_name(), 2);


--truncate table [dbo].[RPT_Pnd_servizifatturabili]
--	IF OBJECT_ID(N'tempdb..#tmp_righedoc1') IS NOT NULL BEGIN DROP TABLE #tmp_righedoc1 END 
--	IF OBJECT_ID(N'tempdb..#tmp_righedoc2') IS NOT NULL BEGIN drop table #tmp_righedoc2 END 
--	IF OBJECT_ID(N'tempdb..#tmp_comp') IS NOT NULL begin drop table #tmp_comp END


with aa_tmp_comp as (
select
	distinct codice_azienda,	id_documento,	id_competenza,	data_comp_da,	data_comp_a 
	  from competenze
), aa_tmp_righedoc1 as(

select
	rd1.codice_azienda,	rd1.id_documento,	min(rd1.id_riga_documento) as min_idrigadoc,	rd1.importo,	rd1.prezzo_v,	rd1.id_articolo,	rd1.descrizione,
	cp.data_comp_da,	cp.data_comp_a 
from
	righe_documento rd1
	left outer join aa_tmp_comp cp on cp.codice_azienda = rd1.codice_azienda and cp.id_documento = rd1.id_documento 	and cp.id_competenza = rd1.id_competenza
group by
	rd1.codice_azienda,	rd1.id_documento,	rd1.importo,	rd1.prezzo_v,	rd1.id_articolo,	rd1.descrizione,	cp.data_comp_da,	cp.data_comp_a
), aa_tmp_righedoc2 as(

select
	rd2.codice_azienda,	min(rd2.id_documento) as min_id_documento,	rd2.id_documento_npf,	rd2.id_riga_documento_npf  
from
	righe_documento rd2
	join documenti d2 on d2.codice_azienda = rd2.codice_azienda	and d2.id_documento = rd2.id_documento
group by
	rd2.codice_azienda,	rd2.id_documento_npf,	rd2.id_riga_documento_npf
), C0 as (
	SELECT sf.codice_azienda as Azienda
	  ,isnull(contratti.id_contratto,0) as idContratto
      ,isnull(numero_contratto,'') as NumContratto
      ,isnull(cast(data_stipulazione as date),'') as DataStipula
	  ,isnull(cast(data_contratto_da as date),'') as DataInizioContratto
	  ,isnull(cast(data_contratto_a as date),'') as DataFineContratto
	  ,ClientiID.codice	
      ,coalesce(clienti.ragione_sociale,clientiid.cognome+' '+clientiId.nome) as Ragione_sociale
      ,isnull((select descrizione from condizioni_fatturazione where condizioni_fatturazione.codice_azienda=contratti.codice_azienda and
			condizioni_fatturazione.id_condizione_fatturazione=contratti.id_cond_fatt),'') as CondizioneFatturazioneTestata
      ,case contratti.stato when 'A' then 'Attivo' when 'B' then 'Bloccato' when 'R' then 'Rinnovato' else 'Provvisorio' end as StatoContratto
      ,isnull(contratti.descrizione,'') as Descrizione
      ,isnull(convert(varchar(102),data_disdetta,103),'') as datadisdetta
     ,isnull(sf.codice_sede,'DaDefinire') as Sede

      ,isnull((select descrizione from centri_gestionali where centri_gestionali.codice_part=sf.codice_part and
			centri_gestionali.id_centro_gest=sf.id_centro_gest),'DaDefinire') as CentroGestionale
      ,isnull(coalesce((select descrizione  from condizioni_pagamento 
		where codice_azienda=contratti.codice_azienda and id_condizione_pagamento=contratti.id_cond_pag),
		(select descrizione  from condizioni_pagamento 
		where codice_azienda=anagrafiche_cli.codice_azienda and id_condizione_pagamento=anagrafiche_cli.id_condizione_pagamento)),'Pagamento INESISTENTE') as Condpagamento
      ,isnull((select mesi_scad_prima_rata*30 as Giorni from condizioni_pagamento 
		where codice_azienda=contratti.codice_azienda and id_condizione_pagamento=contratti.id_cond_pag),0) as GGPrimaRata
	  ,isnull((select numero_rate  from condizioni_pagamento 
		where codice_azienda=contratti.codice_azienda and id_condizione_pagamento=contratti.id_cond_pag),0) as Numrate
      ,articoli.codice_articolo
      ,sf.descrizione as DesServizioFatturabile
      ,sf.data_fatturabile  as data_fatturabile
      ,articoli.codice_cat_comm
      ,servizi.codice as Codiceservizio
      ,servizi.descrizione as desServizio
      ,isnull((select descrizione from categorie_commerciali where categorie_commerciali.codice_azienda=articoli.codice_azienda
			and  categorie_commerciali.codice_cat_comm=articoli.codice_cat_comm),'') as DesCategoria
      ,isnull((select codice from centri_costo where centri_costo.codice_azienda=articoli.codice_azienda 
			and centri_costo.id_centro_costo=articoli_varianti.id_centro_costo),'') as CodiceOrganizzazione
      ,isnull((select Descrizione from centri_costo where centri_costo.codice_azienda=articoli.codice_azienda 
			and centri_costo.id_centro_costo=articoli_varianti.id_centro_costo),'') as DesOrganizzazione
	  ,isnull((select codice from centri_attivita where centri_attivita.codice_azienda=articoli.codice_azienda 
			and centri_attivita.id_centro_attivita=articoli_varianti.id_centro_attivita),'') as CodiceAttivita
      ,isnull((select Descrizione from centri_attivita where centri_attivita.codice_azienda=articoli.codice_azienda 
			and centri_attivita.id_centro_attivita=articoli_varianti.id_centro_attivita),'') as DesAttivita
	  ,qta as qta_fatturabile
	  ,qta_scag as qta_scaglione
	  --,sf.segno  messo dopo
	  ,prezzo 
	  ,prezzo_listino
      ,importo_fatturabile
      ,sf.data_comp_da 
      ,sf.data_comp_a  
      ,sf.stato as StatoDettaglio
      ,sf.flag_immediato
      ,sf.id_batch as BatchImportazione
      ,sf.id_metodo 
      ,sf.id_batch_fatt as RiservatoFatturazione
      ,sf.data_ins
	  ,ClientiID.tipo_soggetto as TipoSoggetto
	  ,isnull((select codice from centri_gestionali where centri_gestionali.codice_part=sf.codice_part and
	   centri_gestionali.id_centro_gest=sf.id_centro_gest),'DaDefinire') as CodCentroGest
	   -- nuovi
	  ,isnull(servizi_comprati_contratti.sconto,0) as ScontoContratto
      ,case when sf.id_cliente=sf.id_anagrafica_ft then '' else ClientiFT.codice end as codiceClFT
      ,case when sf.id_cliente=sf.id_anagrafica_ft then '' else ClientiVRFT.dati_identificativi end as RagSocClFT
	  ,isnull(anagrafiche_cli.codice_zona,'') as CodiceZona
	  ,isnull(zone.descrizione,'') as DescZona
	  ,isnull(Clfat.descrizione,'') as ClasseFatturazione
	  ,flag_ctb as FlagContabilizza
	  ,sf.path  as SequenzaVoci
	  ,d1.codice_tipo_doc_az as TipoDocPrimoDocumento
	  ,d1.num_doc as NumDocPrimoDocumento
	  ,convert(varchar(102),d1.data_doc,103)  as dataPrimoDocumento
	  --,sf.uuid_servizi_fatturazione
	  --,righedoc1.min_idrigadoc
	  ,d2.codice_tipo_doc_az  as TipoDocSecondoDocumento
	  ,d2.num_doc as NumDocSecondoDocumento
	  ,convert(varchar(102),d2.data_doc,103)  as dataSecondoDocumento
	  ------------------------------------------------------------------------ aggiunti

	   ,coalesce(sf.id_sottoconto , articoli.id_sottoconto  , ccom.id_sottoconto_ven) as id_sottoconto
	   ,coalesce(sf.codice_template_fiscale , articoli.codice_template_fiscale,ccom.codice_template_fiscale) as codice_template_fiscale
	   ,coalesce(sf.id_pdc , articoli.id_pdc,ccom.id_pdc) as id_pdc
	   ,'SF' as tipoBU
	   ,sf.codice_azienda
		,sf.codice_part
		,sf.codice_sede
		,'' as descrizione_riga_budget
		,sf.id_evento
		,sf.prog_riclass1
		,sf.id_centro_riclass1
		,sf.prog_riclass2
		,sf.id_centro_riclass2
		,sf.id_centro_gest
		,sf.id_centro_costo
		--,isnull(e1.id_divisione,e2.id_divisione) as id_divisione
		,sf.id_centro_attivita
		,sf.importo_fatturabile as importo
		, sf.segno * @Inversione as segno -- assunzione TODO capire meglio il segno da mettere
		,sf.uuid_servizi_fatturazione

	FROM servizi_fatturazione sf left outer join contratti
		on contratti.codice_azienda=sf.codice_azienda
			and contratti.id_contratto=sf.id_contratto
		join anagrafiche_id ClientiID
			on ClientiID.codice_part=sf.codice_part and
			ClientiID.id_anagrafica=sf.id_cliente 
		join anagrafiche_vr Clienti
			on Clienti.codice_part=sf.codice_part and
			Clienti.id_anagrafica=sf.id_cliente 
			and Clienti.prog_vr=ClientiID.prog_vr_corr
		join articoli on sf.codice_azienda=articoli.codice_azienda 
			and sf.id_articolo=articoli.id_articolo
		join articoli_varianti on articoli.codice_azienda=articoli_varianti.codice_azienda
			and articoli.id_articolo=articoli_varianti.id_articolo
		left outer join anagrafiche_cli 
			on anagrafiche_cli.codice_azienda=sf.codice_azienda and
			anagrafiche_cli.id_anagrafica=sf.id_cliente 
		left outer join servizi
			on articoli.id_servizio=servizi.id_servizio
			and articoli.codice_part=servizi.codice_part
	  -- nuovi
		left outer join anagrafiche_id ClientiFT
			on ClientiFT.codice_part=sf.codice_part and
			ClientiFT.id_anagrafica=sf.id_anagrafica_ft 
		left outer join anagrafiche_vr ClientiVRFT
			on ClientiVRFT.codice_part=sf.codice_part and
			ClientiVRFT.id_anagrafica=sf.id_anagrafica_ft 
			and ClientiVRFT.prog_vr=ClientiFT.prog_vr_corr
		left outer join servizi_comprati_contratti ON servizi_comprati_contratti.codice_part=sf.codice_part
			and servizi_comprati_contratti.codice_azienda=sf.codice_azienda
			and servizi_comprati_contratti.id_scco =sf.id_scco
		left outer join zone 
			on zone.codice_azienda=sf.codice_azienda and zone.codice_zona=anagrafiche_cli.codice_zona
		left outer join classi_fatturazione ClFat
			on clfat.codice_azienda=sf.codice_azienda and clfat.id_classe_fatt=anagrafiche_cli.id_classe_fatt
		--join condizioni_pagamento 
		--	on contratti.codice_azienda=contratti.codice_azienda and contratti.id_cond_pag=contratti.id_cond_pag
 
	 --where sf.id_fattura is null
		--and isnull(contratti.stato,'')<>'R'
		--and sf.stato not in ('N','F')
	    left outer join servizi_fatturati sft on sft.codice_azienda = sf.codice_azienda 
		   and sft.uuid_servizi_fatturazione = sf.uuid_servizi_fatturazione   

	    left outer join documenti d1 on d1.codice_azienda = sft.codice_azienda and d1.id_documento = sft.id_fattura --npf
		left outer join aa_tmp_righedoc1 righedoc1 on  righedoc1.codice_azienda = d1.codice_azienda  and righedoc1.id_documento = d1.id_documento
					  and righedoc1.descrizione = sf.descrizione and righedoc1.id_articolo = sf.id_articolo 
					  and righedoc1.importo = sf.importo_fatturabile
					  and  righedoc1.prezzo_v = sf.prezzo 
					  and righedoc1.data_comp_da = sf.data_comp_da 
					  and righedoc1.data_comp_a = sf.data_comp_a  -- riganpf
		left outer join aa_tmp_righedoc2 righedoc2 on righedoc2.codice_azienda = righedoc1.codice_azienda 
		     and righedoc2.id_documento_npf = righedoc1.id_documento and righedoc2.id_riga_documento_npf = righedoc1.min_idrigadoc --prendere solo la prima altrimenti raddoppiano le righe
		left outer join documenti d2 on  d2.codice_azienda = righedoc2.codice_azienda and d2.id_documento  = righedoc2.min_id_documento     --ft da npf   == attenzione prendere solo la 1 ==
		left join Categorie_Commerciali ccom on sf.codice_azienda  = ccom.codice_azienda and articoli.codice_cat_comm = ccom.codice_cat_comm

where sf.stato='A'
  and not exists(select 'X' 
                 from servizi_fatturati s2 
                 where sf.codice_azienda=s2.codice_azienda
                   and sf.uuid_servizi_fatturazione=s2.uuid_servizi_fatturazione)
 -- and sf.flag_ctb =1     -- (era sf.uuid_parent is  null   )
  and  not exists (select 'padri' from servizi_fatturazione sfigli where uuid_parent = sf.uuid_servizi_fatturazione)
 -- and coalesce(sf.importo_fatturabile,0) <> 0
  and sf.codice_part = @CodicePart
  and sf.codice_azienda = @CodiceAzienda

 ), cc as (
 
 select c0.* 
 		,s.id_conto
		,s.codice as codicesottoconto
		, isnull( s.tree_path, c.tree_path) as tree_path
		,(select top 1  id_divisione from divisioni d where d.codice_azienda = c0.codice_azienda and stato ='A' and codice_template_fiscale= c0.codice_template_fiscale and	id_pdc = c0.id_pdc and	codice_part = c0.codice_part order by 1) as id_divisione
 from c0
 		left join sottoconti s on c0.codice_part=s.codice_part and c0.id_sottoconto=s.id_sottoconto and c0.codice_template_fiscale=s.codice_template_fiscale and c0.id_pdc=s.id_pdc 
		left join conti c	on c0.codice_part=c.codice_part and s.id_conto=c.id_conto and s.codice_template_fiscale=c.codice_template_fiscale and s.id_pdc=c.id_pdc 

 )

 
 insert into @CtrlBudget_Analitica_SF (
id_reg_analitica, tree_path, id_sottoconto, tipoBU, codice_azienda
,codice_part, codice_sede, descrizione_riga_budget ,id_evento
,prog_riclass1, id_centro_riclass1, prog_riclass2, id_centro_riclass2, id_centro_gest
,id_centro_costo, id_divisione, data_comp_a, data_comp_da, id_centro_attivita
,id_pdc,importo, segno, id_conto, codice_sottoconto
,codice_template_fiscale,uuid_sf
 )
select 
ROW_NUMBER() OVER(ORDER BY (SELECT NULL)) AS RN ,cc.tree_path ,cc.id_sottoconto ,cc.tipoBU ,cc.codice_azienda 
,cc.codice_part ,cc.codice_sede ,cc.descrizione_riga_budget ,cc.id_evento
,cc.prog_riclass1, cc.id_centro_riclass1, cc.prog_riclass2, cc.id_centro_riclass2 ,cc.id_centro_gest
,cc.id_centro_costo ,cc.id_divisione ,cc.data_comp_a ,cc.data_comp_da ,cc.id_centro_attivita
,cc.id_pdc ,cc.importo , 1 * @Inversione as segno ,cc.id_conto ,cc.codicesottoconto
,cc.codice_template_fiscale,cc.uuid_servizi_fatturazione
from cc
where importo <>0
and (cc.data_comp_da between @dInizioanno and @dFineanno   or  cc.data_comp_a between @dInizioanno and @dFineanno) ;
-- @Inversione assunzione TODO capire meglio il segno da mettere



--		from servizi_fatturazione sf
--join articoli_varianti av on av.codice_azienda=sf.codice_azienda and av.id_articolo=sf.id_articolo and av.codice_variante=sf.codice_variante
--left join aliquote a on sf.codice_part=a.codice_part and sf.codice_aliquota_iva=a.codice_aliquota


 

/*
select count(*) from 
[dbo].[CtrlBudget_Analitica_SF] (2023,'10','G1000003','N')
where id_sottoconto is null

select top 1  id_divisione from divisioni where codice_azienda = 'G1000001' and stato ='A' and codice_template_fiscale= '' and	id_pdc = 1 and	codice_part = '4' order by 1
GEN	1	10

select * from esercizi
select * from aziende
	*/

	
   RETURN
END

GO


/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_SF2]    Script Date: 18/01/2024 10:57:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
  ;
  
  
  
  
  
  
  create FUNCTION [dbo].[CtrlBudget_Analitica_SF2] (@Anno varchar(4), @CodicePart varchar(10),@CodiceAzienda varchar(10),@InvertiSegno char(1)='N')
  RETURNS @CtrlBudget_Analitica_SF2 TABLE 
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
      [codice_template_fiscale] [varchar](60) NULL,
      uuid_sf varchar (64) null
      ,[RN] INT NOT NULL IDENTITY(1,1)
      , PRIMARY KEY CLUSTERED (rn)
  )
  AS 
  -- Returns 
  BEGIN
  
    declare @Inversione int = case when @InvertiSegno in ('S','T','V','1') then -1 else 1 end;
    declare @dInizioanno datetime = CONVERT(DATETIME, @anno +'-01-01', 102) ;
    declare @dFineanno datetime = CONVERT(DATETIME, @anno +'-12-31', 102) ;
    declare @nIdDivisione int;
  
      set @nIdDivisione = (select top 1  id_divisione from divisioni d where d.codice_azienda = @CodiceAzienda and stato ='A' and  	codice_part = @CodicePart order by 1);
  
  --set @CodicePart = right(db_name(), 2);
  
  
  --truncate table [dbo].[RPT_Pnd_servizifatturabili]
  --	IF OBJECT_ID(N'tempdb..#tmp_righedoc1') IS NOT NULL BEGIN DROP TABLE #tmp_righedoc1 END 
  --	IF OBJECT_ID(N'tempdb..#tmp_righedoc2') IS NOT NULL BEGIN drop table #tmp_righedoc2 END 
  --	IF OBJECT_ID(N'tempdb..#tmp_comp') IS NOT NULL begin drop table #tmp_comp END
  
  
    
  --aa_tmp_comp as (
  --select
  --	distinct codice_azienda,	id_documento,	id_competenza,	data_comp_da,	data_comp_a 
  --	  from competenze
  --)
  --, aa_tmp_righedoc1 as(
  --
  --select
  --	rd1.codice_azienda,	rd1.id_documento,	min(rd1.id_riga_documento) as min_idrigadoc,	rd1.importo,	rd1.prezzo_v,	rd1.id_articolo,	rd1.descrizione,
  --	cp.data_comp_da,	cp.data_comp_a 
  --from
  --	righe_documento rd1
  --	left outer join aa_tmp_comp cp on cp.codice_azienda = rd1.codice_azienda and cp.id_documento = rd1.id_documento 	and cp.id_competenza = rd1.id_competenza
  --group by
  --	rd1.codice_azienda,	rd1.id_documento,	rd1.importo,	rd1.prezzo_v,	rd1.id_articolo,	rd1.descrizione,	cp.data_comp_da,	cp.data_comp_a
  --), aa_tmp_righedoc2 as(
  --
  --select
  --	rd2.codice_azienda,	min(rd2.id_documento) as min_id_documento,	rd2.id_documento_npf,	rd2.id_riga_documento_npf  
  --from
  --	righe_documento rd2
  --	join documenti d2 on d2.codice_azienda = rd2.codice_azienda	and d2.id_documento = rd2.id_documento
  --group by
  --	rd2.codice_azienda,	rd2.id_documento_npf,	rd2.id_riga_documento_npf
  --)
  --, 
  
  
   insert into @CtrlBudget_Analitica_SF2 (
  id_reg_analitica, tree_path, id_sottoconto, tipoBU, codice_azienda
  ,codice_part, codice_sede, descrizione_riga_budget ,id_evento
  ,prog_riclass1, id_centro_riclass1, prog_riclass2, id_centro_riclass2, id_centro_gest
  ,id_centro_costo, id_divisione, data_comp_a, data_comp_da, id_centro_attivita
  ,id_pdc,importo, segno, id_conto, codice_sottoconto
  ,codice_template_fiscale, uuid_sf
   )
   select
   ROW_NUMBER() OVER(ORDER BY (SELECT NULL)) AS RN  
          , isnull( s.tree_path, c.tree_path) as tree_path
             ,coalesce(sf.id_sottoconto , articoli.id_sottoconto  , ccom.id_sottoconto_ven) as id_sottoconto
              ,'SF' as tipoBU
              , sf.codice_azienda as Azienda
              , sf.codice_part  
                   ,isnull(sf.codice_sede,'DaDefinire') as Sede
          ,'' as descrizione_riga_budget
  
          ,sf.id_evento
          ,sf.prog_riclass1
          ,sf.id_centro_riclass1
          ,sf.prog_riclass2
          ,sf.id_centro_riclass2
          ,sf.id_centro_gest
          ,sf.id_centro_costo
              ,@nIdDivisione as id_divisione
        ,coalesce(sf.data_comp_a ,sf.data_comp_da , sf.data_fatturabile)
        ,coalesce(sf.data_comp_da ,sf.data_fatturabile)
          ,sf.id_centro_attivita
             ,coalesce(sf.id_pdc , articoli.id_pdc,ccom.id_pdc) as id_pdc
          ,sf.importo_fatturabile as importo
           , 1 * @Inversione as segno 
           ,s.id_conto
          ,s.codice as codicesottoconto
        ,coalesce(sf.codice_template_fiscale , articoli.codice_template_fiscale,ccom.codice_template_fiscale) as codice_template_fiscale
          ,sf.uuid_servizi_fatturazione
   
  
      FROM servizi_fatturazione sf 
      
  --	left outer join contratti
  --		on contratti.codice_azienda=sf.codice_azienda
  --			and contratti.id_contratto=sf.id_contratto
  --		join anagrafiche_id ClientiID
  --			on ClientiID.codice_part=sf.codice_part and
  --			ClientiID.id_anagrafica=sf.id_cliente 
  --		join anagrafiche_vr Clienti
  --			on Clienti.codice_part=sf.codice_part and
  --			Clienti.id_anagrafica=sf.id_cliente 
  --			and Clienti.prog_vr=ClientiID.prog_vr_corr
          join articoli on sf.codice_azienda=articoli.codice_azienda 
              and sf.id_articolo=articoli.id_articolo
  --		join articoli_varianti on articoli.codice_azienda=articoli_varianti.codice_azienda
  --			and articoli.id_articolo=articoli_varianti.id_articolo
  --		left outer join anagrafiche_cli 
  --			on anagrafiche_cli.codice_azienda=sf.codice_azienda and
  --			anagrafiche_cli.id_anagrafica=sf.id_cliente 
  --		left outer join servizi
  --			on articoli.id_servizio=servizi.id_servizio
  --			and articoli.codice_part=servizi.codice_part
        -- nuovi
  --		left outer join anagrafiche_id ClientiFT
  --			on ClientiFT.codice_part=sf.codice_part and
  --			ClientiFT.id_anagrafica=sf.id_anagrafica_ft 
  --		left outer join anagrafiche_vr ClientiVRFT
  --			on ClientiVRFT.codice_part=sf.codice_part and
  --			ClientiVRFT.id_anagrafica=sf.id_anagrafica_ft 
  --			and ClientiVRFT.prog_vr=ClientiFT.prog_vr_corr
  
  --		left outer join servizi_comprati_contratti ON servizi_comprati_contratti.codice_part=sf.codice_part
  --			and servizi_comprati_contratti.codice_azienda=sf.codice_azienda
  --			and servizi_comprati_contratti.id_scco =sf.id_scco
  --		left outer join zone 
  --			on zone.codice_azienda=sf.codice_azienda and zone.codice_zona=anagrafiche_cli.codice_zona
  --		left outer join classi_fatturazione ClFat
  --			on clfat.codice_azienda=sf.codice_azienda and clfat.id_classe_fatt=anagrafiche_cli.id_classe_fatt
          --join condizioni_pagamento 
          --	on contratti.codice_azienda=contratti.codice_azienda and contratti.id_cond_pag=contratti.id_cond_pag
   
       --where sf.id_fattura is null
          --and isnull(contratti.stato,'')<>'R'
          --and sf.stato not in ('N','F')
  ---	    left outer join servizi_fatturati sft on sft.codice_azienda = sf.codice_azienda 
  ---		   and sft.uuid_servizi_fatturazione = sf.uuid_servizi_fatturazione   
  
  --	    left outer join documenti d1 on d1.codice_azienda = sft.codice_azienda and d1.id_documento = sft.id_fattura --npf
  --		left outer join aa_tmp_righedoc1 righedoc1 on  righedoc1.codice_azienda = d1.codice_azienda  and righedoc1.id_documento = d1.id_documento
  --					  and righedoc1.descrizione = sf.descrizione and righedoc1.id_articolo = sf.id_articolo 
  --					  and righedoc1.importo = sf.importo_fatturabile
  --					  and  righedoc1.prezzo_v = sf.prezzo 
  --					  and righedoc1.data_comp_da = sf.data_comp_da 
  --					  and righedoc1.data_comp_a = sf.data_comp_a  -- riganpf
  --		left outer join aa_tmp_righedoc2 righedoc2 on righedoc2.codice_azienda = righedoc1.codice_azienda 
  --		     and righedoc2.id_documento_npf = righedoc1.id_documento and righedoc2.id_riga_documento_npf = righedoc1.min_idrigadoc --prendere solo la prima altrimenti raddoppiano le righe
  --		left outer join documenti d2 on  d2.codice_azienda = righedoc2.codice_azienda and d2.id_documento  = righedoc2.min_id_documento     --ft da npf   == attenzione prendere solo la 1 ==
          left join Categorie_Commerciali ccom on sf.codice_azienda  = ccom.codice_azienda and articoli.codice_cat_comm = ccom.codice_cat_comm
          left join servizi_fatturati NNs2 on sf.codice_azienda=NNs2.codice_azienda and sf.uuid_servizi_fatturazione=NNs2.uuid_servizi_fatturazione
          left join servizi_fatturazione NNsfigli on sf.codice_azienda=NNsfigli.codice_azienda and sf.uuid_parent=NNsfigli.uuid_servizi_fatturazione 
          left join sottoconti s on sf.codice_part=s.codice_part 
              and coalesce(sf.id_sottoconto , articoli.id_sottoconto  , ccom.id_sottoconto_ven)=s.id_sottoconto 
              and coalesce(sf.codice_template_fiscale , articoli.codice_template_fiscale,ccom.codice_template_fiscale)=s.codice_template_fiscale 
              and coalesce(sf.id_pdc , articoli.id_pdc,ccom.id_pdc)=s.id_pdc 
          left join conti c	on sf.codice_part=c.codice_part and s.id_conto=c.id_conto and s.codice_template_fiscale=c.codice_template_fiscale and s.id_pdc=c.id_pdc 
  
  
  where sf.stato='A'
  --  and not exists(select 'X' 
  --                 from servizi_fatturati s2 
  --                 where sf.codice_azienda=s2.codice_azienda
   --                  and sf.uuid_servizi_fatturazione=s2.uuid_servizi_fatturazione)
   and NNs2.uuid_servizi_fatturazione is null
  
   -- and sf.flag_ctb =1     -- (era sf.uuid_parent is  null   )
  --  and  not exists (select 'padri' from servizi_fatturazione sfigli where uuid_parent = sf.uuid_servizi_fatturazione)
   and NNsfigli.uuid_servizi_fatturazione is null
  
   -- and coalesce(sf.importo_fatturabile,0) <> 0
    and sf.codice_part = @CodicePart
    and sf.codice_azienda = @CodiceAzienda
  
  and sf.importo_fatturabile <>0
  and (sf.data_comp_da between @dInizioanno and @dFineanno   or  sf.data_comp_a between @dInizioanno and @dFineanno
       or sf.data_fatturabile between @dInizioanno and @dFineanno ) 
   
  -- @Inversione assunzione TODO capire meglio il segno da mettere
  
   
  
  --		from servizi_fatturazione sf
  --join articoli_varianti av on av.codice_azienda=sf.codice_azienda and av.id_articolo=sf.id_articolo and av.codice_variante=sf.codice_variante
  --left join aliquote a on sf.codice_part=a.codice_part and sf.codice_aliquota_iva=a.codice_aliquota

     RETURN
  END
  ;

















/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Confronto]    Script Date: 06/10/2023 18:44:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
CREATE FUNCTION [dbo].[CtrlBudget_Confronto] (@IdSB as int, @CodiceAzienda as varchar(10))
RETURNS @CtrlBudget_Analitica_DOC TABLE 
(

	codice_azienda [varchar](30) NULL,
	Anno [int] NULL,
	id_sb [numeric](12, 0) NULL,
	codice_part [varchar](20) NULL,
	codice_template_fiscale [varchar](10) NULL,
	id_pdc [numeric](12, 0) NULL,
	id_sottoconto [numeric](12, 0) NULL,
	id_doc  [numeric](12, 0) NULL,
	num_prot [varchar](10) NULL,
	data_doc [datetime] NULL,
	codice_tipo_doc_az [varchar](10)  NULL,
	tree_path [varchar](20) NULL,
	codice_sottoconto [varchar](20) NULL,
	saldo_bil [numeric](12, 2) NULL,
	saldo_ana [numeric](12, 2) NULL,
	saldo_delta [numeric](12, 2) NULL,
	conto_bil [numeric](12, 2) NULL,
	conto_ana [numeric](12, 2) NULL,
	conto_delta [numeric](12, 2) NULL
	,[RN] INT NOT NULL IDENTITY(1,1)
	, PRIMARY KEY CLUSTERED (rn)
)

AS 
-- Returns 
BEGIN
 -- @Inversione e' usato per invertire (quando vale 'S') il segno_contabile finale di tutti gli importi contabili (importo, importoGG e Importo_mese)
 -- rispetto alle regole con cui normalmente viene interpretato il segno contabile
 declare @nAnno varchar(4), @CodicePart varchar(10), @dData_da datetime, @dData_a datetime , @d0101 as datetime , @d3112 as datetime, @nIdSB2 int;

 select top 1 @nIdSB2 = id_sb from stampe_bilancio where (id_sb = @IdSB or id_sb_parent=@IdSB) and codice_azienda = @CodiceAzienda
and id_sb_parent is not null order by id_sb
-- se arriva come parametro il padre, si prende il primo figlio come parametro.

 select @nAnno = year(data_da), @dData_da = data_da, @dData_a = data_a   from stampe_bilancio where id_sb = @nIdSB2 and  @CodiceAzienda = codice_azienda ;
 select @CodicePart = codice_part from aziende where codice_azienda = @CodiceAzienda;
 select @d0101 = CAST(@nAnno + '-01-01' as datetime),  @d3112 = CAST(@nAnno + '-12-31' as datetime);
 



 with aa as (
SELECT sb.codice_azienda
     , sb.id_sb
     , sb.id_esercizio
     , cast(rc.codice_template_fiscale as varchar)
        + '-'
        + cast(rc.id_sottoconto as varchar)
        + '-'
        + COALESCE(cast(sb.id_divisione as varchar), '')
        + CASE WHEN coalesce(rs.segno, 0) = 1
               THEN '-D'
               WHEN coalesce(rs.segno, 0) = -1
               THEN '-A'
               ELSE ''
          END AS pk
     , sb.id_divisione
     , rc.codice_part
     , rc.codice_template_fiscale
     , rc.id_pdc
     , rc.id_sottoconto
     -- Non ci servono i valori delle misure gestionali perchè inclusi nel filtro di estrazione. Aggiunte per compatibilità con la seconda versione.
     , max(d.id_centro_gest) as id_centro_gest
     , max(d.id_centro_costo) as id_centro_costo
     , max(d.id_evento) as id_evento
     , max(d.id_centro_attivita) as id_centro_attivita
	 , d.id_documento
	 , d.num_prot
	 , d.data_doc
	 , d.codice_tipo_doc_az

     , sum(CASE WHEN rc.extra_contabile = '0' AND rc.segno = 1 AND coalesce(rs.segno, 1) IN (0, 1)
                THEN round((datediff(day,rc.data_comp_da,rc.data_comp_a)
                          + 1
                          - CASE WHEN rc.data_comp_da < sb.data_da
                                 THEN datediff(day,rc.data_comp_da,sb.data_da)
                                 ELSE 0
                            END
                          - CASE WHEN rc.data_comp_a > sb.data_a
                                 THEN datediff(day,sb.data_a,rc.data_comp_a)
                                 ELSE 0
                            END
                           ) * rc.importo / (datediff(day,rc.data_comp_da,rc.data_comp_a)  + 1)
                           , 2
                          )
                ELSE 0
           END) AS importo_dare
     , sum(CASE WHEN rc.extra_contabile = '0' AND rc.segno = (-1) AND coalesce(rs.segno, (-1)) IN (0, -1)
                THEN round((datediff(day,rc.data_comp_da,rc.data_comp_a)
                          + 1
                          - CASE WHEN rc.data_comp_da < sb.data_da
                                 THEN datediff(day,rc.data_comp_da,sb.data_da)
                                 ELSE 0
                            END
                          - CASE WHEN rc.data_comp_a > sb.data_a
                                 THEN datediff(day,sb.data_a,rc.data_comp_a)
                                 ELSE 0
                            END
                           ) * rc.importo / (datediff(day,rc.data_comp_da,rc.data_comp_a) + 1)
                           , 2
                          )
                ELSE 0
           END) AS importo_avere
     -- duplicato importo_dare e aggiunto alla when ... and d.codice_tipo_doc_az = 'AP'
     , sum(CASE WHEN rc.extra_contabile = '0' AND rc.segno = 1 AND coalesce(rs.segno, 1) IN (0, 1) and d.codice_tipo_doc_az = 'AP'
                THEN round((datediff(day,rc.data_comp_da,rc.data_comp_a)
                          + 1
                          - CASE WHEN rc.data_comp_da < sb.data_da
                                 THEN datediff(day,rc.data_comp_da,sb.data_da)
                                 ELSE 0
                            END
                          - CASE WHEN rc.data_comp_a > sb.data_a
                                 THEN datediff(day,sb.data_a,rc.data_comp_a)
                                 ELSE 0
                            END
                           ) * rc.importo / (datediff(day,rc.data_comp_da,rc.data_comp_a)  + 1)
                           , 2
                          )
                ELSE 0
           END) AS di_cui_aperture_importo_dare
     -- duplicato importo_avere e aggiunto alla when ... and d.codice_tipo_doc_az = 'AP'
     , sum(CASE WHEN rc.extra_contabile = '0' AND rc.segno = (-1) AND coalesce(rs.segno, (-1)) IN (0, -1) and d.codice_tipo_doc_az = 'AP'
                THEN round((datediff(day,rc.data_comp_da,rc.data_comp_a)
                          + 1
                          - CASE WHEN rc.data_comp_da < sb.data_da
                                 THEN datediff(day,rc.data_comp_da,sb.data_da)
                                 ELSE 0
                            END
                          - CASE WHEN rc.data_comp_a > sb.data_a
                                 THEN datediff(day,sb.data_a,rc.data_comp_a)
                                 ELSE 0
                            END
                           ) * rc.importo / (datediff(day,rc.data_comp_da,rc.data_comp_a)  + 1)
                           , 2
                          )
                ELSE 0
           END) AS di_cui_aperture_importo_avere
     , sum(CASE WHEN rc.extra_contabile = '1' AND rc.segno = 1
                THEN round((datediff(day,rc.data_comp_da,rc.data_comp_a)
                          + 1
                          - CASE WHEN rc.data_comp_da < sb.data_da
                                 THEN datediff(day,rc.data_comp_da,sb.data_da)
                                 ELSE 0
                            END
                          - CASE WHEN rc.data_comp_a > sb.data_a
                                 THEN datediff(day,sb.data_a,rc.data_comp_a)
                                 ELSE 0
                            END
                           ) * rc.importo / (datediff(day,rc.data_comp_da,rc.data_comp_a) + 1)
                           , 2
                          )
                ELSE 0
           END) AS importo_dare_ec
     , sum(CASE WHEN rc.extra_contabile = '1' AND rc.segno = (-1)
                THEN round((datediff(day,rc.data_comp_da,rc.data_comp_a)
                          + 1
                          - CASE WHEN rc.data_comp_da < sb.data_da
                                 THEN datediff(day,rc.data_comp_da,sb.data_da)
                                 ELSE 0
                            END
                          - CASE WHEN rc.data_comp_a > sb.data_a
                                 THEN datediff(day,sb.data_a,rc.data_comp_a)
                                 ELSE 0
                            END
                           ) * rc.importo / (datediff(day,rc.data_comp_da,rc.data_comp_a) + 1)
                           , 2
                          )
                ELSE 0
           END) AS importo_avere_ec
     , max(sotc.tree_path) as tree_path
     , '' as tree_path_cee
     , max(con.tipo_mastro) as tipo_mastro
     , max(sotc.codice) as codice_sottoconto
     , 'T' as filtro_analitica_tr
FROM stampe_bilancio sb
JOIN stampe_bilancio sb_parent
  ON sb_parent.codice_azienda = sb.codice_azienda
 AND sb_parent.id_sb = sb.id_sb_parent
JOIN stampe_bilancio_divisioni sbd
  ON sbd.codice_azienda = sb_parent.codice_azienda
 AND sbd.id_sb = sb_parent.id_sb
JOIN documenti d
  ON d.codice_azienda = sbd.codice_azienda
 AND d.id_divisione = sbd.id_divisione
 AND (sb.id_centro_gest IS NULL OR sb.id_centro_gest = d.id_centro_gest)
 AND (sb.id_centro_costo IS NULL OR sb.id_centro_costo = d.id_centro_costo)
 AND (sb.id_evento IS NULL OR sb.id_evento = d.id_evento)
 AND (sb.id_centro_attivita IS NULL OR sb.id_centro_attivita = d.id_centro_attivita)
JOIN esercizi e
  ON e.codice_azienda = d.codice_azienda
 AND e.id_divisione = d.id_divisione
 AND e.id_esercizio = d.id_esercizio_comp
JOIN reg_contabili rc
  ON rc.codice_azienda = d.codice_azienda
 AND rc.id_documento = d.id_documento
 AND (sb.data_da <= rc.data_comp_da
 AND sb.data_a >= rc.data_comp_da OR sb.data_da <= rc.data_comp_a
 AND sb.data_a >= rc.data_comp_a OR sb.data_da >= rc.data_comp_da
 AND sb.data_a <= rc.data_comp_a)
join sottoconti sotc on  rc.id_sottoconto = sotc.id_sottoconto 
	and rc.id_pdc = sotc.id_pdc 
	and rc.codice_template_fiscale = sotc.codice_template_fiscale 
  and rc.codice_part = sotc.codice_part 
join conti con on  con.id_conto = sotc.id_conto 
	and con.id_pdc = sotc.id_pdc 
	and con.codice_template_fiscale = sotc.codice_template_fiscale 
  and con.codice_part = sotc.codice_part 
LEFT JOIN riclass_sottoconti rs
       ON rs.codice_part = rc.codice_part
      AND rs.codice_template_fiscale = rc.codice_template_fiscale
      AND rs.id_pdc = rc.id_pdc
      AND rs.id_sottoconto = rc.id_sottoconto
      AND rs.id_riclass = sb.id_riclass
WHERE d.codice_tipo_doc_az <> 'CH'
  and e.flag_filtri_analitica_tr = 'T'
  -- Filtro per escludere le aperture a richiesta
  and (sb.flag_escludi_aperture = '0' or d.codice_tipo_doc_az <> 'AP')
  AND d.stato = 'C'
  -- Filtro per gestire gli esercizi extra-contabili
  -- * Il primo pezzo prende tutti i movimenti contabili e va bene sempre
  -- * Il secondo pezzo prende tutti i movimenti dove c'è coerenza con l'indicazione dell'esercizio extra contabile.
  --   Vanno sempre bene perchè è il test che estrae le due gestioni in modo mutualmente esclusivo.
  -- * Il terzo pezzo prende sempre l'extra contabile classico se le due gestioni extra contabili vanno unite.
  --   In questo caso, l'esercizio contabile viene richiesto e quindi estratti tutti i relativi movimenti, mancano solo quelli non legati ad un esercizio extra contabile.
  AND (rc.extra_contabile = '0' OR coalesce(d.id_esercizio_ec, -1) = coalesce(sb.id_esercizio_ec, -1) OR sb_parent.flag_ec_separati = '0' and d.id_esercizio_ec is null)
  and con.tipo_mastro in ('4ER','3EC')
  and sb.id_sb = @nIdSB2 and sb.codice_azienda = @CodiceAzienda
GROUP BY sb.codice_azienda
       , sb.id_sb
       , sb.id_esercizio
       , sb.data_da
       , sb.data_a
       , sb.id_divisione
       , rc.codice_part
       , rc.codice_template_fiscale
       , rc.id_pdc
       , rc.id_sottoconto
	   , d.id_documento
	   , d.num_prot
	   , d.data_doc
	   , d.codice_tipo_doc_az
       , coalesce(rs.segno, 0)
) , bb as (
	select @nAnno as Anno, codice_azienda, id_sb,  codice_part, codice_template_fiscale , id_pdc, id_sottoconto, num_prot, data_doc, codice_tipo_doc_az , tree_path, codice_sottoconto, id_documento
	,sum( 
		( (importo_dare+ di_cui_aperture_importo_dare+importo_dare_ec)-(importo_avere+di_cui_aperture_importo_avere+importo_avere_ec) ) 
		* case when 'S' = 'N' then -1 else 1 end --* case when tipo_mastro = '4ER' then 1 else -1 end 
		) as Risultato_bil , cast(0 as numeric(18,6)) as Risultato_ana
	from aa
	group by codice_azienda, id_sb,  codice_part, codice_template_fiscale , id_pdc, id_sottoconto, num_prot, data_doc, codice_tipo_doc_az , tree_path, codice_sottoconto, id_documento
), cc as (	 
	--
	select @nAnno as Anno, codazienda, @nIdSB2 AS ID_SB,  codpart, codice_template_fiscale , id_pdc, id_sottoconto, num_prot, CONVERT(DATETIME,data_doc,103) as data_doc , tipo_doc , tree_path, codice, null as  id_documento
	, 0 as Risultato_bil, sum( importoGG *  dbo.GiorniDifferenza(  data_da,data_a,  @dData_da,@dData_a   ) ) as Risultato_ana
	from (
		SELECT z1.*  
		FROM [dbo].[CtrlBudget_Analitica_CO] ( @nAnno ,@CodicePart,@CodiceAzienda,'N') z1
		--from zzCtrlBudget_Confronto_CO z1	
	) cb
	group by codazienda,   codpart, codice_template_fiscale , id_pdc, id_sottoconto, num_prot, data_doc, tipo_doc , tree_path, codice
),dd as (
	select Anno, codice_azienda, id_sb,  codice_part, codice_template_fiscale , id_pdc, id_sottoconto,id_documento, num_prot, data_doc, codice_tipo_doc_az , tree_path, codice_sottoconto,Risultato_bil,Risultato_ana from bb
	union all 
	select  cc.Anno, codazienda, ID_SB,  codpart, cc.codice_template_fiscale , cc.id_pdc, cc.id_sottoconto,cd.id_documento, cc.num_prot, cc.data_doc, tipo_doc , tree_path, codice,Risultato_bil,Risultato_ana from cc
	join documenti cd on cc.CodAzienda = cd.codice_azienda and cc.CodPart = cd.codice_part and cc.Num_prot = cd.num_prot and cc.Data_doc = cd.data_doc and cc.Tipo_doc = cd.codice_tipo_doc_az
),ee as (
	select Anno, codice_azienda, id_sb,  codice_part, codice_template_fiscale , id_pdc, id_sottoconto,id_documento, num_prot, data_doc, codice_tipo_doc_az , tree_path, codice_sottoconto
	,sum(round(Risultato_bil,2)) as Risultato_bil ,sum(round(Risultato_ana,2)) as Risultato_ana ,sum(round(Risultato_bil,2)) - sum(round(Risultato_ana,2)) as delta 
	from dd
	group by  Anno, codice_azienda, id_sb,  codice_part, codice_template_fiscale , id_pdc, id_sottoconto,id_documento, num_prot, data_doc, codice_tipo_doc_az , tree_path, codice_sottoconto
)
insert into @CtrlBudget_Analitica_DOC
(
   codice_azienda ,Anno,	id_sb,codice_part,	codice_template_fiscale,	id_pdc ,
	id_sottoconto, id_doc,	num_prot ,	data_doc,	codice_tipo_doc_az,	tree_path ,	codice_sottoconto ,
	saldo_bil ,	saldo_ana,	saldo_delta,	conto_bil ,	conto_ana ,	conto_delta 
)
select  codice_azienda, Anno, id_sb,  codice_part, codice_template_fiscale , id_pdc,
     id_sottoconto, id_documento ,num_prot, data_doc, codice_tipo_doc_az , tree_path, codice_sottoconto,
    Risultato_bil ,	Risultato_ana,	delta, sum(Risultato_bil) over(partition by tree_path) as conto_bil,
	sum(Risultato_ana) over(partition by tree_path) as conto_ana, sum(delta) over(partition by tree_path) as conto_delta from ee


	delete from @CtrlBudget_Analitica_DOC where conto_delta =0 or saldo_delta =0



   RETURN
END
;
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Exp2BU]    Script Date: 06/10/2023 18:44:07 ******/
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
/****** Object:  UserDefinedFunction [dbo].[GiorniDifferenza]    Script Date: 06/10/2023 18:44:07 ******/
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
/****** Object:  StoredProcedure [dbo].[CtrlBudget_stampe_RIPA]    Script Date: 06/10/2023 18:44:07 ******/




create FUNCTION [dbo].[CtrlBudget_Analitica_BUdivRighe] (@Anno varchar(4),
  @data_comp_da datetime, @data_comp_a datetime ,	 @importo numeric(16, 2)    )
RETURNS @rv TABLE 
(
	Mese int NOT NULL,
	Anno int NOT NULL,
	AnnoMese int not null,
	DataCursore datetime NOT NULL,
	GGMese int  NULL,
	DataEvento datetime NULL,
	ImportoMese numeric(16, 2) NULL 
)
AS 
-- Returns 
BEGIN

declare @giorni int =  DATEDIFF(day, @data_comp_da, @data_comp_a)+1;
declare @importogg  float =  cast(@importo as float) / cast(@giorni as float);

DECLARE @i int = 0;

WHILE @i < 12
BEGIN
    SET @i = @i + 1
    insert into @rv ( Anno,mese, AnnoMese ,DataCursore, DataEvento)
values  ( cast(@Anno as int), @i, cast(@Anno as int)*12 + @i 
	, cast(@anno+'-' + cast(@i as varchar(2)) + '-1' as datetime)
	, cast(@anno+'-' + cast(@i as varchar(2)) + '-15' as datetime)
)
END


 update @rv set GGMese = dbo.GiorniDifferenza (@data_comp_da,@data_comp_a,DataCursore, EOMONTH(DataCursore) ); 
 delete from  @rv where GGMese <=0

 DECLARE @nMeseMax int = (select max(AnnoMese) from @rv);
 DECLARE @nMeseMin int = (select min(AnnoMese) from @rv);
 if ( @nMeseMin = @nMeseMax) 
 begin
	 update @rv set DataEvento = @data_comp_da  ; 
 end ;

  if ( @nMeseMax > @nMeseMin) 
 begin
	 update @rv set DataEvento = @data_comp_da where AnnoMese = @nMeseMin  ; 
	 update @rv set DataEvento = @data_comp_a where AnnoMese = @nMeseMax 
 end ;

  DECLARE @nGG int = (select sum(GGMese) from @rv);
  DECLARE @ImportoAnno numeric(16, 2) = cast(round(cast(@nGG as float) * @importogg,2) as numeric(16, 2))
  update @rv set ImportoMese = cast(round(cast(GGMese as float) * @importogg,2) as numeric(16, 2))  ;

 DECLARE @ImportoResto numeric(16, 2) = @ImportoAnno - (select sum(ImportoMese) from @rv);
 update @rv set ImportoMese = ImportoMese + @ImportoResto where AnnoMese = @nMeseMax ;

 
   RETURN
END;
go
;






CREATE FUNCTION [dbo].[CtrlBudget_Analitica_SF2] (@Anno varchar(4), @CodicePart varchar(10),@CodiceAzienda varchar(10),@InvertiSegno char(1)='N')
RETURNS @CtrlBudget_Analitica_SF TABLE 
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
	[codice_template_fiscale] [varchar](60) NULL,
	uuid_sf varchar (64) null
	,[RN] INT NOT NULL IDENTITY(1,1)
	, PRIMARY KEY CLUSTERED (rn)
)
AS 
-- Returns 
BEGIN

  declare @Inversione int = case when @InvertiSegno in ('S','T','V','1') then -1 else 1 end;
  declare @dInizioanno datetime = CONVERT(DATETIME, @anno +'-01-01', 102) ;
  declare @dFineanno datetime = CONVERT(DATETIME, @anno +'-12-31', 102) ;
  declare @nIdDivisione int;

    set @nIdDivisione = (select top 1  id_divisione from divisioni d where d.codice_azienda = @CodiceAzienda and stato ='A' and  	codice_part = @CodicePart order by 1);

--set @CodicePart = right(db_name(), 2);


--truncate table [dbo].[RPT_Pnd_servizifatturabili]
--	IF OBJECT_ID(N'tempdb..#tmp_righedoc1') IS NOT NULL BEGIN DROP TABLE #tmp_righedoc1 END 
--	IF OBJECT_ID(N'tempdb..#tmp_righedoc2') IS NOT NULL BEGIN drop table #tmp_righedoc2 END 
--	IF OBJECT_ID(N'tempdb..#tmp_comp') IS NOT NULL begin drop table #tmp_comp END


  
--aa_tmp_comp as (
--select
--	distinct codice_azienda,	id_documento,	id_competenza,	data_comp_da,	data_comp_a 
--	  from competenze
--)
--, aa_tmp_righedoc1 as(
--
--select
--	rd1.codice_azienda,	rd1.id_documento,	min(rd1.id_riga_documento) as min_idrigadoc,	rd1.importo,	rd1.prezzo_v,	rd1.id_articolo,	rd1.descrizione,
--	cp.data_comp_da,	cp.data_comp_a 
--from
--	righe_documento rd1
--	left outer join aa_tmp_comp cp on cp.codice_azienda = rd1.codice_azienda and cp.id_documento = rd1.id_documento 	and cp.id_competenza = rd1.id_competenza
--group by
--	rd1.codice_azienda,	rd1.id_documento,	rd1.importo,	rd1.prezzo_v,	rd1.id_articolo,	rd1.descrizione,	cp.data_comp_da,	cp.data_comp_a
--), aa_tmp_righedoc2 as(
--
--select
--	rd2.codice_azienda,	min(rd2.id_documento) as min_id_documento,	rd2.id_documento_npf,	rd2.id_riga_documento_npf  
--from
--	righe_documento rd2
--	join documenti d2 on d2.codice_azienda = rd2.codice_azienda	and d2.id_documento = rd2.id_documento
--group by
--	rd2.codice_azienda,	rd2.id_documento_npf,	rd2.id_riga_documento_npf
--)
--, 


 insert into @CtrlBudget_Analitica_SF (
id_reg_analitica, tree_path, id_sottoconto, tipoBU, codice_azienda
,codice_part, codice_sede, descrizione_riga_budget ,id_evento
,prog_riclass1, id_centro_riclass1, prog_riclass2, id_centro_riclass2, id_centro_gest
,id_centro_costo, id_divisione, data_comp_a, data_comp_da, id_centro_attivita
,id_pdc,importo, segno, id_conto, codice_sottoconto
,codice_template_fiscale, uuid_sf
 )
 select
 ROW_NUMBER() OVER(ORDER BY (SELECT NULL)) AS RN  
		, isnull( s.tree_path, c.tree_path) as tree_path
		   ,coalesce(sf.id_sottoconto , articoli.id_sottoconto  , ccom.id_sottoconto_ven) as id_sottoconto
		    ,'SF' as tipoBU
			, sf.codice_azienda as Azienda
			, sf.codice_part  
			     ,isnull(sf.codice_sede,'DaDefinire') as Sede
		,'' as descrizione_riga_budget

		,sf.id_evento
		,sf.prog_riclass1
		,sf.id_centro_riclass1
		,sf.prog_riclass2
		,sf.id_centro_riclass2
		,sf.id_centro_gest
		,sf.id_centro_costo
			,@nIdDivisione as id_divisione
      ,coalesce(sf.data_comp_a ,sf.data_comp_da , sf.data_fatturabile)
	  ,coalesce(sf.data_comp_da ,sf.data_fatturabile)
		,sf.id_centro_attivita
		   ,coalesce(sf.id_pdc , articoli.id_pdc,ccom.id_pdc) as id_pdc
		,sf.importo_fatturabile as importo
		 , 1 * @Inversione as segno 
		 ,s.id_conto
		,s.codice as codicesottoconto
	  ,coalesce(sf.codice_template_fiscale , articoli.codice_template_fiscale,ccom.codice_template_fiscale) as codice_template_fiscale
		,sf.uuid_servizi_fatturazione
 

	FROM servizi_fatturazione sf 
	
--	left outer join contratti
--		on contratti.codice_azienda=sf.codice_azienda
--			and contratti.id_contratto=sf.id_contratto
--		join anagrafiche_id ClientiID
--			on ClientiID.codice_part=sf.codice_part and
--			ClientiID.id_anagrafica=sf.id_cliente 
--		join anagrafiche_vr Clienti
--			on Clienti.codice_part=sf.codice_part and
--			Clienti.id_anagrafica=sf.id_cliente 
--			and Clienti.prog_vr=ClientiID.prog_vr_corr
		join articoli on sf.codice_azienda=articoli.codice_azienda 
			and sf.id_articolo=articoli.id_articolo
--		join articoli_varianti on articoli.codice_azienda=articoli_varianti.codice_azienda
--			and articoli.id_articolo=articoli_varianti.id_articolo
--		left outer join anagrafiche_cli 
--			on anagrafiche_cli.codice_azienda=sf.codice_azienda and
--			anagrafiche_cli.id_anagrafica=sf.id_cliente 
--		left outer join servizi
--			on articoli.id_servizio=servizi.id_servizio
--			and articoli.codice_part=servizi.codice_part
	  -- nuovi
--		left outer join anagrafiche_id ClientiFT
--			on ClientiFT.codice_part=sf.codice_part and
--			ClientiFT.id_anagrafica=sf.id_anagrafica_ft 
--		left outer join anagrafiche_vr ClientiVRFT
--			on ClientiVRFT.codice_part=sf.codice_part and
--			ClientiVRFT.id_anagrafica=sf.id_anagrafica_ft 
--			and ClientiVRFT.prog_vr=ClientiFT.prog_vr_corr

--		left outer join servizi_comprati_contratti ON servizi_comprati_contratti.codice_part=sf.codice_part
--			and servizi_comprati_contratti.codice_azienda=sf.codice_azienda
--			and servizi_comprati_contratti.id_scco =sf.id_scco
--		left outer join zone 
--			on zone.codice_azienda=sf.codice_azienda and zone.codice_zona=anagrafiche_cli.codice_zona
--		left outer join classi_fatturazione ClFat
--			on clfat.codice_azienda=sf.codice_azienda and clfat.id_classe_fatt=anagrafiche_cli.id_classe_fatt
		--join condizioni_pagamento 
		--	on contratti.codice_azienda=contratti.codice_azienda and contratti.id_cond_pag=contratti.id_cond_pag
 
	 --where sf.id_fattura is null
		--and isnull(contratti.stato,'')<>'R'
		--and sf.stato not in ('N','F')
---	    left outer join servizi_fatturati sft on sft.codice_azienda = sf.codice_azienda 
---		   and sft.uuid_servizi_fatturazione = sf.uuid_servizi_fatturazione   

--	    left outer join documenti d1 on d1.codice_azienda = sft.codice_azienda and d1.id_documento = sft.id_fattura --npf
--		left outer join aa_tmp_righedoc1 righedoc1 on  righedoc1.codice_azienda = d1.codice_azienda  and righedoc1.id_documento = d1.id_documento
--					  and righedoc1.descrizione = sf.descrizione and righedoc1.id_articolo = sf.id_articolo 
--					  and righedoc1.importo = sf.importo_fatturabile
--					  and  righedoc1.prezzo_v = sf.prezzo 
--					  and righedoc1.data_comp_da = sf.data_comp_da 
--					  and righedoc1.data_comp_a = sf.data_comp_a  -- riganpf
--		left outer join aa_tmp_righedoc2 righedoc2 on righedoc2.codice_azienda = righedoc1.codice_azienda 
--		     and righedoc2.id_documento_npf = righedoc1.id_documento and righedoc2.id_riga_documento_npf = righedoc1.min_idrigadoc --prendere solo la prima altrimenti raddoppiano le righe
--		left outer join documenti d2 on  d2.codice_azienda = righedoc2.codice_azienda and d2.id_documento  = righedoc2.min_id_documento     --ft da npf   == attenzione prendere solo la 1 ==
		left join Categorie_Commerciali ccom on sf.codice_azienda  = ccom.codice_azienda and articoli.codice_cat_comm = ccom.codice_cat_comm
		left join servizi_fatturati NNs2 on sf.codice_azienda=NNs2.codice_azienda and sf.uuid_servizi_fatturazione=NNs2.uuid_servizi_fatturazione
		left join servizi_fatturazione NNsfigli on sf.codice_azienda=NNsfigli.codice_azienda and sf.uuid_parent=NNsfigli.uuid_servizi_fatturazione 
		left join sottoconti s on sf.codice_part=s.codice_part 
			and coalesce(sf.id_sottoconto , articoli.id_sottoconto  , ccom.id_sottoconto_ven)=s.id_sottoconto 
			and coalesce(sf.codice_template_fiscale , articoli.codice_template_fiscale,ccom.codice_template_fiscale)=s.codice_template_fiscale 
			and coalesce(sf.id_pdc , articoli.id_pdc,ccom.id_pdc)=s.id_pdc 
		left join conti c	on sf.codice_part=c.codice_part and s.id_conto=c.id_conto and s.codice_template_fiscale=c.codice_template_fiscale and s.id_pdc=c.id_pdc 


where sf.stato='A'
--  and not exists(select 'X' 
--                 from servizi_fatturati s2 
--                 where sf.codice_azienda=s2.codice_azienda
 --                  and sf.uuid_servizi_fatturazione=s2.uuid_servizi_fatturazione)
 and NNs2.uuid_servizi_fatturazione is null

 -- and sf.flag_ctb =1     -- (era sf.uuid_parent is  null   )
--  and  not exists (select 'padri' from servizi_fatturazione sfigli where uuid_parent = sf.uuid_servizi_fatturazione)
 and NNsfigli.uuid_servizi_fatturazione is null

 -- and coalesce(sf.importo_fatturabile,0) <> 0
  and sf.codice_part = @CodicePart
  and sf.codice_azienda = @CodiceAzienda

and sf.importo_fatturabile <>0
and (sf.data_comp_da between @dInizioanno and @dFineanno   or  sf.data_comp_a between @dInizioanno and @dFineanno
     or sf.data_fatturabile between @dInizioanno and @dFineanno ) 
 
-- @Inversione assunzione TODO capire meglio il segno da mettere

 

--		from servizi_fatturazione sf
--join articoli_varianti av on av.codice_azienda=sf.codice_azienda and av.id_articolo=sf.id_articolo and av.codice_variante=sf.codice_variante
--left join aliquote a on sf.codice_part=a.codice_part and sf.codice_aliquota_iva=a.codice_aliquota


 

/*
select count(*) from 
[dbo].[CtrlBudget_Analitica_SF] (2023,'10','G1000003','N')
where id_sottoconto is null

select top 1  id_divisione from divisioni where codice_azienda = 'G1000001' and stato ='A' and codice_template_fiscale= '' and	id_pdc = 1 and	codice_part = '4' order by 1
GEN	1	10

select * from esercizi
select * from aziende
	*/

	
   RETURN
END
;
GO
;








 
create procedure CtrlBudget_stampe_RIPA (@idSb numeric, @codice_azienda varchar(30))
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
declare @nContaRipa int =0;

select @nContaRipa = @nContaRipa + count(*) from centri_attivita_ripa cc inner join gestione_periodi gp on gp.codice_azienda = cc.codice_azienda and gp.id_gestione_periodi = cc.id_gestione_periodi and gp.id_esercizio = cc.id_esercizio
		where cc.codice_azienda = @codice_azienda;
select @nContaRipa = @nContaRipa + count(*) from centri_gestionali_ripa cc inner join gestione_periodi gp on gp.codice_azienda = cc.codice_azienda and gp.id_gestione_periodi = cc.id_gestione_periodi and gp.id_esercizio = cc.id_esercizio
		where cc.codice_azienda = @codice_azienda;
select @nContaRipa = @nContaRipa + count(*) from centri_costo_ripa cc inner join gestione_periodi gp on gp.codice_azienda = cc.codice_azienda and gp.id_gestione_periodi = cc.id_gestione_periodi and gp.id_esercizio = cc.id_esercizio
		where cc.codice_azienda = @codice_azienda;



if @nContaRipa >0 begin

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

update @l set importoCO_PM = importoCO1PA + importoCO2PP  
    ,	importoCO_EM = importoCO3EC + importoCO4ER 
    , importoBU_PM = importoBU1PA + importoBU2PP  
   ,	importoBU_EM = importoBU3EC + importoBU4ER 
	  where chiave2>0 and importo<>0;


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


end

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





 
 
create procedure [dbo].[CtrlBudget_stampe_CAL] (@Anno varchar(4), @CodicePart varchar(10),@CodiceAzienda varchar(10)
	,@InvertiSegno char(1)='N' ,@nIdEsercizio numeric(12, 0),@dDaData datetime ,@dAData datetime ,@nIdSb numeric(12, 0))
AS 
 
begin

declare @scc TABLE  (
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
	importo numeric(16, 2) NULL,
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
	id_reg_analitica numeric(12, 0) NULL,
	documento varchar(64) NULL,
	importoSF1PA numeric(16, 2) NULL,
	importoSF2PP numeric(16, 2) NULL,
	importoSF3EC numeric(16, 2) NULL,
	importoSF4ER numeric(16, 2) NULL,
	importoSF_PM numeric(16, 2) NULL,
	importoSF_EM numeric(16, 2) NULL
)

delete from stampe_ctrlbudget_cal where codice_azienda = @CodiceAzienda and id_sb = @nIdSb;

INSERT INTO @scc
           (
		   codice_azienda ,id_sbc ,id_sb ,tree_path ,tipo_CtrlBudget ,codice_part 
		   ,codice_template_fiscale ,id_pdc ,prog_riclass1 ,id_centro_riclass1
		   ,prog_riclass2 ,id_centro_riclass2 ,id_evento ,id_centro_attivita ,id_centro_costo ,id_centro_gest
           ,id_Sottoconto ,id_Conto ,id_Divisione ,id_Esercizio_Budget
           ,anno ,mese ,data_Riferimento ,segno ,importo 
		   ,importoCO ,importoBU ,delta ,tipo_mastro 
		   ,id_reg_analitica ,documento
		   ,importoCO1PA ,importoCO2PP ,importoCO3EC ,importoCO4ER ,importoCO_PM ,importoCO_EM
           ,importoBU1PA ,importoBU2PP ,importoBU3EC ,importoBU4ER ,importoBU_PM ,importoBU_EM
		   ,importoSF1PA ,importoSF2PP ,importoSF3EC ,importoSF4ER ,importoSF_PM ,importoSF_EM
           )
select 
 b.codice_azienda, RN, @nIdSb,coalesce(b.tree_path,''),b.tipoBU,b.codice_part
,b.codice_template_fiscale,b.id_pdc,b.prog_riclass1,b.id_centro_riclass1
,b.prog_riclass2,b.id_centro_riclass2,b.id_evento,b.id_centro_attivita ,b.id_centro_costo ,b.id_centro_gest
,b.id_sottoconto,b.id_conto,b.id_divisione,@nIdEsercizio
,s.anno, s.mese, s.DataEvento,segno,s.ImportoMese
,0,0,0,c.tipo_mastro
,id_reg_analitica,  descrizione_riga_budget
,case when c.tipo_mastro = '1PA' and b.tipoBU = 'CO' then s.ImportoMese else 0 end 
,case when c.tipo_mastro = '2PP' and b.tipoBU = 'CO' then s.ImportoMese else 0 end * -1
,case when c.tipo_mastro = '3EC' and b.tipoBU = 'CO' then s.ImportoMese else 0 end  * -1
,case when c.tipo_mastro = '4ER' and b.tipoBU = 'CO' then s.ImportoMese else 0 end  * -1 -- dopo
,case when c.tipo_mastro = '1PA' or c.tipo_mastro = '2PP' and b.tipoBU = 'CO' then s.ImportoMese else 0 end
,0
,case when c.tipo_mastro = '1PA' and b.tipoBU = 'BU' then s.ImportoMese else 0 end 
,case when c.tipo_mastro = '2PP' and b.tipoBU = 'BU' then s.ImportoMese else 0 end
,case when c.tipo_mastro = '3EC' and b.tipoBU = 'BU' then s.ImportoMese else 0 end * -1 -- dopo
,case when c.tipo_mastro = '4ER' and b.tipoBU = 'BU' then s.ImportoMese else 0 end
,(case when c.tipo_mastro = '2PP' and b.tipoBU = 'BU' then s.ImportoMese else 0 end *-1) +
  case when c.tipo_mastro = '1PA' and b.tipoBU = 'BU' then s.ImportoMese else 0 end
,0
,case when c.tipo_mastro = '1PA' and b.tipoBU = 'SF' then s.ImportoMese else 0 end 
,case when c.tipo_mastro = '2PP' and b.tipoBU = 'SF' then s.ImportoMese else 0 end * -1
,case when c.tipo_mastro = '3EC' and b.tipoBU = 'SF' then s.ImportoMese else 0 end * -1
,case when c.tipo_mastro = '4ER' and b.tipoBU = 'SF' then s.ImportoMese else 0 end
,case when c.tipo_mastro = '1PA' or c.tipo_mastro = '2PP' and b.tipoBU = 'SF' then s.ImportoMese else 0 end
,0

	from CtrlBudget_Analitica_ALL (@Anno,@codicepart,@codiceAzienda,@InvertiSegno)    b 
	left join conti c on b.id_conto = c.id_conto and  b.codice_template_fiscale = c.codice_template_fiscale 
				and  b.id_pdc = c.id_pdc and  b.codice_part = c.codice_part
	cross apply 
    CtrlBudget_Analitica_BUdivRighe (@Anno,b.data_comp_da,b.data_comp_a,
		b.Importo * case when sign(b.Importo)= sign(b.Importo_Periodo) then	1  else -1 end
	) s;


update @scc set 
importoCO_EM =  importoCO3EC + importoCO4ER,
importoBU_EM =  importoBU3EC + importoBU4ER,
importoSF_EM =  importoSF3EC + importoSF4ER,
importoCO =  importoCO3EC + importoCO4ER,
importoBU =  importoBU3EC + importoBU4ER,
delta = (importoCO3EC + importoCO4ER) - (importoBU3EC + importoBU4ER)


delete from @scc where importoCO_EM =0 and  importoBU_EM =0 and  importoSF_EM =0

INSERT INTO stampe_ctrlbudget_cal
           (codice_azienda           ,id_sbc           ,id_sb           ,tree_path           ,tipo_CtrlBudget
           ,codice_part           ,codice_template_fiscale           ,id_pdc           ,prog_riclass1           ,id_centro_riclass1
           ,prog_riclass2           ,id_centro_riclass2           ,id_evento           ,id_centro_attivita           ,id_centro_costo
           ,id_centro_gest           ,id_Sottoconto           ,id_Conto           ,id_Divisione           ,id_Esercizio_Budget
           ,anno           ,mese           ,data_Riferimento           ,segno           ,importo
           ,importoCO           ,importoBU           ,delta           ,tipo_mastro           ,importoCO1PA
           ,importoCO2PP           ,importoCO3EC           ,importoCO4ER           ,importoCO_PM           ,importoCO_EM
           ,importoBU1PA           ,importoBU2PP           ,importoBU3EC           ,importoBU4ER           ,importoBU_PM
           ,importoBU_EM           ,id_reg_analitica           ,documento           ,importoSF1PA           ,importoSF2PP
           ,importoSF3EC           ,importoSF4ER           ,importoSF_PM           ,importoSF_EM)
select
			codice_azienda           ,ROW_NUMBER() OVER (order by @nIdSb)            ,id_sb           ,tree_path           ,tipo_CtrlBudget
           ,codice_part           ,codice_template_fiscale           ,id_pdc           ,prog_riclass1           ,id_centro_riclass1
           ,prog_riclass2           ,id_centro_riclass2           ,id_evento           ,id_centro_attivita           ,id_centro_costo
           ,id_centro_gest           ,id_Sottoconto           ,id_Conto           ,id_Divisione           ,id_Esercizio_Budget
           ,anno           ,mese           ,data_Riferimento           ,segno           ,importo
           ,importoCO           ,importoBU           ,delta           ,tipo_mastro           ,importoCO1PA
           ,importoCO2PP           ,importoCO3EC           ,importoCO4ER           ,importoCO_PM           ,importoCO_EM
           ,importoBU1PA           ,importoBU2PP           ,importoBU3EC           ,importoBU4ER           ,importoBU_PM
           ,importoBU_EM           ,id_reg_analitica           ,documento           ,importoSF1PA           ,importoSF2PP
           ,importoSF3EC           ,importoSF4ER           ,importoSF_PM           ,importoSF_EM
		   from @scc

DECLARE @RC int 
EXECUTE @RC =  CtrlBudget_stampe_RIPA  @nIdSb  , @codiceAzienda




 -- @Inversione e' usato per invertire (quando vale 'S') il segno_contabile finale di tutti gli importi contabili (importo, importoGG e Importo_mese)
 -- rispetto alle regole con cui normalmente viene interpretato il segno contabile

END
;
GO
;


/*
 if (oRiga.getConto() == null && oRiga.getSottoconto() != null ){
            oRiga.setConto(oRiga.getSottoconto().getConto());
          }
          String cTipomastro = oRiga.getConto().getTipoMastro();

          oSCBC.setTipoMastro(cTipomastro);

          nImportoCO = Util.ZERO;
          nImportoBU = Util.ZERO;
          nImportoSF = Util.ZERO;
          nImpScad = oRiga.getImporto();
          nSegno = new BigDecimal(oRiga.getSegno()); // vale 1 o -1
          if (nSegno.equals(Util.ZERO)) {
            nSegno = Util.UNO;
          }
          nSegno = Util.coalesce(nSegno, Util.UNO);

          if (oRiga.getTipoCtrlBudget().equalsIgnoreCase("BU")) {
            nImportoBU = nImpScad; // .multiply(nSegno);
          }
          if (oRiga.getTipoCtrlBudget().equalsIgnoreCase("CO")) {
            nImportoCO = nImpScad; // .multiply(nSegno);
          }
          if (oRiga.getTipoCtrlBudget().equalsIgnoreCase("SF")) {
            nImportoSF = nImpScad; // .multiply(nSegno);
          }
          oSCBC.setImportoCO(nImportoCO);
          oSCBC.setImportoBU(nImportoBU);

          nImportoDelta = nImportoCO.subtract(nImportoBU);
          // IL BUDGET ARRIVA SEMPRE POSITIVO
          // IL CONSUNTIVO ARRIVA IN COSTI E IN PASSIVO GIA' COL SEGNO NEGATIVO
          // QUINDI, PER IL CONSUNTIVO IL MARGINE E' UNA SOMMA SEMPLICE
          // PER IL BUDGET, IL MARGINE Ã UNA SOTTRAZIONE

          switch (cTipomastro) {
            case "1PA":
              oSCBC.setImportoBU1PA(nImportoBU);
              oSCBC.setImportoCO1PA(nImportoCO);
              oSCBC.setImportoSF1PA(nImportoSF);
              oSCBC.setImportoBU_PM(nImportoBU);
              oSCBC.setImportoCO_PM(nImportoCO);
              oSCBC.setImportoSF_PM(nImportoSF);
              break;
            case "2PP":
              oSCBC.setImportoBU2PP(nImportoBU);
              oSCBC.setImportoCO2PP(nImportoCO.multiply(nMenoUno));
              oSCBC.setImportoSF2PP(nImportoSF.multiply(nMenoUno));
              oSCBC.setImportoBU_PM(nImportoBU.multiply(nMenoUno));
              oSCBC.setImportoCO_PM(nImportoCO);
              oSCBC.setImportoSF_PM(nImportoSF);
              break;
            case "3EC":
              oSCBC.setImportoBU3EC(nImportoBU);
              oSCBC.setImportoCO3EC(nImportoCO.multiply(nMenoUno));
              oSCBC.setImportoSF3EC(nImportoSF.multiply(nMenoUno));
              oSCBC.setImportoBU_EM(nImportoBU.multiply(nMenoUno));
              oSCBC.setImportoCO_EM(nImportoCO);
              oSCBC.setImportoSF_EM(nImportoSF);
              break;
            case "4ER":
              oSCBC.setImportoBU4ER(nImportoBU);
              oSCBC.setImportoCO4ER(nImportoCO);
              oSCBC.setImportoSF4ER(nImportoSF);
              oSCBC.setImportoBU_EM(nImportoBU);
              oSCBC.setImportoCO_EM(nImportoCO);
              oSCBC.setImportoSF_EM(nImportoSF);
              break;
            default:
              // code block
          }

          // nImportoDelta.subtract(nImportoBU);
          oSCBC.setDelta(nImportoDelta);





drop table ZZ_Stampe_CtrlBudget_Analitica;
go
;
select 
	id_reg_analitica, tree_path, id_sottoconto, tipoBU, codice_azienda, codice_part, codice_sede
  ,id_evento,prog_riclass1,id_centro_riclass1,prog_riclass2,id_centro_riclass2,id_centro_gest,id_centro_costo
  ,id_divisione,data_comp_a,data_comp_da,id_centro_attivita,id_pdc,importo,segno
  ,id_conto,codice_sottoconto,codice_template_fiscale,descrizione_riga_budget
  ,ImportoGG,Importo_Periodo,RN
	 ,s.anno, s.mese, s.DataEvento,s.ImportoMese
	 into ZZ_Stampe_CtrlBudget_Analitica
	from (select top 100000000000 * from  ZZ_CtrlBudget_Analitica_ALL)   b 
	cross apply 
    CtrlBudget_Analitica_BUdivRighe (2023,b.data_comp_da,b.data_comp_a,b.Importo) s

 

drop table zz_CtrlBudget_Analitica_ALL
select * into zz_CtrlBudget_Analitica_ALL from CtrlBudget_Analitica_ALL (2023,'71','G1000002','N')

drop table zz_CtrlBudget_Analitica_CO
select * into zz_CtrlBudget_Analitica_CO from CtrlBudget_Analitica_CO (2023,'71','G1000002','N')


select  top 10 * from zz_CtrlBudget_Analitica_CO
where data_comp_da = '2023-02-24 00:00:00.000' and tree_path = '130|130.09'
select  top 20 * from zz_CtrlBudget_Analitica_CO
where tipobu = 'CO'


select  top 10 * from zz_CtrlBudget_Analitica_ALL
where data_comp_da = '2023-02-24 00:00:00.000' and tree_path = '130|130.09'
select  top 20 * from zz_CtrlBudget_Analitica_ALL
where tipobu = 'CO'

select * from CtrlBudget_Analitica_BUdiv(2023,'2023-02-24','2023-02-24',-0.01)
select * from CtrlBudget_Analitica_BUdivRighe(2023,'2023-02-24','2023-02-24',-0.01)


DECLARE @RC int 
DECLARE @Anno varchar(4) = '2023'
DECLARE @CodicePart varchar(10) ='71'
DECLARE @CodiceAzienda varchar(10) = 'G1000002'
DECLARE @InvertiSegno char(1) ='N'
DECLARE @nIdEsercizio numeric(12,0)=2023
DECLARE @dDaData datetime =cast('2023-01-01' as datetime)
DECLARE @dAData datetime=cast('2023-12-31' as datetime)
DECLARE @nIdSb numeric(12,0) =22

-- TODO: impostare qui i valori dei parametri.

EXECUTE @RC = [dbo].[CtrlBudget_stampe_CAL] 
   @Anno
  ,@CodicePart
  ,@CodiceAzienda
  ,@InvertiSegno
  ,@nIdEsercizio
  ,@dDaData
  ,@dAData
  ,@nIdSb
GO
 

 --select * from stampe_ctrlbudget_cal c where c.codice_azienda = 'G1000002' and c.id_sb = 22
with AA as (
select tipo_mastro, tree_path , tipo_CtrlBudget, sum(importoCO_EM) as CO_EM , sum(importoBU_EM) as BU_EM , sum(importoSF_EM) as SF_EM from stampe_ctrlbudget_cal c where c.codice_azienda = 'G1000002' and c.id_sb = 2 group by tipo_mastro, tree_path , tipo_CtrlBudget 
), BB as (
select tipo_mastro, tree_path , tipo_CtrlBudget, sum(importoCO_EM) as CO_EM , sum(importoBU_EM) as BU_EM , sum(importoSF_EM) as SF_EM from stampe_ctrlbudget_cal c where c.codice_azienda = 'G1000002' and c.id_sb = 22 group by tipo_mastro, tree_path , tipo_CtrlBudget 
 )  
	select 
	AA.tipo_mastro
	,AA.tree_path
	,AA.tipo_CtrlBudget
	,AA.CO_EM as AA_CO_EM 
	,BB.CO_EM as BB_CO_EM 
	,AA.BU_EM as AA_BU_EM 
	,BB.BU_EM as BB_BU_EM 
	,AA.SF_EM as AA_SF_EM 
	,BB.SF_EM as BB_SF_EM 
	from AA left join BB on AA.tipo_mastro= BB.tipo_mastro and AA.tree_path= BB.tree_path and AA.tipo_CtrlBudget= BB.tipo_CtrlBudget
order by 1,3,2 

--3ec BU negativo
--4er co negativo







 --select top 10 * from stampe_ctrlbudget_cal c where c.codice_azienda = 'G1000002' and c.id_sb = 22
with AA as (
select max(data_riferimento) as data_riferimento,  sum(isnull(importoCO_EM,0) + isnull(importoBU_EM,0) +isnull(importoSF_EM,0)) as imp , tipo_mastro, tree_path , tipo_CtrlBudget, sum(importoCO_EM) as CO_EM , sum(importoBU_EM) as BU_EM , sum(importoSF_EM) as SF_EM from stampe_ctrlbudget_cal c where c.codice_azienda = 'G1000002' and c.id_sb = 2 group by tipo_mastro, tree_path , tipo_CtrlBudget , isnull(importoCO_EM,0) + isnull(importoBU_EM,0) +isnull(importoSF_EM,0)
), BB as (
select  max(data_riferimento) as data_riferimento, sum(isnull(importoCO_EM,0) + isnull(importoBU_EM,0) +isnull(importoSF_EM,0)) as imp, tipo_mastro, tree_path , tipo_CtrlBudget, sum(importoCO_EM) as CO_EM , sum(importoBU_EM) as BU_EM , sum(importoSF_EM) as SF_EM from stampe_ctrlbudget_cal c where c.codice_azienda = 'G1000002' and c.id_sb = 22 group by tipo_mastro, tree_path , tipo_CtrlBudget ,isnull(importoCO_EM,0) + isnull(importoBU_EM,0) +isnull(importoSF_EM,0)
 ) , CC as ( 
	select 
	AA.tipo_mastro	,AA.tree_path	,AA.tipo_CtrlBudget	, AA.imp, data_riferimento
	,AA.CO_EM as AA_CO_EM 	,AA.CO_EM *0 as BB_CO_EM 
	,AA.BU_EM as AA_BU_EM 	,AA.BU_EM *0 as BB_BU_EM 
	,AA.SF_EM as AA_SF_EM 	,AA.SF_EM *0 as BB_SF_EM 
	from AA
	union all 
	select 
	 BB.tipo_mastro	,BB.tree_path	,BB.tipo_CtrlBudget	,BB.imp,data_riferimento
	,BB.CO_EM *0 as AA_CO_EM 	,BB.CO_EM as BB_CO_EM 
	,BB.BU_EM  *0 as AA_BU_EM 	,BB.BU_EM as BB_BU_EM 
	,BB.SF_EM *0 as AA_SF_EM 	,BB.SF_EM as BB_SF_EM 
	from BB
	)
	select 
	CC.tipo_mastro	,CC.tree_path	,CC.tipo_CtrlBudget	,CC.imp, max(data_riferimento) as data_riferimento
	,sum( AA_CO_EM ) as AA_CO_EM	,sum( BB_CO_EM ) as BB_CO_EM
	,sum( AA_BU_EM ) as AA_BU_EM	,sum( BB_BU_EM ) as BB_BU_EM
	,sum( AA_SF_EM ) as AA_SF_EM	,sum( BB_SF_EM ) as BB_SF_EM
	from CC 
	where tipo_CtrlBudget <>'BU' and imp<>0
	group by 	
	CC.tipo_mastro	,CC.tree_path	,CC.tipo_CtrlBudget	,CC.imp
	having  sum( AA_CO_EM )<>sum( BB_CO_EM ) or sum( AA_SF_EM ) <> sum( BB_SF_EM ) 
order by 1,3,2,5, abs(imp)





 select top 10 * from stampe_ctrlbudget_cal c where c.codice_azienda = 'G1000002' and c.id_sb = 22 
 and data_riferimento = '2023-02-24 00:00:00.000' and tree_path = '130|130.09'

 select top 10 * from stampe_ctrlbudget_cal c where c.codice_azienda = 'G1000002' and c.id_sb = 22 and
 tipo_mastro ='3EC' 

 */
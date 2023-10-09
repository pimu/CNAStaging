USE [PandoraProd10]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_BUdiv]    Script Date: 17/02/2023 07:54:22 ******/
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

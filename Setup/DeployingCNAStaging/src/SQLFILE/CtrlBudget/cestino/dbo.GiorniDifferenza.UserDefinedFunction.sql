USE [PandoraProd10]
GO
/****** Object:  UserDefinedFunction [dbo].[GiorniDifferenza]    Script Date: 17/02/2023 07:54:22 ******/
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

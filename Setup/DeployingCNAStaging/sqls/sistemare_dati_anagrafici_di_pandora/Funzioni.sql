USE [PandoraAlfa10_Agnese]
GO

/****** Object:  UserDefinedFunction [dbo].[ToOID]    Script Date: 5/25/2020 9:40:22 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO





---- from
---- @codice_part ,@id_anagrafica numeric(12,0))
---- to
---- @OID int
---- e ritorno...
 
CREATE  FUNCTION [dbo].[ToOID](@codice_part varchar(20),@id_anagrafica numeric(12,0))
returns  int
as
begin
return (cast(@codice_part as int)*1000000 + cast(@id_anagrafica as int))
end
GO


CREATE  FUNCTION [dbo].[FromOIDToid_anagrafica](@OID int)
returns  numeric(12,0)
as begin
	return cast(@OID%1000000 as numeric(12,0)) 
end
GO

CREATE  FUNCTION [dbo].[FromOIDTocodice_part](@OID int)
returns  varchar(20)
as begin
	return cast(@OID/1000000 as varchar(20)) 
end
GO

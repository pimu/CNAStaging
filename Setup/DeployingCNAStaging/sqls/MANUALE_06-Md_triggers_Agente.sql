
USE [{MD.dbname}]
GO

--ParlaConMDSixtema

-- drop function Get_SeAgentPWCLIENT
CREATE  FUNCTION [dbo].Get_SeAgentPWClient (@agente varchar(64))  returns int
as   
begin 
  /*
  STAGINGMD DOPO ACQUISIZIONE DA MD: se AGENT è PWCLIENT mando la persona. se no nulla
  PANDORA: se esiste la persona la aggiorno, se non esiste la persona non la inserisco. mette agent PIPPO
  STAGING4PANDORA DOPO ACQUISIZIONE DA MD: se AGENT non è PIPPO mando la persona. se lo è nulla
  */
  declare @AgenteControllo varchar(32) ='ParlaConMDSixtema' 
  declare @AgenteControlloPec varchar(32) ='Clonatore' 
  declare @rv int =0

  if (@agente = @AgenteControllo or @agente = @AgenteControlloPec ) begin 
    set @rv=1;
  end;

  return  @rv 
end
go

ALTER TABLE dbo.[ops_log_all] ADD agente varchar(64)
GO

------------ attenzione alle modifiche per province 60,62,81 Ancona, Pesaro, la spezia

-- persona, dati_indirizzo e pec da trattare
 
  
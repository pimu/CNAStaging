

INSERT INTO CONFIGURAZIONI(CHIAVE, NOME, DESCRIZIONE, CHIAVE_PADRE, VALORE_INIZIALE)
VALUES ('anagrafiche.gestoreAnagrafico.tappoPandora2Md', 'tappoPandora2Md', 'data limite del gestore anagrafico. tutte le aziende con data cessazione servizi fino a questa data NON verranno allineate. i record STORICIZZATI su MD con data inserimento fino a questa data non verranno eliminati.  ###### inserire data in forma AAAA-MM-GG come variabile di server o di partizione', 'anagrafiche.gestoreAnagrafico', '2099-12-31')
;
INSERT INTO CONFIGURAZIONI_VALORI_PART(CHIAVE, CODICE_PART, VALORE)
SELECT distinct 'anagrafiche.gestoreAnagrafico.tappoPandora2Md', codice_part, '2099-12-31' FROM partizioni  where codice_part <> 'BASE'
;
 
/****** Object:  UserDefinedFunction [dbo].[Get_SeHaServizio]    Script Date: 28/10/2021 10:20:11 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


ALTER  FUNCTION [dbo].[Get_SeHaServizio](@codice_part varchar(20),@id_anagrafica numeric(12,0))  returns int
as   
begin 
	declare @rv int =0;
	declare @conta bigint =0 ;
	declare @dDataCess datetime, @dDataTappo datetime;

	select  @dDataCess = v.data_cessazione_servizi from anagrafiche_id i inner join anagrafiche_vr v 
    on i.codice_part = v.codice_part and i.id_anagrafica = v.id_anagrafica and i.prog_vr_corr = v.prog_vr
	where i.codice_part = @codice_part and i.id_anagrafica = @id_anagrafica;

	select @dDataTappo= cast(valore as datetime) from CONFIGURAZIONI_VALORI_PART where codice_part = @codice_part and chiave = 'anagrafiche.gestoreAnagrafico.tappoPandora2Md' and valore<>'';
	if (@dDataTappo is null) begin 
		select @dDataTappo= cast(VALORE_INIZIALE as datetime)   from CONFIGURAZIONI where  chiave = 'anagrafiche.gestoreAnagrafico.tappoPandora2Md' and VALORE_INIZIALE<>'' ;
	end
	
    if ((@dDataTappo is null) or (@dDataCess is null) or (@dDataTappo > @dDataCess ) ) begin 
		
		select @conta= count(*) from  servizi_comprati sc 
		join servizi_offerti so on so.codice_part=sc.codice_part and so.id_servizio_off=sc.id_servizio_off 
		join servizi s on s.codice_part=sc.codice_part and s.id_servizio=so.id_servizio and sc.id_servizio=s.id_servizio 
		where @codice_part=sc.codice_part and @id_anagrafica=sc.id_cliente and so.id_md is not null
   
		if (@conta > 0 )  begin
			set @rv=1;
		end 

		else begin
			SELECT @conta= count(*) 
			from anagrafiche_id ai join aziende a on ai.codice = a.codice_azienda  
			where @codice_part=ai.codice_part and @id_anagrafica=ai.id_anagrafica;

			if (@conta > 0 )  begin
				set @rv=1;
			end;
		end;

	end;

	return  @rv 
end



GO





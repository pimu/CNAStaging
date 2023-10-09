USE [PandoraProd10]
GO
/****** Object:  UserDefinedFunction [dbo].[SplitCerca]    Script Date: 17/02/2023 07:54:22 ******/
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

USE [PandoraProd10]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_CO]    Script Date: 17/02/2023 07:54:22 ******/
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

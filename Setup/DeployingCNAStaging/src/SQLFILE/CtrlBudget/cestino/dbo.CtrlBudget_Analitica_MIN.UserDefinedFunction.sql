USE [PandoraProd10]
GO
/****** Object:  UserDefinedFunction [dbo].[CtrlBudget_Analitica_MIN]    Script Date: 17/02/2023 07:54:22 ******/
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

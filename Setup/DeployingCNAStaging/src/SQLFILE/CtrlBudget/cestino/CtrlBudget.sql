
use pandoraprod74
go


INSERT INTO CONFIGURAZIONI(CHIAVE, NOME, DESCRIZIONE, CHIAVE_PADRE, VALORE_INIZIALE)
VALUES ('anagrafiche.gestoreAnagrafico.updPecContattoDefault', 'updPecContattoDefault', 'Aggiorna contatto di default assieme alla Pec durante un allineamento da MD ##### S:Aggiorna Sempre | N:Non Aggiornare | U:Riempi se vuoto',
 'anagrafiche.gestoreAnagrafico', 'U')
;
INSERT INTO CONFIGURAZIONI_VALORI_PART(CHIAVE, CODICE_PART, VALORE)
SELECT distinct 'anagrafiche.gestoreAnagrafico.updPecContattoDefault', codice_part, 'U' FROM partizioni  where codice_part <> 'BASE'
;
  
CREATE INDEX url_chiave_view_name ON url(chiave, view_name)
;

 go
 
drop  FUNCTION  dbo.GiorniDifferenza
go

create FUNCTION  dbo.GiorniDifferenza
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

drop  FUNCTION  dbo.CtrlBudget_Confronto
go
create FUNCTION dbo.CtrlBudget_Confronto (@IdSB as int, @CodiceAzienda as varchar(10))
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

insert into job (job_id,executor_name,description,active) select max(job_id) +1 
  ,'JobAggiornaCodiceSegmento'    
 ,'Job che aggiorna codice segmento su servizi comprati'    
 ,1
  from job 
 
go



 

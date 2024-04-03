DROP FUNCTION ratei_risconti_xt;

CREATE OR REPLACE FUNCTION ratei_risconti_xt(
  _codice_azienda VARCHAR(20),
  _id_divisione numeric(12, 0),
  _id_esercizio numeric(12, 0),
  _tipo_effettivo varchar(20),
  _tipo char(1),
  _config char(1),
  _sede varchar(20),
  _filtroTd text,
  _ord varchar(20)) RETURNS TABLE(
  codice_azienda character varying(30),
  id_ratei_risconti numeric(12,0),
  id_documento numeric(12,0),
  data_comp_da date,
  data_comp_a date,
  importo numeric(16,2),
  tipo character varying(10),
  id_competenza numeric(12,0),
  id_esercizio numeric(4,0),
  giorni numeric(4,0),
  codice_template_fiscale character varying(20),
  id_pdc numeric(12,0),
  id_divisione numeric(12,0),
  importo_rr numeric(16,2),
  codice_part character varying(20)) AS $$
BEGIN
CREATE TEMP TABLE "#RATEI_RISCONTI" as
WITH rr1 AS (SELECT rrc.codice_azienda, rrc.id_ratei_risconti, rrc.id_documento, rrc.data_comp_da, rrc.data_comp_a,
               rrc.importo, rrc.tipo, rrc.id_competenza, rrc.id_esercizio, rrc.giorni, rrc.codice_template_fiscale,
               rrc.id_pdc, rrc.id_divisione, rrc.importo_rr, rrc.codice_part
             FROM ratei_risconti rrc
             join competenze c
               ON c.codice_azienda = rrc.codice_azienda
               AND c.id_competenza = rrc.id_competenza
             JOIN sottoconti so
               ON so.codice_part = c.codice_part
               and so.codice_template_fiscale = c.codice_template_fiscale
               and so.id_pdc = c.id_pdc
               and so.id_sottoconto = c.id_sottoconto_cr
             join conti co
               ON co.codice_part = so.codice_part
               and co.codice_template_fiscale = so.codice_template_fiscale
               and co.id_pdc = so.id_pdc
               and co.id_conto = so.id_conto
             join documenti d
               on d.codice_azienda = c.codice_azienda
               and d.id_documento = c.id_documento
             join (select rr.codice_azienda, rr.id_documento, MIN(rr.id_esercizio) as eser
                 from ratei_risconti rr
                 group by rr.codice_azienda, rr.id_documento
               ) rrm
               on d.codice_azienda = rrm.codice_azienda
               AND d.id_documento = rrm.id_documento
             join tipi_doc td
               on td.codice_tipo_doc = d.codice_tipo_doc
             join tipi_doc_az tda
               on tda.codice_azienda = d.codice_azienda
               and tda.codice_tipo_doc = d.codice_tipo_doc
               and tda.codice_tipo_doc_az = d.codice_tipo_doc_az
             WHERE rrc.codice_azienda = _codice_azienda
               and rrc.id_divisione = _id_divisione
               and (    rrc.id_esercizio = _id_esercizio
                    or (    d.id_esercizio_reg =_id_esercizio
                        and rrc.id_esercizio > _id_esercizio
                        and rrm.eser=rrc.id_esercizio
                       )
                   )
               and d.stato = 'C'
               and (LENGTH(COALESCE(_filtroTd, '')) = 0
                    OR POSITION(d.codice_tipo_doc_az IN _filtroTd) > 0
                   )
               and ((    _tipo_effettivo in ('RIAT','RIPA')
                     and _tipo = 'A'
                     and d.id_esercizio_reg < _id_esercizio
                    )
                    or (   _tipo_effettivo not in ('RIAT','RIPA')
                        or _tipo<>'A'
                       )
                   )
               and rrc.tipo in ('RAAT', 'RAPA', 'RIAT', 'RIPA')
               and (    POSITION(CASE when d.codice_tipo_doc = 'ACQ'
                                      then case when td.segno = tda.segno
                                                then 'FR'
                                                else 'NR'
                                           end
                                      else case when td.segno = tda.segno
                                                then 'FE'
                                                else 'NE'
                                           end
                                 end IN _tipo_effettivo
                                ) > 0
                    AND c.flag_rr = '0'
                     OR POSITION(rrc.tipo IN _tipo_effettivo) > 0
                    AND c.flag_rr = '1'
                   )
               and co.tipo_mastro NOT LIKE '_PA'
               and co.tipo_mastro NOT LIKE '_PP'
               and (_sede is null or d.codice_sede=_sede)
               and not EXISTS(SELECT 'X'
                              FROM RATEI_RISCONTI_RETTIFICHE A1
                              WHERE a1.CODICE_AZIENDA = rrc.CODICE_AZIENDA
                                AND A1.ID_RATEI_RISCONTI = rrc.ID_RATEI_RISCONTI
                                AND A1.TIPO = _tipo
                             )
             )
   , rr2 AS (
SELECT rrc.codice_azienda, rrc.id_documento, rrc.id_competenza, SUM(rrc.importo) AS importo
FROM ratei_risconti rrc
JOIN rr1 rt
ON rrc.codice_azienda = rt.codice_azienda
and rrc.id_documento = rt.id_documento
AND rrc.id_competenza = rt.id_competenza
AND rrc.tipo = rt.tipo
WHERE rrc.codice_azienda = _codice_azienda
and (rrc.id_esercizio > rt.id_esercizio OR rrc.id_esercizio IS NULL)
AND rrc.tipo IN ('RIAT', 'RIPA')
GROUP BY rrc.codice_azienda, rrc.id_documento, rrc.id_competenza
)SELECT rrc.codice_azienda, rrc.id_ratei_risconti, rrc.id_documento, rrc.data_comp_da, rrc.data_comp_a,
  rrc.importo, rrc.tipo, rrc.id_competenza, rrc.id_esercizio, rrc.giorni, rrc.codice_template_fiscale,
  rrc.id_pdc, rrc.id_divisione, rrc.importo_rr, rrc.codice_part
FROM ratei_risconti rrc
join competenze c
  ON c.codice_azienda = rrc.codice_azienda
  AND c.id_competenza = rrc.id_competenza
JOIN sottoconti so
  ON so.codice_part = c.codice_part
  and so.codice_template_fiscale = c.codice_template_fiscale
  and so.id_pdc = c.id_pdc
  and so.id_sottoconto = c.id_sottoconto_cr
join conti co
  ON co.codice_part = so.codice_part
  and co.codice_template_fiscale = so.codice_template_fiscale
  and co.id_pdc = so.id_pdc
  and co.id_conto = so.id_conto  
join documenti d
  on d.codice_azienda = c.codice_azienda
  and d.id_documento = c.id_documento
join (select rr.codice_azienda, rr.id_documento, MIN(rr.id_esercizio) as eser 
    from ratei_risconti rr
    group by rr.codice_azienda, rr.id_documento
  ) rrm 
  on d.codice_azienda = rrm.codice_azienda
  AND d.id_documento = rrm.id_documento  
join tipi_doc td 
  on td.codice_tipo_doc = d.codice_tipo_doc
join tipi_doc_az tda
  on tda.codice_azienda = d.codice_azienda
  and tda.codice_tipo_doc = d.codice_tipo_doc
  and tda.codice_tipo_doc_az = d.codice_tipo_doc_az  
WHERE rrc.codice_azienda = _codice_azienda 
and rrc.id_divisione = _id_divisione      
and (rrc.id_esercizio = _id_esercizio
  or (d.id_esercizio_reg =_id_esercizio and rrc.id_esercizio > _id_esercizio and rrm.eser=rrc.id_esercizio)
)
and d.stato = 'C'
and (LENGTH(COALESCE(_filtroTd, '')) = 0 OR POSITION(d.codice_tipo_doc_az IN _filtroTd) > 0) 
and (
  (_tipo_effettivo in ('RIAT','RIPA') and _tipo='A' and d.id_esercizio_reg < _id_esercizio)
  or
  (_tipo_effettivo not in ('RIAT','RIPA') or _tipo<>'A')
)
and rrc.tipo in  ('RAAT', 'RAPA', 'RIAT', 'RIPA')
and 
(POSITION(CASE 
  when d.codice_tipo_doc = 'ACQ'
    then case 
      when td.segno = tda.segno
        then 'FR'
        else 'NR'
      end
    else case 
      when td.segno = tda.segno

SELECT rr1.codice_azienda, rr1.id_ratei_risconti, rr1.id_documento, rr1.data_comp_da, rr1.data_comp_a,
  rr1.importo + COALESCE(rr2.importo, 0) as importo, rr1.tipo, rr1.id_competenza, rr1.id_esercizio, rr1.giorni, rr1.codice_template_fiscale,
  rr1.id_pdc, rr1.id_divisione, rr1.importo_rr, rr1.codice_part
FROM rr1
LEFT JOIN rr2
ON rr1.codice_azienda = rr2.codice_azienda
and rr2.id_documento = rr1.id_documento
AND rr2.id_competenza = rr1.id_competenza
;
IF _ord = 'DOCUMENTO' THEN
  RETURN QUERY EXECUTE 'SELECT codice_azienda, id_ratei_risconti, id_documento, data_comp_da, data_comp_a,
  importo, tipo, id_competenza, id_esercizio, giorni, codice_template_fiscale,
  id_pdc, id_divisione, importo_rr, codice_part 
  FROM "#RATEI_RISCONTI"
  ORDER BY id_documento';
ELSE
  RETURN QUERY EXECUTE 'SELECT codice_azienda, id_ratei_risconti, id_documento, data_comp_da, data_comp_a,
  importo, tipo, id_competenza, id_esercizio, giorni, codice_template_fiscale,
  id_pdc, id_divisione, importo_rr, codice_part 
  FROM "#RATEI_RISCONTI" rr
  JOIN righe_documento rd
    ON rd.codice_azienda = rr.codice_azienda
    AND rd.id_documento = rr.id_documento
    AND rd.id_competenza = rr.id_competenza
  JOIN LATERAL (
    SELECT a.*
    FROM reg_analitica a
    WHERE a.codice_azienda = rd.codice_azienda
    AND a.id_documento = rd.id_documento
    AND a.id_riga_documento = rd.id_riga_documento
    ORDER BY id_reg_analitica
    LIMIT 1
  ) as an  
  ON TRUE
  ORDER BY an.id_centro_attivita, an.id_centro_gest, an.id_centro_costo,
    an.id_evento, an.id_centro_riclass1, an.id_centro_riclass2';
END IF;
END
$$
  LANGUAGE plpgsql VOLATILE
;

--SELECT * FROM ratei_risconti_xt('S0005ZERO', 1, 2018, 'FE', 'C', '0')
--SELECT * FROM ratei_risconti_xt('S0025MT', 2, 2019, 'RIAT', 'A', '0')
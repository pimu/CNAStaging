USE [PandoraProd10]
GO
/****** Object:  View [dbo].[albero_conti]    Script Date: 16/02/2023 18:59:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE vIEW [dbo].[albero_conti]      AS 
  
with TT as (
select 
c1.id_pdc
,c1.codice_template_fiscale
,c1.codice_part
,c1.id_conto as c1_id
,c2.id_conto as c2_id
,c3.id_conto as c3_id
,c4.id_conto as c4_id
,c5.id_conto as c5_id
from dbo.conti c1 
left join dbo.conti c2 on c2.id_conto_parent = c1.id_conto and c2.id_pdc = c1.id_pdc and c2.codice_template_fiscale = c1.codice_template_fiscale and c2.codice_part = c1.codice_part
left join dbo.conti c3 on c3.id_conto_parent = c2.id_conto and c3.id_pdc = c2.id_pdc and c3.codice_template_fiscale = c2.codice_template_fiscale and c3.codice_part = c2.codice_part
left join dbo.conti c4 on c4.id_conto_parent = c3.id_conto and c4.id_pdc = c3.id_pdc and c4.codice_template_fiscale = c3.codice_template_fiscale and c4.codice_part = c3.codice_part
left join dbo.conti c5 on c5.id_conto_parent = c4.id_conto and c5.id_pdc = c4.id_pdc and c5.codice_template_fiscale = c4.codice_template_fiscale and c5.codice_part = c4.codice_part
where  c1.id_conto_parent is null
)
select TT.id_pdc,c5_id as id ,5 as liv, codice_template_fiscale,codice_part, c1_id, c2_id, c3_id, c4_id, c5_id
from TT where c5_id is not null
union
select TT.id_pdc,c4_id as id ,4 as liv, codice_template_fiscale,codice_part, c1_id, c2_id, c3_id, c4_id, null 
from TT where c4_id is not null
union
select TT.id_pdc,c3_id as id ,3 as liv, codice_template_fiscale,codice_part , c1_id , c2_id , c3_id ,null ,null 
from TT where c3_id is not null
union
select TT.id_pdc,c2_id as id ,2 as liv, codice_template_fiscale,codice_part , c1_id , c2_id , null ,null ,null 
from TT  where c2_id is not null
union
select TT.id_pdc,c1_id as id ,1 as liv, codice_template_fiscale,codice_part , c1_id , null , null ,null ,null
from TT  where c1_id is not null;

;
GO

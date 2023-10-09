USE [PandoraProd10]
GO
/****** Object:  View [dbo].[albero_centri_gestionali]    Script Date: 16/02/2023 18:59:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE  VIEW [dbo].[albero_centri_gestionali]  AS 
-- select * from centri_attivita --centri_costo--centri_gestionali;
	
with TT as (
select 
c1.codice_part
,c1.id_centro_gest as c1_id
,c2.id_centro_gest as c2_id
,c3.id_centro_gest as c3_id
,c4.id_centro_gest as c4_id
,c5.id_centro_gest as c5_id
from dbo.centri_gestionali c1 
left join dbo.centri_gestionali c2 on c2.id_centro_gest_parent = c1.id_centro_gest and c2.codice_part = c1.codice_part
left join dbo.centri_gestionali c3 on c3.id_centro_gest_parent = c2.id_centro_gest and c3.codice_part = c2.codice_part
left join dbo.centri_gestionali c4 on c4.id_centro_gest_parent = c3.id_centro_gest and c4.codice_part = c3.codice_part
left join dbo.centri_gestionali c5 on c5.id_centro_gest_parent = c4.id_centro_gest and c5.codice_part = c4.codice_part
where c1.id_centro_gest_parent is null
)
select TT.codice_part,c5_id as id ,5 as liv
, c1_id
, c2_id
, c3_id
, c4_id
, c5_id
from TT where c5_id is not null
union
select TT.codice_part,c4_id as id ,4 as liv
, c1_id
, c2_id
, c3_id
, c4_id
,null as c5_id
from TT where c4_id is not null
union
select TT.codice_part,c3_id as id ,3 as liv
, c1_id
, c2_id
, c3_id
,null as c4_id
,null as c5_id
from TT where c3_id is not null
union
select TT.codice_part,c2_id as id ,2 as liv
, c1_id
, c2_id
,null as c3_id
,null as c4_id
,null as c5_id
from TT  where c2_id is not null
union
select TT.codice_part,c1_id as id ,1 as liv
, c1_id
,null as c2_id
,null as c3_id
,null as c4_id
,null as c5_id
from TT  where c1_id is not null;

GO

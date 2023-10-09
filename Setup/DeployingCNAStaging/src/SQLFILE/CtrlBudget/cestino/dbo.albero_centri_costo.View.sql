USE [PandoraProd10]
GO
/****** Object:  View [dbo].[albero_centri_costo]    Script Date: 16/02/2023 18:59:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

 
CREATE  VIEW [dbo].[albero_centri_costo]   AS 

select c1.codice_azienda, c5.id_centro_costo as id ,5 as liv
, c1.id_centro_costo as c1_id
, c2.id_centro_costo as c2_id 
, c3.id_centro_costo as c3_id 
, c4.id_centro_costo as c4_id 
, c5.id_centro_costo as c5_id 
from dbo.centri_costo c1 
left join  dbo.centri_costo c2 on c2.id_centro_costo_parent = c1.id_centro_costo and c2.codice_azienda = c1.codice_azienda
left join  dbo.centri_costo c3 on c3.id_centro_costo_parent = c2.id_centro_costo and c3.codice_azienda = c2.codice_azienda
left join  dbo.centri_costo c4 on c4.id_centro_costo_parent = c3.id_centro_costo and c4.codice_azienda = c3.codice_azienda
left join  dbo.centri_costo c5 on c5.id_centro_costo_parent = c4.id_centro_costo and c5.codice_azienda = c4.codice_azienda
where c1.id_centro_costo_parent is null and c5.id_centro_costo is not null
union all
select c1.codice_azienda, c4.id_centro_costo as id ,4 as liv
, c1.id_centro_costo as c1_id
, c2.id_centro_costo as c2_id 
, c3.id_centro_costo as c3_id 
, c4.id_centro_costo as c4_id 
, null
from dbo.centri_costo c1 
left join  dbo.centri_costo c2 on c2.id_centro_costo_parent = c1.id_centro_costo and c2.codice_azienda = c1.codice_azienda
left join  dbo.centri_costo c3 on c3.id_centro_costo_parent = c2.id_centro_costo and c3.codice_azienda = c2.codice_azienda
left join  dbo.centri_costo c4 on c4.id_centro_costo_parent = c3.id_centro_costo and c4.codice_azienda = c3.codice_azienda
where c1.id_centro_costo_parent is null and c4.id_centro_costo is not null
union all
select c1.codice_azienda, c3.id_centro_costo as id ,3 as liv
, c1.id_centro_costo as c1_id
, c2.id_centro_costo as c2_id 
, c3.id_centro_costo as c3_id 
, null
, null
from dbo.centri_costo c1 
left join  dbo.centri_costo c2 on c2.id_centro_costo_parent = c1.id_centro_costo and c2.codice_azienda = c1.codice_azienda
left join  dbo.centri_costo c3 on c3.id_centro_costo_parent = c2.id_centro_costo and c3.codice_azienda = c2.codice_azienda
where c1.id_centro_costo_parent is null and c3.id_centro_costo is not null
union  all
select c1.codice_azienda, c2.id_centro_costo as id ,2 as liv
, c1.id_centro_costo as c1_id
, c2.id_centro_costo as c2_id 
, null
, null
, null
from dbo.centri_costo c1 
left join  dbo.centri_costo c2 on c2.id_centro_costo_parent = c1.id_centro_costo and c2.codice_azienda = c1.codice_azienda
where c1.id_centro_costo_parent is null and c2.id_centro_costo is not null
union all
select c1.codice_azienda, c1.id_centro_costo as id ,1 as liv
, c1.id_centro_costo as c1_id
, null
, null
, null
, null
from dbo.centri_costo c1 
where c1.id_centro_costo_parent is null and c1.id_centro_costo is not null
;
GO

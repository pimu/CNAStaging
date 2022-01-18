 select s.* from ente e join sede s on s.ente = e.oid where cod='G1013733';


  select s.COD_INSED,  ss.* from ente e join sede s on s.ente = e.oid 
  join sede_sto ss on ss.REFOID = s.oid
  where cod='G1013733' order by 1,2



  delete  from sede   where oid in (
   select s.oid from ente e join sede s on s.ente = e.oid where cod='G1013733' and s.COD_INSED = 2
  )

    delete  from sede_sto   where oid in (
    select  ss.oid from ente e join sede s on s.ente = e.oid 
  join sede_sto ss on ss.REFOID = s.oid
  where cod='G1013733'  
  )
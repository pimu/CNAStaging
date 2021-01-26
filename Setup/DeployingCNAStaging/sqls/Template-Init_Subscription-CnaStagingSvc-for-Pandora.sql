use {Pandora.dbname}

select * from {observed.sqlschema}.subscription

--if (not(exists(select * from subscription where name=('Staging'+substring(db_name(),4,4)))))
if (not(exists(select * from {observed.sqlschema}.subscription where name=('{Pandora.opslogservice}'))))
insert into {observed.sqlschema}.subscription (
name,description,batch_size,subs_log_last_oid,ops_log_last_oid,ops_log_sent_oid,is_ops_log_all
) 

select '{Pandora.opslogservice}','CNAStaging su {Pandora.host} (PagheMd,Pandora, ...)',1,0,
cast((select MAX(oid) from {observed.sqlschema}.ops_log_all) as varchar(12)),0,1 

select * from {observed.sqlschema}.subscription

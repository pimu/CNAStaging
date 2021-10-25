use PandoraProd44_GA

select * from obs.subscription

--if (not(exists(select * from subscription where name=('Staging'+substring(db_name(),4,4)))))
if (not(exists(select * from obs.subscription where name=('StagingPanTP44_GA'))))
insert into obs.subscription (
name,description,batch_size,subs_log_last_oid,ops_log_last_oid,ops_log_sent_oid,is_ops_log_all
) 
select 'StagingPanTP44_GA','CNAStaging su \\broker2 (PagheMd,Pandora, ...)',1,0,
cast((select MAX(oid) from obs.ops_log_all) as varchar(12)),0,1 

select * from obs.subscription

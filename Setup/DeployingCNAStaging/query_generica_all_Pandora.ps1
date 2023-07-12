#
# se lo script da errore. L'esecuzione di script è disattivata
# Get-ExecutionPolicy 
#  se rende Restricted eseguire
# Set-ExecutionPolicy Unrestricted
#
# Loop sui Database Pandora delle provincie elencate in $array 
# Import-Module 'C:\Program Files (x86)\Microsoft SQL Server\120\Tools\PowerShell\Modules\SQLPS' -DisableNameChecking
#
# &"C:\Users\atozzi\OneDrive - InfoCert Spa\PwShell\query_generica_all_Pandora.ps1" |ConvertTo-Csv|Out-File DatiPandora.csv

#$arrayA = @("Prod")
$arrayA = @("Alfa") 

#$arrayP = @("44")#,"60","CF"

# NOGA ALFA
#$arrayP = @( "26", "40", "46", "55","56","60","61","62","IN","CF","CF2","SX","BN","NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")
#  GA ALFA
#$arrayP = @( "04","10","12","21" ,"31","33" ,"41","42" ,"43","44","45","47","48","49","51","52","71","72","74","78","79","80","81","89","92")

# NOGA PROD
#$arrayP = @( "21","26", "40", "46", "55","56","60","61","62","IN","CF","CF2","SX","BN","NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")
#  GA PROD
#$arrayP = @("04","10","12",       "31","33" ,"41","42" ,"43","44","45","47","48","49","51","52","71","72","74","78","79","80","81","89","92")

### Nebula
#$arrayP = @("NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")
### Pandora



#da cavani
#  TUTTI
#$arrayP = @("04","10","12","21","26","31","33","40","41","42","43","44","45","46","47","48","49","51","52","55","56","60","61","62","71","72","74","78","79","80","81","89","92","IN","CF","CF2","CF3","SX","BN","NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")

#  NO GA
#$arrayP = @("21","26","40","46","55","56","60","61","62","IN","CF","CF2","CF3","SX","BN","NebAn","NebCosmos","NebLi","NebMo","NebPc","Ottima","PiGreco")

#  GA ALFA
$arrayP = @("04","10","12","31","33","41","42","43","44","45","47","48","49","51","52","71","72","74","78","79","80","81","89","92")

#  GA PROD
#$arrayP = @("04","10","12","31","33","41","42","43","44","45","47","48","49","51","52","71","72","74","78","79","80","81","89","92")




$arrayA |ForEach-Object {
    $ambi = $_
    $arrayP |ForEach-Object {
        $pro = $_
        $amb = $ambi
        if ($_ -Like "Neb*" -and $amb -eq "Prod") 
        {
            $amb = ""
        } 
        # Invoke-Sqlcmd -Encrypt Optional funziona solo per il modulo SqlServer 22.0 +  prima non ci vuole

        Invoke-Sqlcmd -Encrypt Optional -Database pandora$amb$pro -ServerInstance siaerdbpand -HostName siaerdbpand -Query "


 
 
       
        
        
        ALTER PROCEDURE [dbo].[PRE_RICONCILIAZIONE_rkn] (@ol_codicePart VARCHAR(20), @ol_idAnagrafica NUMERIC(12, 0), @nw_idAnagrafica NUMERIC(12, 0) ) AS
        
        begin
        
        /*
        
        si lancia da maschera cosÃ¬
        
        select codice_fiscale, codice_part, min(id_anagrafica) as min_id_anagrafica, max(id_anagrafica) as max_id_anagrafica, max(ragsoc) as ragsoc, max(denom) as denom, max(codice) as codice , sum(1) as card from 
        (select codice_part, id_anagrafica, codice_fiscale , max(ragione_sociale) as ragsoc, max(denominazione) as denom, max(codice) as codice from anagrafiche_vr  group by  codice_part, id_anagrafica, codice_fiscale ) AA
        where codice_fiscale is not null
        group by codice_fiscale, codice_part 
        having sum(1) >1
        order by card desc,codice_fiscale ;
        
        
        exec PRE_RICONCILIAZIONE_rkn '44', 11916,	103775;
        
        */
        
        BEGIN TRANSACTION;  
          
        BEGIN TRY  
         
        declare @ol_prog_vr_corr numeric(4,0), @nw_prog_vr_corr numeric(4,0),@ctmp1 as varchar(200); 
        select @ol_prog_vr_corr = prog_vr_corr from anagrafiche_id where id_anagrafica = @ol_idAnagrafica and codice_part = @ol_codicePart;
        select @nw_prog_vr_corr = prog_vr_corr from anagrafiche_id where id_anagrafica = @nw_idAnagrafica and codice_part = @ol_codicePart;
        
        /*
        14847.3 Se l'anagrafica secondaria non ha nessun Servizio Comprato presentante il suddetto check, si esegue il merge di tutti i servizi sia di default che non di default. 
        Se nell'anagrafica principale e nella anagrafica secondaria vi Ã¨ lo stesso servizio (a paritÃ  di id anagr. + codice del servizio + codice dell'azienda Erogante), 
        ha prevalenza il servizio dell'anagrafica principale e dovrÃ  essere completamente ignorato quello dell'anagrafica secondaria 
        */
        
        set @ctmp1 = 'cancelliamo servizi_comprati che collidono. quelli che restano con id_md non nullo, hanno id_md modificato ';
        RAISERROR (@ctmp1, 0, 1) WITH NOWAIT ;
        
        delete from servizi_comprati where  codice_part=@ol_codicePart and id_cliente = @ol_idAnagrafica and id_servizio_comp in (
         select D.id_servizio_comp from 
         ( select id_servizio_comp, id_cliente, codice_azienda_erogante, id_servizio  from servizi_comprati where id_cliente = @nw_idAnagrafica and codice_part=@ol_codicePart ) P
         join
          ( select id_servizio_comp, id_cliente, codice_azienda_erogante, id_servizio  from servizi_comprati where id_cliente = @ol_idAnagrafica and codice_part=@ol_codicePart ) D
          on d.id_servizio = p.id_servizio and  d.codice_azienda_erogante = p.codice_azienda_erogante
        )
        
        update servizi_comprati set id_md = 'R' + SUBSTRING(id_md, 2, LEN(id_md) - 1) where codice_part=@ol_codicePart and id_cliente = @ol_idAnagrafica and id_md is not null;
        
        
        /*
        14847.6 Sezione Indirizzi / Tab Indirizzi
        Devono essere considerati solo i dati presenti nell'anagrafica principale 
        sia in testata alla Sezione Indirizzi (ed e' gia cosi) che anche al Tab Indirizzi (dove ora Ã¨ presente un tentativo di merge che deve essere rimosso completamente da codice,
        a risoluzione dei punti 14847.A e 14847.D)
        */
        
        /*
        
        update  vr set  vr.id_sl_re = a.id_sl_re ,vr.id_ue = a.id_ue ,  vr.id_df = a.id_df, vr.id_rp = a.id_rp from anagrafiche_vr vr join 
        ( select * from anagrafiche_vr  where id_anagrafica = @ol_idAnagrafica and prog_vr = @ol_prog_vr_corr and codice_part = @ol_codicePart ) A
        on a.id_anagrafica =  vr.id_anagrafica  and  vr.codice_part = a.codice_part and vr.prog_vr <> a.prog_vr;
        
        set @ctmp1 = 'delete   from  dati_indirizzi   where id  not in() and id_anagrafica = ' + cast(@ol_idAnagrafica as varchar(200)) + ' and codice_part = ' + @ol_codicePart + '  ';
        RAISERROR (@ctmp1, 0, 1) WITH NOWAIT ;
        delete   from  dati_indirizzi   where id  not in (
        select di.id from dati_indirizzi di
             join anagrafiche_vr vr on vr.id_anagrafica = di.id_anagrafica and vr.codice_part = di.codice_part and  
               (di.id_insed = vr.id_sl_re or di.id_insed = vr.id_ue or di.id_insed = vr.id_df or di.id_insed = vr.id_rp )
            where di.id_anagrafica = @ol_idAnagrafica and di.codice_part = @ol_codicePart
        )
        and id_anagrafica = @ol_idAnagrafica and codice_part = @ol_codicePart
        */
        
        --- QUI DEVONO MORIRE TUTTI QUANTI i dati_indirizzi.
        set @ctmp1 = 'sbianco i riferimenti a dati_indirizzi e poi cancello tutto da dati_indirizzi ';
        RAISERROR (@ctmp1, 0, 1) WITH NOWAIT ;
        update  vr set  vr.id_sl_re = null ,vr.id_ue =null ,  vr.id_df = null, vr.id_rp = null from anagrafiche_vr vr where id_anagrafica = @ol_idAnagrafica and codice_part = @ol_codicePart;
        delete   from  dati_indirizzi   where   id_anagrafica = @ol_idAnagrafica and codice_part = @ol_codicePart;
        
        
        
        
        
        
        /*
        14847.7A   Tab Versioni precedenti
        Devono essere considerati solo i dati presenti nell'anagrafica principale 
        I dati presenti al Tab Versioni precedenti nell'anagrafica secondaria verranno volutamente persi/scartati. 
        */
        
        declare @ol_prog_vr numeric(4,0);
        DECLARE kAnagvr CURSOR LOCAL FOR SELECT prog_vr FROM anagrafiche_vr  WHERE @ol_idAnagrafica =  id_anagrafica  and @ol_codicePart = codice_part and @ol_prog_vr_corr <> prog_vr;
        OPEN kAnagvr;
        FETCH NEXT FROM kAnagvr INTO @ol_prog_vr;
        WHILE @@FETCH_STATUS = 0
        BEGIN
            set @ctmp1 = 'exec ANAGRAFICHE_VR_rkn '+@ol_codicePart+' , ' 
            + cast(@ol_idAnagrafica as varchar(200))+' , '
            + cast(@ol_prog_vr as varchar(200))+' , '	
            + cast(@ol_idAnagrafica as varchar(200))+' , '
            + cast(@ol_prog_vr_corr as varchar(200))+' ;';
            RAISERROR (@ctmp1, 0, 1) WITH NOWAIT ;
           exec ANAGRAFICHE_VR_rkn @ol_codicePart , @ol_idAnagrafica, @ol_prog_vr , @ol_idAnagrafica, @ol_prog_vr_corr;
           FETCH NEXT FROM  kAnagvr INTO @ol_prog_vr;
        END;
        CLOSE kAnagvr;
        DEALLOCATE kAnagvr;

		exec ANAGRAFICHE_VR_rkn @ol_codicePart , @ol_idAnagrafica, @ol_prog_vr , @nw_idAnagrafica, @nw_prog_vr_corr;
 
        -- delete  from agenda  where  codice_part=@ol_codicePart and id_cliente = @ol_idAnagrafica and prog_vr_cli <> @ol_prog_vr_corr;
        -- delete  from agenda  where  codice_part=@ol_codicePart and id_cliente = @ol_idAnagrafica and prog_vr_luogo <> @ol_prog_vr_corr;
        -- 
        -- delete  from assegnazioni  where  codice_part=@ol_codicePart and id_anagrafica = @ol_idAnagrafica and prog_vr_contratto <> @ol_prog_vr_corr;
        -- delete  from anagrafiche_vr  where  codice_part=@ol_codicePart and id_anagrafica = @ol_idAnagrafica and prog_vr <> @ol_prog_vr_corr;
        
        /*
        14847.8 Tab Contatti  -  rif.  SXDEVOPS-14010 
        In riferimento all'anagrafica principale, il contatto di 'Default' cosi' come tutti i contatti secondari presenti devono mantenersi invariati. 
        Tutti i contatti della anagrafica secondaria che approda e viene estinta (compreso il contatto di 'Default') devono essere riportati senza check 
        'Default' ed aggiunti pertanto a quelli eventualmente giÃ  esistenti dell'anagrafica principale. 
        Gli eventuali contatti duplicati saranno rimossi in autonomia dall'utente.
        */
        
            set @ctmp1 = 'tolgo default ai  contatti  ';
            RAISERROR (@ctmp1, 0, 1) WITH NOWAIT ;
        
        update  contatti set flag_default = 0 where id_anagrafica = @ol_idAnagrafica and codice_part = @ol_codicePart
        
        
        /*
        
        14847.9 Tab Pec
        
        Occorre eseguire il merge puntuale per chiave 'Indirizzo PEC', tra gli elementi presenti al Tab Pec dell'anagrafica principale e quelli presenti nell'anagrafica secondaria.
        */
        
        
            set @ctmp1 = 'cancello le pec che collimano, di quelle che restano, rinomino id_pec  ';
            RAISERROR (@ctmp1, 0, 1) WITH NOWAIT ;
        
        delete from pec where  codice_part=@ol_codicePart and id_anagrafica = @ol_idAnagrafica and nome in (
         select P.nome from 
         ( select nome  from pec where id_anagrafica = @nw_idAnagrafica and codice_part=@ol_codicePart ) P
         )
        update pec set id_pec = 'RK' + SUBSTRING(id_pec, 3, LEN(id_pec) - 2), id_anagrafica = @nw_idAnagrafica where codice_part=@ol_codicePart and id_anagrafica = @ol_idAnagrafica and id_pec is not null;
        
         --IL CAMPO ID_MD Ã¨ PERICOLOSO PER L'ALLINEATORE. OCCORRE FERMARSI IN CASO DI PEC ??
         
        
        
        
        
        --14847.10 Tab Dati Cciaa 
        --Solo dati Anagrafica principale; scarto dati Anagrafica secondaria - sta in anagrafiche_VR va bene cosÃ¬ ?
        
        
        --14847.11 Tab AttivitÃ  + sotto tab AttivitÃ  fiscale 2007 Solo dati Anagrafica principale; scarto dati Anagrafica secondaria
        
        set @ctmp1 = 'Tab Attivita`  + sotto tab Attivita` fiscale 2007 Solo dati Anagrafica principale; scarto dati Anagrafica secondaria ';
        RAISERROR (@ctmp1, 0, 1) WITH NOWAIT ;
        
        delete  from attivita_fiscale_2007 where codice_part=@ol_codicePart and id_anagrafica = @ol_idAnagrafica ;
        
        
        
        --14847.12 
        --Tab AttivitÃ  - Sotto tab Divisione Art. 36  Append nell'anagrafica principale solo di tutte le 'Divisioni' = 'Secondarie' dall'anagr. secondaria, con non riporto pertanto della 'Divisione' = 'Principale'
        
        set @ctmp1 = 'Tab Attivita` - Sotto tab Divisione Art. 36  Append nella anagrafica principale solo di tutte le Divisioni = Secondarie dalla anagr. secondaria, con non riporto pertanto della Divisione = Principale ';
        delete  from divisione_art36 where codice_part=@ol_codicePart and id_anagrafica = @ol_idAnagrafica and tipo_divisione = 'P';
        
        
        --14847.13 
        --Tab Banche
        --Append nell'anagrafica principale indistintamente di tutte le banche presenti nell'anagrafica secondaria 
        
        -- ################ NULLA DA FARE  ##############  DA CONTROLLARE #####################
        
        
        
        --14847.14
        --Tab Dati Informativi Solo dati Anagrafica principale; scarto dati Anagrafica secondaria
        set @ctmp1 = 'Tab Dati Informativi Solo dati Anagrafica principale; scarto dati Anagrafica secondaria ';
        delete  from anagrafiche_inf where codice_part=@ol_codicePart and id_anagrafica = @ol_idAnagrafica ;
        
        
        
        ---Tab Dati Delega  
        --Solo dati Anagrafica principale; scarto dati Anagrafica secondaria
        
        --- ################ COMPRESO IN ANAGRAFICHE INF
        
        
        --Tab Conai    
        --Solo dati Anagrafica principale; scarto dati Anagrafica secondaria
        
        --- ################ COMPRESO IN ANAGRAFICHE INF
        
        --Tab Autotrasportatore 
        --Solo dati Anagrafica principale; scarto dati Anagrafica secondaria
        
        --- ################ COMPRESO IN ANAGRAFICHE INF
        
        --Tab Trasformazione di
        --Solo dati Anagrafica principale; scarto dati Anagrafica secondaria
        
         delete  from trasformazioni where codice_part=@ol_codicePart and id_anagrafica = @ol_idAnagrafica ;
        
        
        
        --Tab  INAIL
        --Solo dati Anagrafica principale; scarto dati Anagrafica secondaria
        
         delete  from inail  where codice_part=@ol_codicePart and id_anagrafica = @ol_idAnagrafica ;
        
        --Tab INPS
        --Solo dati Anagrafica principale; scarto dati Anagrafica secondaria
        
        
         delete  from inps  where codice_part=@ol_codicePart and id_anagrafica = @ol_idAnagrafica ;
        
        --Tab Privacy 
        --Solo dati Anagrafica principale; scarto dati Anagrafica secondaria
        
         delete  from privacy  where codice_part=@ol_codicePart and id_anagrafica = @ol_idAnagrafica ;
        
        
        --Privato
        
        --14847.15 
        --Tab Documento Riconosc.  
        --Solo dati Anagrafica principale; scarto dati Anagrafica secondaria
        
        -- ################ COMPRESO IN ANAGRAFICHE INF
        
        
        
        
        
        
        
        
        
        /*
        14847.7B  
        In fase di esecuzione della funzione di Riconciliazione anagrafiche, occorre abbinare a tutti i documenti dell'anagrafica secondaria che transitano nell'anagrafica principale, 
        l ultimo ID di versione presente nell'anagrafica principale intervento fondamentale. Si Ã¨ consapevoli che ovviamente i dati anagrafici versionati potranno non coincidere tra 
        quello che era l'ID di versione associato ai documenti pre-riconciliazione rispetto all'ID di versione dell'anagrafica principale che gli verrÃ  assegnato d'ufficio post-riconcilazione
        
        
        --exec0 ANAGRAFICHE_VR_rkn @ol_codicePart , @ol_idAnagrafica, @ol_prog_vr_corr , @nw_idAnagrafica, @nw_prog_vr_corr;
        declare @ol_progVr numeric(4,0) = @ol_prog_vr_corr  , @nw_progVr numeric(4,0) = @nw_prog_vr_corr;
        
        UPDATE AGENDA SET ID_CLIENTE = @nw_idAnagrafica, PROG_VR_CLI = @nw_progVr WHERE ((AGENDA.CODICE_PART = @ol_codicePart AND AGENDA.ID_CLIENTE = @ol_idAnagrafica AND AGENDA.PROG_VR_CLI = @ol_progVr)) 
        ;
        UPDATE AGENDA SET ID_LUOGO_INTERVENTO = @nw_idAnagrafica, PROG_VR_LUOGO = @nw_progVr WHERE ((AGENDA.CODICE_PART = @ol_codicePart AND AGENDA.ID_LUOGO_INTERVENTO = @ol_idAnagrafica AND AGENDA.PROG_VR_LUOGO = @ol_progVr)) 
        ;
        UPDATE BOLLE SET ID_ANAGRAFICA = @nw_idAnagrafica, PROG_VR_ANAG = @nw_progVr WHERE ((BOLLE.CODICE_PART = @ol_codicePart AND BOLLE.ID_ANAGRAFICA = @ol_idAnagrafica AND BOLLE.PROG_VR_ANAG = @ol_progVr)) 
        ;
        UPDATE BOLLE SET ID_DESTINAZIONE = @nw_idAnagrafica, PROG_VR_DEST = @nw_progVr WHERE ((BOLLE.CODICE_PART = @ol_codicePart AND BOLLE.ID_DESTINAZIONE = @ol_idAnagrafica AND BOLLE.PROG_VR_DEST = @ol_progVr)) 
        ;
        UPDATE BOLLE SET ID_VETTORE = @nw_idAnagrafica, PROG_VR_VETT = @nw_progVr WHERE ((BOLLE.CODICE_PART = @ol_codicePart AND BOLLE.ID_VETTORE = @ol_idAnagrafica AND BOLLE.PROG_VR_VETT = @ol_progVr)) 
        ;
        UPDATE BOLLE SET ID_DESTINAZIONE_CL = @nw_idAnagrafica, PROG_VR_CL = @nw_progVr WHERE ((BOLLE.CODICE_PART = @ol_codicePart AND BOLLE.ID_DESTINAZIONE_CL = @ol_idAnagrafica AND BOLLE.PROG_VR_CL = @ol_progVr)) 
        ;
        UPDATE BOLLE SET ID_CARICATORE = @nw_idAnagrafica, PROG_VR_CAR = @nw_progVr WHERE ((BOLLE.CODICE_PART = @ol_codicePart AND BOLLE.ID_CARICATORE = @ol_idAnagrafica AND BOLLE.PROG_VR_CAR = @ol_progVr)) 
        ;
        UPDATE DOCUMENTI SET ID_ANAGRAFICA = @nw_idAnagrafica, PROG_VR_ANAG = @nw_progVr WHERE ((DOCUMENTI.CODICE_PART = @ol_codicePart AND DOCUMENTI.ID_ANAGRAFICA = @ol_idAnagrafica AND DOCUMENTI.PROG_VR_ANAG = @ol_progVr)) 
        ;
        UPDATE DOCUMENTI SET ID_DOGANA = @nw_idAnagrafica, PROG_VR_DOGA = @nw_progVr WHERE ((DOCUMENTI.CODICE_PART = @ol_codicePart AND DOCUMENTI.ID_DOGANA = @ol_idAnagrafica AND DOCUMENTI.PROG_VR_DOGA = @ol_progVr)) 
        ;
        UPDATE DOCUMENTI SET ID_ANAGRAFICA_SPFT = @nw_idAnagrafica, PROG_VR_SPFT = @nw_progVr WHERE ((DOCUMENTI.CODICE_PART = @ol_codicePart AND DOCUMENTI.ID_ANAGRAFICA_SPFT = @ol_idAnagrafica AND DOCUMENTI.PROG_VR_SPFT = @ol_progVr)) 
        
        UPDATE INTERVENTI SET ID_CLIENTE = @nw_idAnagrafica, PROG_VR_CLI = @nw_progVr WHERE ((INTERVENTI.CODICE_PART = @ol_codicePart AND INTERVENTI.ID_CLIENTE = @ol_idAnagrafica AND INTERVENTI.PROG_VR_CLI = @ol_progVr)) 
        ;
        UPDATE INTERVENTI SET ID_LUOGO_INTERVENTO = @nw_idAnagrafica, PROG_VR_LUOGO = @nw_progVr WHERE ((INTERVENTI.CODICE_PART = @ol_codicePart AND INTERVENTI.ID_LUOGO_INTERVENTO = @ol_idAnagrafica AND INTERVENTI.PROG_VR_LUOGO = @ol_progVr)) 
        ;
        UPDATE MOD_INTRA_RIGHE SET ID_ANAGRAFICA = @nw_idAnagrafica, PROG_VR_ANAG = @nw_progVr WHERE ((MOD_INTRA_RIGHE.CODICE_PART = @ol_codicePart AND MOD_INTRA_RIGHE.ID_ANAGRAFICA = @ol_idAnagrafica AND MOD_INTRA_RIGHE.PROG_VR_ANAG = @ol_progVr)) 
        ;
        UPDATE ORDINI_CLIENTI SET ID_CLIENTE = @nw_idAnagrafica, PROG_VR_CLI = @nw_progVr WHERE ((ORDINI_CLIENTI.CODICE_PART = @ol_codicePart AND ORDINI_CLIENTI.ID_CLIENTE = @ol_idAnagrafica AND ORDINI_CLIENTI.PROG_VR_CLI = @ol_progVr)) 
        ;
        UPDATE ORDINI_FORNITORI SET ID_FORNITORE = @nw_idAnagrafica, PROG_VR_FORN = @nw_progVr WHERE ((ORDINI_FORNITORI.CODICE_PART = @ol_codicePart AND ORDINI_FORNITORI.ID_FORNITORE = @ol_idAnagrafica AND ORDINI_FORNITORI.PROG_VR_FORN = @ol_progVr)) 
        ;
        UPDATE ORDINI_FORNITORI SET ID_DESTINAZIONE = @nw_idAnagrafica, PROG_VR_DEST = @nw_progVr WHERE ((ORDINI_FORNITORI.CODICE_PART = @ol_codicePart AND ORDINI_FORNITORI.ID_DESTINAZIONE = @ol_idAnagrafica AND ORDINI_FORNITORI.PROG_VR_DEST = @ol_progVr)) 
        ;
        UPDATE ORDINI_FORNITORI SET ID_DESTINAZIONE_CL = @nw_idAnagrafica, PROG_VR_CL = @nw_progVr WHERE ((ORDINI_FORNITORI.CODICE_PART = @ol_codicePart AND ORDINI_FORNITORI.ID_DESTINAZIONE_CL = @ol_idAnagrafica AND ORDINI_FORNITORI.PROG_VR_CL = @ol_progVr)) 
        ;
        UPDATE ORDINI_FORNITORI SET ID_INTESTATARIO = @nw_idAnagrafica, PROG_VR_INT = @nw_progVr WHERE ((ORDINI_FORNITORI.CODICE_PART = @ol_codicePart AND ORDINI_FORNITORI.ID_INTESTATARIO = @ol_idAnagrafica AND ORDINI_FORNITORI.PROG_VR_INT = @ol_progVr)) 
        ;
        UPDATE RESOCONTI SET ID_CLIENTE = @nw_idAnagrafica, PROG_VR_CLI = @nw_progVr WHERE ((RESOCONTI.CODICE_PART = @ol_codicePart AND RESOCONTI.ID_CLIENTE = @ol_idAnagrafica AND RESOCONTI.PROG_VR_CLI = @ol_progVr)) 
        ;
        UPDATE RICHIESTE_OFFERTA SET ID_ANAGRAFICA = @nw_idAnagrafica, PROG_VR_ANAG = @nw_progVr WHERE ((RICHIESTE_OFFERTA.CODICE_PART = @ol_codicePart AND RICHIESTE_OFFERTA.ID_ANAGRAFICA = @ol_idAnagrafica AND RICHIESTE_OFFERTA.PROG_VR_ANAG = @ol_progVr)) 
        ;
        UPDATE TICKET SET ID_CLIENTE = @nw_idAnagrafica, PROG_VR_CLI = @nw_progVr WHERE ((TICKET.CODICE_PART = @ol_codicePart AND TICKET.ID_CLIENTE = @ol_idAnagrafica AND TICKET.PROG_VR_CLI = @ol_progVr)) 
        ;
        UPDATE TICKET SET ID_LUOGO_INTERVENTO = @nw_idAnagrafica, PROG_VR_LUOGO = @nw_progVr WHERE ((TICKET.CODICE_PART = @ol_codicePart AND TICKET.ID_LUOGO_INTERVENTO = @ol_idAnagrafica AND TICKET.PROG_VR_LUOGO = @ol_progVr)) 
        ;
        UPDATE AUDIT_TRAIL SET OBJECT_KEY = @ol_codicePart + '|' + CAST(@nw_idAnagrafica AS VARCHAR) + '|' + CAST(@nw_progVr AS VARCHAR) WHERE ((AUDIT_TRAIL.OBJECT_NAME = 'anagraficheVr' AND AUDIT_TRAIL.OBJECT_KEY = @ol_codicePart + '|' + CAST(@ol_idAnagrafica AS VARCHAR) + '|' + CAST(@ol_progVr AS VARCHAR))) 
        ;
        UPDATE AVVISI SET CHIAVE = @ol_codicePart + '#' + CAST(@nw_idAnagrafica AS VARCHAR) + '#' + CAST(@nw_progVr AS VARCHAR) FROM AVVISI AVVISI INNER JOIN TIPI_AVVISO A1 ON A1.CODICE_PART = AVVISI.CODICE_PART AND A1.MNEMONICO = AVVISI.MNEMONICO WHERE ((A1.OGGETTO = 'anagraficheVr' AND AVVISI.CHIAVE = @ol_codicePart + '#' + CAST(@ol_idAnagrafica AS VARCHAR) + '#' + CAST(@ol_progVr AS VARCHAR))) 
        ;
        UPDATE CDMS_RISORSE_OGGETTI SET CHIAVE = @ol_codicePart + '^' + CAST(@nw_idAnagrafica AS VARCHAR) + '^' + CAST(@nw_progVr AS VARCHAR) WHERE ((CDMS_RISORSE_OGGETTI.NOME_BUSINESS_OBJECT = 'anagraficheVr' AND CDMS_RISORSE_OGGETTI.CHIAVE = @ol_codicePart + '^' + CAST(@ol_idAnagrafica AS VARCHAR) + '^' + CAST(@ol_progVr AS VARCHAR))) 
        ;
        UPDATE EMAIL SET OBJECT_KEY = 'anagraficheVr^' + @ol_codicePart + '^' + CAST(@nw_idAnagrafica AS VARCHAR) + '^' + CAST(@nw_progVr AS VARCHAR) WHERE ((EMAIL.OBJECT_KEY = 'anagraficheVr^' + @ol_codicePart + '^' + CAST(@ol_idAnagrafica AS VARCHAR) + '^' + CAST(@ol_progVr AS VARCHAR))) 
        ;
        UPDATE EMAIL_INBOX SET CHIAVE = @ol_codicePart + '^' + CAST(@nw_idAnagrafica AS VARCHAR) + '^' + CAST(@nw_progVr AS VARCHAR) WHERE ((EMAIL_INBOX.NOME_BUSINESS_OBJECT = 'anagraficheVr' AND EMAIL_INBOX.CHIAVE = @ol_codicePart + '^' + CAST(@ol_idAnagrafica AS VARCHAR) + '^' + CAST(@ol_progVr AS VARCHAR))) 
        ;
        UPDATE SISTEMI_ESTERNI_DECODIFICA SET CHIAVE = @ol_codicePart + '#' + CAST(@nw_idAnagrafica AS VARCHAR) + '#' + CAST(@nw_progVr AS VARCHAR) WHERE ((SISTEMI_ESTERNI_DECODIFICA.NOME_BO = 'anagraficheVr' AND SISTEMI_ESTERNI_DECODIFICA.CHIAVE = @ol_codicePart + '#' + CAST(@ol_idAnagrafica AS VARCHAR) + '#' + CAST(@ol_progVr AS VARCHAR))) 
        ;
        */
        
        EXEC ANAGRAFICHE_ID_rkn @ol_codicePart, @ol_idAnagrafica, @nw_idAnagrafica

		--delete from  anagrafiche_vr where prog_vr=0 and codice_part = @ol_codicePart  and  id_anagrafica=@nw_idAnagrafica    ;

        
        END TRY  
        BEGIN CATCH  
        
            declare @nErrNum int, @cErrMsg varchar(2000), @nErrStat  int;
        
           -- SELECT  ERROR_NUMBER() AS ErrorNumber ,ERROR_SEVERITY() AS ErrorSeverity ,ERROR_STATE() AS ErrorState ,ERROR_PROCEDURE() AS ErrorProcedure ,ERROR_LINE() AS ErrorLine ,ERROR_MESSAGE() AS ErrorMessage;
           SELECT @nErrNum = ERROR_NUMBER() , @nErrStat = ERROR_STATE() , @cErrMsg =ERROR_MESSAGE();
        
          
            IF @@TRANCOUNT > 0  
                ROLLBACK TRANSACTION;  
        
                
                THROW 500001,@cErrMsg,@nErrStat;
        
        END CATCH;  
          
        IF @@TRANCOUNT > 0  
            COMMIT TRANSACTION; 
        
        end;
go

		
update db_version_rkn set db_version = '0';
        
select cast('$amb$pro' as varchar(20)) as Ambiente , cast('Pandora$amb$pro' as varchar(20)) as Db , db_version from db_version;

		"
    }
}


#
#        with AA as
#        (select max(oid) as maxlog______  from obs.ops_log_all) 
#        , BB as ( select ops_log_last_oid from obs.subscription where name like 'StagingPan%')  
#        select cast('$amb$pro' as varchar(20)) as Ambiente , maxlog______  -ops_log_last_oid as dafare, maxlog______,ops_log_last_oid from AA,BB
#
#
#update anagrafiche_id set nome = nome where id_anagrafica in (
#    select distinct ente_oid from obs.ops_log_all where data_cre between '2023-07-01' and '2023-07-04'
#)


using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using Generic.Library;

using System.Data.Linq;
using System.Data.Linq.Mapping;

namespace CNAStaging.Library
{
    public class DataSourceEndpoint : IDisposable
    {
        private static readonly ILogger log = Logger.GetLogger(typeof(DataSourceEndpoint));

        public bool Fermati { get; set; }

        private int _pollingSleepMilliseconds = GlobalContext.Instance.PollingSleepMilliseconds;
        public int PollingSleepMilliseconds
        {
            get { return _pollingSleepMilliseconds; }
            set
            {
                log.Debug("DataSourceEndpoint:::PollingSleepMilliseconds variato tempo di polling da {0} a {1}", _pollingSleepMilliseconds, value);
                _pollingSleepMilliseconds = value;
            }
        }

        private int _MAXLoopsInException = GlobalContext.Instance.MAXLoopsInException;
        public int MAXLoopsInException
        {
            get { return _MAXLoopsInException; }
            set
            {
                log.Debug("DataSourceEndpoint:::MAXLoopsInException variato numero di loop quando in exception da {0} a {1}", _MAXLoopsInException, value);
                _MAXLoopsInException = value;
            }
        }


        public DataSourceEndpoint()
        {
            log.Info("DataSourceEndpoint:::ctor - Default Polling in millisecondi {0}", PollingSleepMilliseconds);
        }

        public void Run()
        {
            try
            {
                OperationLogAll op = null;
                log.Info("DataSourceEndpoint:::Run - Tempo di Polling in millisecondi {0}", PollingSleepMilliseconds);
                GlobalContext context = GlobalContext.Instance;

                CachePackageInfo cache = new CachePackageInfo();

                string apath2OpSourcemap = System.IO.Path.Combine(System.IO.Path.GetDirectoryName(System.Reflection.Assembly.GetExecutingAssembly().Location), "OperationsSourceMapping.map");
                MappingSource anewmap2OpSourcefromXml = LinqDataHelper.OperationSourceContextMapping(GlobalContext.Instance.NewSchema, GlobalContext.Instance.DefaultSchema, apath2OpSourcemap);
                OperationsSourceDataContext initobserveddc = new OperationsSourceDataContext(context.ObservedConnectionString, anewmap2OpSourcefromXml);
                
                // NOTABENE  memory consumption
                //  i due DataContext sono dentro il loop causa consumo di memoria da parte di Linq con uso di Sql e XML:
                //  con Dispose invece il consumo di memoria non cresce.
                //  
                while (!Fermati)
                {

                    //string result = LinqDataHelper.TransformDataContextMapping("StagingClassesMapping.map", GlobalContext.Instance.StagingPrefixTable, "staging");
                    //MappingSource newmapfromXml = XmlMappingSource.FromXml(result);
                    string pathtostagclasmap = System.IO.Path.Combine(System.IO.Path.GetDirectoryName(System.Reflection.Assembly.GetExecutingAssembly().Location), "StagingClassesMapping.map");
                    MappingSource newmapfromXml = LinqDataHelper.StagingDataContextMapping(GlobalContext.Instance.StagingPrefixTable, "staging", pathtostagclasmap);

                    string path2OpSourcemap = System.IO.Path.Combine(System.IO.Path.GetDirectoryName(System.Reflection.Assembly.GetExecutingAssembly().Location), "OperationsSourceMapping.map");
                    MappingSource newmap2OpSourcefromXml = LinqDataHelper.OperationSourceContextMapping(GlobalContext.Instance.NewSchema, GlobalContext.Instance.DefaultSchema, path2OpSourcemap);

                    var numOfOpsLogService = initobserveddc.ExecuteQuery(typeof(int), "select count(*) FROM {0} WHERE NAME = '{1}'", GlobalContext.Instance.SubscriptionTablename ,GlobalContext.Instance.OpsLogService);
                    if (numOfOpsLogService.Cast<int>().FirstOrDefault() != 1)
                        throw new Exception(string.Format("OpsLogService {0} non definito in table {1}!!!", GlobalContext.Instance.OpsLogService, GlobalContext.Instance.SubscriptionTablename));
                        
                    using (StagingClassesDataContext dc = new StagingClassesDataContext(context.ConnectionString, newmapfromXml))
                    {
                        using (OperationsSourceDataContext observeddc = new OperationsSourceDataContext(context.ObservedConnectionString, newmap2OpSourcefromXml))
                        {
                            //DataSerializer writerEngine = new DataSerializer(dc);
                            UnityDataSerializerLoader.prepareDataSerializers(dc);

                            Executor executor = new Executor(cache, observeddc);

                            long? oid = null;
                            // NOTABENE  memory consumption
                            //   vedi sopra
                            //        while (!Fermati)
                            bool something_wrong_happened = false;
                            bool retry = false;
                            int loopindex = 0;

                            // to be sure to be in the "right" loop: log.Debug(String.Format("DataSourceEndpoint:::Run - another do-while-loop ({0})", loopindex));

                            do
                            {
                                // legge dalla tabella ops_log_all e si predispone per scrivere le variazioni
                                long? logoid = 0;
                                DateTime internalexecStart = DateTime.Now;
                                try
                                {
                                    //                            op = executor.get_NextOpsLogAll(oid);
                                    op = executor.get_NextOpsLogAll_NewGen(oid, out logoid);
                                    internalexecStart = DateTime.Now;
                                    if (op.Oid != 0)
                                    {
                                        oid = op.Oid;

                                        // se variazione riguarda oggetti di interesse, avanti
                                        //                                if (executor.HasInterestTo(op))
                                        //                                {
                                        List<PackageInfo> infos = executor.GetPackageInfo(op);
                                        if (infos.Count > 0)
                                        {
                                            foreach (PackageInfo info in infos)
                                            {
                                                if (executor.IsOperationOfInterest(info, op))
                                                {
                                                    log.Info("DataSourceEndpoint:::Run - Pacco trattato {0} [Oid={1}]", info != null ? info.Pacco : "", op.ToString());

                                                    List<StagingInfo> staginglist = new List<StagingInfo>();
                                                    try
                                                    {
                                                        staginglist = executor.CreateStagingData(info, op);
                                                        foreach (StagingInfo staging in staginglist)
                                                        {
                                                            IDataSerializer writerEngine = UnityDataSerializerLoader.getDataSerializerByTag(staging.Package.Pacco);
                                                            writerEngine.Write(staging);
                                                        }
                                                        staginglist.Clear();
                                                        staginglist = null;
                                                    }
                                                    catch (Exception ex)
                                                    {
                                                        if (ex is System.Data.SqlClient.SqlException && ((((System.Data.SqlClient.SqlException)ex).Number == -2) || (((System.Data.SqlClient.SqlException)ex).Number == 1205))) // timeout or deadlock? rethrow
                                                        {
                                                            log.Info("DataSourceEndpoint:::Run - rethrowing exception");
                                                            throw ex;
                                                        }
                                                        else
                                                        {
                                                            string msg = String.Format("DataSourceEndpoint:::Run Errore in processing Pacco={3} for Op Oid={0} Classe={1} RefOid={0} ", (op != null) ? op.Oid : 0, (op != null) ? op.TableName : "", (op != null) ? op.RecordOid : 0, info.NomePacco);
                                                            log.Error(msg, ex);
                                                            something_wrong_happened = true;
                                                        }
                                                    }
                                                }
                                                else
                                                    log.Info("DataSourceEndpoint:::Run - Variazione scartata per mancato interesse {0} [Oid={1}]", info != null ? info.Pacco : "", op.ToString());
                                            }
                                        }
                                        else
                                            log.Info("DataSourceEndpoint:::Run - Variazione scartata {0}  Oid={1}", "Nessun pacco da dover generare", op.ToString());
                                        //                                }
                                        // in caso di qualche errore, lasciamo almeno una traccia ..
                                        int? ret = something_wrong_happened ? executor.confirm_NextOpsLogAll_NewGen(logoid, internalexecStart, -1) : executor.confirm_NextOpsLogAll_NewGen(logoid, internalexecStart);
                                    }
                                    else
                                    {
                                        System.Threading.Thread.Sleep(_pollingSleepMilliseconds);
                                    }

                                    // NB: to really exit from loop if experienced some exception with 
                                    retry = false;
                                }
                                catch (Exception ex)
                                {
                                    #region note_about_timeout_deadlock_codes
                                    //
                                    // from stackoverflow	
                                    //	 
                                    //switch ( sqlException.Number )
                                    //        {
                                    //            case -2:   // Client Timeout
                                    //            case 701:  // Out of Memory
                                    //            case 1204: // Lock Issue 

                                    //            case 1205: // >>> Deadlock Victim

                                    //            case 1222: // Lock Request Timeout
                                    //            case 8645: // Timeout waiting for memory resource 
                                    //            case 8651: // Low memory condition 
                                    //            ...
                                    //        }

                                    #endregion
                                    string msg;
                                    if (loopindex < MAXLoopsInException && ex is System.Data.SqlClient.SqlException && (((System.Data.SqlClient.SqlException)ex).Number == -2)) // timeout
                                    {
                                        msg = String.Format("DataSourceEndpoint:::Run Errore in process Op Oid={0} Classe={1} RefOid={0} [errorcode: {2}, retrying for timeout ({3})]", (op != null) ? op.Oid : 0, (op != null) ? op.TableName : "", ((System.Data.SqlClient.SqlException)ex).ErrorCode, loopindex);
                                        retry = true;
                                        loopindex++;
                                        log.Warning(msg, ex);
                                    }
                                    else
                                        if (loopindex < MAXLoopsInException && ex is System.Data.SqlClient.SqlException && (((System.Data.SqlClient.SqlException)ex).Number == 1205)) // deadlock
                                        {
                                            msg = String.Format("DataSourceEndpoint:::Run Errore in process Op Oid={0} Classe={1} RefOid={0} [errorcode: {2}, retrying for deadlock ({3})]", (op != null) ? op.Oid : 0, (op != null) ? op.TableName : "", ((System.Data.SqlClient.SqlException)ex).ErrorCode, loopindex);
                                            retry = true;
                                            loopindex++;
                                            log.Warning(msg, ex);
                                        }
                                        else
                                        {
                                            msg = String.Format("DataSourceEndpoint:::Run Errore in process Op Oid={0} Classe={1} RefOid={0} viene settato lo stato di errore (loop {3})", (op != null) ? op.Oid : 0, (op != null) ? op.TableName : "", (op != null) ? op.RecordOid : 0, loopindex);
                                            // modifica lo stato in errore 
                                            //dc.error_OpsLogAll(op.Oid);
                                            int? ret = executor.confirm_NextOpsLogAll_NewGen(logoid, internalexecStart, -1);
                                            retry = false;
                                            log.Error(msg, ex);
                                        }
                                }
                            } while (retry && loopindex <= MAXLoopsInException);
                        }
                    }
                }
                log.Info("DataSourceEndpoint:::Run - il servizio viene arrestato in modo controllato");
            }
            catch (Exception ex)
            {
                log.Fatal("DataSourceEndpoint:::Run - impossibile proseguire", ex);
                if (ex.InnerException != null) log.Fatal("DataSourceEndpoint:::Run - inner exception", ex.InnerException);
                throw ex;
            }
        }

        #region IDisposable Members
        public void Dispose()
        {
            log.Info("DataSourceEndpoint:::Dispose");
        }
        #endregion
    }
}

using System;
using System.Configuration;
using System.Collections.Generic;
using System.Linq;
using System.Text;

using Generic.Library;

namespace CNAStaging.Library
{
    /// <summary>
    /// GlobalContext - Contiene il contesto globale dell' applicazione
    /// </summary>
    public sealed class GlobalContext
    {
        private static readonly ILogger log = Logger.GetLogger(typeof(GlobalContext));

        private static GlobalContext _instance = new GlobalContext();
        public static GlobalContext Instance { get { return _instance; } }

        public int PollingSleepMilliseconds { get; private set; }
        public int MAXLoopsInException { get; private set; }

        public string ConnectionString { get; private set; }
        public string ObservedConnectionString { get; private set; }
        public string WorkingFolder { get; private set; }
        public string RejectedFolder { get; private set; }
        public string Provincia { get; private set; }
        public string Ambiente { get; private set; }
        public string UfficioProvinciale { get; private set; }

        public char   OperationDefault { get; private set; }
        public string TableDefault   { get; private set; }
        public string StagingPrefixTable { get; private set; }
        public string NewSchema { get; private set; }
        public string DefaultSchema { get; private set; }

        public string SubscriptionTablename { get; private set; }

        public string OpsLogService { get; private set; }
        public bool OpsLogUpdateAllColumns { get; private set; }
        

        public bool HasUfficioProvinciale
        {
            get { return !String.IsNullOrEmpty(UfficioProvinciale); }
        }

        public string OptionsForPacco(string nomepacco)
        {
            string optionsvalue = "";
            string optionsname = string.Format("Options.{0}", nomepacco);
            if (ConfigurationManager.AppSettings.AllKeys.Contains(optionsname))
            {
                optionsvalue = ConfigurationManager.AppSettings[optionsname];
                log.Debug("GlobalContext::OptionsForPacco per nome pacco {0} key ({1}) value ({2}) ", nomepacco, optionsname, optionsvalue);
            }
            return optionsvalue;
        }
        public string[] OptionsForPaccoRecords(string nomepacco)
        {
            string optionsvalue = "";
            string optionsname = string.Format("Options.{0}.ExtraUpdateTables", nomepacco);
            if (ConfigurationManager.AppSettings.AllKeys.Contains(optionsname))
            {
                optionsvalue = ConfigurationManager.AppSettings[optionsname];
                log.Debug("GlobalContext::OptionsForPaccoRecords per nome pacco {0} key ({1}) value ({2}) ", nomepacco, optionsname, optionsvalue);
            }

            return optionsvalue.Split(';');
        }

        private GlobalContext()
        {
            log.Info("GlobalContext::ctor - entrata");
            try
            {
                string connectionStringFormat = ConfigurationManager.AppSettings["connection_string_format"];
                string databaseKey = String.Format(connectionStringFormat, ConfigurationManager.AppSettings["database_tag"]);
                ConnectionString = ConfigurationManager.ConnectionStrings[databaseKey].ConnectionString;

                string observdeddatabaseKey = String.Format(connectionStringFormat, ConfigurationManager.AppSettings["observed_database_tag"]);
                ObservedConnectionString = ConfigurationManager.ConnectionStrings[observdeddatabaseKey].ConnectionString;

                WorkingFolder = ConfigurationManager.AppSettings["WorkingFolder"];
                RejectedFolder = ConfigurationManager.AppSettings["RejectedFolder"];
                Provincia = ConfigurationManager.AppSettings["Provincia"];
                UfficioProvinciale = ConfigurationManager.AppSettings["UfficioProvinciale"];
                Ambiente = ConfigurationManager.AppSettings["Ambiente"];
                StagingPrefixTable = "" + ConfigurationManager.AppSettings["Staging.PrefixTable"];
                NewSchema = "" + ConfigurationManager.AppSettings["OpsLog.NewSchema"];

                // NB: default schema == "dbo"
                DefaultSchema = string.IsNullOrEmpty(ConfigurationManager.AppSettings["OpsLog.DefaultSchema"])?"dbo" : ConfigurationManager.AppSettings["OpsLog.DefaultSchema"];

                // NB: default subscription table == "subscription"
                SubscriptionTablename = string.IsNullOrEmpty(ConfigurationManager.AppSettings["OpsLog.SubscriptionTablename"]) ? "SUBSCRIPTION" : ConfigurationManager.AppSettings["OpsLog.SubscriptionTablename"];
                OpsLogService = "" + ConfigurationManager.AppSettings["OpsLog.Service"];
                OpsLogUpdateAllColumns = (ConfigurationManager.AppSettings["OpsLog.UpdateAllColumns"]=="true");

                OperationDefault = '*';
                TableDefault = "*";
                

                int currval;
                if (!int.TryParse(ConfigurationManager.AppSettings["PollingSleepMilliseconds"], out currval))
                    currval = 1000;
                PollingSleepMilliseconds = currval;

                
                int currval2;
                if (!int.TryParse(ConfigurationManager.AppSettings["MAXLoopsInException"], out currval2))
                    currval2 = 3;
                MAXLoopsInException = currval2;

                log.Info("Chiave database {0}", databaseKey);
                log.Info("Chiave prefix {0}", StagingPrefixTable);
                log.Info("Chiave observed database {0}", observdeddatabaseKey);
                log.Info("Provincia {0}", Provincia);
                log.Info("Ambiente {0}", Ambiente);
                log.Info("WorkingFolder   {0}", WorkingFolder);
                log.Info("RejectedFolder  {0}", RejectedFolder);
                log.Info("UfficioProvinciale  {0}", UfficioProvinciale);
                log.Info("PollingSleepMilliseconds {0}", PollingSleepMilliseconds);
                log.Info("NewSchema {0}", NewSchema);
                log.Info("DefaultSchema {0}", DefaultSchema);
                log.Info("OpsLogService {0}", OpsLogService);
            }
            catch (Exception ex) 
            {
                log.Fatal("GlobalContext::ctor - exception", ex);
                throw ex;
            }
            log.Info("GlobalContext::ctor - uscita");
        }
    }
}
    
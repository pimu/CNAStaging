using System;
using System.Configuration;
using System.Collections.Generic;
using System.Linq;
using System.Text;

using Generic.Library;
using Test.Winter2011.Jms;
using Apache.NMS;
using Apache.NMS.Util;
using Apache.NMS.ActiveMQ;

using Apache.NMS.ActiveMQ.Commands;

using Microsoft.Practices.Unity;
using Microsoft.Practices.Unity.Configuration;

namespace CNAStaging.Library
{
    public interface IDataSerializer
    {
        void Write(StagingInfo staging);
    }

    public class DataSerializerLoader
    {
        public static IDataSerializer getDataSerializer()
        {
            return new DataSerializer();
        }

        public static IDataSerializer getDataSerializer(StagingClassesDataContext datactx)
        {
            return new DataSerializer(datactx);
        }
    }

    static public class XmlOptionHelper
    {
        private static readonly ILogger log = Logger.GetLogger(typeof(XmlOptionHelper));

        static public XElementOptions GetXElementOption(StagingInfo staging)
        {
            XElementOptions currentopt = new XElementOptions();
            var packageoptions = ((staging.Package != null) ? staging.Package.Options : "").Split(';') ;
            var names = Enum.GetNames(typeof(XElementOptions));

            foreach (string opt in packageoptions)
            {
                if (names.Contains(opt))
                {
                    currentopt = (XElementOptions)Enum.Parse(typeof(XElementOptions), opt, true);
                    log.Info("changing option {0} in DataSerializer::Write", currentopt.ToString());
                }
            }
            log.Info("using option {0} in DataSerializer::Write", currentopt.ToString());

            return currentopt;
        }
    }

    public class UnityDataSerializerLoader
    {
        static string getDataSerializerType()
        {
            string dataserializer_type = "dbonly";
            if (!string.IsNullOrEmpty(System.Configuration.ConfigurationManager.AppSettings["dataserializer_type"]))
                dataserializer_type = System.Configuration.ConfigurationManager.AppSettings["dataserializer_type"];

            return dataserializer_type;
        }

        public static IDataSerializer getDataSerializer()
        {

            var myContainer = new UnityContainer().LoadConfiguration();
            var dataserializer = myContainer.Resolve<IDataSerializer>(getDataSerializerType());
            return dataserializer;
        }

        public static IDataSerializer getDataSerializer(StagingClassesDataContext datactx)
        {
            var myContainer = new UnityContainer().LoadConfiguration();

            var dataserializer = myContainer.Resolve<IDataSerializer>(getDataSerializerType(), new ParameterOverrides() { { "dc", datactx } });

            return dataserializer;
        }
    }

    class NullDataSerializer : IDataSerializer
    {

        private static readonly ILogger log = Logger.GetLogger(typeof(NullDataSerializer));
        StagingClassesDataContext _dc;
        public NullDataSerializer()
        {
            //log.Info("DataSerializer::ctor");
        }
        public NullDataSerializer(StagingClassesDataContext dc)
        {
            //log.Info("DataSerializer::ctor");
            _dc = dc;
        }
        /// <summary>
        /// Write - calcola il nome del file in base all' ufficio e scrive il file
        /// </summary>
        /// <param name="codUff">codice ufficio</param>
        /// <param name="lst">lista record </param>
        public void Write(StagingInfo staging)
        {
            // provincia
            // ambiente
            // CNAStaging
            // stato = 0
            // DataCreazione = DateTime.Now
            // nome        evento --> 
            // operazione  
            XElementOptions currentopt = XmlOptionHelper.GetXElementOption(staging);


            foreach (var o in staging.Records)
            {
                log.Debug("DataSerializer::Write {0}", o);
                // TODO implement write on some support - db, file,...  - in format xml, json,...
                FullResultContainer r = o as FullResultContainer;
                // if (r.XmlResult != null && !r.XmlResult.IsEmpty)
                if (r.XmlResult.ToXElement(currentopt) != null)
                {
                    var s = new StagingStorage()
                    {
                        ambiente = r.Ambiente,
                        data_creazione = r.DataCreazione,
                        blob = r.XmlResult.ToXElement(currentopt),
                        eventoid = r.PaccoOid,
                        nomeevento = r.NomeEvento,
                        tipooperazione = r.TipoOperazione,
                        producer = r.Producer,
                        provincia = r.Provincia,
                        stato = r.Stato
                    };
                }
                else
                    log.Warning("DataSerializer::Write - XmlResult empty or null");
            }

            log.Debug("DataSerializer::Write - call {0}", "SubmitChanges");
        }
    }

    class DataSerializer : IDataSerializer
    {

        private static readonly ILogger log = Logger.GetLogger(typeof(DataSerializer));
        StagingClassesDataContext _dc;
        public DataSerializer ()
        {
            //log.Info("DataSerializer::ctor");
        }
        public DataSerializer (StagingClassesDataContext dc)
        {
            //log.Info("DataSerializer::ctor");
            _dc = dc;
        }
        /// <summary>
        /// Write - calcola il nome del file in base all' ufficio e scrive il file
        /// </summary>
        /// <param name="codUff">codice ufficio</param>
        /// <param name="lst">lista record </param>
        public void Write(StagingInfo staging)
        {
            // provincia
            // ambiente
            // CNAStaging
            // stato = 0
            // DataCreazione = DateTime.Now
            // nome        evento --> 
            // operazione  
            XElementOptions currentopt = XmlOptionHelper.GetXElementOption(staging);


            foreach (var o in staging.Records)
            {
                log.Debug("DataSerializer::Write {0}", o);
                // TODO implement write on some support - db, file,...  - in format xml, json,...
                FullResultContainer r = o as FullResultContainer;
                // if (r.XmlResult != null && !r.XmlResult.IsEmpty)
                if (r.XmlResult.ToXElement(currentopt) != null)
                {
                    var s = new StagingStorage()
                    {
                        ambiente = r.Ambiente,
                        data_creazione = r.DataCreazione,
                        blob = r.XmlResult.ToXElement(currentopt),
                        eventoid = r.PaccoOid,
                        nomeevento = r.NomeEvento,
                        tipooperazione = r.TipoOperazione,
                        producer = r.Producer,
                        provincia = r.Provincia,
                        stato = r.Stato
                    };

                    _dc.StagingStorages.InsertOnSubmit(s);
                }
                else
                    log.Warning("DataSerializer::Write - XmlResult empty or null");
            }

            log.Debug("DataSerializer::Write - call {0}", "SubmitChanges");
            _dc.SubmitChanges();

        }
    }

    class DbJMSDataSerializer : IDataSerializer
    {
        private static readonly ILogger log = Logger.GetLogger(typeof(DbJMSDataSerializer));

        //string tplXML = "<blob ambiente=\"{0}\" classe=\"{1}\" data_creazione=\"{2}\" provincia=\"{3}\" rootpacco=\"{4}\" tipoevento=\"{5}\" tipoxml=\"{6}\" utente=\"{7}\">{8}</blob>"; 

        //string BROKER_URI =  ConfigurationManager.AppSettings["BROKER_URI"]; // "tcp://localhost:61616";
        //string QUEUE_NAME = ConfigurationManager.AppSettings["QUEUE_NAME"]; // "test.queue";

        public string  BROKER_URI { get; set; }
        public string  QUEUE_NAME { get; set; }

        public string XMLTemplate  { get; set; }

        StagingClassesDataContext _dc;
       

        public DbJMSDataSerializer()
        {
        }
        public DbJMSDataSerializer(StagingClassesDataContext dc)
        {
            _dc = dc;
          
           

        }

        /// <summary>
        /// Write - calcola il nome del file in base all' ufficio e scrive il file
        /// </summary>
        /// <param name="codUff">codice ufficio</param>
        /// <param name="lst">lista record </param>
        public void Write(StagingInfo staging)
        {
            // provincia
            // ambiente
            // CNAStaging
            // stato = 0
            // DataCreazione = DateTime.Now
            // nome        evento --> 
            // operazione  


            QueueConnectionFactory factory = new QueueConnectionFactory(new ConnectionFactory(BROKER_URI));

            using (QueueConnection connection = factory.CreateConnection(QUEUE_NAME))
            {
                using (SimpleQueuePublisher publisher = connection.CreateSimpleQueuePublisher())
                {
                    XElementOptions currentopt = XmlOptionHelper.GetXElementOption(staging);

                    foreach (var o in staging.Records)
                    {
                        log.Debug("DbJMSDataSerializer::Write {0}", o);
                        // TODO implement write on some support - db, file,...  - in format xml, json,...
                        FullResultContainer r = o as FullResultContainer;
                        // if (r.XmlResult != null && !r.XmlResult.IsEmpty)
                        var currXmlResult = r.XmlResult.ToXElement(currentopt);

                        if (currXmlResult != null)
                        {
                            var s = new StagingStorage()
                            {
                                ambiente = r.Ambiente,
                                data_creazione = r.DataCreazione,
                                blob = currXmlResult,
                                eventoid = r.PaccoOid,
                                nomeevento = r.NomeEvento,
                                tipooperazione = r.TipoOperazione,
                                producer = r.Producer,
                                provincia = r.Provincia,
                                stato = r.Stato
                            };
                            string msg = String.Format(this.XMLTemplate, r.Ambiente, r.NomeEvento, r.DataCreazione.ToString("s"), r.Provincia, currXmlResult.Name, r.TipoOperazione, r.NomePacco, r.Producer, r.XmlResult.ToString());

                            _dc.StagingStorages.InsertOnSubmit(s);
                            _dc.SubmitChanges();
                            publisher.SendMessage(msg);
                        }
                        else
                            // [prima del 2017 era warning...]
                            log.Error("DbJMSDataSerializer::Write - XmlResult empty or null");
                    }
                }
            }

            log.Debug("DbJMSDataSerializer::Write - call {0}", "SubmitChanges");
        }
    }

    class DbFileDataSerializer : IDataSerializer
    {
        private static readonly ILogger log = Logger.GetLogger(typeof(DbFileDataSerializer));

        public string OUTPUT_FOLDER { get; set; }
        public string ERROR_FOLDER { get; set; }
        public string XMLTemplate { get; set; }

        StagingClassesDataContext _dc;

        FileWriter _fw = null;

        // TODO: piu' brutta di cosi' non sipuo' fare l'inizializzazione usando DI (ie IUnity) - ( che il Signore del sw mi perdoni..)
        private void Init()
        {
            if (_fw == null) _fw = new FileWriter(OUTPUT_FOLDER, ERROR_FOLDER);

        }
        public DbFileDataSerializer()
        {
        }
        public DbFileDataSerializer(StagingClassesDataContext dc)
        {
            _dc = dc;
        }

        /// <summary>
        /// Write - calcola il nome del file in base all' ufficio e scrive il file
        /// </summary>
        /// <param name="codUff">codice ufficio</param>
        /// <param name="lst">lista record </param>
        public void Write(StagingInfo staging)
        {
            if (_fw == null) Init();
            // provincia
            // ambiente
            // CNAStaging
            // stato = 0
            // DataCreazione = DateTime.Now
            // nome        evento --> 
            // operazione  

            XElementOptions currentopt = XmlOptionHelper.GetXElementOption(staging);

            foreach (var o in staging.Records)
            {
                log.Debug("DbFileDataSerializer::Write {0}", o);
                // TODO implement write on some support - db, file,...  - in format xml, json,...
                FullResultContainer r = o as FullResultContainer;
                // if (r.XmlResult != null && !r.XmlResult.IsEmpty)
                var currXmlResult = r.XmlResult.ToXElement(currentopt);


                if (currXmlResult != null)
                {
                    var s = new StagingStorage()
                    {
                        ambiente = r.Ambiente,
                        data_creazione = r.DataCreazione,
                        blob = currXmlResult,
                        eventoid = r.PaccoOid,
                        nomeevento = r.NomeEvento,
                        tipooperazione = r.TipoOperazione,
                        producer = r.Producer,
                        provincia = r.Provincia,
                        stato = r.Stato
                    };
                    string msg = String.Format(this.XMLTemplate, r.Ambiente, r.NomeEvento, r.DataCreazione.ToString("s"), r.Provincia, currXmlResult.Name, r.TipoOperazione, r.NomePacco, r.Producer, r.XmlResult.ToString());


                    // NOW:   si scrive CSV su file + xml originale su db (rem: CSV = funzione da xml (ogni Xml produce sempre e solo un CSV (...))


                    // TODO: sicuramente da cambiare.. 
                    //      a) per utilizzare parametri piu' "sensati"
                    //      b) per verificare l'utilizzo degli uffici cui spedire il file
                    //
                    var CSVOutput = new Xml2CsvHelper().GetValueAsCSV(currXmlResult);

                    _fw.Write(r.Provincia, r.Ambiente, "000", DateTime.Now.ToString("yyyyMMddHHmmssff"), r.PaccoOid, CSVOutput);

                    _dc.StagingStorages.InsertOnSubmit(s);

                    _dc.SubmitChanges();
                }
                else
                    // [prima del 2017 era warning...]
                    log.Error("DbFileDataSerializer::Write - XmlResult empty or null");
            }

            log.Debug("DbFileDataSerializer::Write - call {0}", "SubmitChanges");
        }
    }

}

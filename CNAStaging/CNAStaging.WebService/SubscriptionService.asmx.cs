using System;
using System.Configuration;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using Generic.Library;
using CNAStaging.Library;

namespace CNAStaging.WebService
{
    using EventKey   = System.Int32;
    using ServiceKey = System.Int32;

  

    /// <summary>
    /// Summary description for Service1
    /// </summary>
    [WebService(Namespace = "http://cnainformatica.it/PublicSubscribeService")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    // To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
    // [System.Web.Script.Services.ScriptService]
    public class SubscriptionService : System.Web.Services.WebService
    {
        private static readonly ILogger log = Logger.GetLogger(typeof(SubscriptionService));
        private string ConnectionString = String.Empty;
        public SubscriptionService()
        {
            string connectionStringFormat = ConfigurationManager.AppSettings["connection_string_format"];
            string databaseKey = String.Format(connectionStringFormat, ConfigurationManager.AppSettings["database_tag"]);
            ConnectionString = ConfigurationManager.ConnectionStrings[databaseKey].ConnectionString;
            log.Info("Starting SubscriptionService");
        }

        [WebMethod]
        public string HelloWorld()
        {
            log.Info("SubscriptionService::HelloWorld");
            return "Hello World from SubscriptionService";
        }

        [WebMethod]
        public ServiceKey SubscribeService(string provincia, string ambiente, string nomepacco, string uri, EventKey[] keys)
        {
            try
            {
                log.Info("SubscriptionService::SubscribeService");
                using (StagingClassesDataContext dc = new StagingClassesDataContext(ConnectionString))
                {
                    CNAStaging.Library.Iscrizione ix = new CNAStaging.Library.Iscrizione();
                    ix.provincia = provincia;
                    ix.ambiente = ambiente;
                    ix.abilitata = 1;
                    ix.data_sottoscrizione = DateTime.Now;
                    ix.nome_pacco = nomepacco;
                    ix.uri = uri;
                    dc.Iscriziones.InsertOnSubmit(ix);
                    dc.SubmitChanges();

                    if (ix.oid > 0)
                        foreach (EventKey key in keys)
                        {
                            try
                            {
                                dc.ExecuteCommand("INSERT INTO Staging_IscrizioneEvento(oid_iscrizione,oid_evento) VALUES({0},{1})",
                                                   ix.oid, key);
                            }
                            catch (Exception ex) // specializzare con duplicate key
                            {
                                log.Error(String.Format("Subscription::Service SubscribeService - Provincia {0} Ambiente {1} Pacco {2} ", provincia, ambiente, nomepacco), ex);
       
                            }
                        }
                    return ix.oid;
                }
            }
            catch (Exception ex)
            {
                log.Error(String.Format("Subscription::Service SubscribeService - Provincia {0} Ambiente {1} NomePacco {2} ", provincia, ambiente, nomepacco), ex);
                return 0;    
            }
        }
        [WebMethod]
        public bool UnSubscribeService(string provincia, string ambiente, ServiceKey key)
        {
            try
            {

                log.Info("SubscriptionService::UnSubscribeService");
                using (StagingClassesDataContext dc = new StagingClassesDataContext(ConnectionString))
                {
                    int status = dc.ExecuteCommand("DELETE FROM Staging_Iscrizione where oid={0} and provincia={1} and ambiente={2}",
                                                    key, provincia, ambiente);
                    if (status > 0)
                     status +=  dc.ExecuteCommand("DELETE FROM Staging_IscrizioneEvento where oid_iscrizione={0} ",
                                                    key, provincia, ambiente);
                    return status > 0;
                }
            }
            catch (Exception ex)
            {
                log.Error(String.Format("Subscription::Service UnSubscribeService - Provincia {0} Ambiente {1} Iscrizione {2} ", provincia, ambiente, key), ex);
                throw ex;
            }
        }

        [WebMethod]
        public bool AddEventToService(string provincia, string ambiente, ServiceKey key1, EventKey key2)
        {
            try
            {
                log.Info("SubscriptionService::AddEventToService"); 
                using (StagingClassesDataContext dc = new StagingClassesDataContext(ConnectionString))
                {
                    return dc.ExecuteCommand("INSERT INTO Staging_IscrizioneEvento(oid_iscrizione,oid_evento) VALUES ({0},{1}) ",
                                                    key1, key2) > 0;
                }
            }
            catch (Exception ex)
            {
                log.Error(String.Format("Subscription::Service AddEventFromService - Provincia {0} Ambiente {1} Iscrizione {2} Evento {3}",provincia,ambiente,key1,key2) , ex);
                throw ex;  
            }
        }

        [WebMethod]
        public bool RemoveEventFromService(string provincia, string ambiente, ServiceKey key1, EventKey key2)
        {
            try
            {

                log.Info("SubscriptionService::RemoveEventFromService");
                using (StagingClassesDataContext dc = new StagingClassesDataContext(ConnectionString))
                {
                    return dc.ExecuteCommand("DELETE FROM Staging_IscrizioneEvento where oid_iscrizione={0} and oid_evento={1} ",
                                                    key1, key2) > 0;
                }
            }
            catch (Exception ex)
            {
                log.Error(String.Format("Subscription::Service RemoveEventFromService - Provincia {0} Ambiente {1} Iscrizione {2} Evento {3}", provincia, ambiente, key1, key2), ex);
                throw ex;
            }
        }


        [WebMethod]
        public ModelloEvento[] GetEventList(string provincia, string ambiente)
        {
            try
            {
                log.Info("SubscriptionService::GetEventList");

                using (StagingClassesDataContext dc = new StagingClassesDataContext(ConnectionString))
                {
                    var lst = (from evento in dc.ModelloEventos  where evento.provincia == provincia && evento.ambiente == ambiente  select evento);
                    var lst1= (from evento in dc.ModelloEventos  where (evento.provincia == "*" && evento.ambiente == ambiente) ||
                                                                       (evento.provincia == "*" && evento.ambiente == "*")
                               select evento);
                    
                    // riempio la lista serializzabile    

                    List<ModelloEvento> lista = new List<ModelloEvento>();
                    foreach (CNAStaging.Library.ModelloEvento ev in lst)
                        lista.Add(new ModelloEvento(ev.oid, ev.descrizione, ev.provincia, ev.ambiente, ev.nome_classe, ev.nome_operazione));
                   
                    foreach (CNAStaging.Library.ModelloEvento ev in lst1)
                        if ( lista.Find( m => m.NomeClasse == ev.nome_classe && m.NomeOperazione == ev.nome_operazione) == null) 
                            lista.Add(new ModelloEvento(ev.oid, ev.descrizione, ev.provincia, ev.ambiente, ev.nome_classe, ev.nome_operazione));
                 
                    return lista.ToArray();
                }
            }
            catch (Exception ex)
            {
                log.Error(String.Format("Subscription::Service GetEventList - Provincia {0} Ambiente {1} ", provincia, ambiente), ex);
                throw ex;
            }
        }

        [WebMethod]
        public Iscrizione[] GetServiceList(string provincia, string ambiente)
        {
            try
            {

                log.Info("SubscriptionService::GetServiceList");
                using (StagingClassesDataContext dc = new StagingClassesDataContext(ConnectionString))
                {
                    var lst = (from iscrizione in dc.Iscriziones
                               where
                                   (iscrizione.provincia == provincia && iscrizione.ambiente == ambiente)
                               select iscrizione).OrderBy(ix => ix.oid);
                    // riempio la lista serializzabile    

                    List<Iscrizione> lista = new List<Iscrizione>();
                    foreach (CNAStaging.Library.Iscrizione ix in lst)
                    {
                        Iscrizione iscrizione = new Iscrizione()
                                                        {
                                                            Oid = ix.oid,
                                                            Provincia = ix.provincia,
                                                            Ambiente = ix.ambiente,
                                                            NomePacco = ix.nome_pacco
                                                        };
                        List<ModelloEvento> lx = new List<ModelloEvento>();
                        foreach(CNAStaging.Library.IscrizioneEvento iev in ix.IscrizioneEventos)
                        {
                            CNAStaging.Library.ModelloEvento ev = iev.ModelloEvento;
                            lx.Add(new ModelloEvento(ev.oid, ev.descrizione, ev.provincia, ev.ambiente, ev.nome_classe, ev.nome_operazione));
                        }
                        iscrizione.Eventi = lx.ToArray();
                        lista.Add(iscrizione);
                    }
                    return lista.ToArray();
                }
            }
            catch (Exception ex)
            {
                log.Error(String.Format("Subscription::Service GetServiceList - Provincia {0} Ambiente {1} ", provincia, ambiente), ex);
                throw ex;
            }
        }
    }

    [Serializable]
    public class ModelloEvento
    {
        public EventKey Oid { get;  set; }
        public string Descrizione { get;  set; }
        public string Provincia { get;  set; }
        public string Ambiente { get;  set; }
        public string NomeClasse { get;  set; }
        public char NomeOperazione { get;  set; }

        public ModelloEvento()
        {
        }

        public ModelloEvento(EventKey oid, string desc, string prov, string amb, string classe, char? op)
        {
            Oid = oid;
            Descrizione = desc;
            Provincia = prov;
            Ambiente = amb;
            NomeClasse = classe;
            NomeOperazione = op ?? '*';
        }
    }

    [Serializable]
    public class Iscrizione
    {
        public ServiceKey Oid { get;  set; }
        public string Provincia { get;  set; }
        public string Ambiente { get;  set; }
        public string NomePacco { get;  set; }
        public ModelloEvento[] Eventi { get;  set; }

        public Iscrizione()
        {
        }

    }

}

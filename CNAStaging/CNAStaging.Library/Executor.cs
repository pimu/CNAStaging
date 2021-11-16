#define TRACE_PERFORMANCE
#define KEY_INTERNAL
using System;
//using System.Collections;

using System.Collections.Generic;

using System.Reflection;
using System.Linq;
using System.Text;

using Generic.Library;

using System.Data.Linq;
using System.Data.SqlClient;
using System.Data;
using System.Data.Common;

using System.Xml.Linq;
using System.Data.Linq.Mapping;


namespace CNAStaging.Library
{

    public enum XElementOptions { None, PreserveWhitespace };

    public static class Extensions
    {
        public static XElement ToXElement(this string current, XElementOptions option)
        {
            return (option == XElementOptions.PreserveWhitespace) ? ToXElementWithPreserveWhitespace(current) : ToXElement(current);
        }

        public static XElement ToXElement(this string current)
        {
            XDocument xel = XDocument.Load(new System.IO.StringReader(current));
            return xel.Document.Root;
        }

        public static XElement ToXElementWithPreserveWhitespace(this string current)
        {
            XDocument xel = XDocument.Load(new System.IO.StringReader(current), System.Xml.Linq.LoadOptions.PreserveWhitespace);
            xel.Root.SetAttributeValue(XNamespace.Xml + "space", "preserve");
            return xel.Document.Root;
        }

        public static IEnumerable<Dictionary<string, object>> ExecuteQuery(
            this DataContext ctx, string query)
        {

            using (DbCommand cmd = ctx.Connection.CreateCommand())
            {

                cmd.CommandText = query;

                ctx.Connection.Open();

                using (DbDataReader rdr =

                    cmd.ExecuteReader(CommandBehavior.CloseConnection))
                {

                    while (rdr.Read())
                    {
                        Dictionary<string, object> curr = new Dictionary<string, object>();

                        object[] res = new object[rdr.FieldCount];
                        rdr.GetValues(res);

                        for (int i = 0; i < rdr.FieldCount; i++)
                            curr.Add(rdr.GetName(i), rdr.GetValue(i));

                        yield return curr;
                    }
                }
            }
        }
    }


    public class LinqDataHelper
    {

        static public MappingSource StagingDataContextMapping(string newprefix, string match, string filemappinguri ="")
        {
            string pathtostagclasmap = string.IsNullOrEmpty(filemappinguri) ? System.IO.Path.Combine(System.IO.Path.GetDirectoryName(System.Reflection.Assembly.GetExecutingAssembly().Location), "StagingClassesMapping.map") : filemappinguri;
            string result = LinqDataHelper.TransformDataContextTablenameMapping(pathtostagclasmap, GlobalContext.Instance.StagingPrefixTable, "staging");

            return XmlMappingSource.FromXml(result);
        }
        /// <summary>
        /// Funzione per trasformare mapping Xml di un modello LinqToSql (file .dbml) cambiando nomi delle tabelle SQl
        /// Si assume che i nomi delle tabelle siano della forma 
        ///     [dbo.{match}nnnnnnnn] 
        ///     per cui dopo le tabelle da mappare dovranno chiamarsi 
        ///     [dbo.{prefix}{match}nnnnnnnn]
        /// </summary>
        /// <param name="filemappinguri"></param>
        /// connection string a database
        /// <param name="newprefix"></param>
        /// prefisso da aggiungere alle tabelle diche si chiamano staging ...
        /// <returns>
        /// Ritorna stringa Xml relativa a mapping di LinqToSql in formato Xml (generato con SqlMetal)
        /// Se prefix e' nullo o stringa vuota non fa niente.
        /// </returns>
        static public string TransformDataContextTablenameMapping(string filemappinguri, string newprefix, string match)
        {

            //XDocument data = XDocument.Load("C:\\projects\\CNAStaging\\CNAStaging\\CNAStaging.Library\\StagingClassesMapping.map");
            XDocument data = XDocument.Load(filemappinguri);
            XNamespace intns = data.Root.Name.Namespace;

            if (!string.IsNullOrEmpty(newprefix))
                foreach (XElement el in data.Descendants(intns + "Table"))
                    foreach (XAttribute att in el.Attributes("Name"))
                    {
                        if (att.Value.StartsWith("dbo." + match, StringComparison.OrdinalIgnoreCase))
                        {
                            string[] attsplitted = att.Value.Split('.');
                            el.SetAttributeValue("Name", attsplitted[0] + "." + newprefix + attsplitted[1]);
                        }
                    }

            return data.ToString();
        }


        /// <summary>
        /// funzione per avere OperationSourceContext dinamico e cosi' potersi svincolare dallo schema dbo dei db di tipo MD_*
        /// </summary>
        /// <param name="filemappinguri"></param>
        /// <param name="newschema"></param>
        /// <param name="match"></param>
        /// <returns></returns>
        static public MappingSource OperationSourceContextMapping(string newschema, string match, string filemappinguri ="")
        {
            string pathtofilemap = string.IsNullOrEmpty(filemappinguri) ? System.IO.Path.Combine(System.IO.Path.GetDirectoryName(System.Reflection.Assembly.GetExecutingAssembly().Location), "OperationsSourceMapping.map") : filemappinguri;
            string result = LinqDataHelper.TransformDataContextSchemaMapping(pathtofilemap, newschema);

            return XmlMappingSource.FromXml(result);
        }

        /// <summary>
        /// Funzione per trasformare mapping Xml di un modello LinqToSql (file .dbml) cambiando schema agli oggetti SQl (table, view, stored, etc)
        /// Si assume che i nomi degli oggetti siano della forma 
        ///     [{match}.nnnnnnnn]          dove {match} == dbo
        ///     per cui dopo gli oggetti da mappare dovranno chiamarsi 
        ///     [{newschema}.nnnnnnnn]
        /// </summary>
        /// <param name="filemappinguri"></param>
        /// connection string a database
        /// <param name="newschema"></param>
        /// nuovo schema ...
        /// <param name="match"></param>
        /// dbo
        /// <returns>
        /// Ritorna stringa Xml relativa a mapping di LinqToSql in formato Xml (generato con SqlMetal)
        /// Se newschema e' nullo o stringa vuota non fa niente.
        /// </returns>
        static public string TransformDataContextSchemaMapping(string filemappinguri, string newschema, string match = "dbo")
        {

            //XDocument data = XDocument.Load("C:\\projects\\CNAStaging\\CNAStaging\\CNAStaging.Library\\StagingClassesMapping.map");
            XDocument data = XDocument.Load(filemappinguri);
            XNamespace intns = data.Root.Name.Namespace;

            if (!string.IsNullOrEmpty(newschema))
                foreach (XElement el in data.Descendants())
                    foreach (XAttribute att in el.Attributes("Name"))
                    {
                        if (att.Value.StartsWith(match + ".", StringComparison.OrdinalIgnoreCase))
                        {
                            string[] attsplitted = att.Value.Split('.');
                            el.SetAttributeValue("Name", newschema + "." + attsplitted[1]);
                        }
                    }

            return data.ToString();
        }


        static public DataTable ToDataTable(System.Data.Linq.DataContext ctx, object query)
        {
            if (query == null)
            {
                throw new ArgumentNullException("query");
            }

            IDbCommand cmd = ctx.GetCommand(query as IQueryable);
            SqlDataAdapter adapter = new SqlDataAdapter();
            adapter.SelectCommand = (SqlCommand)cmd;
            DataTable dt = new DataTable("sd");

            try
            {
                cmd.Connection.Open();
                adapter.FillSchema(dt, SchemaType.Source);
                adapter.Fill(dt);
            }
            finally
            {
                cmd.Connection.Close();
            }
            return dt;
        }

        static List<Dictionary<string, string>> f(DataContext dc, string slqstmnt)
        {

            SqlConnection conn = new SqlConnection(dc.Connection.ConnectionString);

            SqlDataAdapter adapter = new SqlDataAdapter();
            SqlCommand sqlcmd = conn.CreateCommand();
            sqlcmd.CommandText = slqstmnt;

            List<Dictionary<string, string>> result = new List<Dictionary<string, string>>();

            SqlDataReader sqlrdr = sqlcmd.ExecuteReader();
            
            while (sqlrdr.Read())
            {
                Dictionary<string, string> curr = new Dictionary<string, string>();

                for (int i = 0; i < sqlrdr.FieldCount; i++ )
                    curr.Add(sqlrdr.GetName(i), sqlrdr[i].ToString());

                result.Add(curr);
            }

            return result;
        }
    }

    /// <summary>
    /// Executor - espone il metodo per produrre il pacco da spedire
    ///            tiene in cache i dati che servono
    /// </summary>

    public class FullResultContainer
    {
        public static string globProvincia = GlobalContext.Instance.Provincia;
        public static string globAmbiente = GlobalContext.Instance.Ambiente;
        public static string globProducer = "CNAStaging";
        public static int    globStato = 0;

        // provincia
        // ambiente
        // CNAStaging
        // stato = 0
        // DataCreazione = DateTime.Now
        // nome        evento --> 
        // operazione  
        string _Provincia = GlobalContext.Instance.Provincia;
        string _Ambiente = GlobalContext.Instance.Ambiente;
        string _Producer = "CNAStaging";
        int _Stato = 0;
        DateTime _DataCreazione = DateTime.Now;
        int _PaccoOid;
        string _NomePacco;
        string _NomeEvento;
        char? _TipoOperazione;
//        System.Xml.Linq.XElement _XmlResultXElement;
        string _XmlResult;

        public string Provincia
        {
            get { return _Provincia; }
            set { _Provincia = value; }
        }

        public string Ambiente
        {
            get { return _Ambiente; }
            set { _Ambiente = value; }
        }

        public string Producer
        {
            get { return _Producer; }
            set { _Producer = value; }
        }

        public int Stato
        {
            get { return _Stato; }
            set { _Stato = value; }
        }

        public DateTime DataCreazione
        {
            get { return _DataCreazione; }
            set { _DataCreazione = value; }
        }

        public int PaccoOid
        {
            get { return _PaccoOid; }
            set { _PaccoOid = value; }
        }
        public string NomePacco
        {
            get { return _NomePacco; }
            set { _NomePacco = value; }
        }

        public string NomeEvento
        {
            get { return _NomeEvento; }
            set { _NomeEvento = value; }
        }

        public char? TipoOperazione
        {
            get { return _TipoOperazione; }
            set { _TipoOperazione = value; }
        }


        public string XmlResult
        {
            get { return _XmlResult; }
            set { _XmlResult = value; }
        }

        public void init()
        {
            this.DataCreazione = DateTime.Now;

            this.Provincia = FullResultContainer.globProvincia;
            this.Ambiente = FullResultContainer.globAmbiente;
            this.Producer = FullResultContainer.globProducer;
            this.Stato = FullResultContainer.globStato;
        }

    }

    public class Executor
    {
        private static readonly ILogger log = Logger.GetLogger(typeof(Executor));

        // datacontext di lavoro - con tutte i dati di subscribption
      
        // datacontext da dove vengon presi i dati veri e propri - dovrebbe/potrebbe essere in sola lettura
        private OperationsSourceDataContext _observed_dc;
        
        private CachePackageInfo _cache = null;
        private Dictionary<string, Tuple<Dictionary<int, string>, Dictionary<string, int>>> _cacheTableColumns = new Dictionary<string, Tuple<Dictionary<int, string>, Dictionary<string, int>>>();


        public Executor(CachePackageInfo cache, OperationsSourceDataContext observeddc)
        {
            this._cache = cache;
            this._observed_dc = observeddc;
            
        }

        class ColumnIdName
        {
            public short ColId { get; set; }
            public string Name { get; set; }
        }

        private Tuple<Dictionary<int, string>, Dictionary<string, int>> GetSchema(string table)
        {
            try
            {
                if (!_cacheTableColumns.ContainsKey(table))
                {
                    //
                    // 2015-01-21: oggi abbiamo scoperto che esiste uno schema nuovo (neb) che porta nuove table, 
                    // tra cui una con stesso nome di quelle nello schema dbo ...
                    //
                    string qry = @"SELECT C.COLID as COLID, C.NAME  FROM SYSCOLUMNS C
                               INNER JOIN SYSOBJECTS O ON C.ID = O.ID
                               INNER JOIN sys.schemas s on O.uid=s.principal_id and s.name='dbo'
                               WHERE O.NAME ={0} ORDER BY C.COLID";


                    log.Info("Executor::GetSchema Tabella {0}", table);

                    Dictionary<int, string> dict = new Dictionary<int, string>();
                    // Effetti collaterali...
                    Dictionary<string, int> dictNames = new Dictionary<string, int>();
                    var results = _observed_dc.ExecuteQuery<ColumnIdName>(qry, table);

                    foreach (var o in results)
                    {
                        dict.Add(o.ColId, o.Name);
                        dictNames.Add(o.Name, o.ColId);
                    }
                    _cacheTableColumns.Add(table, new Tuple<Dictionary<int, string>, Dictionary<string, int>>(dict, dictNames));

                }
                return _cacheTableColumns[table];
            }
            catch (Exception ex)
            {
                log.Error("Executor::GetSchema - Tabella " + table, ex);
                return null;
            }
        }

        /// <summary>
        /// ritorna la lista dei nomi delle colonne corrispondenti a columns, lista di indici ottenuta da colsupd (vedi SqlServer COLUMNS_UPDATED)
        /// </summary>
        /// <param name="columns"></param>
        /// <param name="table"></param>
        /// <returns></returns>
        private List<string> GetColumns(int[] columns, string table)
        {
            List<string> lst = new List<string>();
            Dictionary<int, string> dict = GetSchema(table).Item1;
            if (columns == null || columns.Length == 0)
                foreach(int c in dict.Keys)
                  lst.Add(dict[c]);
            else
            {
                foreach (int c in columns)
                    lst.Add(dict[c + 1]); // NB qui si usa -1 perche' c'e' mismatch tra colums_udpated (parte da 0) e posizione colonne(parte da 1)
            }
            return lst;
        }

        /// <summary>
        ///  ritorna la lista degli indici delle colonne corrispondenti ai nomi delle colonne modificate, ottenuta con opportuna udf
        /// </summary>
        /// <param name="columnnames"></param>
        /// <param name="table"></param>
        /// <returns></returns>
        private List<int> GetColumnIds(string[] columnnames, string table)
        {
            List<int> lst = new List<int>();
            Dictionary<string, int> dict = GetSchema(table).Item2;
            if (!(columnnames == null || columnnames.Length == 0))
                foreach (string c in columnnames)
                    // NB qui si usa -1 perche' c'e' mismatch tra colums_udpated (parte da 0) e posizione colonne(parte da 1)
                    lst.Add(dict[c]-1);
            return lst;
        }



        struct X { public string description;  public char operation; public string table; public long? oid; };

        //public PackageInfo GetPackageInfo(OperationLogAll op)
        //{
        //    PackageInfo result = null;
        //    try
        //    {

        //        string key = GetKeyPackageInfo(op.Operation, op.TableName, op.RecordOid);
        //        if (_cachePackageInfo.ContainsKey(key))
        //            result =_cachePackageInfo[key];
        //    }
        //    catch (Exception ex)
        //    {
        //        log.Error("Executor::GetPackageInfo - recupero PackageInfo fallito{0} " + op.ToString(), ex); 
        //    }
        //    return result;
        //}

        public List<PackageInfo> GetPackageInfo(OperationLogAll op)
        {
            List<PackageInfo> result = new List<PackageInfo>();
            try
            {
                foreach (X x in new X[] { 
                    new X() { description = "specific key", operation = op.Operation, table = op.TableName, oid = op.RecordOid } ,
                    new X() { description = "key per table", operation = GlobalContext.Instance.OperationDefault, table = op.TableName, oid = op.RecordOid } ,
                    new X() { description = "key per operation", operation = op.Operation, table = GlobalContext.Instance.TableDefault, oid = op.RecordOid } ,
                    new X() { description = "key per everything", operation = GlobalContext.Instance.OperationDefault, table = GlobalContext.Instance.TableDefault, oid = op.RecordOid }
                })
                {
                    var cachePackageInfo = _cache.GetPackageInfo();
                    string key = _cache.GetKeyPackageInfo(x.operation, x.table, x.oid);
                    if (cachePackageInfo.ContainsKey(key))
                        // ### NB A.2 - cosi' vengono aggiounti tutti i PackageInfo per data key
                        //              ora invece si aggiungono solo quelli con KEYQUERY null o con key calcolate
                        result.AddRange(cachePackageInfo[key]);
                }
            }
            catch (Exception ex)
            {
                log.Error("Executor::GetPackageInfo - recupero PackageInfo fallito{0} " + op.ToString(), ex);
            }

            // [2013-03-01] - pietro
            // NB: questo OrderBy e' per avere sequenza Pagp PagIOf PagDOf nel caso di multi paccchi per stesso evento!!!
            return result.OrderBy( s => s.PaccoOid ).ToList();
        }

        #region 

        public List<StagingInfo> CreateStagingData(PackageInfo info, OperationLogAll op)
        {
            long oid = 0;

#if TRACE_PERFORMANCE
            DateTime startTime = DateTime.Now;
#endif
            log.Info("Executor::CreateStagingData start");

            List<StagingInfo> result = new List<StagingInfo>();


            // TODO trattare la key bene!!
            //string query = info.Records[0].Stmt;
            //var lstKey = _dc.ExecuteQuery(typeof(Key), query, oid);

            oid = op.Oid;
 
            // TODO PERSONALIZZARE L' ECCEZIONE
            if (oid == 0) throw new Exception("Oid non trovato per variazione " + op.ToString());

            //List<int> queryconchiavediversa = new List<int>() {23};
            // legge  i record e li mette in arraylist di oggetti
            // nel    caso potrebbe iniettare la chiave
            // attenzione in codice ufficio viene iniettato priva di scrivere il file
            // in modo da non duplicare i dati di lettura
            // TODO PERSONALIZZARE L' ECCEZIONE
            
            // TODO  mettere un tipo di contenitore per i risultati in xml
            Type resultContainer = typeof(FullResultContainer);
            string PkeyHex = String.Empty;
            string BeforeVersionHex = String.Empty;
            // si veda sopra l'extension IEnumerable<Dictionary<string, object>> 
            List<Dictionary<string, object>> keyparams = null;
            if (!string.IsNullOrEmpty(info.Records[0].KeyStmt))
            {
                // rem very well:  
                // for every object modified in op
                //              {0} --> Tablename
                //              {1} --> Oid
                //              {2} --> OidEnte
                //              {3} --> OidPersona
                //              {4} --> Pkey
                //              {5} --> Before_Version
                //              {6} --> Agente
                PkeyHex = BitConverter.ToString(op.RecordPkey.ToArray()).Replace("-", string.Empty).Insert(0, "0x");
                BeforeVersionHex = BitConverter.ToString(op.Before_Version == null ? (new byte[]{0,0,0,0,0,0,0,0}) : op.Before_Version.ToArray()).Replace("-", string.Empty).Insert(0, "0x");
                string keyqrycommand = string.Format(info.Records[0].KeyStmt, op.TableName, op.RecordOid, op.EnteOid, op.PersonaOid, PkeyHex, BeforeVersionHex, op.Agente);
                log.Debug("Executor:: query for key to be found: {0}", keyqrycommand);

                keyparams = _observed_dc.ExecuteQuery(keyqrycommand).ToList();
            }
            else
            {
                keyparams = new List<Dictionary<string, object>>() { new Dictionary<string, object>() };
            }

            foreach (Dictionary<string, object> keydict in keyparams)
            {

                StagingInfo oi = new StagingInfo(info);
                foreach (RecordInfo r in info.Records)
                {
                    // step1: per generare query sql "realistica"
                    List<string> columns = GetColumns(GlobalContext.Instance.OpsLogUpdateAllColumns? null : op.GetColumns(), op.TableName);

                    // NOTABENE  aggiunta di eventuali campi obbligatori (ie OID)
                    foreach (string key in FieldMapper.MandatoryFields)
                    {
                        if (!columns.Contains(key))
                            columns.Insert(0,FieldMapper.GetValueOfMandatoryField(key));
                    }

                    // NOTABENE  trasformazione di eventuali campi con qualceh trasformazione (ie PKEY, VERSION, ...)
                    foreach (string key in FieldMapper.Keys)
                    {
                        if (columns.Remove(key))
                            columns.Add(FieldMapper.GetValue(key));
                    }

                    string query_in_use = r.Stmt;
                    // [pietro 2012-03-01]:: logging too much lines
                    //log.Debug("Executor:: query before replace {0}", query_in_use);
                    foreach (string k in keydict.Keys) 
                    {
                        query_in_use = query_in_use.Replace(k, keydict[k].ToString());
                    }
                    // [pietro 2012-03-01]:: logging too much lines
                    //log.Debug("Executor:: query after replace {0}", query_in_use);

                    string localBeforeVersionHex = BitConverter.ToString(op.Before_Version == null ? (new byte[] { 0, 0, 0, 0, 0, 0, 0, 0 }) : op.Before_Version.ToArray()).Replace("-", string.Empty).Insert(0, "0x");
                    string step1Query = string.Format(query_in_use, op.TableName, op.RecordOid, String.Join(",", columns.ToArray()), null, null, localBeforeVersionHex);

                    // step2: per generare query sql che faccia "match" con il resulttype (vedi sopra class ResultContainer) ...
                    bool ignoringOutput = false;
                    string step2Query = string.Format("SELECT CAST(({0}) as Xml) as XmlResult", step1Query);
                    if (step1Query.StartsWith("#IGNOREOUTPUT:"))
                    {
                        step2Query = step1Query.Replace("#IGNOREOUTPUT:","");
                        ignoringOutput = true;
                    } else
                    {
                        step2Query = string.Format("SELECT CAST(({0}) as Xml) as XmlResult", step1Query);
                    }


                    log.Debug("Executor:: ExecuteQuery con query {0} e parametri ({1},{2},{3}) ", step2Query, op.TableName, op.RecordOid,PkeyHex);

                    var lst = _observed_dc.ExecuteQuery(resultContainer, step2Query, op.TableName, op.RecordOid);
                    foreach (object o in lst)
                    {
                        FullResultContainer curr_res = o as FullResultContainer;
                        if (curr_res != null)
                        {
                            // NB 2.a: not sufficit initialization in class member ...
                            curr_res.init();

                            // TODO verifichiamo se e cosa ci va in NomeEvento ...
                            //curr_res.NomeEvento = info.Pacco;
                            curr_res.NomeEvento = op.TableName;
                            curr_res.TipoOperazione = op.Operation;
                            curr_res.PaccoOid = info.PaccoOid;
                            curr_res.NomePacco = info.NomePacco;
                            oi.Records.Add(curr_res);
                        }
                        else
                        {
                            if (!ignoringOutput)
                                log.Warning("Executor::CreateStagingData  scartato pacchetto per null value [{0} - {1}]", op.TableName, op.RecordOid);
                            else
                                log.Warning("Executor::CreateStagingData  pacchetto con ignored output [{0} - {1}]", op.TableName, op.RecordOid);
                        }
                    }

                    result.Add(oi);
                }
            }
#if TRACE_PERFORMANCE
            TimeSpan ts = DateTime.Now - startTime;
            log.Info("Executor::CreateStagingData  pacchetto creato in {0} millisecondi", ts.Milliseconds);
#endif
            // bisogna fare il check dei records obbligatori nel pacchetto
            log.Info("Executor::CreateStagingData end");
            return result;

        }

        #endregion

        // NB: prima era static
        public bool IsOperationOfInterest(PackageInfo info, OperationLogAll op)
        {
            // controlla se la variazione ha interessato almeno una colonna 
            // da inviare ad Osra

            // TODO verificare cosa deve succedere in INSERT quando cols e' null 
            var cols = new int[] { };
            bool extraColumnstest = true;

            // from bitmask (Binary) to list of int's (List<int>)
            if (op.ColsUpd != null)
            {
                byte[] colsupd = op.ColsUpd.ToArray();
                cols = Enumerable.Range(0, colsupd.Length * 8).Aggregate(
                    new List<int>(),
                    (l, c) => { int ib = c / 8; int m = 1 << (c % 8); if ((colsupd[ib] & m) != 0) l.Add(c); return l; },
                    l => l.ToArray());


                // info.OptionsForRecords deve contenere le TABLENAME per cui vale l'estensione legata alla column Extra, in tal caso va valutata anche la presenza dentro le colonne "realmente" modificate)
                if (info.IsExtraColumnsInterestedInto(op.TableName))
                {
                    var colsExtra = new int[] { };
                    if (!string.IsNullOrEmpty(op.Extra))
                    {
                        string[] extranames = op.Extra.Split(',');
                        var listofcolsextra = GetColumnIds(extranames, op.TableName);
                        colsExtra = listofcolsextra.ToArray();
                        log.Debug("Executor::IsOperationOfInterest con nome pacco {0} e table {1}: {2}", info.Pacco, op.TableName, op.Extra);
                    }
                    extraColumnstest = info.IsColumsInList(colsExtra);
                }
            }

            // info.IsColumsInList(cols) == true se almeno un numero presente in cols e' tra le colonne "interessanti" (COLUPD/COLUPD_NOMI)
            return op.Operation == 'I' || op.Operation == 'D' || (info.IsColumsInList(cols) && extraColumnstest);
        }

        public bool HasInterestTo(OperationLogAll op)
        {
            // dice a quale table/oggetto si e' interessati
            // return true;
            return GetPackageInfo(op).Count > 0;
        }

        public OperationLogAll get_NextOpsLogAll(long? oid)
        {
            // #### quando si decidera' di mettere in linea la versione + veloce
            return _observed_dc.get_NextOpsLogAllV2(oid).Single();
            // return _dc.get_NextOpsLogAll().Single();
        }

        public OperationLogAll get_NextOpsLogAll_NewGen(long? oid, out long? logoid)
        {
            OperationLogAll tobereturned = new OperationLogAll();
            logoid = null;

            var resultlist = _observed_dc.spGetNextBatchForSubscription(GlobalContext.Instance.OpsLogService,oid);
            foreach(var result in resultlist)  
            {
                tobereturned = new OperationLogAll()
                {
                    Oid = result.oid,
                    Operation = result.operation,

                    TableName = result.table_name,
                    TableOid = result.table_oid,

                    RecordOid = result.record_oid,
                    RecordPkey = result.record_pkey,

                    EnteOid = result.ente_oid,                    
                    PersonaOid = result.persona_oid,

                    ColsUpd = result.cols_upd,
                    Extra = result.extra,

                    Before_Version = result.before_version,
                    Agente = result.agente
                };

                var invoke = _observed_dc.spRegisterCurrentSubscriptionSend(GlobalContext.Instance.OpsLogService, result.oid, result.oid).Single();

                logoid = invoke.oid;
                // ### notevole trucco per farne al piu' uno solo ...
                break;
            }

            return tobereturned;
        }

        public int? confirm_NextOpsLogAll_NewGen(long? logoid, DateTime peerdate)
        {
            return confirm_NextOpsLogAll_NewGen(logoid, peerdate, 2);
        }

        public int? confirm_NextOpsLogAll_NewGen(long? logoid, DateTime peerdate, int? status)
        {
            // #### quando si decidera' di mettere in linea la versione + veloce
            var result = _observed_dc.spRegisterCurrentSubscriptionClosed(GlobalContext.Instance.OpsLogService, logoid, peerdate, status).Single();
            return result.Column1;
        }


    }
}

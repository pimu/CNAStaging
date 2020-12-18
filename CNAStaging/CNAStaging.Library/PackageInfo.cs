using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

using System.Reflection;
using Generic.Library;
using System.IO;

namespace CNAStaging.Library
{
    public class KeyParam
    {
        public string nome { get; private set; }
        public string valore { get; private set; }
    }

    public class PackageInfo
    {
        public const string MatchAllChar = "*";

        private static readonly ILogger log = Logger.GetLogger(typeof(PackageInfo));

        // directory contenente gli eventuali file con le query sql
        private static string SQLFileDirectory = null; //Path.Combine(System.AppDomain.CurrentDomain.BaseDirectory, "SQLFile");

       

        public int PaccoOid { get; private set; }
        public string NomePacco { get; private set; }
        public string Pacco { get; private set; }
        private List<int> Columns = null;
        public  List<RecordInfo> Records { get; private set; }

        public List<KeyParam> Params { get; private set; }

        public string Options { get; private set; }
        public string[] OptionsForRecords { get; private set; }

        static PackageInfo()
        {
            log.Debug(string.Format("PackageInfo::static_ctor: AppDomain.CurrentDomain.BaseDirectory: {0}", AppDomain.CurrentDomain.BaseDirectory));
            log.Debug(string.Format("PackageInfo::static_ctor: AppDomain.CurrentDomain.RelativeSearchPath: {0}", AppDomain.CurrentDomain.RelativeSearchPath));
            SQLFileDirectory = Path.Combine(Path.GetDirectoryName(Assembly.GetExecutingAssembly().Location), "SQLFile");   
        }


        /// <summary>
        /// GetQueryFromFileOrDatabase controlla se la query e' sul file ho nello statement proveniente da database
        /// </summary>
        /// <param name="query"></param>
        /// <returns></returns>
        private string GetQueryFromFileOrDatabase(string query)
        {
            if (!String.IsNullOrEmpty(query) &&  query.StartsWith("FILE:", StringComparison.OrdinalIgnoreCase))
            {
                string filename = Path.Combine(SQLFileDirectory, query.Substring(5).Trim());
                if (File.Exists(filename))
                    query = File.ReadAllText(filename);
                else throw new FileLoadException("File non trovato " + filename);
            }
            return query;
        }

        internal PackageInfo(DipendenzaPacco o)
        {
            Pacco = o.PACCO;
            NomePacco = o.Paccos.NOMEPACCO;

            // ricava le colonne di interesse per osdra (se null tutte le colonne sono di interesse)
            if (!String.IsNullOrEmpty(o.COLUPD))
            {
                Columns = new List<int>();
                string[] strs = o.COLUPD.Split(',');
                foreach (string s in strs)
                    Columns.Add(int.Parse(s));
            }
            Records = new List<RecordInfo>();
            // genera la lista dei records a partire
            Pacco p = o.Paccos;
            string nome = "R" + p.PACCO;
            PaccoOid = (int)p.OID;

            log.Debug("PackageInfo::ctor - pacco {2} con record({0},{1}, {2}, ...)", nome, (p != null && p.STMT != null) ? p.STMT.Substring(0, 12) + " ..." : "", p.PACCO, o.KEYQUERY ?? "null");
            
            // Controlla se esiste il file con la query su file oppure ritorna quella scolpita nel database

            string stmtQuery = GetQueryFromFileOrDatabase(p.STMT);
            string keyQuery  = GetQueryFromFileOrDatabase(o.KEYQUERY);
            Records.Add(new RecordInfo(nome, stmtQuery, keyQuery));

            Options = GlobalContext.Instance.OptionsForPacco(this.Pacco);
            OptionsForRecords = GlobalContext.Instance.OptionsForPaccoRecords(this.Pacco);
        }

        internal PackageInfo(int OidPacco,string PaccoName, List<RecordInfo> recs)
        {
            PaccoOid = OidPacco;
            Pacco = PaccoName;

            // ricava le colonne di interesse per osdra (se null tutte le colonne sono di interesse)

            Records = new List<RecordInfo>();
            // genera la lista dei records a partire da array di input
            foreach (RecordInfo r in recs)
            {
                string nome = r.Nome;
                log.Debug("PackageInfo::ctor - pacco {2} con record({0},{1}, ...)", nome, r.Stmt.Substring(0, 12) + " ...", Pacco);
                Records.Add(r);
            }
            Options = GlobalContext.Instance.OptionsForPacco(this.Pacco);
            OptionsForRecords = GlobalContext.Instance.OptionsForPaccoRecords(this.Pacco);
        }
        internal bool IsColumsInList(int[] cols)
        {
            // se non sono presenti colonne vuol dire che ogni colonna genera un variazione 
            if (Columns == null || Columns.Count == 0)
                return true;
            foreach (int c in cols)
                if (Columns.Contains(c)) 
                 return true;
            return false;
        }

        public string GetFmtInformation()
        {
            return String.Format("PackageInfo - Pacco={0}", Pacco);
        }

        public bool IsExtraColumnsInterestedInto(string tablename)
        {
            return OptionsForRecords.Contains(tablename) || OptionsForRecords.Contains(MatchAllChar);
        }
    }
}
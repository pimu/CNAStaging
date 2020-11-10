using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

using System.Data.Linq.Mapping;

namespace CNAStaging.Library
{
    public class CachePackageInfo
    {
        #region Lettura nella Cache dei pacchetti e delle dipendenze
        Dictionary<string, List<PackageInfo>> _cachePackageInfo = new Dictionary<string, List<PackageInfo>>();

        public CachePackageInfo()
        {
            CreateCachePackageInfo();
        }

        public  Dictionary<string, List<PackageInfo>> GetPackageInfo()
        {
            return _cachePackageInfo;
        }

        private void CreateCachePackageInfo()
        {
            GlobalContext context = GlobalContext.Instance;
            string pathtostagclasmap = System.IO.Path.Combine(System.IO.Path.GetDirectoryName(System.Reflection.Assembly.GetExecutingAssembly().Location), "StagingClassesMapping.map");
            MappingSource newmapfromXml = LinqDataHelper.StagingDataContextMapping(pathtostagclasmap, GlobalContext.Instance.StagingPrefixTable, "staging");

            using (StagingClassesDataContext dc = new StagingClassesDataContext(context.ConnectionString, newmapfromXml))
            {
                _cachePackageInfo.Clear();
                foreach (DipendenzaPacco o in dc.DipendenzaPaccos)
                {
                    string currkey = GetKeyPackageInfo(o.TIPO_OPER, o.CLASSE, 0);
                    if (!_cachePackageInfo.ContainsKey(currkey))
                        _cachePackageInfo.Add(currkey, new List<PackageInfo>() { new PackageInfo(o) });
                    else
                        _cachePackageInfo[currkey].Add(new PackageInfo(o));
                }
                // TODO  sistemare meglio (magari in globalcontext) tutte queste cosine...
                //PackageInfo defaultpackage = new PackageInfo(
                //    1,
                //    "Default", 
                //    new List<RecordInfo>() {
                //        new RecordInfo("RDefault","SELECT CONVERT(VARCHAR(32),PKEY,1) AS PKEYHEX,{2} FROM {0} WHERE OID={1} FOR XML AUTO,ELEMENTS XSINIL")
                //    });
                //_cachePackageInfo.Add("Default", defaultpackage);
            }
        }

        public  string GetKeyPackageInfo(char operazione, string table, long? oid)
        {
            return String.Format("{0}{1}", operazione, table).ToUpper();
        }
        #endregion


    }
}

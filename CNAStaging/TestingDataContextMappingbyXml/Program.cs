using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data.Linq;
using System.Data.Linq.Mapping;
using CNAStaging.Library;
using System.Configuration;

namespace TestingDataContextMappingbyXml
{
    static public class myExtensions
    {
        public static void Display(this DataContext  current)
        {
            Console.WriteLine("current xmlmappingsource: {0}", current.Mapping.MappingSource.ToString());
            Console.WriteLine("ctx.Connection: {0}", current.Connection);
            Console.WriteLine("ctx.DatabaseExists(): {0}", current.DatabaseExists());
            Console.WriteLine("ctx.Mapping.ContextType: {0}", current.Mapping.ContextType);
            Console.WriteLine("ctx.Mapping.DatabaseName: {0}", current.Mapping.DatabaseName);
        }

        public static void Display(this OperationLogAll current)
        {
            Console.WriteLine("Oid: {0}", current.Oid);
            Console.WriteLine("TableName: {0}", current.TableName);
            Console.WriteLine("Status: {0}", current.Status);
            Console.WriteLine("Extra: {0}", current.Extra);
            Console.WriteLine("ColsUpd: {0}", current.ColsUpd);
        }

    }
    class Program
    {
        static void Main(string[] args)
        {
            //string s = "dbo.staging";
            //if (s.StartsWith("dbo.staging",StringComparison.OrdinalIgnoreCase))
            //    Console.WriteLine("{0} is {1} + {2}",s, s.Split('.')[0],s.Split('.')[1]);

            GlobalContext context = GlobalContext.Instance;

            StagingClassesDataContext ctx = new StagingClassesDataContext();
            string dbname = ctx.Mapping.DatabaseName;
            XmlMappingSource xmlcurr = ctx.Mapping.MappingSource as XmlMappingSource;
            if (xmlcurr != null)
                Console.WriteLine("current xmlmappingsource: {0}", xmlcurr.ToString());

            Console.WriteLine("current contexttype: {0}", ctx.Mapping.ContextType.ToString());
            
            MappingSource currmap = XmlMappingSource.FromUrl("StagingClassesMapping.map");
            
            StagingClassesDataContext ctxnew = new StagingClassesDataContext(dbname, currmap);
            XmlMappingSource newxmlcurr = ctxnew.Mapping.MappingSource as XmlMappingSource;
//            if (newxmlcurr != null) ctxnew.Display();

            MappingSource newmapfromXml = LinqDataHelper.StagingDataContextMapping(GlobalContext.Instance.StagingPrefixTable, "staging", "StagingClassesMapping.map");
            StagingClassesDataContext dc = new StagingClassesDataContext(context.ConnectionString, newmapfromXml);
            if (dc != null) dc.Display();

            // caso per observed_database_tag == MDPP60AgneseLocal
            {
                MappingSource newmap2OpSourcefromXml = LinqDataHelper.OperationSourceContextMapping(GlobalContext.Instance.NewSchema, GlobalContext.Instance.DefaultSchema, "OperationsSourceMapping.map");
                OperationsSourceDataContext observeddc = new OperationsSourceDataContext(context.ObservedConnectionString, newmap2OpSourcefromXml);
                if (observeddc != null) observeddc.Display();
                var lastOps = observeddc.get_NextOpsLogAllV2(0);
                foreach (var o in lastOps) o.Display();
            }

            // caso per     
            //          observed_database_tag == PandoraProd10
            //          newschema == obs
            {

                string connectionStringFormat = ConfigurationManager.AppSettings["connection_string_format"];

                string observdeddatabaseKey = String.Format(connectionStringFormat, "PandoraProd10");
                string ObservedConnectionString = ConfigurationManager.ConnectionStrings[observdeddatabaseKey].ConnectionString;

                MappingSource newmap2OpSourcefromXml = LinqDataHelper.OperationSourceContextMapping("obs", GlobalContext.Instance.DefaultSchema, "OperationsSourceMapping.map");
                OperationsSourceDataContext observeddc = new OperationsSourceDataContext(ObservedConnectionString, newmap2OpSourcefromXml);
                if (observeddc != null) observeddc.Display();
                var lastOps = observeddc.get_NextOpsLogAllV2(0);
                foreach (var o in lastOps) o.Display();
            }


        }
    }
}

using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

using System.Data.Linq;
using System.Data.Linq.Mapping;
using CNAStaging.Library;

namespace TestingDataContextMappingbyXml
{
    class Program
    {
        static void Main(string[] args)
        {
            string s = "dbo.staging";
            if (s.StartsWith("dbo.staging",StringComparison.OrdinalIgnoreCase))
                Console.WriteLine("{0} is {1} + {2}",s, s.Split('.')[0],s.Split('.')[1]);

            StagingClassesDataContext ctx = new StagingClassesDataContext();
            string dbname = ctx.Mapping.DatabaseName;
            XmlMappingSource xmlcurr = ctx.Mapping.MappingSource as XmlMappingSource;
            if (xmlcurr != null)
                Console.WriteLine("current xmlmappingsource: {0}", xmlcurr.ToString());

            Console.WriteLine("current contexttype: {0}", ctx.Mapping.ContextType.ToString());
            
            MappingSource currmap = XmlMappingSource.FromUrl("StagingClassesMapping.map");

            StagingClassesDataContext ctxnew = new StagingClassesDataContext(dbname, currmap);
            XmlMappingSource newxmlcurr = ctxnew.Mapping.MappingSource as XmlMappingSource;
            if (newxmlcurr != null)
                Console.WriteLine("current new xmlmappingsource: {0}", newxmlcurr.ToString());

        }
    }
}

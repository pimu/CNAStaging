using System;
using System.Collections.Generic;
using System.Linq;
using System.Data.Linq.Mapping;
using System.Data.Linq;

using System.Text;
using System.Reflection;
using CNAStaging.Library;
using Generic.Library;

namespace CNAStaging
{
    class Program
    {
        static readonly ILogger log = Logger.GetLogger(typeof(Program));

        
        // Programma di test a regime sara' un servizio 
        static void Main(string[] args)
        {
            log.Info("Program::Main ...... avvio l' EndPoint CNAStaging");

            try
            {
                using (DataSourceEndpoint endpoint = new DataSourceEndpoint())
                {
                    endpoint.Run();
                }
            }
            catch (Exception ex)
            {
                log.Fatal("Program::Main uscita disastrosa", ex);
                System.Environment.Exit(-1);
            }

            log.Info("Program::Main ...... uscita normale");
        }

    }
}

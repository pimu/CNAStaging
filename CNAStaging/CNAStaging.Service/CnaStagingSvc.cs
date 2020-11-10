using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Diagnostics;
using System.Linq;
using System.ServiceProcess;
using System.Text;
using Generic.Library;
using CNAStaging.Library;
using System.Threading;

namespace CNAStaging.Service
{
    public partial class CnaStagingSvc : ServiceBase
    {
        

        static readonly ILogger log = Logger.GetLogger(typeof(CnaStagingSvc));
        // ### NotaService: 1) created member object of type DataSourceEndpoint 
        Thread  _therealworker = null;
        DataSourceEndpoint endpoint = null;

        public CnaStagingSvc()
        {
            InitializeComponent();
        }
        
        //void mainstartfun()
        //{
        //    Md.Osra.Program.Main(new string[0] { });
        //}

        void startfun()
        {
            endpoint = new DataSourceEndpoint();
            endpoint.Run();
        }

        protected override void OnStart(string[] args)
        {
    
            // TODO: Add code here to start your service.
            log.Debug("CnaStagingSvc::OnStart ...... avvio l' EndPoint DataSource");

            if (_therealworker == null)
            {
                _therealworker = new Thread(new ThreadStart(startfun));
                _therealworker.Start();
            }
            log.Info("Server Started");
        }

        protected override void OnStop()
        {
            // TODO: Add code here to perform any tear-down necessary to stop your service.

                // ### NotaService: 2) if exists instance then dispose it
            log.Debug("CnaStagingSvc::OnStop()");
            if (endpoint != null)
            {
                endpoint.Fermati = true;

                if (_therealworker != null) 
                    _therealworker.Join(1000 * 10);

                endpoint.Dispose();
                endpoint = null;
            }
            log.Info("Server Stopped");

        }
    }
}

using System;
using System.Collections;
using System.Collections.Generic;
using System.ComponentModel;
using System.Configuration.Install;
using System.Linq;

using System.Reflection;
using System.ServiceProcess;

namespace CnaStaging.Service
{
    [RunInstaller(true)]
    public partial class ProjectInstaller : Installer
    {
        private ServiceProcessInstaller processInstaller;
        private System.ServiceProcess.ServiceInstaller serviceInstaller;

        private const string serviceName = "CnaStagingService";
        private const string serviceDescription = "Servizio di Produzione XML CnaStaging";


        public ProjectInstaller()
        {
            //InitializeComponent();

            processInstaller = new ServiceProcessInstaller();
            processInstaller.Account = ServiceAccount.LocalService;
            serviceInstaller = new System.ServiceProcess.ServiceInstaller();
            serviceInstaller.StartType = ServiceStartMode.Automatic;
            Installers.AddRange(new Installer[] {
                                            processInstaller,
                                            serviceInstaller});

        }

        private string GetParameter(string key, string @default)
        {
            try
            {
                return Context.Parameters[key].ToString();
            }
            catch
            {
                return @default;
            }
        }

        private void InitParameter()
        {
            serviceInstaller.ServiceName = GetParameter("name", serviceName);
            serviceInstaller.DisplayName = serviceInstaller.ServiceName + " " + GetParameter("description", serviceDescription);
            serviceInstaller.Description = serviceInstaller.DisplayName;

            processInstaller.Username = GetParameter("user", null);
            processInstaller.Password = GetParameter("pwd", null);
        }

        protected override void OnBeforeUninstall(IDictionary savedState)
        {
            base.OnBeforeUninstall(savedState);
            InitParameter();
        }

        protected override void OnBeforeInstall(IDictionary savedState)
        {
            base.OnBeforeInstall(savedState);
            InitParameter();
        }


        private void serviceInstaller1_AfterInstall(object sender, InstallEventArgs e)
        {

        }

        private void serviceProcessInstaller1_AfterInstall(object sender, InstallEventArgs e)
        {

        }
    }
}

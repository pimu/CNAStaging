using System;
using System.Collections.Generic;

using System.Linq;
using System.Text;

namespace CNAStaging.Library
{
    public class StagingInfo : IDisposable  
    {
        // varie info per la spedizione

        /// <summary>
        /// StagingInfo - tolto private set per fare test
        /// </summary>
        //public PackageInfo    Package   { get; private set; }
        //public DateTime       Data      { get; private set; }
        //public string         Provincia { get; private set; }
        //public string         Ambiente  { get; private set; }
        public PackageInfo Package { get; set; }
        public DateTime Data { get;  set; }
        public string Provincia { get; set; }
        public string Ambiente { get; set; }

        public List<string>   Uffici    { get; set; }
        public List<object>   Records   { get; set; }

        /// <summary>
        /// StagingInfo - aggiunto per fare test
        /// </summary>
        public StagingInfo()
        {
            Uffici = new List<string>();
            Records = new List<object>();
        }

        /// <summary>
        /// StagingInfo - assegna l' uid e la data di produzione
        /// </summary>
        public StagingInfo(PackageInfo info)
        {
            Package = info;
            Data = DateTime.Now;

            Provincia = GlobalContext.Instance.Provincia;
            Ambiente = GlobalContext.Instance.Ambiente;

            Uffici = new List<string>();
            Records = new List<object>();
        }
      
        public string GetFmtInformation()
        {
            return String.Format("StagingInfo - Pacco={0} Tabella Visibilità={1} Provincia={2} Ambiente={3}", Package.Pacco, Provincia,Ambiente);
        }

    
        // controlla la coerenza dell' informazione
        public bool IsValid()
        {
            return true;    
        }

        public void Dispose()
        {
            Records.Clear();
            Uffici.Clear();
        }
    }
}

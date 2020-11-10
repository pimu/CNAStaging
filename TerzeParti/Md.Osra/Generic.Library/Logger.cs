using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

using log4net;

/*
 * Confina la log4net nel caso si voglia utilizzare altro tipo di libreria
 * 
 */ 

namespace Generic.Library
{

    public interface ILogger 
    {
        void Debug(string fmt, params object[] args);
        void Debug(string msg, Exception ex);
        void Info(string fmt, params object[] args);
        void Info(string msg, Exception ex);
        void Warning(string fmt, params object[] args);
        void Warning(string msg, Exception ex);
        void Error(string fmt, params object[] args);
        void Error(string msg, Exception ex);
        void Fatal(string fmt, params object[] args);
        void Fatal(string msg, Exception ex);
    }
   
    public class Logger : ILogger
    {
        private ILog log = null;


        static Logger()
        {
            log4net.Config.XmlConfigurator.Configure();
        }

        private Logger(ILog log)
        {
            this.log = log;
        }

        public static ILogger  GetLogger(Type type)
        {
            return new Logger (LogManager.GetLogger(type));
        }

        public static ILogger GetLogger(string name)
        {
            return new Logger(LogManager.GetLogger(name));
        }

        #region ILogger Members

        public void Debug(string fmt, params object[] args)
        {
            log.DebugFormat(fmt, args);
        }
       
        public void Debug(string msg, Exception ex)
        {
            log.Debug(msg, ex);
        }

        public void Info(string fmt, params object[] args)
        {
            log.InfoFormat(fmt, args);
        }

        public void Info(string msg, Exception ex)
        {
            log.Info(msg, ex);
        }

        public void Warning(string fmt, params object[] args)
        {
            log.WarnFormat(fmt, args);
        }

        public void Warning(string msg, Exception ex)
        {
            log.Warn(msg, ex);
        }

        public void Error(string fmt, params object[] args)
        {
            log.ErrorFormat(fmt, args);
        }

        public void Error(string msg, Exception ex)
        {
            log.Error(msg, ex);
        }

        public void Fatal(string fmt, params object[] args)
        {
            log.FatalFormat(fmt, args);
        }

        public void Fatal(string msg, Exception ex)
        {
            log.Fatal(msg, ex);
        }

        #endregion
    }
}

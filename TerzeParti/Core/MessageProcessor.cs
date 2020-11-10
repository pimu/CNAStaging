using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

using Apache.NMS;
using Apache.NMS.Util;
using Apache.NMS.ActiveMQ;

using Apache.NMS.ActiveMQ.Commands;

namespace Test.Winter2011.Jms
{
    public delegate void Printer(string s);


    public class MessageProcessor : IMessageProcessor
    {
        private bool errorOnNextMessage = false;
        private int numberOfErrors;
        private int errorCount = 0;

        public MessageProcessor()
            : this(false)
        {
        }

        public MessageProcessor(bool errorOnNextMessage)
            : this(errorOnNextMessage, 10)
        {
        }

        public MessageProcessor(bool errorOnNextMessage, int numberOfErrors)
        {
            this.errorOnNextMessage = errorOnNextMessage;
            this.numberOfErrors = numberOfErrors;
        }

        internal bool ErrorOnNextMessage
        {
            set
            {
                this.errorOnNextMessage = value;
            }
        }

        #region IMessageProcessor Members

        public bool ReceiveMessage(ITextMessage message)
        {
            if (message.NMSRedelivered)
            {
                Console.WriteLine("The following message is being redelivered:");
            }
            Console.WriteLine(message.Text);
            bool result = !this.errorOnNextMessage;
            if (this.errorOnNextMessage)
            {
                this.errorCount++;
                this.errorOnNextMessage = (errorCount <= numberOfErrors);
            }
            return result;

        }
        #endregion
    }

    public class FilterMessageProcessor : IMessageProcessor
    {
        bool errorOnNextMessage = false;
        string _filterForError = "Error";

        Action<string> f = delegate(string s) { Console.WriteLine(s); };

        public FilterMessageProcessor()
        { }

        public FilterMessageProcessor(string filtererror)
        {
            this._filterForError = filtererror;
        }

        public FilterMessageProcessor(string filtererror, Action<string> thisf)
        {
            this._filterForError = filtererror;
            this.f = thisf;
        }

        internal bool ErrorOnNextMessage
        {
            set
            {
                this.errorOnNextMessage = value;
            }
        }

        #region IMessageProcessor Members

        public bool ReceiveMessage(ITextMessage message)
        {
            if (message.NMSRedelivered)
            {
                f("The following message is being redelivered:");
            }
            f(message.Text);

            this.errorOnNextMessage = (message.Text.StartsWith(this._filterForError));

            bool result = !this.errorOnNextMessage;
            return result;

        }
        #endregion
    }

}

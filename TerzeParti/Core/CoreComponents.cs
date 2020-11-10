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

    public interface IMessageProcessor
    {
        bool ReceiveMessage(ITextMessage message);
    }

    public class SimpleQueuePublisher : IDisposable
    {
        private readonly IMessageProducer producer;
        private bool isDisposed = false;

        public SimpleQueuePublisher(IMessageProducer producer)
        {
            this.producer = producer;
        }

        public void SendMessage(string message)
        {
            if (!this.isDisposed)
            {
                ITextMessage textMessage = new ActiveMQTextMessage(message);
                this.producer.Send(textMessage);
            }
            else
            {
                throw new ObjectDisposedException(this.GetType().FullName);
            }
        }

        #region IDisposable Members

        public void Dispose()
        {
            if (!this.isDisposed)
            {
                this.producer.Dispose();
                this.isDisposed = true;
            }
        }

        #endregion
    }


    public class SimpleQueueListener : IDisposable
    {
        private readonly IMessageConsumer consumer;
        private bool isDisposed = false;
        private readonly IMessageProcessor processor;
        private readonly ISession session;

        public SimpleQueueListener(IMessageConsumer consumer, IMessageProcessor processor, ISession session)
        {
            this.consumer = consumer;
            MessageConsumer activeMqConsumer = this.consumer as MessageConsumer;
            if (activeMqConsumer != null)
            {
                activeMqConsumer.RedeliveryPolicy = new Apache.NMS.Policies.RedeliveryPolicy() { MaximumRedeliveries = 3 };
            }
            this.consumer.Listener += new MessageListener(OnMessage);
            this.processor = processor;
            this.session = session;
        }

        public void OnMessage(IMessage message)
        {
            ITextMessage textMessage = message as ITextMessage;
            // textMessage.Properties.SetString("", ""); header personalizzato

            if (this.processor.ReceiveMessage(textMessage))
            {
                if (this.session.Transacted) { this.session.Commit(); }
            }
            else
            {
                Console.WriteLine("Error - returning message to queue.");
                if (this.session.Transacted) { this.session.Rollback(); }
            }
        }
        #region IDisposable Members

        public void Dispose()
        {
            if (!this.isDisposed)
            {
                this.consumer.Dispose();
                this.isDisposed = true;
            }
        }

        #endregion
    }

    public class QueueConnection : IDisposable
    {
        private readonly IConnection connection;
        private readonly ISession session;
        private readonly IQueue queue;
        private bool isDisposed = false;

        public QueueConnection(IConnectionFactory connectionFactory, string queueName)
            : this(connectionFactory, queueName, AcknowledgementMode.AutoAcknowledge)
        {
        }

        public QueueConnection(IConnectionFactory connectionFactory, string queueName, AcknowledgementMode acknowledgementMode)
        {
            this.connection = connectionFactory.CreateConnection();
            this.connection.Start();
            this.session = this.connection.CreateSession(acknowledgementMode);
            this.queue = new ActiveMQQueue(queueName);
        }

        public SimpleQueuePublisher CreateSimpleQueuePublisher()
        {
            IMessageProducer producer = this.session.CreateProducer(this.queue);
            return new SimpleQueuePublisher(producer);
        }

        public SimpleQueueListener CreateSimpleQueueListener(IMessageProcessor processor)
        {
            IMessageConsumer consumer = this.session.CreateConsumer(this.queue, "2 > 1");
            return new SimpleQueueListener(consumer, processor, this.session);
        }

        #region IDisposable Members

        public void Dispose()
        {
            if (!this.isDisposed)
            {
                this.session.Dispose();
                this.connection.Stop();
                this.connection.Dispose();
                this.isDisposed = true;
            }
        }

        #endregion
    }


    public class QueueConnectionFactory
    {
        private readonly IConnectionFactory connectionFactory;

        public QueueConnectionFactory(IConnectionFactory connectionFactory)
        {
            this.connectionFactory = connectionFactory;
        }

        public QueueConnection CreateConnection(string queueName)
        {
            return new QueueConnection(this.connectionFactory, queueName);
        }

        public QueueConnection CreateTransactedConnection(string queueName)
        {
            return new QueueConnection(this.connectionFactory, queueName, AcknowledgementMode.Transactional);
        }
    }
}

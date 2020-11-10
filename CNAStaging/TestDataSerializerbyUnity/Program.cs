using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

using CNAStaging.Library;
using System.Data.Linq.Mapping;

using Microsoft.Practices.Unity;
using Microsoft.Practices.Unity.Configuration;

using System.Xml.Linq;

namespace TestDataSerializerbyUnity
{
    public class myDataSerializerLoader
    {
        static string getDataSerializerType()
        {
            string dataserializer_type = "dbonly";
            if (!string.IsNullOrEmpty(System.Configuration.ConfigurationManager.AppSettings["dataserializer_type"]))
                dataserializer_type = System.Configuration.ConfigurationManager.AppSettings["dataserializer_type"];

            return dataserializer_type;
        }

        public static IDataSerializer getDataSerializer()
        {

            var myContainer = new UnityContainer().LoadConfiguration();
            var dataserializer = myContainer.Resolve<IDataSerializer>(getDataSerializerType());
            return dataserializer;
        }

        public static IDataSerializer getDataSerializer(StagingClassesDataContext datactx)
        {
            var myContainer = new UnityContainer().LoadConfiguration();

            var dataserializer = myContainer.Resolve<IDataSerializer>(getDataSerializerType(), new ParameterOverrides() { { "dc", datactx } });

            return dataserializer;
        }
    }


    /// <summary>
    /// [2011-05-03 - pietro] qualche dato su performance 
    /// 
    ///     con 1000 iterazioni su db locale con xml oiccolio e su activemq locale abbiamo:
    ///     null data serializer:             10 millisec/1000 
    ///     db data serializer:         ca. 3000 millisec/1000      da cui ca. 3 msec/write
    ///     db + JMS data serializer:  ca. 10000 millisec/1000      da cui ca. 10 msec/write
    /// </summary>

    class Program
    {
        private static readonly Generic.Library.ILogger log = Generic.Library.Logger.GetLogger(typeof(Program));

        static void Main(string[] args)
        {           
            string pathtostagclasmap = System.IO.Path.Combine(System.IO.Path.GetDirectoryName(System.Reflection.Assembly.GetExecutingAssembly().Location), "StagingClassesMapping.map");
            MappingSource newmapfromXml = LinqDataHelper.StagingDataContextMapping(pathtostagclasmap, GlobalContext.Instance.StagingPrefixTable, "staging");

            using (StagingClassesDataContext dc = new StagingClassesDataContext(GlobalContext.Instance.ConnectionString, newmapfromXml))
            {
                IDataSerializer writerEngine = myDataSerializerLoader.getDataSerializer(dc);

                List<StagingInfo> staginglist = create_staginglist();

                DateTime now = DateTime.Now;
                int N = 10;
                
                log.Info("Write::Start by type {0} [{1} iterations]", writerEngine.GetType().Name, staginglist.Count*N);

                for (int i=0; i < N; i++)
                    foreach (StagingInfo staging in staginglist)
                        writerEngine.Write(staging);

                TimeSpan d = (DateTime.Now - now);
                log.Info("Write::End   [{0} millisec]", d.Milliseconds+d.Seconds*1000+d.Minutes*1000*60);

            }
        }

        static List<StagingInfo> create_staginglist()
        {
            string myxml = @"<Orzo name=""bimbo"">12</Orzo>";
            XDocument mydoc = XDocument.Load(new System.IO.StringReader(myxml));

            string myxml2 = @"<Orzo name=""bimbo"">1222222</Orzo>";
            XDocument mydoc2 = XDocument.Load(new System.IO.StringReader(myxml2));
            return new List<StagingInfo>() { 
                        new StagingInfo() { Ambiente = "A", 
// [novembre 2016] prima era cosi'
//                            Records = new List<object>() { new FullResultContainer() { Ambiente = "A", XmlResult = mydoc.Root} } 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "A", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "B", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "B", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "A", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "A", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "B", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "B", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "A", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "A", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "B", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "B", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "A", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "A", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "B", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "B", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "A", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "A", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "B", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "B", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "A", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "A", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "B", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "B", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "A", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "A", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "B", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "B", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "A", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "A", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "B", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "B", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "A", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "A", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "B", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "B", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "A", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "A", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAA", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "AAAAA", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "AAAAA", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "B", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "B", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBB", XmlResult = myxml2} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBB", XmlResult = myxml} } 
                        }, 
                        new StagingInfo() { Ambiente = "BBBBB", 
                            Records = new List<object>() { new FullResultContainer() { Ambiente = "BBBBB", XmlResult = myxml2} } 
                        }, 
                };
        }

    }
}

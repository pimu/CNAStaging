using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

using System.Xml.Linq;

namespace CNAStaging.Library
{
    public static class ListStringExtensions
    {
        public static List<string> AppendStringTo(this List<string> l, string stringValue)
        {
            List<string> newl = new List<string>();
            foreach (string q in l)
                newl.Add(q + stringValue);
            return newl;
        }

        public static List<string> Combines(this List<string> l1, List<string> l2)
        {
            List<string> newl = new List<string>();
            foreach (string q in l1)
                foreach (string q2 in l2)
                    newl.Add(q + q2);
            return newl;
        }

        public static void Display(this List<string> l, string prefix = "")
        {
            foreach (string q in l)
                Console.WriteLine(prefix + q);
        }

    }
    public static class XElementExtension
    {
        public static string InnerXML(this XElement el)
        {
            var reader = el.CreateReader();
            reader.MoveToContent();
            return reader.ReadInnerXml();
        }
    }
    public class Xml2CsvHelper
    {
        static public bool debug = false;

        const string defaultDelimiter = ";";
        public string recordDelimiter { get; protected set; }
        public Xml2CsvHelper() { recordDelimiter = defaultDelimiter;  }
        public Xml2CsvHelper(string currDelimiter) { recordDelimiter = currDelimiter; }


        public List<string> GetValueAsCSV(XElement qnode)
        {
            var result = GetValueText(qnode, new List<string>() { "" });

            var newresult = new List<string>();
            foreach (string s in result)
            {
                if (s.EndsWith(recordDelimiter)) newresult.Add(s.Substring(0, s.Length - recordDelimiter.Length)); else newresult.Add(s);

            }
            return newresult;
        }

        public List<string> GetValueText(XElement qnode, List<string> result)
        {
            List<string> newresult = result;

            if (!qnode.HasElements)
            {
                string s = ((qnode.FirstNode != null) ? qnode.FirstNode.ToString(SaveOptions.DisableFormatting) : "") + recordDelimiter;
                newresult = newresult.AppendStringTo(s);
            }
            else
            {
                List<string> newresultX = new List<string>() { "" };

                List<Tuple<string, List<string>>> buffer = new List<Tuple<string, List<string>>>();

                foreach (XElement qinode in qnode.Elements())
                {
                    List<string> currresult = GetValueText(qinode, result);
                    if (debug) currresult.Display("into ..:");

                    if (buffer.Count > 0)
                    {
                        if (buffer.Last().Item1 == qinode.Name.LocalName)
                        {
                            buffer.Last().Item2.AddRange(currresult);
                        }
                        else
                            buffer.Add(new Tuple<string, List<string>>(qinode.Name.LocalName, currresult));
                    }
                    else
                        buffer.Add(new Tuple<string, List<string>>(qinode.Name.LocalName, currresult));
                }
                foreach (Tuple<string, List<string>> elem in buffer)
                {
                    newresultX = newresultX.Combines(elem.Item2);
                }
                newresult = newresultX;
            }

            return newresult;
        }


        public void VisitXml(XElement qnode, int level, string qname)
        {
            Console.WriteLine("node: {0} at level {1}", qnode.Name, level);

            string accname = qname + "/" + qnode.Name;

            if (!qnode.HasElements)
            {
                string s = ((qnode.FirstNode != null) ? qnode.FirstNode.ToString(SaveOptions.DisableFormatting) : "") + recordDelimiter;
                Console.WriteLine("node: {0}[{3}] at level {1} (value: {2})", qnode.Name, level, s, accname);
            }
            else
            {
                foreach (XElement qinode in qnode.Elements())
                {
                    VisitXml(qinode, level + 1, accname);
                }
            }
        }

    }


}

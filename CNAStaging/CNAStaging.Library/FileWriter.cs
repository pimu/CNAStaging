using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using Generic.Library;

namespace CNAStaging.Library
{
    class FileWriter
    {
        private static readonly ILogger log = Logger.GetLogger(typeof(FileWriter));

        // Directory di lavoro dove vengono scritti i file
        private string WorkingFolder { get; set; }
        private string RejectedFolder { get; set; }

        const string defaultFileFormatstring = "{0}{1}{2}_SIS_{3:000000000000}_{4}.MSG";
        private string FileFormatstring { get; set; }
        private string FileFormatstringRejected { get; set; }

        public FileWriter(string workingFolder, string errorFolder, string fileFormat = defaultFileFormatstring)
        {
            log.Info("FileWriter::ctor  WorkingFolder={0} ErrorFolder={1}", workingFolder, errorFolder);
            WorkingFolder = workingFolder;
            RejectedFolder = errorFolder;
            FileFormatstring = fileFormat ?? defaultFileFormatstring;
            FileFormatstringRejected = FileFormatstring.Replace(".MSG", ".SCR");
        }
        /// <summary>
        /// Write - calcola il nome del file in base all' ufficio e scrive il file
        /// </summary>
        /// <param name="codUff">codice ufficio</param>
        /// <param name="lst">lista record </param>
        public void Write(string codprov, string ambiente, string coduff, string guid, long id, List<string> content)
        {
            string filename = System.IO.Path.Combine(WorkingFolder, String.Format(FileFormatstring, codprov, coduff, ambiente.Substring(0, 1), id, guid));
            // ### A3.a: ToLower a causa di file naming su linux - case sensitive...
            filename = filename.ToLower();

            Write(filename, content);
        }

        /// <summary>
        /// WriteRejected - calcola il nome del file in base all' ufficio e scrive il file
        /// </summary>
        /// <param name="codUff">codice ufficio</param>
        /// <param name="lst">lista record </param>
        public void WriteRejected(string codprov, string ambiente, string coduff, string guid, long id, List<string> content)
        {
            string filename = System.IO.Path.Combine(RejectedFolder, String.Format(FileFormatstringRejected, codprov, coduff, ambiente.Substring(0, 1), id, guid));
            // ### A3.a: ToLower a causa di file naming su linux - case sensitive...
            filename = filename.ToLower();

            Write(filename, content);
        }

        private void Write(string filename, List<string> content)
        {
            // TODO - verificare se evitare anche la chiamata quando la lista e' vuota.
            if (content.Count == 0)
            {
                log.Warning("FileWriter::Write Filename {0} non creato per lista vuota", filename);
                return;
            }


            string tmpfilename = filename + ".lock";
            try
            {
                System.IO.File.WriteAllLines(filename, content);
            }
            catch (Exception ex)
            {
                log.Error("FileWriter::Write filename " + filename + " fallito", ex);
                throw ex;
            }
            finally
            {
                if (System.IO.File.Exists(tmpfilename)) System.IO.File.Move(tmpfilename, filename);
            }

        }


    }
}


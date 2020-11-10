using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace CNAStaging.Library
{
    public class RecordInfo
    {
        public RecordInfo()
        {
        }

        public RecordInfo(string nome, string stmt, string keystmt)
        {
            Nome = nome;
            Stmt = stmt;
            KeyStmt = keystmt;
        }

        public Type    Type         { get; private set; }
        public string  Nome         { get; private set; }
        public string  Stmt         { get; private set; }

        public string  KeyStmt      { get; private set; }
    
    }
}

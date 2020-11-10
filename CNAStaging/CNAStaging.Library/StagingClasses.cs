
namespace CNAStaging.Library
{
  using System;
  using System.Collections.Generic;
  using System.Linq;
    partial class Iscrizione
    {
    }

    partial class IscrizioneEvento
    {
    }

    public partial class StagingClassesDataContext
    {
    }

    public partial class OperationLogAll
    {
        public override string ToString()
        {
            //return string.Format("Op={0} Classe={1} Oid={2}", Operation, TableName, Oid);
            return ToStringFull();
        }

        public string ToStringFull()
        {
            return string.Format("Op={0} Classe={1} Oid={2} EnteOid={3} PersonaOid={4} RecordPkey={5}", Operation, TableName, Oid, EnteOid, PersonaOid, RecordPkey);
        }

        public int[] GetColumns()
        {
            var cols = new int[] { };
            if (ColsUpd != null)
            {
                byte[] colsupd = ColsUpd.ToArray();
                cols = Enumerable.Range(0, colsupd.Length * 8).Aggregate(
                    new List<int>(),
                    (l, c) => { int ib = c / 8; int m = 1 << (c % 8); if ((colsupd[ib] & m) != 0) l.Add(c); return l; },
                    l => l.ToArray());
            }
            return cols;
        }
    }
}

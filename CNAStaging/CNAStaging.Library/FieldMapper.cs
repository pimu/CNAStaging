using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace CNAStaging.Library
{
    class FieldMapper
    {
        static Dictionary<string, string> fieldmappingconfig = new Dictionary<string, string>();
        static Dictionary<string, string> fieldmandatoryconfig = new Dictionary<string, string>();

        static FieldMapper()
        {
            fieldmappingconfig.Add("PKEY", "CONVERT(VARCHAR(32),PKEY,1) AS PKEY");
            //fieldmappingconfig.Add("VERSION", "CONVERT(VARCHAR(32),CAST(VERSION AS VARBINARY(32)),1) AS VERSION");
            fieldmappingconfig.Add("VERSION", "CAST(VERSION AS BIGINT) AS VERSION");

            fieldmandatoryconfig.Add("OID", "OID");
        }

        static public string[] Keys
        {
            get
            {
                return fieldmappingconfig.Keys.ToArray();
            }
        }

        static public string GetValue(string field)
        {
                string keytofind = field.ToUpper();
                return fieldmappingconfig.ContainsKey(keytofind) ? fieldmappingconfig[keytofind] : field;
        }

        static public string[] MandatoryFields
        {
            get
            {
                return fieldmandatoryconfig.Keys.ToArray();
            }
        }


        static public string GetValueOfMandatoryField(string field)
        {
            string keytofind = field.ToUpper();
            return fieldmandatoryconfig.ContainsKey(keytofind) ? fieldmandatoryconfig[keytofind] : field;
        }

    }
}

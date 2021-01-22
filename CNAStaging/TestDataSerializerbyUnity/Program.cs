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
            MappingSource newmapfromXml = LinqDataHelper.StagingDataContextMapping(GlobalContext.Instance.StagingPrefixTable, "staging", pathtostagclasmap);

            using (StagingClassesDataContext dc = new StagingClassesDataContext(GlobalContext.Instance.ConnectionString, newmapfromXml))
            {
                IDataSerializer writerEngine = myDataSerializerLoader.getDataSerializer(dc);

                List<StagingInfo> staginglist = create_staginglist();

                DateTime now = DateTime.Now;
                int N = 2;
                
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

            string myxml = @"<MD_SIstemi>
  <pacco ordine_0=""0"" />
  <pacco ordine_0=""1"">
    <TipoRecord_1>AGE</TipoRecord_1>
    <codiceesterno_2>30000025</codiceesterno_2>
    <CodFiscale_3>00827740424</CodFiscale_3>
    <CodFiscaleEstero_4 />
    <PartitaIva_5>00827740424</PartitaIva_5>
    <RagSoc_6>MOGLIANI MASSIMO &amp; C - S.N.C. IN LIQUIDAZIONE</RagSoc_6>
    <CodStudio_7 />
    <CodFiscStudio_8>02835040425</CodFiscStudio_8>
    <DataStor_9>01012020</DataStor_9>
    <NotaStor_10>Variazione per Inizio Liquidazione</NotaStor_10>
    <Sigla_11 />
    <TipoSoggetto_12>2</TipoSoggetto_12>
    <NatGiu_13>24</NatGiu_13>
    <NazIva_14>0</NazIva_14>
    <ArtImpresa_15>1</ArtImpresa_15>
    <NumAA_16>37597</NumAA_16>
    <DataIscrAA_17>10011983</DataIscrAA_17>
    <Cognome_18 />
    <Nome_19 />
    <Sesso_20 />
    <DataNascita_21 />
    <DescrComuneNascita_22>#NULL#</DescrComuneNascita_22>
    <CcfiscComuneNascita_23 />
    <ProvNascita_24>#NULL#</ProvNascita_24>
    <StatoNascita_25>#NULL#</StatoNascita_25>
    <StatoNascitaISO_26>#NULL#</StatoNascitaISO_26>
    <StatoNascitaCcfisc_27 />
    <ReaCodCameraComm_28>#NULL#</ReaCodCameraComm_28>
    <ReaComuneSedeCamera_29>ANCONA</ReaComuneSedeCamera_29>
    <ReaNumeroIscrizione_30>93500</ReaNumeroIscrizione_30>
    <CameraCommercioCodice_31>#NULL#</CameraCommercioCodice_31>
    <CameraCommercioComune_32>#NULL#</CameraCommercioComune_32>
    <DataIscrizione_33>19041983</DataIscrizione_33>
    <NumeroIscrizione_34>#NULL#</NumeroIscrizione_34>
    <TipoIndirizzo_35>0</TipoIndirizzo_35>
    <Indirizzo_36>VIA CILEA 10</Indirizzo_36>
    <Cap_37>60022</Cap_37>
    <DescrComuneSede_38>#NULL#</DescrComuneSede_38>
    <CcfiscComuneSede_39>C100</CcfiscComuneSede_39>
    <Prov_40>#NULL#</Prov_40>
    <Localita_41 />
    <StatoEstero_42>#NULL#</StatoEstero_42>
    <StatoEsteroISO_43>#NULL#</StatoEsteroISO_43>
    <StatoEsteroCcfisc_44 />
    <SedePrevalente_45>0</SedePrevalente_45>
    <Telefono_46>#NULL#</Telefono_46>
    <Fax_47>#NULL#</Fax_47>
    <Cellulare_48>#NULL#</Cellulare_48>
    <Email_49>#NULL#</Email_49>
    <Pec_50>#NULL#</Pec_50>
    <Web_51 />
    <AtecoCodice_52>412000</AtecoCodice_52>
    <AtecoDescrizione_53>COSTRUZIONE DI EDIFICI RESIDENZIALI E NON RESIDENZIALI</AtecoDescrizione_53>
    <AtecoInizioAttivita_54>11111888</AtecoInizioAttivita_54>
    <AtecoFineAttivita_55 />
    <AtecoAttivitaPrevalente_56>1</AtecoAttivitaPrevalente_56>
    <SoggCollCodFiscale_57 />
    <SoggCollPiva_58>#NULL#</SoggCollPiva_58>
    <SoggCollRagSoc_59>#NULL#</SoggCollRagSoc_59>
    <SoggCollDtDecorrenza_60>#NULL#</SoggCollDtDecorrenza_60>
    <SoggCollDtCessazione_61>#NULL#</SoggCollDtCessazione_61>
    <SogCollQualifica_62>#NULL#</SogCollQualifica_62>
    <SoggCollCaricaDF_63>#NULL#</SoggCollCaricaDF_63>
    <FirmatarioAtti_64>#NULL#</FirmatarioAtti_64>
    <SoggCollPartecipInizio_65>#NULL#</SoggCollPartecipInizio_65>
    <SoggCollPartecipFine_66>#NULL#</SoggCollPartecipFine_66>
    <DatiLibUnoDescr_67>Ufficio Fiscale</DatiLibUnoDescr_67>
    <DatiLibUnoVal_68>230 - CNA DI CASTELFIDARDO</DatiLibUnoVal_68>
    <DatiLibDueDescr_69>Ufficio Paghe</DatiLibDueDescr_69>
    <DatiLibDueVal_70>230 - CNA DI CASTELFIDARDO</DatiLibDueVal_70>
    <DatiLibTreDescr_71 />
    <DatiLibTreVal_72 />
    <DatiLibQuattroDescr_73>Codice Soggetto Gestore Anagrafico</DatiLibQuattroDescr_73>
    <DatiLibQuattroVal_74>30000025</DatiLibQuattroVal_74>
    <DatiLibCinqueDescr_75 />
    <DatiLibCinqueVal_76 />
  </pacco>
  <pacco ordine_0=""4"">
    <TipoRecord_1>ORG</TipoRecord_1>
    <codiceesterno_2>30000025</codiceesterno_2>
    <CodFiscale_3>00827740424</CodFiscale_3>
    <CodFiscaleEstero_4 />
    <PartitaIva_5>#NULL#</PartitaIva_5>
    <RagSoc_6>#NULL#</RagSoc_6>
    <CodStudio_7>#NULL#</CodStudio_7>
    <CodFiscStudio_8>#NULL#</CodFiscStudio_8>
    <DataStor_9>#NULL#</DataStor_9>
    <NotaStor_10>#NULL#</NotaStor_10>
    <Sigla_11>#NULL#</Sigla_11>
    <TipoSoggetto_12>3</TipoSoggetto_12>
    <NatGiu_13>#NULL#</NatGiu_13>
    <NazIva_14>#NULL#</NazIva_14>
    <ArtImpresa_15>#NULL#</ArtImpresa_15>
    <NumAA_16>#NULL#</NumAA_16>
    <DataIscrAA_17>#NULL#</DataIscrAA_17>
    <Cognome_18>ANTONELLA</Cognome_18>
    <Nome_19>ANNA MARIA</Nome_19>
    <Sesso_20>F</Sesso_20>
    <DataNascita_21>20111935</DataNascita_21>
    <DescrComuneNascita_22>#NULL#</DescrComuneNascita_22>
    <CcfiscComuneNascita_23>G157</CcfiscComuneNascita_23>
    <ProvNascita_24>#NULL#</ProvNascita_24>
    <StatoNascita_25>#NULL#</StatoNascita_25>
    <StatoNascitaISO_26>#NULL#</StatoNascitaISO_26>
    <StatoNascitaCcfisc_27 />
    <ReaCodCameraComm_28>#NULL#</ReaCodCameraComm_28>
    <ReaComuneSedeCamera_29>#NULL#</ReaComuneSedeCamera_29>
    <ReaNumeroIscrizione_30>#NULL#</ReaNumeroIscrizione_30>
    <CameraCommercioCodice_31>#NULL#</CameraCommercioCodice_31>
    <CameraCommercioComune_32>#NULL#</CameraCommercioComune_32>
    <DataIscrizione_33>#NULL#</DataIscrizione_33>
    <NumeroIscrizione_34>#NULL#</NumeroIscrizione_34>
    <TipoIndirizzo_35>0</TipoIndirizzo_35>
    <Indirizzo_36>VIA CILEA 10</Indirizzo_36>
    <Cap_37>60022</Cap_37>
    <DescrComuneSede_38>#NULL#</DescrComuneSede_38>
    <CcfiscComuneSede_39>C100</CcfiscComuneSede_39>
    <Prov_40>#NULL#</Prov_40>
    <Localita_41 />
    <StatoEstero_42>#NULL#</StatoEstero_42>
    <StatoEsteroISO_43>#NULL#</StatoEsteroISO_43>
    <StatoEsteroCcfisc_44 />
    <SedePrevalente_45>0</SedePrevalente_45>
    <Telefono_46>#NULL#</Telefono_46>
    <Fax_47>#NULL#</Fax_47>
    <Cellulare_48>#NULL#</Cellulare_48>
    <Email_49>#NULL#</Email_49>
    <Pec_50>#NULL#</Pec_50>
    <Web_51>#NULL#</Web_51>
    <AtecoCodice_52>#NULL#</AtecoCodice_52>
    <AtecoDescrizione_53>#NULL#</AtecoDescrizione_53>
    <AtecoInizioAttivita_54>#NULL#</AtecoInizioAttivita_54>
    <AtecoFineAttivita_55>#NULL#</AtecoFineAttivita_55>
    <AtecoAttivitaPrevalente_56>#NULL#</AtecoAttivitaPrevalente_56>
    <SoggCollCodFiscale_57>NTNNMR35S60G157K</SoggCollCodFiscale_57>
    <SoggCollPiva_58>#NULL#</SoggCollPiva_58>
    <SoggCollRagSoc_59>ANTONELLA ANNA MARIA</SoggCollRagSoc_59>
    <SoggCollDtDecorrenza_60 />
    <SoggCollDtCessazione_61 />
    <SogCollQualifica_62>#NULL#</SogCollQualifica_62>
    <SoggCollCaricaDF_63>#NULL#</SoggCollCaricaDF_63>
    <FirmatarioAtti_64>#NULL#</FirmatarioAtti_64>
    <SoggCollPartecipInizio_65>29091988</SoggCollPartecipInizio_65>
    <SoggCollPartecipFine_66 />
    <DatiLibUnoDescr_67>#NULL#</DatiLibUnoDescr_67>
    <DatiLibUnoVal_68>#NULL#</DatiLibUnoVal_68>
    <DatiLibDueDescr_69>#NULL#</DatiLibDueDescr_69>
    <DatiLibDueVal_70>#NULL#</DatiLibDueVal_70>
    <DatiLibTreDescr_71>#NULL#</DatiLibTreDescr_71>
    <DatiLibTreVal_72>#NULL#</DatiLibTreVal_72>
    <DatiLibQuattroDescr_73>#NULL#</DatiLibQuattroDescr_73>
    <DatiLibQuattroVal_74>#NULL#</DatiLibQuattroVal_74>
    <DatiLibCinqueDescr_75>#NULL#</DatiLibCinqueDescr_75>
    <DatiLibCinqueVal_76>#NULL#</DatiLibCinqueVal_76>
  </pacco>
  <pacco ordine_0=""4"">
    <TipoRecord_1>ORG</TipoRecord_1>
    <codiceesterno_2>30000025</codiceesterno_2>
    <CodFiscale_3>00827740424</CodFiscale_3>
    <CodFiscaleEstero_4 />
    <PartitaIva_5>#NULL#</PartitaIva_5>
    <RagSoc_6>#NULL#</RagSoc_6>
    <CodStudio_7>#NULL#</CodStudio_7>
    <CodFiscStudio_8>#NULL#</CodFiscStudio_8>
    <DataStor_9>#NULL#</DataStor_9>
    <NotaStor_10>#NULL#</NotaStor_10>
    <Sigla_11>#NULL#</Sigla_11>
    <TipoSoggetto_12>3</TipoSoggetto_12>
    <NatGiu_13>#NULL#</NatGiu_13>
    <NazIva_14>#NULL#</NazIva_14>
    <ArtImpresa_15>#NULL#</ArtImpresa_15>
    <NumAA_16>#NULL#</NumAA_16>
    <DataIscrAA_17>#NULL#</DataIscrAA_17>
    <Cognome_18>MOGLIANI</Cognome_18>
    <Nome_19>MASSIMO</Nome_19>
    <Sesso_20>M</Sesso_20>
    <DataNascita_21>11121961</DataNascita_21>
    <DescrComuneNascita_22>#NULL#</DescrComuneNascita_22>
    <CcfiscComuneNascita_23>E690</CcfiscComuneNascita_23>
    <ProvNascita_24>#NULL#</ProvNascita_24>
    <StatoNascita_25>#NULL#</StatoNascita_25>
    <StatoNascitaISO_26>#NULL#</StatoNascitaISO_26>
    <StatoNascitaCcfisc_27 />
    <ReaCodCameraComm_28>#NULL#</ReaCodCameraComm_28>
    <ReaComuneSedeCamera_29>#NULL#</ReaComuneSedeCamera_29>
    <ReaNumeroIscrizione_30>#NULL#</ReaNumeroIscrizione_30>
    <CameraCommercioCodice_31>#NULL#</CameraCommercioCodice_31>
    <CameraCommercioComune_32>#NULL#</CameraCommercioComune_32>
    <DataIscrizione_33>#NULL#</DataIscrizione_33>
    <NumeroIscrizione_34>#NULL#</NumeroIscrizione_34>
    <TipoIndirizzo_35>0</TipoIndirizzo_35>
    <Indirizzo_36>VIA VOLPI 14</Indirizzo_36>
    <Cap_37>60022</Cap_37>
    <DescrComuneSede_38>#NULL#</DescrComuneSede_38>
    <CcfiscComuneSede_39>C100</CcfiscComuneSede_39>
    <Prov_40>#NULL#</Prov_40>
    <Localita_41 />
    <StatoEstero_42>#NULL#</StatoEstero_42>
    <StatoEsteroISO_43>#NULL#</StatoEsteroISO_43>
    <StatoEsteroCcfisc_44 />
    <SedePrevalente_45>0</SedePrevalente_45>
    <Telefono_46>#NULL#</Telefono_46>
    <Fax_47>#NULL#</Fax_47>
    <Cellulare_48>#NULL#</Cellulare_48>
    <Email_49>#NULL#</Email_49>
    <Pec_50>#NULL#</Pec_50>
    <Web_51>#NULL#</Web_51>
    <AtecoCodice_52>#NULL#</AtecoCodice_52>
    <AtecoDescrizione_53>#NULL#</AtecoDescrizione_53>
    <AtecoInizioAttivita_54>#NULL#</AtecoInizioAttivita_54>
    <AtecoFineAttivita_55>#NULL#</AtecoFineAttivita_55>
    <AtecoAttivitaPrevalente_56>#NULL#</AtecoAttivitaPrevalente_56>
    <SoggCollCodFiscale_57>MGLMSM61T11E690U</SoggCollCodFiscale_57>
    <SoggCollPiva_58>#NULL#</SoggCollPiva_58>
    <SoggCollRagSoc_59>MOGLIANI MASSIMO</SoggCollRagSoc_59>
    <SoggCollDtDecorrenza_60>10011983</SoggCollDtDecorrenza_60>
    <SoggCollDtCessazione_61 />
    <SogCollQualifica_62>#NULL#</SogCollQualifica_62>
    <SoggCollCaricaDF_63>#NULL#</SoggCollCaricaDF_63>
    <FirmatarioAtti_64>#NULL#</FirmatarioAtti_64>
    <SoggCollPartecipInizio_65 />
    <SoggCollPartecipFine_66 />
    <DatiLibUnoDescr_67>#NULL#</DatiLibUnoDescr_67>
    <DatiLibUnoVal_68>#NULL#</DatiLibUnoVal_68>
    <DatiLibDueDescr_69>#NULL#</DatiLibDueDescr_69>
    <DatiLibDueVal_70>#NULL#</DatiLibDueVal_70>
    <DatiLibTreDescr_71>#NULL#</DatiLibTreDescr_71>
    <DatiLibTreVal_72>#NULL#</DatiLibTreVal_72>
    <DatiLibQuattroDescr_73>#NULL#</DatiLibQuattroDescr_73>
    <DatiLibQuattroVal_74>#NULL#</DatiLibQuattroVal_74>
    <DatiLibCinqueDescr_75>#NULL#</DatiLibCinqueDescr_75>
    <DatiLibCinqueVal_76>#NULL#</DatiLibCinqueVal_76>
  </pacco>
</MD_SIstemi>
";

            string myxmlSmall = @"<Orzo name=""bimbo"">12</Orzo>";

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

select nt.*,c_comune,nazione_char3,comune,c_comune,* from nazionitmp nt join comuni c on c.comune=nt.descrizione
where c.nazione_char3 is null or NAZIONE_CHAR3 <> Sigla_Estesa

select nt.*,c_stato,nazione_char3,denominazione,* from nazionitmp nt join nazioni c on c.denominazione=nt.descrizione
where c.nazione_char3 is null or NAZIONE_CHAR3 <> Sigla_Estesa

select c.nazione_char3,* from siaerdbpand.Pandoraalfa10.dbo.nazioni np join  nazioni c on c.denominazione=np.descrizione collate SQL_Latin1_General_CP1_CI_AS
where c.nazione_char3 is null or NAZIONE_CHAR3 <> codice_nazione collate SQL_Latin1_General_CP1_CI_AS


select nt.*,c_comune,nazione_char3,comune,c_comune,* from siaerdbpand.Pandoraalfa10.dbo.nazioni nt join comuni c on c.comune=nt.descrizione collate SQL_Latin1_General_CP1_CI_AS
where c.nazione_char3 is null or NAZIONE_CHAR3 <> codice_nazione collate SQL_Latin1_General_CP1_CI_AS

begin transaction
update nazioni set NAZIONE_CHAR3=np.codice_nazione from siaerdbpand.Pandoraalfa10.dbo.nazioni np join  nazioni c on c.denominazione=np.descrizione collate SQL_Latin1_General_CP1_CI_AS
where c.nazione_char3 is null or NAZIONE_CHAR3 <> codice_nazione collate SQL_Latin1_General_CP1_CI_AS
commit


begin transaction
update comuni set NAZIONE_CHAR3=np.codice_nazione from siaerdbpand.Pandoraalfa10.dbo.nazioni np join  comuni c on c.comune=np.descrizione collate SQL_Latin1_General_CP1_CI_AS
where c.nazione_char3 is null or NAZIONE_CHAR3 <> codice_nazione collate SQL_Latin1_General_CP1_CI_AS
commit

-- norecord 81
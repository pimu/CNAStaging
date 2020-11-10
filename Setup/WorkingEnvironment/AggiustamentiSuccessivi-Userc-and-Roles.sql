CREATE USER [PandoraRW] FOR LOGIN [PandoraRW];
GO
CREATE USER [SIAER\brandani] FOR LOGIN [SIAER\brandani];
GO

ALTER ROLE [db_datareader] ADD MEMBER [SIAER\brandani];
GO
ALTER ROLE [db_datawriter] ADD MEMBER [SIAER\brandani];
GO

ALTER ROLE [db_datawriter] ADD MEMBER [PandoraRW];
GO

ALTER ROLE [db_owner] ADD MEMBER [SIAER\brandani];
GO

ALTER ROLE [db_owner] ADD MEMBER [PandoraRW];
GO

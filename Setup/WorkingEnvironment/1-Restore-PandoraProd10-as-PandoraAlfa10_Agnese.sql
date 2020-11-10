USE [master]

--RESTORE DATABASE [PandoraAlfa10_Agnese] FROM  DISK = N'C:\siaer\PandoraProd10-20200214.bak' WITH  FILE = 1,  
--MOVE N'pandora' TO N'M:\sql\PandoraAlfa10_Agnese.mdf',  
--MOVE N'pandora_log' TO N'T:\sql\PandoraAlfa10_Agnese_1.ldf',  NOUNLOAD,  STATS = 5

--GO

-- dopo aver eseguito su SIAERDBPAND
--BACKUP DATABASE [PandoraProd10] TO  DISK = N'C:\Temp\PandoraProd10-202005221250.bak' WITH  COPY_ONLY, NOFORMAT, NOINIT,  
--NAME = N'PandoraProd10-Full Database Backup', SKIP, NOREWIND, NOUNLOAD,  STATS = 10
--GO

RESTORE DATABASE [PandoraAlfa10_Agnese] FROM  DISK = N'C:\siaer\PandoraProd10-202005221250.bak' WITH  FILE = 1,  
MOVE N'pandora' TO N'M:\sql\PandoraAlfa10_Agnese.mdf',  
MOVE N'pandora_log' TO N'T:\sql\PandoraAlfa10_Agnese_1.ldf',  NOUNLOAD,  STATS = 5

GO

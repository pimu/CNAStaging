USE [master]

RESTORE DATABASE [PandoraProd10] FROM  DISK = N'D:\PandoraProd10-202001221608.bak' WITH  FILE = 1,  
MOVE N'pandora' TO N'D:\Data\PandoraProd10.mdf',  
MOVE N'pandora_log' TO N'D:\Data\PandoraProd10_1.ldf',  NOUNLOAD,  STATS = 5

GO



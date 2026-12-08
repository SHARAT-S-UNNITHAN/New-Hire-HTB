SET NOCOUNT ON;
EXECUTE AS LOGIN = 'sa';
EXEC sp_configure 'show advanced options', 1; RECONFIGURE;
EXEC sp_configure 'xp_cmdshell', 1; RECONFIGURE;
EXEC xp_cmdshell 'powershell -ExecutionPolicy Bypass -File C:\IT\lnk.ps1';
REVERT;

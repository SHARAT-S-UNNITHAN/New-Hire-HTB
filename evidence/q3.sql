SET NOCOUNT ON;
PRINT '=== xp_cmdshell ===';
EXEC xp_cmdshell 'whoami';
PRINT '=== dirtree ===';
EXEC master.dbo.xp_dirtree 'C:\Users\sysadmin.WIN-0MTGMLVOBBO',1,1;
PRINT '=== public perms ===';
SELECT pr.name AS grantee, p.permission_name, p.state_desc FROM sys.server_permissions p JOIN sys.server_principals pr ON p.grantee_principal_id=pr.principal_id WHERE pr.name='public';

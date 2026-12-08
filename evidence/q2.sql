SET NOCOUNT ON;
PRINT '=== whoami ===';
SELECT SUSER_SNAME() AS login_name, IS_SRVROLEMEMBER('sysadmin') AS is_sysadmin;
PRINT '=== perms ===';
SELECT permission_name FROM fn_my_permissions(NULL,'SERVER');

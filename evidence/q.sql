SET NOCOUNT ON;
SELECT SUSER_SNAME() AS login_name, IS_SRVROLEMEMBER('sysadmin') AS is_sysadmin;
SELECT name,type_desc,is_disabled FROM sys.server_principals;
SELECT name FROM sys.databases;

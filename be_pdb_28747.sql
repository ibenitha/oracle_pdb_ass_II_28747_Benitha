

-- TASK 1: CREATE MAIN PDB


-- Create Pluggable Database
CREATE PLUGGABLE DATABASE be_pdb_28747
ADMIN USER pdbadmin IDENTIFIED BY auca1234
FILE_NAME_CONVERT = ('pdbseed', 'be_pdb_28747');

-- Open Pluggable Database
ALTER PLUGGABLE DATABASE be_pdb_28747 OPEN;

-- Check PDB Status
SHOW PDBS;

-- Or use:
SELECT name, open_mode FROM v$pdbs;

-- Switch to the new PDB
ALTER SESSION SET CONTAINER = be_pdb_28747;

-- Confirm current container
SHOW CON_NAME;

-- Create user inside the PDB
CREATE USER benitha_plsqlauca_28747
IDENTIFIED BY auca1234;

-- Grant privileges
GRANT CONNECT, RESOURCE TO benitha_plsqlauca_28747;

-- Verify user creation
SELECT username 
FROM dba_users
WHERE username = 'BENITHA_PLSQLAUCA_28747';

-- TASK 2: CREATE AND DELETE TEMPORARY PDB

-- Create Temporary PDB
CREATE PLUGGABLE DATABASE be_to_delete_pdb_28747
ADMIN USER pdbadmin IDENTIFIED BY auca1234
FILE_NAME_CONVERT = ('pdbseed', 'be_to_delete_pdb_28747');

-- Open Temporary PDB
ALTER PLUGGABLE DATABASE be_to_delete_pdb_28747 OPEN;

-- Verify it exists
SHOW PDBS;

-- Close before deleting
ALTER PLUGGABLE DATABASE be_to_delete_pdb_28747 CLOSE IMMEDIATE;

-- Drop the PDB completely
DROP PLUGGABLE DATABASE be_to_delete_pdb_28747 INCLUDING DATAFILES;

-- Confirm deletion
COLUMN name FORMAT A30
SELECT name, open_mode FROM v$pdbs;


-- TASK 3: ORACLE ENTERPRISE MANAGER (OEM)


-- Connect as SYSDBA if not connected
sqlplus / as sysdba

-- Check HTTPS Port
SELECT DBMS_XDB_CONFIG.GETHTTPSPORT() FROM DUAL;

-- If NULL, set port
EXEC DBMS_XDB_CONFIG.SETHTTPSPORT(5500);


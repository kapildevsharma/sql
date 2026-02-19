-- a. Create a backup and recovery plan for the Adventure Works database.
	USE AdventureWorks2025;
	GO
	BACKUP DATABASE AdventureWorks2025
	TO DISK = 'C:\Users\kapilsharma05\OneDrive - Nagarro\SQL Assignment\SQL_Advance_Assigment\Database_BackUp\AdventureWorks2025_Kapil_Full.bak'
	WITH FORMAT, INIT, NAME = 'AdventureWorks2025 Full Backup';

	-- Restore full backup
	RESTORE DATABASE AdventureWorks2025
	FROM DISK = 'C:\Users\kapilsharma05\OneDrive - Nagarro\SQL Assignment\SQL_Advance_Assigment\Database_BackUp\AdventureWorks2025_Kapil_Full.bak'
	WITH RECOVERY

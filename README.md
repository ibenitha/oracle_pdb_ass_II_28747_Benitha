
## Overview of Tasks

This assignment demonstrates practical Oracle Multitenant skills:

1. **Task 1:** Create a new Pluggable Database and a user inside it (for future class work).
2. **Task 2:** Create a temporary PDB, verify it, then delete it completely.
3. **Task 3:** Configure and access Oracle Enterprise Manager (OEM) and capture the dashboard.
4. **Task 4:** Document the work in this README and publish on GitHub with screenshots.

---

## Oracle Environment Used

- **Oracle Database:** Multitenant Architecture (CDB with PDBs)
- **Tools:** SQL Developer, Oracle Enterprise Manager (OEM)

---

## Task 1: Create a New Pluggable Database

### Naming Conventions Used

- **PDB Name:** `be_pdb_28747` (First two letters of first name + _pdb_ + Student ID)
- **Username inside PDB:** `benitha_plsqlauca_28747`
- **Password:** *(stored securely; used for all future class work)*

### Steps Performed

1. Created the PDB with `CREATE PLUGGABLE DATABASE be_pdb_28747` using `FILE_NAME_CONVERT` from the seed.
2. Opened the PDB with `ALTER PLUGGABLE DATABASE be_pdb_28747 OPEN`.
3. Switched the session to the PDB: `ALTER SESSION SET CONTAINER = be_pdb_28747`.
4. Created the user `benitha_plsqlauca_28747` and granted `CONNECT` and `RESOURCE`.
5. Verified the user with a query on `dba_users`.

### Evidence — Screenshots

**PDB creation command and result**

![PDB creation command](screenshots/PDB%20creation%20command.png)

**PDB open state**

![PDB open state](screenshots/PDB%20open%20state.png)

**User created inside the PDB (username visible)**

![User created inside the PDB](screenshots/User%20created%20inside%20the%20PDB.png)

---

## Task 2: Create and Delete a PDB

### Naming Convention

- **Temporary PDB Name:** `be_to_delete_pdb_28747`

### Steps Performed

1. Created the temporary PDB: `CREATE PLUGGABLE DATABASE be_to_delete_pdb_28747` with `FILE_NAME_CONVERT`.
2. Opened it: `ALTER PLUGGABLE DATABASE be_to_delete_pdb_28747 OPEN`.
3. Verified existence with `SHOW PDBS` or `SELECT name, open_mode FROM v$pdbs`.
4. Closed the PDB: `ALTER PLUGGABLE DATABASE be_to_delete_pdb_28747 CLOSE IMMEDIATE`.
5. Dropped the PDB and datafiles: `DROP PLUGGABLE DATABASE be_to_delete_pdb_28747 INCLUDING DATAFILES`.
6. Confirmed deletion by querying `v$pdbs` again.

### Evidence — Screenshots

**Temporary PDB creation**

![Temporary PDB creation](screenshots/Temporary%20PDB%20creation.png)

**PDB deletion (commands and results)**

![PDB deletion](screenshots/PDB%20deletion%20Commands%20and%20results.png)

---

## Task 3: Oracle Enterprise Manager (OEM)

### Steps Performed

1. Ensured OEM is configured (e.g., HTTPS port set with `DBMS_XDB_CONFIG.SETHTTPSPORT(5500)` if needed).
2. Accessed OEM via browser (typically `https://localhost:5500/em` or your configured URL).
3. Verified the dashboard shows the Oracle environment and completed PDB tasks, with username visible.

### Evidence — Screenshot

**OEM dashboard**

![OEM dashboard](screenshots/OEM%20dashboard.png)

---

## Task 4: Documentation & Reporting

This README is the single documentation for the assignment. The repository is public and includes:

- This **README.md** with overview, environment, task explanations, embedded screenshots, and integrity statement.
- **screenshots/** folder containing the evidence images (embedded above).
- **be_pdb_28747.sql** with the SQL commands used for the assignment.

---

## Challenges Faced and Solutions

I got an "Invalid Container Name" error when trying to log into Oracle Enterprise Manager for my PDB. I fixed it by leaving the Container Name field blank and logging in as SYS to the main database first. Once logged in, I could access my PDB from there.

---

## Integrity Statement

I declare that this assignment is my own work, completed individually. I have followed the naming conventions and instructions exactly and have not submitted the same work for another course. I understand that late submission receives zero and that excellence in database work requires precision, discipline, and integrity.

---

## Repository Structure

```
oracle_pdb_ass_II_28747_Benitha/
├── README.md                 # This file (includes all documentation and screenshot references)
├── be_pdb_28747.sql          # SQL scripts for Tasks 1, 2, 3
└── screenshots/              # Evidence screenshots (embedded in README above)
    ├── PDB creation command.png
    ├── PDB open state.png
    ├── User created inside the PDB.png
    ├── Temporary PDB creation.png
    ├── PDB deletion Commands and results.png
    └── OEM dashboard.png
```

## Final Checklist

✅ Correct PDB names used (be_pdb_28747, be_to_delete_pdb_28747)

✅ User created inside the PDB (benitha_plsqlauca_28747)

✅ Temporary PDB created and deleted

✅ OEM dashboard screenshot included (in screenshots/ folder)

✅ GitHub repository is PUBLIC

✅ README is clear and professional

✅ Deadline respected


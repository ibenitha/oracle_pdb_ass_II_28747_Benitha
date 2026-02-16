# Oracle Pluggable Databases (PDB) Management — Assignment II

**Course:** Database Development with PL/SQL (INSY 8311)  
**Instructor:** Eric Maniraguha | eric.maniraguha@auca.ac.rw  
**Student:** Benitha  
**Student ID:** 28747  
**Assignment Date:** February 9, 2026  
**Deadline:** Monday, February 16, 2026

---

## Submission Information

| Item | Value |
|------|--------|
| **Repository Link** | [GitHub URL] *(Update after pushing to GitHub)* |
| **PDB Name Created** | `be_pdb_28747` |
| **Issues Encountered** | No *(Update to Yes if you had any)* |

---

## Overview of Tasks

This assignment demonstrates practical Oracle Multitenant skills:

1. **Task 1:** Create a new Pluggable Database and a user inside it (for future class work).
2. **Task 2:** Create a temporary PDB, verify it, then delete it completely.
3. **Task 3:** Configure and access Oracle Enterprise Manager (OEM) and capture the dashboard.
4. **Task 4:** Document the work in this README and publish on GitHub with screenshots.

---

## Oracle Environment Used

- **Oracle Database:** Multitenant Architecture (CDB with PDBs)
- **Tools:** SQL*Plus / SQL Developer, Oracle Enterprise Manager (OEM)
- **Platform:** *(e.g., Windows 10/11, Oracle 19c/21c — specify your version)*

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

### Evidence

- Screenshots are in the `screenshots/` folder:
  - PDB creation command and result
  - PDB open state (e.g., `SHOW PDBS` or `v$pdbs`)
  - User created inside the PDB (username clearly visible)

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

### Evidence

- Screenshots in `screenshots/` showing creation and deletion commands and their results.

---

## Task 3: Oracle Enterprise Manager (OEM)

### Steps Performed

1. Ensured OEM is configured (e.g., HTTPS port set with `DBMS_XDB_CONFIG.SETHTTPSPORT(5500)` if needed).
2. Accessed OEM via browser (typically `https://localhost:5500/em` or your configured URL).
3. Verified the dashboard shows the Oracle environment and completed PDB tasks, with username visible.

### Evidence

- Clear screenshot of the OEM dashboard in `screenshots/`.

---

## Task 4: Documentation & Reporting

This README and the repository structure satisfy the documentation requirement. The repository is public and includes:

- This **README.md** with overview, environment, task explanations, and integrity statement.
- **screenshots/** folder with evidence for Tasks 1, 2, and 3.
- **be_pdb_28747.sql** with the SQL commands used for the assignment.

---

## Challenges Faced and Solutions

*(Describe any issues you encountered and how you resolved them. If none, you may write: "No significant challenges; all tasks were completed as per the assignment instructions.")*

- **Example:** If OEM was not accessible, checking the HTTPS port with `DBMS_XDB_CONFIG.GETHTTPSPORT()` and setting it with `SETHTTPSPORT(5500)` resolved the issue.

---

## Integrity Statement

I declare that this assignment is my own work, completed individually. I have followed the naming conventions and instructions exactly and have not submitted the same work for another course. I understand that late submission receives zero and that excellence in database work requires precision, discipline, and integrity.

---

## Repository Structure

```
oracle_pdb_ass_II_28747_Benitha/
├── README.md                 # This file
├── be_pdb_28747.sql          # SQL scripts for Tasks 1, 2, 3
└── screenshots/              # Evidence screenshots
    ├── task1_pdb_creation.png
    ├── task1_pdb_open.png
    ├── task1_user_created.png
    ├── task2_pdb_creation.png
    ├── task2_pdb_deletion.png
    └── task3_oem_dashboard.png
```

---

## Final Checklist

- [x] Correct PDB names used (`be_pdb_28747`, `be_to_delete_pdb_28747`)
- [x] User `benitha_plsqlauca_28747` created inside the PDB
- [x] Temporary PDB created and deleted
- [ ] OEM dashboard screenshot added to `screenshots/`
- [ ] GitHub repository set to **PUBLIC**
- [x] README clear and professional
- [ ] Submit via Google Form before deadline with Repository Link, PDB Name, and Issues Encountered

# First Bank Uganda – Account Opening Application

A Java Swing coursework demo of an account-opening form. It captures client details, validates inputs, generates account numbers, and saves records to a Microsoft Access database.

> **DEMO ONLY — NOT FOR REAL BANKING OR REAL PERSONAL DATA.** This coursework app has not been security-audited for production use. Do not enter real customer, national ID, contact, or financial information.
>
> The checked-in `bin` classes have been rebuilt from the current source snapshot, including the PIN masking and hashing fixes. On Windows, use `Bank Application/run.bat` to build into a fresh isolated temporary output directory and launch only those newly compiled classes. The script never uses `bin/` as its runtime classpath and never deletes existing files. It requires a modern JDK (Java 9+ for `javac --release 8`) available through `JAVA_HOME` or `PATH`. Use `run.bat --build-only` to compile without starting the app. Do not launch pre-existing copies or alternate builds of the app.

## Group Members

| No. | Full Name |
|-----|-----------|
| 1 | KEMIGISHA CHICKY ABIGAIL |
| 2 | MIREMBE BATHSHEBAH |
| 3 | TUKUNDANE AMBROSE |
| 4 | ATEGEKA WILFRED HAPPY |
| 5 | NANA KEVIN NAIGA |
| 6 | MAWANDA ISAAC NEWTON |
| 7 | JASAZA ETHAN |
| 8 | TUMUSIIME JUDIYA |
| 9 | **SENABULYA ELIJAH** ⭐ |
| 10 | MUTESI JACKLINE |
| 11 | KIBERU RYAN |

## PIN storage and migration notes

New PINs are stored as salted PBKDF2-HMAC-SHA-256 hashes (210,000 iterations, per-record random salt), never as the entered PIN. The app checks the Access `Accounts.PIN` column capacity before inserting and fails without saving if the field is absent, too short, or cannot be inspected. Set `Accounts.PIN` to **Short Text, at least 100 characters** in the Access schema before running this version.

This change does **not** migrate or erase previously stored PINs in `data/bank.accdb` or repository history. Do not expose or use existing records. Before using any database beyond synthetic coursework data, make a protected backup and have an authorized data owner plan and verify a secure migration; do not simply truncate, overwrite, or delete the tracked database.

## Author credit

Created by Elijah Senabulya.

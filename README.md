# First Bank Uganda — Account Opening Application

A Java Swing coursework demonstration of a customer account-opening form. It collects application details, validates the form, generates an account number, and saves a record to a local Microsoft Access database through the bundled UCanAccess/Jackcess libraries.

> **DEMO ONLY — NOT FOR REAL BANKING OR REAL PERSONAL DATA.** This application is not connected to a bank and does not open real accounts or process transactions. It has not been security-audited for production use. Use synthetic test data only.

## Goals

- Demonstrate a desktop form with input validation and confirmation fields.
- Show object-oriented account types and account-specific minimum deposits.
- Demonstrate local persistence and a salted PIN-hashing approach for new submissions.

## Architecture and how it works

- `Bank Application/src/ui/BankForm.java` implements the Swing form and validation/submission flow.
- `src/model/` defines the abstract account model and Savings, Current, Fixed Deposit, Student, and Joint account types.
- `src/util/` contains input validation and `PinHasher`. New PINs are stored as salted PBKDF2-HMAC-SHA-256 hashes (210,000 iterations with a per-record random salt), not as the entered PIN.
- `src/db/DatabaseHelper.java` writes to the local Access database and generates account numbers using branch/year counters. The form offers Kampala, Gulu, Mbarara, Jinja, and Mbale branches.
- `lib/` contains the Java libraries used by the project. `bin/` contains checked-in compiled classes; the supported launcher below compiles from source into a fresh temporary directory and does not use `bin/` as its runtime classpath.

The form asks for a name, NIN, email and confirmation, phone, date of birth, PIN and confirmation, account type, branch, and opening deposit. It displays a summary after a successful save. That summary contains personal details, so do not show it in a public setting or capture it in an unredacted screenshot.

## Run on Windows

Install a JDK **9 or newer** (the launcher uses `javac --release 8`) and run these commands from the repository root in Command Prompt or PowerShell:

```powershell
cd "Bank Application"
.\run.bat --build-only
.\run.bat
```

`--build-only` compiles the Java source into a unique temporary output folder and exits without starting the form. The regular command builds in the same isolated way and then launches the form. The script does not delete or overwrite the tracked `bin/` classes or `data/bank.accdb`.

Before a synthetic database can accept new records, its `Accounts.PIN` field must be Access **Short Text** with capacity of at least **100 characters**. The app checks this and fails closed before saving if the field is missing, too short, or cannot be inspected.

## Tests

No automated test source or test runner is included. `run.bat --build-only` is the provided source-compilation check; it does not validate form behavior, database contents, or security. Do not use the tracked database as a test fixture.

## Screenshots

No screenshots are included. If adding one, run with synthetic data only and redact the account summary and all personal fields.

## Precautions and limitations

- The repository includes `Bank Application/data/bank.accdb` and precompiled `bin/` classes. Do not expose, inspect, or use records in the tracked database. Do not assume checked-in binaries are current; use the source-compiling launcher above. Do not delete or overwrite the database as part of routine testing.
- The PIN-hashing behavior applies to new submissions in the current source; it does **not** migrate or erase earlier PIN values in an existing database or repository history. Never publish existing records. Any migration must be planned and verified by an authorized data owner using a protected backup and synthetic validation data.
- This is an account-opening form demo, not a banking platform: it has no customer authentication, authorization model, transaction processing, bank integration, production audit controls, or security/compliance review. A masked PIN field and password hashing do not make it suitable for real financial or identity data.
- The program depends on a local Access database and the provided Windows batch launcher; portability, database lifecycle, backup/restore, and deployment controls are not solved here.

## Project value and possible next steps

The project demonstrates Swing forms, validation, inheritance/polymorphism for account types, database access, account-number counters, and password-hash storage. Safe next steps include adding automated tests around validators and database operations with a clean synthetic fixture, documenting schema setup/migration, and keeping real or legacy records out of source control. Do not add production claims without a separate security and operational review.

## Group members

| No. | Full Name |
|---:|---|
| 1 | KEMIGISHA CHICKY ABIGAIL |
| 2 | MIREMBE BATHSHEBAH |
| 3 | TUKUNDANE AMBROSE |
| 4 | ATEGEKA WILFRED HAPPY |
| 5 | NANA KEVIN NAIGA |
| 6 | MAWANDA ISAAC NEWTON |
| 7 | JASAZA ETHAN |
| 8 | TUMUSIIME JUDIYA |
| 9 | **SENABULYA ELIJAH** |
| 10 | MUTESI JACKLINE |
| 11 | KIBERU RYAN |

## Author credit

Created by Elijah Senabulya.

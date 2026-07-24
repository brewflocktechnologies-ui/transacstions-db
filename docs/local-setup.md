# Local setup

## 1. Use JDK 25

Set `JAVA_HOME` to a JDK 25 installation and ensure `java -version` reports 25. Maven Enforcer rejects any other runtime.

## 2. Set database credentials

```bash
export FLYWAY_URL='jdbc:oracle:thin:@//db.example.com:1521/payments'
export FLYWAY_USER='PAYMENTS'
export FLYWAY_PASSWORD='replace-me'
```

For PowerShell:

```powershell
$env:FLYWAY_URL = 'jdbc:oracle:thin:@//db.example.com:1521/payments'
$env:FLYWAY_USER = 'PAYMENTS'
$env:FLYWAY_PASSWORD = 'replace-me'
```

Use a secret manager or CI secret variables outside local development. Do not put credentials in the POM, Git, shell history, or a checked-in Flyway configuration file.

## 3. Verify before changing anything

```bash
mvn flyway:info
mvn flyway:validate
```

Review the pending migrations and the `PAYMENTS.flyway_schema_history` table state. On a pre-existing non-empty schema with no history table, the first `mvn flyway:migrate` establishes baseline version 0 and then applies the repository migrations. Verify this is the intended database before proceeding.

## 4. Migrate

```bash
mvn flyway:migrate
```

Flyway's schema history table and all unqualified migration objects are created in `PAYMENTS`. The repository does not create databases or users.

## Recovery and repair

Run `mvn flyway:repair` only to correct metadata after investigating the root cause and obtaining approval. It does not roll back database objects. The scripts in `rollback/` are manual recovery aids and must be reviewed, backed up, and applied in reverse order; they are not Flyway Community undo migrations.

## CI/CD contract

The repository layout and commands are intentionally environment-neutral:

1. A pipeline supplies `FLYWAY_URL`, `FLYWAY_USER`, and `FLYWAY_PASSWORD` as protected secrets.
2. Build with JDK 25 and run `mvn clean verify`.
3. Run `mvn flyway:validate` and `mvn flyway:info` before deployment.
4. Run `mvn flyway:migrate` from one serialized deployment job per target schema.
5. Archive command output and the schema-history report. Do not run `clean` outside disposable development environments.

No directory or command convention needs to change when a CI/CD pipeline is introduced.

MANUAL / INFRASTRUCTURE 
DB : 
SCHEMA : 

# payment-service-db

Standalone Maven project for versioning the existing Oracle `PAYMENTS` schema with Flyway Community. It has no application framework dependency.

## Requirements

- JDK 25 (the build rejects other Java versions)
- Maven 3.9+
- Network access to Maven Central on the first build
- An existing Oracle database and `PAYMENTS` schema. This repository never creates users or databases.

The build uses Flyway Community Maven Plugin 12.8.1, its Oracle database support module, and Oracle JDBC `ojdbc17` 23.26.2.0.0. `ojdbc17` is Oracle's current driver line for JDK 17 and later, including JDK 25.

## Configure a connection

Credentials are never committed. Export these variables before running a database command:

```bash
export FLYWAY_URL='jdbc:oracle:thin:@//db.example.com:1521/payments'
export FLYWAY_USER='PAYMENTS'
export FLYWAY_PASSWORD='replace-me'
```

`FLYWAY_USER` needs the permissions to create and alter objects in `PAYMENTS`, and to create/update `flyway_schema_history`. Maven properties may be overridden for CI, e.g. `-Dflyway.url=...`.

## Commands

```bash
scripts/validate.sh
scripts/migrate.sh
scripts/info.sh
scripts/repair.sh
mvn clean verify
```

The same operations are available directly as `mvn flyway:validate`, `mvn flyway:migrate`, `mvn flyway:info`, and `mvn flyway:repair` after exporting the variables above. `mvn clean verify` is offline from the database and verifies the Maven project with JDK 25.

`scripts/clean.sh` is destructive and disabled by default. It requires `ALLOW_FLYWAY_CLEAN=true`; never use it against a shared, staging, or production schema.

## Migration policy

- `sql/` is the immutable, forward-only Flyway migration history.
- Never edit, rename, delete, or reuse a released migration. Add the next version instead.
- `rollback/` contains manually reviewed reverse scripts. Flyway Community does not execute undo migrations.
- Apply rollback scripts manually, in reverse migration order, during an approved recovery operation.
- Versioned migrations use `V<version>__<description>.sql` and must be committed with their review evidence.

## Existing-schema behavior

`baselineOnMigrate=true` with baseline version `0` allows this repository to begin tracking a pre-existing non-empty `PAYMENTS` schema without trying to recreate it. The first migration records a baseline, then applies V1 and V2. Confirm the target URL and schema before that first run: baselining establishes history and must be an intentional deployment action.

See [local setup](docs/local-setup.md) for a first-run checklist and CI guidance.

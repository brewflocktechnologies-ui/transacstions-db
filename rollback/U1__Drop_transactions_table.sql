-- Manual rollback for V1. Apply only after U2__Drop_indexes.sql.
DROP TABLE transactions CASCADE CONSTRAINTS PURGE;

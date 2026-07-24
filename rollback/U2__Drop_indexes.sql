-- Manual rollback for V2. Apply before U1__Drop_transactions_table.sql.
DROP INDEX ix_transactions_status_created_at;
DROP INDEX ix_transactions_created_at;

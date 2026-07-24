CREATE INDEX ix_transactions_status_created_at
    ON transactions (status, created_at);

CREATE INDEX ix_transactions_created_at
    ON transactions (created_at);

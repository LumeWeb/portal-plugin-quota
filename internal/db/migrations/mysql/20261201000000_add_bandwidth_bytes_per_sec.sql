-- +goose Up
-- No server-side default: new plans must provide a rate. Backfill existing
-- plans with the previous global rate so this migration is behavior-neutral.
ALTER TABLE quota_plans ADD COLUMN bandwidth_bytes_per_sec BIGINT UNSIGNED;
UPDATE quota_plans SET bandwidth_bytes_per_sec = 125000000 WHERE bandwidth_bytes_per_sec IS NULL;
ALTER TABLE quota_plans MODIFY COLUMN bandwidth_bytes_per_sec BIGINT UNSIGNED NOT NULL;

-- +goose Down
ALTER TABLE quota_plans DROP COLUMN bandwidth_bytes_per_sec;

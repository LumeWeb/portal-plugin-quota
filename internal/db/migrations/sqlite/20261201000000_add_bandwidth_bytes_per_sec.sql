-- +goose Up
-- SQLite requires a default when adding a NOT NULL column to a populated
-- table. Use 0 (fail closed), then backfill existing plans with the previous
-- global rate. New plans are required to set a non-zero rate by the model.
ALTER TABLE quota_plans ADD COLUMN bandwidth_bytes_per_sec INTEGER NOT NULL DEFAULT 0;
UPDATE quota_plans SET bandwidth_bytes_per_sec = 125000000 WHERE bandwidth_bytes_per_sec = 0;

-- +goose Down
ALTER TABLE quota_plans DROP COLUMN bandwidth_bytes_per_sec;

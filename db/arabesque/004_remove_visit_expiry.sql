-- Keep TOP 2027 visitor and completed form records until an admin deletes them.
ALTER TABLE arabesque.top_2027_visits
  ALTER COLUMN expires_at SET DEFAULT 'infinity'::timestamptz;

UPDATE arabesque.top_2027_visits
SET expires_at = 'infinity'::timestamptz
WHERE expires_at <> 'infinity'::timestamptz;

DROP INDEX IF EXISTS arabesque.top_2027_visits_expires_idx;

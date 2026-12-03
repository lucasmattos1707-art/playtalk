-- Separate the public test mirror in analytics and store globally approved homepage edits.
ALTER TABLE arabesque.top_2027_visits
  ADD COLUMN IF NOT EXISTS page_path text NOT NULL DEFAULT '/';

ALTER TABLE arabesque.top_2027_visits
  DROP CONSTRAINT IF EXISTS top_2027_visits_page_path_check;

ALTER TABLE arabesque.top_2027_visits
  ADD CONSTRAINT top_2027_visits_page_path_check
  CHECK (page_path IN ('/', '/mirror'));

CREATE INDEX IF NOT EXISTS top_2027_visits_page_last_seen_idx
  ON arabesque.top_2027_visits (page_path, last_seen_at DESC);

ALTER TABLE arabesque.top_2027_leads
  ADD COLUMN IF NOT EXISTS source_page_path text NOT NULL DEFAULT '/';

ALTER TABLE arabesque.top_2027_leads
  DROP CONSTRAINT IF EXISTS top_2027_leads_source_page_path_check;

ALTER TABLE arabesque.top_2027_leads
  ADD CONSTRAINT top_2027_leads_source_page_path_check
  CHECK (source_page_path IN ('/', '/mirror'));

CREATE TABLE IF NOT EXISTS arabesque.site_content (
  singleton boolean PRIMARY KEY DEFAULT true CHECK (singleton),
  content jsonb NOT NULL DEFAULT '{"texts":{},"colors":{},"backgroundColors":{},"backgrounds":{},"images":{}}'::jsonb,
  revision bigint NOT NULL DEFAULT 1,
  updated_by uuid REFERENCES arabesque.top_2027_admins(id) ON DELETE SET NULL,
  updated_at timestamptz NOT NULL DEFAULT now()
);

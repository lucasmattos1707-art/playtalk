-- Pseudonymous visits and form progress for the TOP 2027 campaign.
CREATE TABLE IF NOT EXISTS arabesque.top_2027_visitors (
  id text PRIMARY KEY,
  visitor_number bigserial UNIQUE NOT NULL,
  ip_hash text UNIQUE,
  first_seen_at timestamptz NOT NULL DEFAULT now(),
  last_seen_at timestamptz NOT NULL DEFAULT now(),
  visit_count integer NOT NULL DEFAULT 0,
  total_active_seconds bigint NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS arabesque.top_2027_visits (
  id text PRIMARY KEY,
  visit_number bigserial UNIQUE NOT NULL,
  visitor_id text NOT NULL REFERENCES arabesque.top_2027_visitors(id) ON DELETE CASCADE,
  started_at timestamptz NOT NULL DEFAULT now(),
  last_seen_at timestamptz NOT NULL DEFAULT now(),
  active_seconds integer NOT NULL DEFAULT 0 CHECK (active_seconds >= 0),
  form_started boolean NOT NULL DEFAULT false,
  form_step smallint NOT NULL DEFAULT 0 CHECK (form_step BETWEEN 0 AND 7),
  form_completed boolean NOT NULL DEFAULT false,
  lead_id text REFERENCES arabesque.top_2027_leads(id) ON DELETE SET NULL,
  converted boolean NOT NULL DEFAULT false,
  converted_at timestamptz,
  expires_at timestamptz NOT NULL DEFAULT (now() + interval '90 days')
);

ALTER TABLE arabesque.top_2027_leads
  ADD COLUMN IF NOT EXISTS visitor_id text REFERENCES arabesque.top_2027_visitors(id) ON DELETE SET NULL;

ALTER TABLE arabesque.top_2027_leads
  DROP CONSTRAINT IF EXISTS top_2027_leads_status_check;

ALTER TABLE arabesque.top_2027_leads
  ADD CONSTRAINT top_2027_leads_status_check
  CHECK (status IN ('Novo cadastro', 'Em atendimento', 'Confirmado', 'Não convertido', 'Convertido'));

CREATE INDEX IF NOT EXISTS top_2027_visitors_last_seen_idx ON arabesque.top_2027_visitors (last_seen_at DESC);
CREATE INDEX IF NOT EXISTS top_2027_visits_visitor_started_idx ON arabesque.top_2027_visits (visitor_id, started_at DESC);
CREATE INDEX IF NOT EXISTS top_2027_visits_last_seen_idx ON arabesque.top_2027_visits (last_seen_at DESC);
CREATE INDEX IF NOT EXISTS top_2027_visits_expires_idx ON arabesque.top_2027_visits (expires_at);

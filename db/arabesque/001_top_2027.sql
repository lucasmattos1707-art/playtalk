-- Isolated schema for the Arabesque TOP 2027 renewal campaign.
CREATE SCHEMA IF NOT EXISTS arabesque;

CREATE TABLE IF NOT EXISTS arabesque.top_2027_leads (
  id text PRIMARY KEY,
  responsible_name text NOT NULL,
  student_name text NOT NULL,
  student_age smallint NOT NULL CHECK (student_age BETWEEN 1 AND 99),
  modality text NOT NULL CHECK (modality IN ('Ballet', 'Jazz', 'Ballet e Jazz')),
  contact_phone text NOT NULL,
  campaign text NOT NULL DEFAULT 'TOP2027',
  entry_type text NOT NULL DEFAULT 'rematricula' CHECK (entry_type IN ('rematricula', 'primeira_vez')),
  consent_notice_version text NOT NULL,
  consented_at timestamptz NOT NULL,
  status text NOT NULL DEFAULT 'Novo cadastro' CHECK (status IN ('Novo cadastro', 'Em atendimento', 'Confirmado', 'Não convertido')),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS top_2027_leads_created_idx ON arabesque.top_2027_leads (created_at DESC);
CREATE INDEX IF NOT EXISTS top_2027_leads_status_idx ON arabesque.top_2027_leads (status, created_at DESC);

CREATE TABLE IF NOT EXISTS arabesque.top_2027_lead_events (
  id bigserial PRIMARY KEY,
  lead_id text NOT NULL REFERENCES arabesque.top_2027_leads(id) ON DELETE CASCADE,
  event_type text NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS top_2027_lead_events_lead_idx ON arabesque.top_2027_lead_events (lead_id, created_at DESC);

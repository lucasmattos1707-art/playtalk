-- Record which public call to action led to each TOP 2027 form submission.
ALTER TABLE arabesque.top_2027_leads
  ADD COLUMN IF NOT EXISTS entry_type text NOT NULL DEFAULT 'rematricula';

ALTER TABLE arabesque.top_2027_leads
  DROP CONSTRAINT IF EXISTS top_2027_leads_entry_type_check;

ALTER TABLE arabesque.top_2027_leads
  ADD CONSTRAINT top_2027_leads_entry_type_check
  CHECK (entry_type IN ('rematricula', 'primeira_vez'));

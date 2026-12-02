-- Public knowledge facts prepared by the Arabesque admin and approved before release.
CREATE TABLE IF NOT EXISTS arabesque.top_2027_knowledge (
  id text PRIMARY KEY,
  question text NOT NULL,
  fact_text text NOT NULL,
  status text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'published', 'rejected')),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  published_at timestamptz,
  created_by text NOT NULL DEFAULT 'kelly'
);

CREATE INDEX IF NOT EXISTS top_2027_knowledge_status_idx ON arabesque.top_2027_knowledge (status, published_at DESC, created_at DESC);

-- Separate Kelly's owner account from regular Arabesque administrators.
CREATE TABLE IF NOT EXISTS arabesque.top_2027_admins (
  id uuid PRIMARY KEY,
  username text NOT NULL,
  display_name text NOT NULL,
  password_hash text NOT NULL,
  role text NOT NULL CHECK (role IN ('kelly', 'admin')),
  active boolean NOT NULL DEFAULT true,
  created_by uuid REFERENCES arabesque.top_2027_admins(id) ON DELETE SET NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE UNIQUE INDEX IF NOT EXISTS top_2027_admins_username_lower_idx
  ON arabesque.top_2027_admins (lower(username));

CREATE INDEX IF NOT EXISTS top_2027_admins_active_idx
  ON arabesque.top_2027_admins (active, role);

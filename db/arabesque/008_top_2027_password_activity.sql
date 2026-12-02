-- Restricted audit trail for Kelly's password change flow.
CREATE TABLE IF NOT EXISTS arabesque.top_2027_password_activity (
  id bigserial PRIMARY KEY,
  actor_admin_id uuid NOT NULL REFERENCES arabesque.top_2027_admins(id) ON DELETE CASCADE,
  target_admin_id uuid,
  event_type text NOT NULL CHECK (event_type IN ('opened', 'perfume_rejected', 'perfume_accepted', 'password_changed')),
  perfume text,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS top_2027_password_activity_created_idx
  ON arabesque.top_2027_password_activity (created_at DESC);

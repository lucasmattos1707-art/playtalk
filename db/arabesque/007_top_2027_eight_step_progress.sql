-- The public TOP flow now has eight steps, including the enrollment type choice.
ALTER TABLE arabesque.top_2027_visits
  DROP CONSTRAINT IF EXISTS top_2027_visits_form_step_check;

ALTER TABLE arabesque.top_2027_visits
  ADD CONSTRAINT top_2027_visits_form_step_check
  CHECK (form_step BETWEEN 0 AND 8);

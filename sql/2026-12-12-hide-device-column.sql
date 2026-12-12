-- Hide the anti-spam device code from the public (anon) key.
-- A column-level REVOKE does nothing while a table-level SELECT grant exists,
-- so replace the table grant with a grant on the columns the site reads.
-- Run once in Supabase -> SQL Editor.

revoke select on public.spots  from anon;
grant  select (id, created_at, area, landmark, kind, note, lat, lng) on public.spots to anon;

revoke select on public.checks from anon;
grant  select (id, created_at, spot_id, state, link) on public.checks to anon;

-- Inserts still send device; INSERT is a separate privilege and is unchanged.
-- The site's inserts use Prefer: return=minimal, so they need no SELECT on device.
-- Check after running (should fail with "permission denied"):
--   GET /rest/v1/spots?select=device&limit=1

-- =============================================================================
-- Private video storage
-- =============================================================================
--
-- 1. In the Supabase dashboard: Storage -> videos bucket -> Edit bucket ->
--    turn OFF "Public bucket".
-- 2. Run this file in the SQL editor.
--
-- The backend uploads each user's files to  <user_id>/raw/...  and
-- <user_id>/annotated/...  using the service role key (which bypasses these
-- policies). These policies let a logged-in user create signed links only for
-- files inside their own folder, which the profile page uses.

drop policy if exists "videos_read_own_folder" on storage.objects;

create policy "videos_read_own_folder"
  on storage.objects
  for select
  to authenticated
  using (
    bucket_id = 'videos'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

-- STEP 13C: RESTRICT APPLICATION TABLE ACCESS TO APPROVED OPERATORS
-- IMPORTANT:
-- 1. Replace BOTH sample UUIDs below with the real Supabase Auth User UIDs.
-- 2. Keep the single quotes and ::uuid casts.
-- 3. Do not run this file with the sample UUIDs unchanged.
-- 4. Step 11 must have created public.student_directory.
-- 5. Review/remove old PUBLIC or broadly permissive demo policies only in
--    your own isolated class project. Other permissive policies can grant access.

do $$
declare
  allowed_ids uuid[] := array[
    '11111111-1111-1111-1111-111111111111'::uuid, -- REPLACE with operator A UID
    '22222222-2222-2222-2222-222222222222'::uuid  -- REPLACE with operator B UID
  ];
  t text;
begin
  foreach t in array array['department', 'courses', 'students'] loop
    execute format('alter table public.%I enable row level security', t);
    execute format('revoke all on table public.%I from anon, authenticated', t);
    execute format('grant select on table public.%I to authenticated', t);
    execute format('drop policy if exists class_operator_access on public.%I', t);
    execute format(
      'create policy class_operator_access on public.%I
       for all to authenticated
       using ((select auth.uid()) = any (%L::uuid[]))
       with check ((select auth.uid()) = any (%L::uuid[]))',
      t, allowed_ids::text, allowed_ids::text
    );
  end loop;
end;
$$;

grant usage on schema public to authenticated;
grant insert, update, delete on table public.students to authenticated;
grant usage, select on sequence public.students_student_id_seq to authenticated;

revoke all on public.student_directory from anon, authenticated;
grant select on public.student_directory to authenticated;

-- If your identity sequence has a different name, find the actual sequence
-- for students.student_id and replace public.students_student_id_seq above.

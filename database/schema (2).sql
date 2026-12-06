-- STEP 10: CONSTRAINT TESTS
-- Run each test separately in Supabase SQL Editor.
-- Each test is wrapped in a transaction and rolled back.
-- Expected constraint errors are PASS results.
-- If a statement errors and leaves the transaction aborted, issue ROLLBACK;.

-- TEST 1: NOT NULL. Expect an error for first_name.
begin;
insert into public.students
  (student_no, first_name, last_name, year_level, email)
values
  ('TEST-NULL', null, 'Sample', 3, 'nulltest@example.com');
rollback;

-- TEST 2: UNIQUE. Run Step 9 first. Expect duplicate student_no error.
begin;
insert into public.students
  (student_no, first_name, last_name, year_level, email)
values
  ('DEMO-001', 'Duplicate', 'Sample', 3, 'dup@example.com');
rollback;

-- TEST 3: FOREIGN KEY. Confirm -999999 is absent from courses first.
-- Expect a foreign-key error.
begin;
insert into public.students
  (student_no, first_name, last_name, year_level, email, course_id)
values
  ('TEST-FK', 'Invalid', 'Sample', 3, 'fk@example.com', -999999);
rollback;

-- Note: The supplied schema has no CHECK constraint and does not validate
-- email format. Do not report year 0 or malformed email as database rejections.

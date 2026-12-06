-- STEP 12A: CREATE THE COURSE-COUNT FUNCTION

create or replace function public.count_students_by_course(
  p_course_id bigint
)
returns bigint
language plpgsql
stable
security invoker
set search_path = ''
as $$
begin
  if p_course_id is null or not exists (
    select 1
    from public.courses c
    where c.course_id = p_course_id
  ) then
    raise exception 'Course not found';
  end if;

  return (
    select count(*)
    from public.students s
    where s.course_id = p_course_id
  );
end;
$$;

revoke execute on function public.count_students_by_course(bigint)
from public, anon, authenticated;

grant execute on function public.count_students_by_course(bigint)
to authenticated;

-- STEP 12B: RUN THESE TEST QUERIES SEPARATELY AFTER CREATING THE FUNCTION.

-- Find actual course IDs; do not assume an ID equals 1.
select course_id, course_code
from public.courses
order by course_id;

-- Function count for the demonstration course.
select c.course_code,
       public.count_students_by_course(c.course_id) as total_students
from public.courses c
where c.course_code = 'DEMO-BSIT';

-- Manual count to compare with the function result.
select count(*) as manual_count
from public.students s
join public.courses c on c.course_id = s.course_id
where c.course_code = 'DEMO-BSIT';

-- Invalid-input test: run separately; expected error is 'Course not found'.
select public.count_students_by_course(null);

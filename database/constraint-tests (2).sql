-- STEP 11: SQL QUERIES

-- Full related student list
select s.student_id, s.student_no, s.first_name, s.last_name,
       s.year_level, s.email, c.course_code, c.course_name,
       d.department_name
from public.students s
left join public.courses c on c.course_id = s.course_id
left join public.department d on d.department_id = c.department_id
order by s.last_name, s.first_name;

-- Search by name or student number
select student_no, first_name, last_name
from public.students
where first_name ilike '%ana%'
   or last_name ilike '%ana%'
   or student_no ilike '%ana%';

-- Student counts, including courses with zero students
select c.course_code, count(s.student_id) as total_students
from public.courses c
left join public.students s on s.course_id = c.course_id
group by c.course_id, c.course_code
order by c.course_code;

-- Examine the query plan
explain
select *
from public.students
where student_no = 'DEMO-001';

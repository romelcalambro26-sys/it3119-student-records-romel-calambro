# Project Notes

## Project
Student Records System

## Database tables
1. `department` — stores department records.
2. `courses` — stores course records and references `department`.
3. `students` — stores student records and references `courses`.

## Relationships
- One department can have many courses.
- One course can have many students.

## Demonstration data
- Department: Demo Computing Department
- Course code: DEMO-BSIT
- Course name: Demo Information Technology
- Student number: DEMO-001
- Student: Ana Sample

All demonstration records are fictional.

## Implementation notes
- `updated_at` is added by the Step 12 trigger script.
- `student_directory` is a view, not a fourth application table.
- Supabase Authentication users are managed separately from the public student tables.
- Approved operator UIDs are configured in `database/rls-policies.sql`.

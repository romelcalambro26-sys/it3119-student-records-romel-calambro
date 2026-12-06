from pathlib import Path

content = """# Student Records System

Author or group: Romel Calambro

Section: BSIT 3B WM

Problem: Student records need a simple searchable course-based list.

Users: Approved class operators only.

Features: Sign in, list/search students, add, edit, delete,
choose a course, show department, count students by course.

Tables: department, courses, students.

Relationships: department 1 to many courses; courses 1 to many students.

Scope: Synthetic records; shared operator access; email registration with instructor-approved records access.

Lookup maintenance: Department and course rows are managed in Supabase.

Tests: CRUD, relationships, constraints, report, trigger, denied access,
and the same workflows on the deployed Vercel URL.
"""
path = Path("/mnt/data/PROJECT_PLAN.md")
path.write_text(content, encoding="utf-8")
print(f"Created {path}")
# Student Records System
## Database Test Results

**Student:** ____________________  
**Section:** ____________________  
**Date tested:** ____________________

> Record the actual result after running each test. Do not mark a test PASS until you have observed the expected result.

## Step 10 — Constraint Tests

| Test | Expected result | Actual result / error observed | Status |
|---|---|---|---|
| NOT NULL (`first_name`) | Insert rejected because first_name is NULL | Not tested yet | PENDING |
| UNIQUE (`student_no`) | Duplicate student number rejected | Not tested yet | PENDING |
| Foreign key (`course_id`) | Missing course ID rejected | Not tested yet | PENDING |

**Note:** The supplied schema does not include a CHECK constraint for year_level and does not validate email format at database level.

## Step 11 — Query and View Tests

| Test | Expected result | Actual result | Status |
|---|---|---|---|
| Related student list | Student rows show related course and department where linked | Not tested yet | PENDING |
| Search | Search finds matching Ana / DEMO-001 record if seed data exists | Not tested yet | PENDING |
| Course count query | Counts students for each course | Not tested yet | PENDING |
| EXPLAIN | Query plan is displayed; note actual scan type | Not tested yet | PENDING |
| student_directory view | View returns student data with related course/department | Not tested yet | PENDING |

## Step 12 — Function Tests

| Test | Expected result | Actual result | Status |
|---|---|---|---|
| Course count function | Function count matches manual count | Not tested yet | PENDING |
| Invalid course input | Error message: Course not found | Not tested yet | PENDING |

**Function count:** __________  
**Manual count:** __________

## Step 12 — Trigger Tests

| Check | Expected result | Actual result | Status |
|---|---|---|---|
| `updated_at` column | Column appears in students table | Not tested yet | PENDING |
| Before update | Existing timestamp is recorded | Not tested yet | PENDING |
| After update | Timestamp is later than before update | Not tested yet | PENDING |
| Trigger inspection | `trg_students_updated_at`, UPDATE, BEFORE | Not tested yet | PENDING |

**Timestamp before update:** ____________________  
**Timestamp after update:** ____________________

## Step 13 — Access and RLS Checks

| Check | Expected result | Actual result | Status |
|---|---|---|---|
| RLS on department | Enabled | Not tested yet | PENDING |
| RLS on courses | Enabled | Not tested yet | PENDING |
| RLS on students | Enabled | Not tested yet | PENDING |
| Approved operator A | Can access records | Not tested yet | PENDING |
| Approved operator B | Can access the same shared records | Not tested yet | PENDING |
| Unapproved user | Cannot access application records | Not tested yet | PENDING |
| Anonymous visitor | Cannot access application tables | Not tested yet | PENDING |

## Conclusion

Complete this section after testing:

The database tests were ____________________. The tests that passed were ____________________. Any errors or issues that need correction are ____________________.

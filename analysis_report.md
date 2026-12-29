# EduTrack Data Audit: Analysis Report

Table audited: `enrollments`. The queries are in `queries.sql`.

## Summary

- **Clean table:** 16 enrollments (17 originally, 1 added, 2 test records deleted). Total revenue is **819.84**.
- **Low progress:** 4 enrollments are below 10% completion, belonging to 3 students. Lucia Fernandes appears twice.
- **Underperforming categories:** Design has the lowest average completion (16.25%), followed by Marketing (36.50%). Marketing also has the lowest revenue (59.98).
- **Strongest category:** Programming brings in half of all revenue (409.93) and has the highest average completion (65.00%).
- **Needs follow-up:** UI/UX Fundamentals has 2 enrollments, both at 0%, and no assigned instructor.

> Q1 to Q5 show the data **before** the corrections, so they still include test accounts. Q9 to Q12 show the data **after** the corrections.

## Q1 — Enrollments in 'Intro to Python'

Result: 5

| Student | Email | Completion |
|---|---|---|
| Emily Watson | emily.watson@student.edutrack.com | 85% |
| Klaus Weber | klaus.weber@student.edutrack.com | 92% |
| Marco Rossi | marco.rossi@student.edutrack.com | 88% |
| James Miller | james.miller@test.com | 30% |
| Priya Sharma | priya.sharma@student.edutrack.com | 55% |

James Miller is a test account, removed in Q8. The course has 4 real enrollments.

## Q2 — Potential dropouts (completion below 10%)

Result: 4

| ID | Student | Course | Enrolled on | Completion |
|---|---|---|---|---|
| 10 | Yuki Nakamura | UI/UX Fundamentals | 2024-10-11 | 0% |
| 11 | Pierre Dubois | UI/UX Fundamentals | 2024-11-05 | 0% |
| 6 | Lucia Fernandes | Digital Marketing 101 | 2024-07-01 | 3% |
| 5 | Lucia Fernandes | Web Design Basics | 2024-06-20 | 5% |

The enrollment added in Q6 (Lucia Fernandes, Advanced Python) also starts at 0%, so running this query after the corrections returns 5 rows.

## Q3 — Enrollments without an instructor

Result: 2

| ID | Student | Course |
|---|---|---|
| 10 | Yuki Nakamura | UI/UX Fundamentals |
| 11 | Pierre Dubois | UI/UX Fundamentals |

Both belong to the same course, UI/UX Fundamentals.

## Q4 — Top 5 by completion, not yet passed

Result:

1. Emily Watson, Web Design Basics: 60%
2. Priya Sharma, Intro to Python: 55%
3. Yuki Nakamura, Data Analysis with SQL: 45%
4. Emily Watson, Advanced Python: 40%
5. James Miller, Intro to Python: 30% (test account, removed in Q8)

Each row is one enrollment, so Emily Watson appears twice, once per course.

## Q5 — Enrollments on or after 2024-07-01

Result: 9

| ID | Date | Student | Course |
|---|---|---|---|
| 17 | 2025-03-05 | Emily Watson | Advanced Python |
| 16 | 2025-02-20 | Pierre Dubois | Data Analysis with SQL |
| 15 | 2025-01-10 | Priya Sharma | Intro to Python |
| 12 | 2024-12-01 | Priya Sharma | Digital Marketing 101 |
| 11 | 2024-11-05 | Pierre Dubois | UI/UX Fundamentals |
| 10 | 2024-10-11 | Yuki Nakamura | UI/UX Fundamentals |
| 9 | 2024-09-03 | Yuki Nakamura | Data Analysis with SQL |
| 8 | 2024-08-09 | Marco Rossi | Intro to Python |
| 6 | 2024-07-01 | Lucia Fernandes | Digital Marketing 101 |

## Q6 — Missing enrollment added

Result: 1 row inserted

- ID: 18
- Student: Lucia Fernandes (student_id 3), lucia.fernandes@student.edutrack.com
- Course: Advanced Python (course_id 5), Programming
- Enrollment date: 2025-04-01
- Completion: 0%, passed: false
- Monthly fee paid: 69.99
- Instructor: Carlos Vega

## Q7 — Missing instructors corrected

Result: 2 rows updated

IDs 10 and 11 (UI/UX Fundamentals) now have the instructor `'Pending assignment'`. This is a placeholder: a real instructor still has to be assigned.

## Q8 — Test accounts deleted

Result: 2 rows deleted

| ID | Student | Email | Course |
|---|---|---|---|
| 13 | James Miller | james.miller@test.com | Intro to Python |
| 14 | Alex Chen | alex.chen@test.com | Web Design Basics |

## Q9 — Enrollments by category

Result:

- Programming: 7
- Design: 4
- Data: 3
- Marketing: 2

## Q10 — Average completion by course (lowest to highest)

Result:

- UI/UX Fundamentals: 0.00%
- Web Design Basics: 32.50%
- Digital Marketing 101: 36.50%
- Advanced Python: 45.00%
- Data Analysis with SQL: 47.67%
- Intro to Python: 80.00%

Email Campaigns is in the course catalog but has no enrollments, so it does not appear here.

## Q11 — Courses with more than 3 enrollments

Result: 1

- Intro to Python: 4

## Q12 — Total revenue by category (highest to lowest)

Result:

- Programming: 409.93
- Data: 179.97
- Design: 169.96
- Marketing: 59.98

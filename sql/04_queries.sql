-- =====================================================================
-- EWU Attendance Management System - CSE302 Mini Project (Group 4)
-- 04_queries.sql : our own query problems, one or more per required category
--
-- Run each query on its own in SQL Workshop > SQL Commands (select it, click Run).
-- Needs 01 schema, 02 sample data and 03 views. "Expected" lines describe the
-- result with the supplied sample data, before any changes made from the app.
-- Q3 changes one row, so run Q3 last if you want every number to match exactly.
--
--   A. Simple SELECT, filters and DML ........ Q1 - Q3
--   B. Joins: INNER, LEFT, RIGHT .............. Q4 - Q7
--   C. Aggregation: GROUP BY, HAVING .......... Q8 - Q10
--   D. Subqueries ............................. Q11 - Q13
--   E. Analytical / reporting ................. Q14 - Q16
-- =====================================================================


-- =====================================================================
-- A. SIMPLE SELECT, FILTERS AND DML
-- =====================================================================

-- Q1. List all lab sessions held in October 2026, newest first.
-- Expected: 8 rows, all CSE207 / CSE302 sessions.
SELECT session_id, section_id, session_no, session_date, topic, status
FROM   class_session
WHERE  session_type = 'Lab'
AND    status      <> 'Cancelled'
AND    session_date BETWEEN DATE '2026-10-01' AND DATE '2026-10-31'
ORDER  BY session_date DESC;


-- Q2. Show leave applications that are still waiting for review, oldest first.
-- Expected: 1 row (Tasnim Sultana, 25-26 November 2026).
SELECT application_id, student_id, from_date, to_date, reason, submitted_at
FROM   leave_application
WHERE  status = 'Pending'
ORDER  BY submitted_at;


-- Q3 (DML). A faculty member corrects a mistake: attendance row ATT001680 was marked
-- Absent, but the student actually came late.
-- Before: status = 'Absent'.  After: status = 'Late'.
-- (Once 05_triggers.sql is installed, this change also appears in ATTENDANCE_CHANGE_LOG.)
SELECT attendance_id, student_id, session_id, status FROM attendance WHERE attendance_id = 'ATT001680';

UPDATE attendance
SET    status  = 'Late',
       reason = 'Corrected by faculty'
WHERE  attendance_id = 'ATT001680';

COMMIT;


-- =====================================================================
-- B. JOINS
-- =====================================================================

-- Q4 (INNER JOIN). Weekly class routine for Fall 2026: course, section,
-- faculty, day, time and room, in timetable order.
-- Expected: 12 rows (6 sections x 2 weekly slots).
SELECT c.course_id,
       sec.section_no,
       f.name          AS faculty_name,
       sch.day_of_week,
       sch.start_time || ' - ' || sch.end_time AS class_time,
       sch.room
FROM   class_schedule sch
INNER JOIN section  sec ON sec.section_id = sch.section_id
INNER JOIN course   c   ON c.course_id    = sec.course_id
INNER JOIN faculty  f   ON f.faculty_id   = sec.faculty_id
INNER JOIN semester s   ON s.semester_id  = sec.semester_id
WHERE  s.season = 'Fall' AND s.academic_year = 2026
ORDER  BY DECODE(sch.day_of_week, 'SUN', 1, 'MON', 2, 'TUE', 3, 'WED', 4, 'THU', 5, 'FRI', 6, 7),
          sch.start_time;


-- Q5 (LEFT JOIN). Every course with the number of sections offered in Fall 2026,
-- including courses that have no section this semester.
-- Expected: 8 rows; CSE103, CSE106, EEE101 and BUS101 show 0.
SELECT c.course_id,
       c.course_name,
       COUNT(sec.section_id) AS sections_offered
FROM   course c
LEFT JOIN section sec
       ON  sec.course_id   = c.course_id
       AND sec.semester_id = (SELECT semester_id FROM semester
                              WHERE season = 'Fall' AND academic_year = 2026)
GROUP  BY c.course_id, c.course_name
ORDER  BY sections_offered DESC, c.course_id;


-- Q6 (RIGHT JOIN). Find faculty members who are not teaching any section
-- in Fall 2026.
-- Expected: 1 row, Tanzim Ahmed.
SELECT f.faculty_id, f.name, f.designation
FROM   section sec
RIGHT JOIN faculty f
       ON  f.faculty_id    = sec.faculty_id
       AND sec.semester_id = (SELECT semester_id FROM semester
                              WHERE season = 'Fall' AND academic_year = 2026)
WHERE  sec.section_id IS NULL;


-- Q7 (LEFT JOIN). For CSE302 section 1's class on 17 November 2026, list every
-- enrolled student with their status, showing 'Not marked' where the faculty
-- has not recorded attendance yet.
-- Expected: 17 rows; Tasnim Sultana shows 'Not marked'.
SELECT st.name,
       NVL(a.status, 'Not marked') AS status
FROM   enrollment e
JOIN   student st        ON st.student_id = e.student_id
JOIN   class_session cs  ON cs.section_id = e.section_id
LEFT JOIN attendance a   ON a.session_id  = cs.session_id
                        AND a.student_id  = e.student_id
WHERE  cs.section_id   = 'CSE302-1-FALL2026'
AND    cs.session_date = DATE '2026-11-17'
ORDER  BY st.name;


-- =====================================================================
-- C. AGGREGATION: GROUP BY, HAVING
-- =====================================================================

-- Q8 (GROUP BY). Raw attendance rate of each student in each course this
-- semester: sessions marked, sessions attended (Present, Late or Excused) and %.
-- (The official percentage, with the late penalty, is in v_attendance_summary.)
-- Expected: 93 rows, lowest rates first.
SELECT st.name,
       c.course_id,
       sec.section_no,
       COUNT(*) AS sessions_marked,
       SUM(CASE WHEN a.status IN ('Present', 'Late', 'Excused') THEN 1 ELSE 0 END) AS sessions_attended,
       ROUND(100 * SUM(CASE WHEN a.status IN ('Present', 'Late', 'Excused') THEN 1 ELSE 0 END)
                 / COUNT(*), 2) AS raw_rate_pct
FROM   attendance a
JOIN   class_session cs ON cs.session_id  = a.session_id
JOIN   section sec      ON sec.section_id = cs.section_id
JOIN   course c         ON c.course_id    = sec.course_id
JOIN   student st       ON st.student_id  = a.student_id
WHERE  sec.semester_id = 'FALL2026'
AND    cs.status IN ('Held', 'Makeup')
GROUP  BY st.name, c.course_id, sec.section_no
ORDER  BY raw_rate_pct, st.name;


-- Q9 (GROUP BY + HAVING). Students with 6 or more absences in a course.
-- Expected: 9 rows; Rafsan Alam has the most, with 10.
SELECT st.name,
       c.course_id,
       sec.section_no,
       COUNT(*) AS absences
FROM   attendance a
JOIN   class_session cs ON cs.session_id  = a.session_id
JOIN   section sec      ON sec.section_id = cs.section_id
JOIN   course c         ON c.course_id    = sec.course_id
JOIN   student st       ON st.student_id  = a.student_id
WHERE  a.status = 'Absent'
GROUP  BY st.name, c.course_id, sec.section_no
HAVING COUNT(*) >= 6
ORDER  BY absences DESC, st.name;


-- Q10 (GROUP BY). Attendance overview per section: enrolled students, average
-- attendance %, and how many are Good, Warning or not eligible.
-- Expected: 6 rows; EEE205 section 1 has the lowest average (86.82%).
SELECT section_label,
       faculty_name,
       COUNT(*)                                                     AS students,
       ROUND(AVG(attendance_pct), 2)                                AS avg_attendance_pct,
       SUM(CASE WHEN computed_status = 'Good'    THEN 1 ELSE 0 END) AS good,
       SUM(CASE WHEN computed_status = 'Warning' THEN 1 ELSE 0 END) AS warning,
       SUM(CASE WHEN computed_status = 'At Risk' THEN 1 ELSE 0 END) AS not_eligible
FROM   v_attendance_summary
GROUP  BY section_label, faculty_name
ORDER  BY avg_attendance_pct;


-- =====================================================================
-- D. SUBQUERIES
-- =====================================================================

-- Q11 (correlated subquery). Students whose attendance in a course is below
-- the average of their own section.
-- Expected: 38 rows.
SELECT v.student_name, v.section_label, v.attendance_pct,
       (SELECT ROUND(AVG(v2.attendance_pct), 2)
        FROM   v_attendance_summary v2
        WHERE  v2.section_id = v.section_id) AS section_avg_pct
FROM   v_attendance_summary v
WHERE  v.attendance_pct < (SELECT AVG(v2.attendance_pct)
                           FROM   v_attendance_summary v2
                           WHERE  v2.section_id = v.section_id)
ORDER  BY v.section_label, v.attendance_pct;


-- Q12 (NOT EXISTS). Students with perfect attendance this semester: never
-- late and never absent in any course.
-- Expected: 5 rows, including Mahim Chowdhury Shuvo.
SELECT st.student_id, st.name
FROM   student st
WHERE  EXISTS (SELECT 1 FROM enrollment e WHERE e.student_id = st.student_id)
AND    NOT EXISTS (SELECT 1
                   FROM   attendance a
                   WHERE  a.student_id = st.student_id
                   AND    a.status IN ('Late', 'Absent'))
AND    NOT EXISTS (SELECT 1                       -- and no unmarked session
                   FROM   v_attendance_summary v
                   WHERE  v.student_id = st.student_id
                   AND    v.unmarked_count > 0);


-- Q13 (subquery in HAVING). Courses whose attendance rate is higher than the
-- university-wide rate for Fall 2026.
-- Expected: 1 row, CSE207 (91.95%); the overall rate is 90.32%.
SELECT c.course_id,
       ROUND(100 * SUM(CASE WHEN a.status IN ('Present', 'Late', 'Excused') THEN 1 ELSE 0 END)
                 / COUNT(*), 2) AS course_rate_pct
FROM   attendance a
JOIN   class_session cs ON cs.session_id  = a.session_id
JOIN   section sec      ON sec.section_id = cs.section_id
JOIN   course c         ON c.course_id    = sec.course_id
GROUP  BY c.course_id
HAVING SUM(CASE WHEN a.status IN ('Present', 'Late', 'Excused') THEN 1 ELSE 0 END) / COUNT(*)
       > (SELECT SUM(CASE WHEN status IN ('Present', 'Late', 'Excused') THEN 1 ELSE 0 END) / COUNT(*)
          FROM   attendance)
ORDER  BY course_rate_pct DESC;


-- =====================================================================
-- E. ANALYTICAL / REPORTING
-- =====================================================================

-- Q14. Final exam eligibility (70% rule from ATTENDANCE_POLICY): students who
-- are NOT allowed to sit the final exam, with their attendance marks.
-- Expected: 5 rows - Rafsan Alam 54.55%, Mehjabin Akter 59.09%,
-- Rumana Hasan 59.09%, Tasnim Sultana 63.64%, Rifat Khan 63.64%.
SELECT student_code, student_name, section_label,
       held_sessions, effective_attended, attendance_pct,
       attendance_marks, exam_eligibility
FROM   v_attendance_summary
WHERE  exam_eligibility = 'Not Eligible'
ORDER  BY attendance_pct;


-- Q15 (window function). Rank students inside each section by attendance %.
-- Students with equal % share a rank.
SELECT section_label,
       student_name,
       attendance_pct,
       RANK() OVER (PARTITION BY section_id ORDER BY attendance_pct DESC) AS rank_in_section
FROM   v_attendance_summary
ORDER  BY section_label, rank_in_section;


-- Q16. Weekly attendance trend for Fall 2026 (week starting Monday): share of
-- marked attendance that was Present, Late or Excused.
SELECT TRUNC(cs.session_date, 'IW')                         AS week_starting,
       COUNT(*)                                             AS records,
       ROUND(100 * SUM(CASE WHEN a.status IN ('Present', 'Late', 'Excused') THEN 1 ELSE 0 END)
                 / COUNT(*), 2)                             AS attendance_rate_pct
FROM   attendance a
JOIN   class_session cs ON cs.session_id = a.session_id
GROUP  BY TRUNC(cs.session_date, 'IW')
ORDER  BY week_starting;


-- Q17 (CTE + window function). Rank sections by average attendance, best to worst.
-- (Shown as Q16 in the report; the weekly trend above is Q17 there.)
WITH section_rate AS (
    SELECT section_label,
           COUNT(*)                      AS students,
           ROUND(AVG(attendance_pct), 2) AS avg_pct
    FROM   v_attendance_summary
    GROUP  BY section_label
)
SELECT section_label, students, avg_pct,
       DENSE_RANK() OVER (ORDER BY avg_pct DESC) AS rank_no
FROM   section_rate
ORDER  BY rank_no;

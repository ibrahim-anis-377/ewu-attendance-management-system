-- =====================================================================
-- EWU Attendance Management System - CSE302 Mini Project (Group 4)
-- 03_views_and_functions.sql
--
-- Run AFTER 02_sample_data.sql (SQL Workshop > SQL Scripts).
-- Creates:
--   v_attendance_summary  one row per enrollment: counts, %, status, eligibility, marks
--   v_class_routine       readable weekly timetable
--   (no functions: the portal uses Oracle APEX accounts for login)
--
-- Attendance rule (stored in ATTENDANCE_POLICY, Fall 2026 row):
--   effective attended = Present + Excused + Late - FLOOR(Late / lates_per_absence)
--   percentage         = effective attended / held sessions * 100
--   held sessions      = sessions with status Held or Makeup (Cancelled is ignored)
--   below min_percentage (70)      -> 'At Risk'  = NOT eligible for the final exam
--   below warning_percentage (80)  -> 'Warning'
--   otherwise                      -> 'Good'
--   A session with no attendance row for the student counts as absent.
-- =====================================================================


-- ---------------------------------------------------------------------
-- v_attendance_summary : the single source for reports, charts, triggers
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW v_attendance_summary AS
WITH held AS (
    SELECT section_id, COUNT(*) AS held_sessions
    FROM   class_session
    WHERE  status IN ('Held', 'Makeup')
    GROUP  BY section_id
),
counts AS (
    SELECT a.student_id,
           cs.section_id,
           SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) AS present_count,
           SUM(CASE WHEN a.status = 'Late'    THEN 1 ELSE 0 END) AS late_count,
           SUM(CASE WHEN a.status = 'Absent'  THEN 1 ELSE 0 END) AS absent_count,
           SUM(CASE WHEN a.status = 'Excused' THEN 1 ELSE 0 END) AS excused_count
    FROM   attendance a
    JOIN   class_session cs ON cs.session_id = a.session_id
    WHERE  cs.status IN ('Held', 'Makeup')
    GROUP  BY a.student_id, cs.section_id
),
base AS (
    SELECT e.enrollment_id,
           e.student_id,
           st.name                                AS student_name,
           e.student_id                           AS student_code,
           st.dept_id                             AS student_dept,
           e.section_id,
           sec.section_no,
           sec.semester_id,
           c.course_id                            AS course_code,
           c.course_name,
           c.course_id || ' - Sec ' || sec.section_no AS section_label,
           f.name                                 AS faculty_name,
           e.attendance_status                    AS stored_status,
           NVL(h.held_sessions, 0)                AS held_sessions,
           NVL(k.present_count, 0)                AS present_count,
           NVL(k.late_count, 0)                   AS late_count,
           NVL(k.absent_count, 0)                 AS absent_count,
           NVL(k.excused_count, 0)                AS excused_count,
           NVL(p.min_percentage, 70)              AS min_percentage,
           NVL(p.warning_percentage, 80)          AS warning_percentage,
           NVL(p.lates_per_absence, 3)            AS lates_per_absence,
           NVL(p.max_attendance_marks, 5)         AS max_attendance_marks
    FROM   enrollment e
    JOIN   student    st  ON st.student_id  = e.student_id
    JOIN   section    sec ON sec.section_id = e.section_id
    JOIN   course     c   ON c.course_id    = sec.course_id
    JOIN   faculty    f   ON f.faculty_id   = sec.faculty_id
    LEFT JOIN held              h  ON h.section_id   = e.section_id
    LEFT JOIN counts            k  ON k.student_id   = e.student_id
                                  AND k.section_id   = e.section_id
    LEFT JOIN attendance_policy p  ON p.semester_id  = sec.semester_id
),
calc AS (
    SELECT b.*,
           b.present_count + b.excused_count + b.late_count
             - FLOOR(b.late_count / b.lates_per_absence)       AS effective_attended,
           b.held_sessions
             - (b.present_count + b.late_count + b.absent_count + b.excused_count) AS unmarked_count
    FROM   base b
)
SELECT c.enrollment_id, c.student_id, c.student_name, c.student_code, c.student_dept,
       c.section_id, c.section_no, c.semester_id, c.course_code, c.course_name, c.section_label,
       c.faculty_name, c.stored_status,
       c.held_sessions, c.present_count, c.late_count, c.absent_count, c.excused_count,
       c.unmarked_count, c.effective_attended,
       c.min_percentage, c.warning_percentage,
       CASE WHEN c.held_sessions = 0 THEN 100
            ELSE ROUND(c.effective_attended / c.held_sessions * 100, 2) END AS attendance_pct,
       CASE WHEN c.held_sessions = 0 THEN 'Good'
            WHEN c.effective_attended / c.held_sessions * 100 < c.min_percentage     THEN 'At Risk'
            WHEN c.effective_attended / c.held_sessions * 100 < c.warning_percentage THEN 'Warning'
            ELSE 'Good' END                                                  AS computed_status,
       CASE WHEN c.held_sessions > 0
             AND c.effective_attended / c.held_sessions * 100 < c.min_percentage
            THEN 'Not Eligible' ELSE 'Eligible' END                          AS exam_eligibility,
       CASE WHEN c.held_sessions = 0 THEN c.max_attendance_marks
            ELSE ROUND(c.effective_attended / c.held_sessions * c.max_attendance_marks, 2) END AS attendance_marks
FROM   calc c;


-- ---------------------------------------------------------------------
-- v_class_routine : weekly timetable with names instead of IDs
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW v_class_routine AS
SELECT sch.schedule_id,
       sec.section_id,
       sec.semester_id,
       s.season || ' ' || s.academic_year           AS semester_name,
       c.course_id                                  AS course_code,
       c.course_name,
       sec.section_no,
       f.name                                       AS faculty_name,
       sch.day_of_week,
       DECODE(sch.day_of_week, 'SUN', 1, 'MON', 2, 'TUE', 3, 'WED', 4,
                               'THU', 5, 'FRI', 6, 'SAT', 7) AS day_order,
       sch.start_time,
       sch.end_time,
       sch.room
FROM   class_schedule sch
JOIN   section  sec ON sec.section_id  = sch.section_id
JOIN   course   c   ON c.course_id     = sec.course_id
JOIN   faculty  f   ON f.faculty_id    = sec.faculty_id
JOIN   semester s   ON s.semester_id   = sec.semester_id;

-- Quick checks
SELECT computed_status, COUNT(*) AS enrollments
FROM   v_attendance_summary
GROUP  BY computed_status;

SELECT COUNT(*) AS mismatches
FROM   v_attendance_summary
WHERE  computed_status <> stored_status;

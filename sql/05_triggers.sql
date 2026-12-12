-- =====================================================================
-- EWU Attendance Management System - CSE302 Mini Project (Group 4)
-- 05_triggers.sql : bonus triggers
--
-- Run LAST, after 02_sample_data.sql and 03_views_and_functions.sql
-- (SQL Workshop > SQL Scripts). If you reload sample data later, disable
-- the triggers first:  ALTER TRIGGER <name> DISABLE;
--
--   T1 trg_attendance_enrolled_chk   block attendance for students not enrolled in that section
--   T2 trg_attendance_audit          log every status change (old, new, who, when)
--   T3 trg_session_default_rows      new class session -> one attendance row per enrolled student
--   T4 trg_attendance_refresh        recalculate Good / Warning / At Risk and notify the student
--   T5 trg_leave_approved_excuse     approved leave -> Absent becomes Excused on those dates
--   T6 trg_student_email             email = student ID @std.ewubd.edu
--   T7 trg_section_id                section ID = course-section-semester
--   T8 trg_rc_command                Take Attendance page: start class / save marks (in 10_take_attendance.sql)
--
-- Only triggers use PL/SQL. There are no stored procedures, functions or packages.
--
-- Design note for T3: rows are created as 'Present', so faculty only change
-- the students who are absent or late. Creating them as 'Absent' would push
-- every student's percentage down (and trigger false alerts) until the
-- faculty finished marking.
-- =====================================================================

-- ---------------------------------------------------------------------
-- T1: a student can only get attendance in a section they are enrolled in
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER trg_attendance_enrolled_chk
BEFORE INSERT OR UPDATE OF session_id, student_id ON attendance
FOR EACH ROW
DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO   v_count
    FROM   class_session cs
    JOIN   enrollment e ON e.section_id = cs.section_id
    WHERE  cs.session_id = :NEW.session_id
    AND    e.student_id  = :NEW.student_id;

    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20001,
            'Student ' || :NEW.student_id || ' is not enrolled in the section of session '
            || :NEW.session_id || '.');
    END IF;
END;
/


-- ---------------------------------------------------------------------
-- T2: audit log of status changes
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER trg_attendance_audit
AFTER UPDATE OF status ON attendance
FOR EACH ROW
WHEN (OLD.status <> NEW.status)
BEGIN
    INSERT INTO attendance_change_log (attendance_id, old_status, new_status, changed_by, changed_at)
    VALUES (:NEW.attendance_id,
            :OLD.status,
            :NEW.status,
            COALESCE(SYS_CONTEXT('APEX$SESSION', 'APP_USER'), USER),
            SYSTIMESTAMP);
END;
/


-- ---------------------------------------------------------------------
-- T3: new (or un-cancelled) class session -> attendance rows for the class
-- Compound trigger: remembers the affected session IDs row by row, then
-- inserts after the statement, when CLASS_SESSION is no longer mutating.
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER trg_session_default_rows
FOR INSERT OR UPDATE OF status ON class_session
COMPOUND TRIGGER

    TYPE t_session_ids IS TABLE OF class_session.session_id%TYPE;
    g_ids t_session_ids := t_session_ids();

    AFTER EACH ROW IS
    BEGIN
        IF :NEW.status IN ('Held', 'Makeup') THEN
            g_ids.EXTEND;
            g_ids(g_ids.COUNT) := :NEW.session_id;
        END IF;
    END AFTER EACH ROW;

    AFTER STATEMENT IS
    BEGIN
        FOR i IN 1 .. g_ids.COUNT LOOP
            INSERT INTO attendance (session_id, student_id, status, marked_via, reason)
            SELECT cs.session_id, e.student_id, 'Present', 'Faculty', 'Auto-created with the session'
            FROM   class_session cs
            JOIN   enrollment e ON e.section_id = cs.section_id
            WHERE  cs.session_id = g_ids(i)
            AND    NOT EXISTS (SELECT 1
                               FROM   attendance a
                               WHERE  a.session_id = cs.session_id
                               AND    a.student_id = e.student_id);
        END LOOP;
        g_ids.DELETE;
    END AFTER STATEMENT;

END trg_session_default_rows;
/


-- ---------------------------------------------------------------------
-- T4: after any attendance change, recalculate statuses and notify
-- Statement-level, so it can read ATTENDANCE through the view. Not fired on
-- DELETE, so deleting a student can cascade to ATTENDANCE without a
-- mutating-table error.
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER trg_attendance_refresh
AFTER INSERT OR UPDATE ON attendance
BEGIN
    -- store each enrollment's new status and notify students who drop into Warning / At Risk
    FOR r IN (SELECT v.enrollment_id, v.computed_status, v.attendance_pct,
                     v.course_code, v.section_no, v.min_percentage
              FROM   v_attendance_summary v
              WHERE  v.computed_status <> v.stored_status) LOOP
        UPDATE enrollment
        SET    attendance_status = r.computed_status
        WHERE  enrollment_id = r.enrollment_id;

        IF r.computed_status IN ('Warning', 'At Risk') THEN
            INSERT INTO notification (enrollment_id, notif_type, message)
            VALUES (r.enrollment_id, r.computed_status,
                    'Attendance in ' || r.course_code || ' section ' || r.section_no || ' is '
                    || TO_CHAR(r.attendance_pct, 'FM990.00') || '%. '
                    || CASE WHEN r.computed_status = 'At Risk'
                            THEN 'Below the ' || r.min_percentage || '% minimum: not eligible for the final exam.'
                            ELSE 'Close to the ' || r.min_percentage || '% minimum. Please attend regularly.' END);
        END IF;
    END LOOP;
END;
/


-- ---------------------------------------------------------------------
-- T5: when a leave application is approved, the student's Absent records
-- on those dates become Excused (T2 logs each change, T4 updates status)
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER trg_leave_approved_excuse
AFTER UPDATE OF status ON leave_application
FOR EACH ROW
WHEN (NEW.status = 'Approved' AND OLD.status <> 'Approved')
BEGIN
    UPDATE attendance a
    SET    a.status  = 'Excused',
           a.reason = 'Approved leave #' || :NEW.application_id
    WHERE  a.student_id = :NEW.student_id
    AND    a.status     = 'Absent'
    AND    a.session_id IN (SELECT cs.session_id
                            FROM   class_session cs
                            WHERE  cs.session_date BETWEEN :NEW.from_date AND :NEW.to_date);
END;
/


-- Check that all five triggers compiled (STATUS should be ENABLED, no errors)
SELECT trigger_name, status FROM user_triggers ORDER BY trigger_name;
SELECT name, type, line, text FROM user_errors ORDER BY name, sequence;


-- =====================================================================
-- DEMO SCRIPTS (run one at a time in SQL Commands; show before / after)
-- =====================================================================

-- Demo T1: try to mark a student who is not in the section -> ORA-20001
-- Student 2025-1-50-001 (Anika Bhuiyan) is an EEE student; session SES000001 belongs to CSE207 section 1.
-- INSERT INTO attendance (session_id, student_id, status) VALUES ('SES000001', '2025-1-50-001', 'Present');

-- Demo T2: change a status, then look at the log
-- Row ATT001672 is Jannat Nahar, marked Present.
-- UPDATE attendance SET status = 'Late' WHERE attendance_id = 'ATT001672';
-- COMMIT;
-- SELECT * FROM attendance_change_log ORDER BY log_id DESC;

-- Demo T3 + T4: create today's CSE302 section 1 class, then mark Ayesha Rahman
-- (student 2024-3-60-001, currently 72.73% = Warning) absent. She drops to 69.57% = At Risk,
-- loses exam eligibility, and gets a notification.
-- SELECT attendance_pct, computed_status FROM v_attendance_summary WHERE student_id = '2024-3-60-001' AND section_id = 'CSE302-1-FALL2026';
-- INSERT INTO class_session (section_id, session_no, session_date, topic, session_type, status)
--   VALUES ('CSE302-1-FALL2026', 23, TRUNC(SYSDATE), 'Triggers demo', 'Lecture', 'Held');
-- SELECT COUNT(*) FROM attendance a JOIN class_session cs ON cs.session_id = a.session_id
--   WHERE cs.section_id = 'CSE302-1-FALL2026' AND cs.session_no = 23;                         -- 17 rows created
-- UPDATE attendance SET status = 'Absent'
--   WHERE student_id = '2024-3-60-001'
--   AND   session_id = (SELECT session_id FROM class_session WHERE section_id = 'CSE302-1-FALL2026' AND session_no = 23);
-- COMMIT;
-- SELECT attendance_pct, computed_status, exam_eligibility FROM v_attendance_summary
--   WHERE student_id = '2024-3-60-001' AND section_id = 'CSE302-1-FALL2026';
-- SELECT * FROM notification ORDER BY notification_id DESC;

-- Demo T5: Rafsan Alam (student 2025-1-60-002) is at 54.55% in CSE302 section 2 = not eligible.
-- He was absent on 5, 7, 19 and 21 Oct. He applies for medical leave and
-- the faculty approves it: those 4 absences become Excused, he rises to 72.73%
-- (Warning) and is eligible for the final exam again.
-- SELECT attendance_pct, computed_status, exam_eligibility FROM v_attendance_summary
--   WHERE student_id = '2025-1-60-002' AND section_id = 'CSE302-2-FALL2026';
-- INSERT INTO leave_application (student_id, from_date, to_date, reason)
--   VALUES ('2025-1-60-002', DATE '2026-10-05', DATE '2026-10-21', 'Hospitalised with dengue, medical certificate attached');
-- COMMIT;
-- UPDATE leave_application SET status = 'Approved', reviewed_by = 'FZY', reviewed_at = SYSTIMESTAMP
--   WHERE student_id = '2025-1-60-002' AND status = 'Pending';
-- COMMIT;
-- SELECT attendance_pct, computed_status, exam_eligibility FROM v_attendance_summary
--   WHERE student_id = '2025-1-60-002' AND section_id = 'CSE302-2-FALL2026';
-- SELECT * FROM attendance_change_log ORDER BY log_id DESC;

CREATE OR REPLACE TRIGGER trg_section_id
BEFORE INSERT ON section
FOR EACH ROW
WHEN (new.section_id IS NULL)
BEGIN
  :new.section_id := :new.course_id || '-' || :new.section_no || '-' || :new.semester_id;
END;
/

CREATE OR REPLACE TRIGGER trg_student_email
BEFORE INSERT OR UPDATE OF student_id ON student
FOR EACH ROW
BEGIN
  :new.email := :new.student_id || '@std.ewubd.edu';
END;
/

-- T2 updated: also logs DELETE (see 07_delete_and_error_fixes.sql)
CREATE OR REPLACE TRIGGER trg_attendance_audit
AFTER UPDATE OF status OR DELETE ON attendance
FOR EACH ROW
BEGIN
    IF DELETING THEN
        INSERT INTO attendance_change_log (attendance_id, old_status, new_status, changed_by, changed_at)
        VALUES (:OLD.attendance_id, :OLD.status, 'Deleted',
                COALESCE(SYS_CONTEXT('APEX$SESSION', 'APP_USER'), USER), SYSTIMESTAMP);
    ELSIF :OLD.status <> :NEW.status THEN
        INSERT INTO attendance_change_log (attendance_id, old_status, new_status, changed_by, changed_at)
        VALUES (:NEW.attendance_id, :OLD.status, :NEW.status,
                COALESCE(SYS_CONTEXT('APEX$SESSION', 'APP_USER'), USER), SYSTIMESTAMP);
    END IF;
END;
/

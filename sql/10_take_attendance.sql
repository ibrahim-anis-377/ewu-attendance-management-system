-- =====================================================================
-- 10_take_attendance.sql  (CSE302 Group 4 - EWU Attendance)
-- Data behind the Take Attendance page (APEX page 20). No procedures,
-- functions or packages: the page reads three views through plain SQL
-- report regions, and writes by inserting one row into the RC_COMMAND table,
-- whose AFTER INSERT trigger (T8) starts today's class or saves the marks.
-- Run after 05_triggers.sql.
-- =====================================================================

-- Section cards: one JSON object per section
CREATE OR REPLACE VIEW v_rc_sections AS
SELECT s.course_id, s.section_no,
       JSON_OBJECT(
           'id'       VALUE s.section_id,
           'course'   VALUE s.course_id,
           'name'     VALUE c.course_name,
           'sec'      VALUE s.section_no,
           'faculty'  VALUE f.name,
           'enrolled' VALUE (SELECT COUNT(*) FROM enrollment e WHERE e.section_id = s.section_id),
           'avg'      VALUE (SELECT ROUND(AVG(v.attendance_pct), 1) FROM v_attendance_summary v
                             WHERE v.section_id = s.section_id),
           'risk'     VALUE (SELECT COUNT(*) FROM v_attendance_summary v
                             WHERE v.section_id = s.section_id AND v.exam_eligibility = 'Not Eligible')) AS j
FROM   section s
JOIN   course  c ON c.course_id  = s.course_id
JOIN   faculty f ON f.faculty_id = s.faculty_id;

-- Class timeline: one JSON object per class session
CREATE OR REPLACE VIEW v_rc_sessions AS
SELECT cs.section_id, cs.session_no,
       JSON_OBJECT(
           'id'       VALUE cs.session_id,
           'no'       VALUE cs.session_no,
           'day'      VALUE TO_CHAR(cs.session_date, 'DD'),
           'mon'      VALUE TO_CHAR(cs.session_date, 'Mon'),
           'dow'      VALUE TO_CHAR(cs.session_date, 'Dy'),
           'type'     VALUE cs.session_type,
           'status'   VALUE cs.status,
           'future'   VALUE CASE WHEN cs.session_date > TRUNC(CAST(SYSTIMESTAMP AT TIME ZONE 'Asia/Dhaka' AS DATE)) THEN 'Y' ELSE 'N' END,
           'today'    VALUE CASE WHEN TRUNC(cs.session_date) = TRUNC(CAST(SYSTIMESTAMP AT TIME ZONE 'Asia/Dhaka' AS DATE)) THEN 'Y' ELSE 'N' END,
           'marked'   VALUE (SELECT COUNT(*) FROM attendance a WHERE a.session_id = cs.session_id
                             AND NVL(a.reason, '-') <> 'Auto-created with the session'),
           'absent'   VALUE (SELECT COUNT(*) FROM attendance a
                             WHERE a.session_id = cs.session_id AND a.status = 'Absent'),
           'enrolled' VALUE (SELECT COUNT(*) FROM enrollment e WHERE e.section_id = cs.section_id)) AS j
FROM   class_session cs;

-- Roster: a header row (class + policy) followed by one row per enrolled student
CREATE OR REPLACE VIEW v_rc_roster AS
SELECT cs.session_id, 0 AS ord, CAST(NULL AS VARCHAR2(100)) AS sort_name,
       JSON_OBJECT(
           'k' VALUE 'H',
           'session' VALUE JSON_OBJECT(
               'id'      VALUE cs.session_id,
               'section' VALUE cs.section_id,
               'label'   VALUE s.course_id || ' - Section ' || s.section_no,
               'no'      VALUE cs.session_no,
               'date'    VALUE TO_CHAR(cs.session_date, 'fmDay, DD Month YYYY'),
               'type'    VALUE cs.session_type,
               'topic'   VALUE cs.topic,
               'status'  VALUE cs.status,
               'future'  VALUE CASE WHEN cs.session_date > TRUNC(CAST(SYSTIMESTAMP AT TIME ZONE 'Asia/Dhaka' AS DATE)) THEN 'Y' ELSE 'N' END,
               'today'   VALUE CASE WHEN TRUNC(cs.session_date) = TRUNC(CAST(SYSTIMESTAMP AT TIME ZONE 'Asia/Dhaka' AS DATE)) THEN 'Y' ELSE 'N' END),
           'policy' VALUE JSON_OBJECT(
               'min'  VALUE NVL(p.min_percentage, 70),
               'warn' VALUE NVL(p.warning_percentage, 80),
               'lpa'  VALUE NVL(p.lates_per_absence, 3))) AS j
FROM   class_session cs
JOIN   section s ON s.section_id = cs.section_id
LEFT JOIN attendance_policy p ON p.semester_id = s.semester_id
UNION ALL
SELECT cs.session_id, 1, st.name,
       JSON_OBJECT(
           'k'      VALUE 'S',
           'sid'    VALUE e.student_id,
           'name'   VALUE st.name,
           'status' VALUE a.status,
           'auto'   VALUE CASE WHEN a.reason = 'Auto-created with the session' THEN 'Y' ELSE 'N' END,
           'reason' VALUE CASE WHEN a.reason = 'Auto-created with the session' THEN NULL ELSE a.reason END,
           'held'   VALUE v.held_sessions,
           'p'      VALUE v.present_count,
           'l'      VALUE v.late_count,
           'a'      VALUE v.absent_count,
           'e'      VALUE v.excused_count,
           'pct'    VALUE v.attendance_pct)
FROM   class_session cs
JOIN   enrollment e           ON e.section_id    = cs.section_id
JOIN   student st             ON st.student_id   = e.student_id
JOIN   v_attendance_summary v ON v.enrollment_id = e.enrollment_id
LEFT JOIN attendance a        ON a.session_id    = cs.session_id
                             AND a.student_id    = e.student_id;


-- RC_COMMAND: one row per Start class / Save attendance action from the Take Attendance page.
-- APEX inserts the row with its built-in Form (DML) process; trigger T8 below does the work.
CREATE TABLE rc_command (
    cmd_id        NUMBER GENERATED BY DEFAULT ON NULL AS IDENTITY,
    cmd           VARCHAR2(10) NOT NULL,
    section_id    VARCHAR2(30),
    session_id    VARCHAR2(10),
    session_type  VARCHAR2(10),
    topic         VARCHAR2(200),
    marks         CLOB,
    created_by    VARCHAR2(100) DEFAULT ON NULL COALESCE(SYS_CONTEXT('APEX$SESSION', 'APP_USER'), USER),
    created_at    TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL,
    CONSTRAINT rc_command_pk     PRIMARY KEY (cmd_id),
    CONSTRAINT rc_command_cmd_ck CHECK (cmd IN ('START', 'SAVE'))
);

-- T8
CREATE OR REPLACE TRIGGER trg_rc_command
AFTER INSERT ON rc_command
FOR EACH ROW
DECLARE
    l_date  class_session.session_date%TYPE;
    l_no    class_session.session_no%TYPE;
    l_cnt   NUMBER;
BEGIN
    -- T8: commands from the Take Attendance page (each one is also kept as a log row)
    IF :NEW.cmd = 'START' THEN
        -- one class per section per day: reuse today's class if it already exists
        SELECT COUNT(*) INTO l_cnt
        FROM   class_session
        WHERE  section_id = :NEW.section_id
        AND    session_date = TRUNC(CAST(SYSTIMESTAMP AT TIME ZONE 'Asia/Dhaka' AS DATE))
        AND    status <> 'Cancelled';

        IF l_cnt = 0 THEN
            SELECT NVL(MAX(session_no), 0) + 1 INTO l_no
            FROM   class_session
            WHERE  section_id = :NEW.section_id;

            -- T3 then creates a row for every enrolled student
            INSERT INTO class_session (section_id, session_no, session_date, topic, session_type, status)
            VALUES (:NEW.section_id, l_no, TRUNC(CAST(SYSTIMESTAMP AT TIME ZONE 'Asia/Dhaka' AS DATE)), :NEW.topic, NVL(:NEW.session_type, 'Lecture'), 'Held');
        END IF;

    ELSIF :NEW.cmd = 'SAVE' THEN
        SELECT session_date INTO l_date
        FROM   class_session
        WHERE  session_id = :NEW.session_id;

        -- only today's class can be marked; previous classes are locked
        IF TRUNC(l_date) <> TRUNC(CAST(SYSTIMESTAMP AT TIME ZONE 'Asia/Dhaka' AS DATE)) THEN
            RAISE_APPLICATION_ERROR(-20010, 'Only today''s class can be marked. Previous classes are locked.');
        END IF;

        -- a Late mark must come with a reason
        SELECT COUNT(*) INTO l_cnt
        FROM   JSON_TABLE(:NEW.marks, '$[*]'
                   COLUMNS (st VARCHAR2(10)  PATH '$.st',
                            rs VARCHAR2(200) PATH '$.rs'))
        WHERE  st = 'Late' AND TRIM(rs) IS NULL;
        IF l_cnt > 0 THEN
            RAISE_APPLICATION_ERROR(-20011, 'Please write a reason for every late student.');
        END IF;

        MERGE INTO attendance a
        USING (SELECT jt.sid, jt.st, TRIM(jt.rs) AS rs
               FROM   JSON_TABLE(:NEW.marks, '$[*]'
                          COLUMNS (sid VARCHAR2(13)  PATH '$.sid',
                                   st  VARCHAR2(10)  PATH '$.st',
                                   rs  VARCHAR2(200) PATH '$.rs')) jt) src
        ON (a.session_id = :NEW.session_id AND a.student_id = src.sid)
        WHEN MATCHED THEN
            UPDATE SET a.status     = src.st,
                       a.marked_at  = SYSTIMESTAMP,
                       a.marked_via = 'Faculty',
                       a.reason     = CASE WHEN src.st = 'Late' THEN src.rs
                                           WHEN a.reason = 'Auto-created with the session' OR a.status = 'Late' THEN NULL
                                           ELSE a.reason END
            WHERE  a.status <> src.st
            OR     a.reason = 'Auto-created with the session'
            OR     (src.st = 'Late' AND NVL(a.reason, '~') <> NVL(src.rs, '~'))
        WHEN NOT MATCHED THEN
            INSERT (session_id, student_id, status, marked_via, reason)
            VALUES (:NEW.session_id, src.sid, src.st, 'Faculty', CASE WHEN src.st = 'Late' THEN src.rs END);
    END IF;
END;
/


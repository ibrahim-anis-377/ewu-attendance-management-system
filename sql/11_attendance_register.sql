-- =====================================================================
-- 11_attendance_register.sql  (CSE302 Group 4 - EWU Attendance)
-- Views behind the Attendance Record page (APEX page 14): a heatmap
-- register of every student x every class. Plain SQL only.
-- The page also reads V_RC_SECTIONS (10_take_attendance.sql).
-- =====================================================================

-- One JSON object per class session, with its turnout (% Present/Late/Excused)
CREATE OR REPLACE VIEW v_ar_sessions AS
SELECT cs.section_id, cs.session_no,
       JSON_OBJECT(
           'id'      VALUE cs.session_id,
           'no'      VALUE cs.session_no,
           'd'       VALUE TO_CHAR(cs.session_date, 'DD'),
           'm'       VALUE TO_CHAR(cs.session_date, 'Mon'),
           'dow'     VALUE TO_CHAR(cs.session_date, 'Dy'),
           'full'    VALUE TO_CHAR(cs.session_date, 'fmDay, DD Month YYYY'),
           'type'    VALUE cs.session_type,
           'status'  VALUE cs.status,
           'topic'   VALUE cs.topic,
           'today'   VALUE CASE WHEN TRUNC(cs.session_date) = TRUNC(CAST(SYSTIMESTAMP AT TIME ZONE 'Asia/Dhaka' AS DATE)) THEN 'Y' ELSE 'N' END,
           'turnout' VALUE (SELECT ROUND(100 * COUNT(CASE WHEN a.status IN ('Present', 'Late', 'Excused') THEN 1 END)
                                         / NULLIF(COUNT(*), 0))
                            FROM attendance a WHERE a.session_id = cs.session_id)) AS j
FROM   class_session cs;

-- One JSON object per enrolled student: totals from V_ATTENDANCE_SUMMARY,
-- a one-letter code per class in session order (P/L/A/E, '-' not marked,
-- C cancelled) and the reasons given for late / excused classes
CREATE OR REPLACE VIEW v_ar_students AS
SELECT v.section_id, v.student_name AS sort_name,
       JSON_OBJECT(
           'sid'      VALUE v.student_id,
           'name'     VALUE v.student_name,
           'pct'      VALUE v.attendance_pct,
           'standing' VALUE v.computed_status,
           'elig'     VALUE v.exam_eligibility,
           'held'     VALUE v.held_sessions,
           'p'        VALUE v.present_count,
           'l'        VALUE v.late_count,
           'a'        VALUE v.absent_count,
           'e'        VALUE v.excused_count,
           'min'      VALUE v.min_percentage,
           'warn'     VALUE v.warning_percentage,
           'cells'    VALUE (SELECT LISTAGG(CASE WHEN cs.status = 'Cancelled' THEN 'C'
                                                 WHEN a.status IS NULL THEN '-'
                                                 ELSE SUBSTR(a.status, 1, 1) END, '')
                                    WITHIN GROUP (ORDER BY cs.session_no)
                             FROM   class_session cs
                             LEFT JOIN attendance a ON a.session_id = cs.session_id AND a.student_id = v.student_id
                             WHERE  cs.section_id = v.section_id),
           'notes'    VALUE (SELECT JSON_ARRAYAGG(JSON_OBJECT('n' VALUE cs.session_no, 'r' VALUE SUBSTR(a.reason, 1, 80))
                                    ORDER BY cs.session_no)
                             FROM   class_session cs
                             JOIN   attendance a ON a.session_id = cs.session_id AND a.student_id = v.student_id
                             WHERE  cs.section_id = v.section_id
                             AND    a.status IN ('Late', 'Excused')
                             AND    a.reason IS NOT NULL
                             AND    a.reason <> 'Auto-created with the session') FORMAT JSON
       ) AS j
FROM   v_attendance_summary v;

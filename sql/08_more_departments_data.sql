-- =====================================================================
-- 08_more_departments_data.sql  (CSE302 Group 4 - EWU Attendance)
-- Adds the English department and more BBA / EEE / ENG data so the
-- database is not CSE-only. Fall 2026 semester. Plain SQL only.
-- Class sessions run 6 Sep - 30 Nov 2026; trigger T3 creates the
-- attendance rows, then statuses are spread out (some students fall
-- into Warning / Not eligible on purpose).
-- =====================================================================

-- Department
INSERT INTO department (dept_id, dept_name) VALUES ('ENG', 'English');

-- Faculty
INSERT INTO faculty (faculty_id, name, dept_id, email, phone, designation) VALUES ('MHK', 'Dr. Mahbub Hossain Khan', 'BBA', 'mahbub.khan@ewu.test',   '01711000011', 'Professor');
INSERT INTO faculty (faculty_id, name, dept_id, email, phone, designation) VALUES ('TNR', 'Tasnia Rahman',           'BBA', 'tasnia.rahman@ewu.test', '01711000012', 'Lecturer');
INSERT INTO faculty (faculty_id, name, dept_id, email, phone, designation) VALUES ('MJA', 'Mizanur Jahan',           'EEE', 'mizanur.jahan@ewu.test', '01711000013', 'Assistant Professor');
INSERT INTO faculty (faculty_id, name, dept_id, email, phone, designation) VALUES ('SHQ', 'Dr. Shamima Haque',       'ENG', 'shamima.haque@ewu.test', '01711000014', 'Associate Professor');
INSERT INTO faculty (faculty_id, name, dept_id, email, phone, designation) VALUES ('ARF', 'Arif Farhan',             'ENG', 'arif.farhan@ewu.test',   '01711000015', 'Lecturer');
INSERT INTO faculty (faculty_id, name, dept_id, email, phone, designation) VALUES ('NKT', 'Nabila Kabir Tithi',      'ENG', 'nabila.tithi@ewu.test',  '01711000016', 'Senior Lecturer');

-- Courses
INSERT INTO course (course_id, course_name, credit, dept_id) VALUES ('MKT201', 'Principles of Marketing',            3, 'BBA');
INSERT INTO course (course_id, course_name, credit, dept_id) VALUES ('FIN201', 'Principles of Finance',              3, 'BBA');
INSERT INTO course (course_id, course_name, credit, dept_id) VALUES ('MGT301', 'Organizational Behavior',            3, 'BBA');
INSERT INTO course (course_id, course_name, credit, dept_id) VALUES ('EEE209', 'Signals and Systems',                3, 'EEE');
INSERT INTO course (course_id, course_name, credit, dept_id) VALUES ('EEE301', 'Electrical Machines',                4, 'EEE');
INSERT INTO course (course_id, course_name, credit, dept_id) VALUES ('ENG101', 'Basic English',                      3, 'ENG');
INSERT INTO course (course_id, course_name, credit, dept_id) VALUES ('ENG102', 'Composition and Communication Skills', 3, 'ENG');
INSERT INTO course (course_id, course_name, credit, dept_id) VALUES ('ENG201', 'Introduction to Literature',         3, 'ENG');

-- Sections (section ID is built by trigger T7)
INSERT INTO section (course_id, faculty_id, section_no, semester_id, capacity) VALUES ('BUS101', 'NBR', 1, 'FALL2026', 45);
INSERT INTO section (course_id, faculty_id, section_no, semester_id, capacity) VALUES ('MKT201', 'MHK', 1, 'FALL2026', 45);
INSERT INTO section (course_id, faculty_id, section_no, semester_id, capacity) VALUES ('FIN201', 'TNR', 1, 'FALL2026', 40);
INSERT INTO section (course_id, faculty_id, section_no, semester_id, capacity) VALUES ('EEE101', 'TZA', 1, 'FALL2026', 40);
INSERT INTO section (course_id, faculty_id, section_no, semester_id, capacity) VALUES ('EEE209', 'MJA', 1, 'FALL2026', 35);
INSERT INTO section (course_id, faculty_id, section_no, semester_id, capacity) VALUES ('ENG101', 'SHQ', 1, 'FALL2026', 40);
INSERT INTO section (course_id, faculty_id, section_no, semester_id, capacity) VALUES ('ENG101', 'ARF', 2, 'FALL2026', 40);
INSERT INTO section (course_id, faculty_id, section_no, semester_id, capacity) VALUES ('ENG201', 'NKT', 1, 'FALL2026', 35);

-- Weekly schedule
INSERT INTO class_schedule (section_id, day_of_week, start_time, end_time, room) VALUES ('BUS101-1-FALL2026', 'SUN', '13:30', '15:00', '612');
INSERT INTO class_schedule (section_id, day_of_week, start_time, end_time, room) VALUES ('BUS101-1-FALL2026', 'TUE', '13:30', '15:00', '612');
INSERT INTO class_schedule (section_id, day_of_week, start_time, end_time, room) VALUES ('MKT201-1-FALL2026', 'MON', '11:50', '13:20', '614');
INSERT INTO class_schedule (section_id, day_of_week, start_time, end_time, room) VALUES ('MKT201-1-FALL2026', 'WED', '11:50', '13:20', '614');
INSERT INTO class_schedule (section_id, day_of_week, start_time, end_time, room) VALUES ('FIN201-1-FALL2026', 'SUN', '15:10', '16:40', '614');
INSERT INTO class_schedule (section_id, day_of_week, start_time, end_time, room) VALUES ('FIN201-1-FALL2026', 'TUE', '15:10', '16:40', '614');
INSERT INTO class_schedule (section_id, day_of_week, start_time, end_time, room) VALUES ('EEE101-1-FALL2026', 'MON', '08:30', '10:00', '515');
INSERT INTO class_schedule (section_id, day_of_week, start_time, end_time, room) VALUES ('EEE101-1-FALL2026', 'WED', '08:30', '10:00', '515');
INSERT INTO class_schedule (section_id, day_of_week, start_time, end_time, room) VALUES ('EEE209-1-FALL2026', 'SUN', '13:30', '15:00', '517');
INSERT INTO class_schedule (section_id, day_of_week, start_time, end_time, room) VALUES ('EEE209-1-FALL2026', 'TUE', '13:30', '15:00', '517');
INSERT INTO class_schedule (section_id, day_of_week, start_time, end_time, room) VALUES ('ENG101-1-FALL2026', 'SUN', '08:30', '10:00', '310');
INSERT INTO class_schedule (section_id, day_of_week, start_time, end_time, room) VALUES ('ENG101-1-FALL2026', 'TUE', '08:30', '10:00', '310');
INSERT INTO class_schedule (section_id, day_of_week, start_time, end_time, room) VALUES ('ENG101-2-FALL2026', 'MON', '15:10', '16:40', '310');
INSERT INTO class_schedule (section_id, day_of_week, start_time, end_time, room) VALUES ('ENG101-2-FALL2026', 'WED', '15:10', '16:40', '310');
INSERT INTO class_schedule (section_id, day_of_week, start_time, end_time, room) VALUES ('ENG201-1-FALL2026', 'MON', '10:10', '11:40', '312');
INSERT INTO class_schedule (section_id, day_of_week, start_time, end_time, room) VALUES ('ENG201-1-FALL2026', 'WED', '10:10', '11:40', '312');

-- Students (email is built by trigger T6)
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-10-011', 'Nusaiba Karim', 'BBA', '01812000011', 'SPRING2026', 'MHK');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-10-012', 'Tanvir Ahmed', 'BBA', '01812000012', 'SPRING2026', 'TNR');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-10-013', 'Raisa Chowdhury', 'BBA', '01812000013', 'SPRING2026', 'MHK');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-10-014', 'Fahad Hossain', 'BBA', '01812000014', 'SPRING2026', 'TNR');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-10-015', 'Lamia Akter', 'BBA', '01812000015', 'SPRING2026', 'NBR');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-10-011', 'Sakib Mahmud', 'BBA', '01812000016', 'FALL2025', 'SAK');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-10-012', 'Jerin Sultana', 'BBA', '01812000017', 'FALL2025', 'MHK');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-10-013', 'Mehedi Hasan', 'BBA', '01812000018', 'FALL2025', 'TNR');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-10-014', 'Tasfia Noor', 'BBA', '01812000019', 'FALL2025', 'SAK');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-10-015', 'Arman Kabir', 'BBA', '01812000020', 'FALL2025', 'NBR');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-50-011', 'Zarif Rahman', 'EEE', '01912000011', 'SPRING2026', 'MJA');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-50-012', 'Sumaiya Islam', 'EEE', '01912000012', 'SPRING2026', 'NSS');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-50-013', 'Rakib Uddin', 'EEE', '01912000013', 'SPRING2026', 'MJA');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-50-014', 'Nafisa Anjum', 'EEE', '01912000014', 'SPRING2026', 'AHB');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-50-015', 'Shahriar Alam', 'EEE', '01912000015', 'SPRING2026', 'TZA');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-50-011', 'Tahmid Hasan', 'EEE', '01912000016', 'FALL2025', 'AHB');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-50-012', 'Mim Akter', 'EEE', '01912000017', 'FALL2025', 'NSS');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-50-013', 'Imran Hossain', 'EEE', '01912000018', 'FALL2025', 'MJA');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-50-014', 'Sabrina Yeasmin', 'EEE', '01912000019', 'FALL2025', 'TZA');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-50-015', 'Ehsan Kabir', 'EEE', '01912000020', 'FALL2025', 'AHB');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-80-001', 'Anika Tasnim', 'ENG', '01612000001', 'FALL2025', 'SHQ');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-80-002', 'Rafid Hasan', 'ENG', '01612000002', 'FALL2025', 'ARF');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-80-003', 'Tanjila Rahman', 'ENG', '01612000003', 'FALL2025', 'NKT');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-80-004', 'Sharmin Nahar', 'ENG', '01612000004', 'FALL2025', 'SHQ');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-80-005', 'Mahfuz Alam', 'ENG', '01612000005', 'FALL2025', 'ARF');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-80-006', 'Nowshin Tabassum', 'ENG', '01612000006', 'FALL2025', 'NKT');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2025-3-80-007', 'Ashik Chowdhury', 'ENG', '01612000007', 'FALL2025', 'SHQ');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-80-001', 'Fariha Mahjabin', 'ENG', '01612000008', 'SPRING2026', 'ARF');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-80-002', 'Siam Ahmed', 'ENG', '01612000009', 'SPRING2026', 'NKT');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-80-003', 'Raiyan Kabir', 'ENG', '01612000010', 'SPRING2026', 'SHQ');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-80-004', 'Tasnuva Haque', 'ENG', '01612000011', 'SPRING2026', 'ARF');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-80-005', 'Shuvo Das', 'ENG', '01612000012', 'SPRING2026', 'NKT');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-80-006', 'Mithila Sarker', 'ENG', '01612000013', 'SPRING2026', 'SHQ');
INSERT INTO student (student_id, name, dept_id, phone, batch_semester_id, advisor_id) VALUES ('2026-1-80-007', 'Nahid Islam', 'ENG', '01612000014', 'SPRING2026', 'ARF');

-- Enrollments
-- BBA: Spring 2026 batch -> BUS101 + MKT201; Fall 2025 batch -> MKT201 + FIN201 + ACT201
INSERT INTO enrollment (student_id, section_id, enrollment_date)
SELECT s.student_id, x.section_id, DATE '2026-09-01'
FROM   student s
JOIN  (SELECT 'SPRING2026' AS batch, 'BUS101-1-FALL2026' AS section_id FROM dual UNION ALL
       SELECT 'SPRING2026', 'MKT201-1-FALL2026' FROM dual UNION ALL
       SELECT 'FALL2025',   'MKT201-1-FALL2026' FROM dual UNION ALL
       SELECT 'FALL2025',   'FIN201-1-FALL2026' FROM dual UNION ALL
       SELECT 'FALL2025',   'ACT201-1-FALL2026' FROM dual) x ON x.batch = s.batch_semester_id
WHERE  s.dept_id = 'BBA' AND s.student_id LIKE '20__-_-10-%'
AND    NOT EXISTS (SELECT 1 FROM enrollment e WHERE e.student_id = s.student_id AND e.section_id = x.section_id);

-- EEE: Spring 2026 batch -> EEE101; Fall 2025 batch -> EEE209 + EEE205
INSERT INTO enrollment (student_id, section_id, enrollment_date)
SELECT s.student_id, x.section_id, DATE '2026-09-01'
FROM   student s
JOIN  (SELECT 'SPRING2026' AS batch, 'EEE101-1-FALL2026' AS section_id FROM dual UNION ALL
       SELECT 'FALL2025',   'EEE209-1-FALL2026' FROM dual UNION ALL
       SELECT 'FALL2025',   'EEE205-1-FALL2026' FROM dual) x ON x.batch = s.batch_semester_id
WHERE  s.dept_id = 'EEE' AND s.student_id LIKE '20__-_-50-%'
AND    NOT EXISTS (SELECT 1 FROM enrollment e WHERE e.student_id = s.student_id AND e.section_id = x.section_id);

-- English majors: ENG101 section 1 + ENG201
INSERT INTO enrollment (student_id, section_id, enrollment_date)
SELECT s.student_id, x.section_id, DATE '2026-09-01'
FROM   student s
CROSS JOIN (SELECT 'ENG101-1-FALL2026' AS section_id FROM dual UNION ALL
            SELECT 'ENG201-1-FALL2026' FROM dual) x
WHERE  s.dept_id = 'ENG';

-- ENG101 is a general course: the first 18 Spring 2026 BBA / EEE / CSE students take section 2
INSERT INTO enrollment (student_id, section_id, enrollment_date)
SELECT student_id, 'ENG101-2-FALL2026', DATE '2026-09-01'
FROM  (SELECT student_id FROM student
       WHERE  student_id LIKE '2026-1-%' AND dept_id IN ('BBA', 'EEE', 'CSE')
       ORDER  BY student_id)
WHERE  ROWNUM <= 18;

-- Class sessions: one per scheduled day from 6 Sep to 30 Nov 2026.
-- Class no. 12 of each section is Cancelled; every 4th EEE class is a Lab.
-- Trigger T3 creates an attendance row for every enrolled student.
INSERT INTO class_session (section_id, session_no, session_date, topic, session_type, status)
WITH plan AS (
    SELECT 'BUS101-1-FALL2026' AS sec, 'SUN' AS d1, 'TUE' AS d2, 0 AS lab_every,
           'What is business|Forms of ownership|Business environment|Ethics and CSR|Entrepreneurship|Management basics|Marketing basics|Finance basics|Review' AS topics FROM dual UNION ALL
    SELECT 'MKT201-1-FALL2026' AS sec, 'MON' AS d1, 'WED' AS d2, 0 AS lab_every,
           'Marketing concept|Marketing environment|Consumer behaviour|Segmentation and targeting|Product decisions|Pricing|Distribution|Promotion mix|Digital marketing' AS topics FROM dual UNION ALL
    SELECT 'FIN201-1-FALL2026' AS sec, 'SUN' AS d1, 'TUE' AS d2, 0 AS lab_every,
           'Role of finance|Time value of money|Interest rates|Bond valuation|Stock valuation|Risk and return|Capital budgeting|Cost of capital|Problem class' AS topics FROM dual UNION ALL
    SELECT 'EEE101-1-FALL2026' AS sec, 'MON' AS d1, 'WED' AS d2, 4 AS lab_every,
           'Circuit variables|Ohm and Kirchhoff laws|Series and parallel|Nodal analysis|Mesh analysis|Thevenin and Norton|Superposition|Capacitors and inductors|First-order circuits' AS topics FROM dual UNION ALL
    SELECT 'EEE209-1-FALL2026' AS sec, 'SUN' AS d1, 'TUE' AS d2, 4 AS lab_every,
           'Signals classification|LTI systems|Convolution|Fourier series|Fourier transform|Sampling|Laplace transform|Z transform|Problem class' AS topics FROM dual UNION ALL
    SELECT 'ENG101-1-FALL2026' AS sec, 'SUN' AS d1, 'TUE' AS d2, 0 AS lab_every,
           'Parts of speech|Sentence structure|Tenses|Subject-verb agreement|Paragraph writing|Reading comprehension|Vocabulary building|Punctuation|Presentation practice' AS topics FROM dual UNION ALL
    SELECT 'ENG101-2-FALL2026' AS sec, 'MON' AS d1, 'WED' AS d2, 0 AS lab_every,
           'Parts of speech|Sentence structure|Tenses|Subject-verb agreement|Paragraph writing|Reading comprehension|Vocabulary building|Punctuation|Presentation practice' AS topics FROM dual UNION ALL
    SELECT 'ENG201-1-FALL2026' AS sec, 'MON' AS d1, 'WED' AS d2, 0 AS lab_every,
           'What is literature|Elements of poetry|Romantic poets|The short story|Drama basics|Shakespeare|The novel|Literary criticism|Essay workshop' AS topics FROM dual
),
days AS (
    SELECT DATE '2026-09-06' + LEVEL - 1 AS dt FROM dual CONNECT BY LEVEL <= 86
),
x AS (
    SELECT p.sec, d.dt, p.lab_every, p.topics,
           ROW_NUMBER() OVER (PARTITION BY p.sec ORDER BY d.dt) AS rn
    FROM   plan p
    JOIN   days d ON TO_CHAR(d.dt, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH') IN (p.d1, p.d2)
)
SELECT sec, rn, dt,
       REGEXP_SUBSTR(topics, '[^|]+', 1, MOD(rn - 1, REGEXP_COUNT(topics, '[|]') + 1) + 1),
       CASE WHEN lab_every > 0 AND MOD(rn, lab_every) = 0 THEN 'Lab' ELSE 'Lecture' END,
       CASE WHEN rn = 12 THEN 'Cancelled' ELSE 'Held' END
FROM   x;


-- Spread the attendance statuses (one UPDATE, audit trigger off so the
-- change log is not flooded with seed data). About 1 in 7 students per
-- section is a weak attender and ends up in Warning / Not eligible.
ALTER TRIGGER trg_attendance_audit DISABLE;

UPDATE attendance a
SET (status, remarks, marked_via, marked_at) =
    (SELECT CASE
                WHEN ORA_HASH(a.student_id || cs.section_id, 99) < 15 THEN            -- weak attender
                    CASE WHEN ORA_HASH(a.attendance_id, 999) < 560 THEN 'Present'
                         WHEN ORA_HASH(a.attendance_id, 999) < 660 THEN 'Late'
                         ELSE 'Absent' END
                ELSE                                                                   -- regular student
                    CASE WHEN ORA_HASH(a.attendance_id, 999) < 840 THEN 'Present'
                         WHEN ORA_HASH(a.attendance_id, 999) < 920 THEN 'Late'
                         ELSE 'Absent' END
            END,
            NULL,
            'Faculty',
            CAST(cs.session_date AS TIMESTAMP) + NUMTODSINTERVAL(9, 'HOUR')
     FROM class_session cs WHERE cs.session_id = a.session_id)
WHERE a.remarks = 'Auto-created with the session'
  AND a.session_id IN (SELECT cs.session_id FROM class_session cs
                       WHERE cs.section_id IN ('BUS101-1-FALL2026', 'MKT201-1-FALL2026', 'FIN201-1-FALL2026',
                                               'EEE101-1-FALL2026', 'EEE209-1-FALL2026',
                                               'ENG101-1-FALL2026', 'ENG101-2-FALL2026', 'ENG201-1-FALL2026'));

ALTER TRIGGER trg_attendance_audit ENABLE;

-- Leave applications (approving one fires T5 and turns Absent -> Excused)
INSERT INTO leave_application (student_id, from_date, to_date, reason, status)
VALUES ('2025-3-80-003', DATE '2026-10-12', DATE '2026-10-16', 'Fever, doctor advised rest (medical certificate attached)', 'Pending');
INSERT INTO leave_application (student_id, from_date, to_date, reason, status)
VALUES ('2025-3-50-012', DATE '2026-11-01', DATE '2026-11-04', 'Family emergency in Sylhet', 'Pending');
INSERT INTO leave_application (student_id, from_date, to_date, reason, status)
VALUES ('2026-1-10-013', DATE '2026-11-22', DATE '2026-11-24', 'Inter-university debate competition', 'Pending');
INSERT INTO leave_application (student_id, from_date, to_date, reason, status)
VALUES ('2025-3-10-015', DATE '2026-10-05', DATE '2026-10-07', 'Personal reasons', 'Pending');

UPDATE leave_application SET status = 'Approved', reviewed_by = 'NKT', reviewed_at = SYSTIMESTAMP
WHERE student_id = '2025-3-80-003' AND from_date = DATE '2026-10-12';
UPDATE leave_application SET status = 'Approved', reviewed_by = 'NSS', reviewed_at = SYSTIMESTAMP
WHERE student_id = '2025-3-50-012' AND from_date = DATE '2026-11-01';
UPDATE leave_application SET status = 'Rejected', reviewed_by = 'TNR', reviewed_at = SYSTIMESTAMP
WHERE student_id = '2025-3-10-015' AND from_date = DATE '2026-10-05';


-- Students newly added to the existing ACT201 / EEE205 sections get rows
-- for the classes that were already held before they were enrolled.
INSERT INTO attendance (session_id, student_id, status, marked_via, marked_at)
SELECT cs.session_id, e.student_id,
       CASE WHEN ORA_HASH(e.student_id || cs.section_id, 99) < 15 THEN
                CASE WHEN ORA_HASH(cs.session_id || e.student_id, 999) < 560 THEN 'Present'
                     WHEN ORA_HASH(cs.session_id || e.student_id, 999) < 660 THEN 'Late' ELSE 'Absent' END
            ELSE
                CASE WHEN ORA_HASH(cs.session_id || e.student_id, 999) < 840 THEN 'Present'
                     WHEN ORA_HASH(cs.session_id || e.student_id, 999) < 920 THEN 'Late' ELSE 'Absent' END
       END,
       'Faculty', CAST(cs.session_date AS TIMESTAMP) + NUMTODSINTERVAL(9, 'HOUR')
FROM enrollment e
JOIN class_session cs ON cs.section_id = e.section_id AND cs.status IN ('Held', 'Makeup')
WHERE e.section_id IN ('ACT201-1-FALL2026', 'EEE205-1-FALL2026')
  AND NOT EXISTS (SELECT 1 FROM attendance a WHERE a.session_id = cs.session_id AND a.student_id = e.student_id);

COMMIT;

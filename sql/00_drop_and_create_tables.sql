-- Drop old objects (ignore "does not exist" errors on a fresh schema)
DROP TABLE user_account CASCADE CONSTRAINTS PURGE;
DROP TABLE notification CASCADE CONSTRAINTS PURGE;
DROP TABLE attendance_change_log CASCADE CONSTRAINTS PURGE;
DROP TABLE leave_application CASCADE CONSTRAINTS PURGE;
DROP TABLE attendance_policy CASCADE CONSTRAINTS PURGE;
DROP TABLE attendance CASCADE CONSTRAINTS PURGE;
DROP TABLE class_session CASCADE CONSTRAINTS PURGE;
DROP TABLE enrollment CASCADE CONSTRAINTS PURGE;
DROP TABLE class_schedule CASCADE CONSTRAINTS PURGE;
DROP TABLE section CASCADE CONSTRAINTS PURGE;
DROP TABLE course CASCADE CONSTRAINTS PURGE;
DROP TABLE student CASCADE CONSTRAINTS PURGE;
DROP TABLE faculty CASCADE CONSTRAINTS PURGE;
DROP TABLE semester CASCADE CONSTRAINTS PURGE;
DROP TABLE department CASCADE CONSTRAINTS PURGE;

DROP SEQUENCE schedule_seq;
DROP SEQUENCE enrollment_seq;
DROP SEQUENCE session_seq;
DROP SEQUENCE attendance_seq;
DROP SEQUENCE policy_seq;
DROP SEQUENCE leave_seq;
DROP SEQUENCE change_log_seq;
DROP SEQUENCE notification_seq;
DROP SEQUENCE user_account_seq;

CREATE SEQUENCE schedule_seq     START WITH 100001;
CREATE SEQUENCE enrollment_seq   START WITH 100001;
CREATE SEQUENCE session_seq      START WITH 100001;
CREATE SEQUENCE attendance_seq   START WITH 100001;
CREATE SEQUENCE policy_seq       START WITH 100001;
CREATE SEQUENCE leave_seq        START WITH 100001;
CREATE SEQUENCE change_log_seq   START WITH 100001;
CREATE SEQUENCE notification_seq START WITH 100001;
CREATE SEQUENCE user_account_seq START WITH 100001;

CREATE TABLE department (
    dept_id     VARCHAR2(10)  NOT NULL,
    dept_name   VARCHAR2(100) NOT NULL,
    CONSTRAINT department_pk      PRIMARY KEY (dept_id),
    CONSTRAINT department_name_uk UNIQUE (dept_name)
);

CREATE TABLE semester (
    semester_id    VARCHAR2(10) NOT NULL,
    season         VARCHAR2(10) NOT NULL,
    academic_year  NUMBER(4)    NOT NULL,
    start_date     DATE         NOT NULL,
    end_date       DATE         NOT NULL,
    CONSTRAINT semester_pk        PRIMARY KEY (semester_id),
    CONSTRAINT semester_term_uk   UNIQUE (season, academic_year),
    CONSTRAINT semester_season_ck CHECK (season IN ('Spring', 'Summer', 'Fall')),
    CONSTRAINT semester_year_ck   CHECK (academic_year BETWEEN 2000 AND 2100),
    CONSTRAINT semester_dates_ck  CHECK (end_date > start_date)
);

CREATE TABLE faculty (
    faculty_id   VARCHAR2(10)  NOT NULL,
    name         VARCHAR2(100) NOT NULL,
    dept_id      VARCHAR2(10)  NOT NULL,
    email        VARCHAR2(100) NOT NULL,
    phone        VARCHAR2(20),
    designation  VARCHAR2(50),
    CONSTRAINT faculty_pk       PRIMARY KEY (faculty_id),
    CONSTRAINT faculty_email_uk UNIQUE (email),
    CONSTRAINT faculty_email_ck CHECK (email LIKE '%_@_%._%'),
    CONSTRAINT faculty_dept_fk  FOREIGN KEY (dept_id) REFERENCES department (dept_id)
);

CREATE TABLE student (
    student_id         VARCHAR2(13)  NOT NULL,
    name               VARCHAR2(100) NOT NULL,
    dept_id            VARCHAR2(10)  NOT NULL,
    email              VARCHAR2(100) NOT NULL,
    phone              VARCHAR2(20),
    batch_semester_id  VARCHAR2(10)  NOT NULL,
    advisor_id         VARCHAR2(10),
    CONSTRAINT student_pk         PRIMARY KEY (student_id),
    CONSTRAINT student_id_ck      CHECK (REGEXP_LIKE(student_id, '^[0-9]{4}-[1-3]-[0-9]{2}-[0-9]{3}$')),
    CONSTRAINT student_email_uk   UNIQUE (email),
    CONSTRAINT student_email_ck   CHECK (email LIKE '%_@_%._%'),
    CONSTRAINT student_dept_fk    FOREIGN KEY (dept_id)           REFERENCES department (dept_id),
    CONSTRAINT student_batch_fk   FOREIGN KEY (batch_semester_id) REFERENCES semester (semester_id),
    CONSTRAINT student_advisor_fk FOREIGN KEY (advisor_id)        REFERENCES faculty (faculty_id)
);

CREATE TABLE course (
    course_id    VARCHAR2(10)  NOT NULL,
    course_name  VARCHAR2(100) NOT NULL,
    credit       NUMBER(2,1)   NOT NULL,
    dept_id      VARCHAR2(10)  NOT NULL,
    CONSTRAINT course_pk        PRIMARY KEY (course_id),
    CONSTRAINT course_credit_ck CHECK (credit BETWEEN 1 AND 4.5),
    CONSTRAINT course_dept_fk   FOREIGN KEY (dept_id) REFERENCES department (dept_id)
);

CREATE TABLE section (
    section_id   VARCHAR2(20) NOT NULL,
    course_id    VARCHAR2(10) NOT NULL,
    faculty_id   VARCHAR2(10) NOT NULL,
    section_no   NUMBER(2)    NOT NULL,
    semester_id  VARCHAR2(10) NOT NULL,
    capacity     NUMBER(3)    DEFAULT 40 NOT NULL,
    CONSTRAINT section_pk          PRIMARY KEY (section_id),
    CONSTRAINT section_offering_uk UNIQUE (course_id, semester_id, section_no),
    CONSTRAINT section_no_ck       CHECK (section_no > 0),
    CONSTRAINT section_capacity_ck CHECK (capacity > 0),
    CONSTRAINT section_course_fk   FOREIGN KEY (course_id)   REFERENCES course (course_id),
    CONSTRAINT section_faculty_fk  FOREIGN KEY (faculty_id)  REFERENCES faculty (faculty_id),
    CONSTRAINT section_semester_fk FOREIGN KEY (semester_id) REFERENCES semester (semester_id)
);

CREATE TABLE class_schedule (
    schedule_id  VARCHAR2(10) DEFAULT ON NULL CAST('SCH' || LPAD(schedule_seq.NEXTVAL, 6, '0') AS VARCHAR2(10)) NOT NULL,
    section_id   VARCHAR2(20) NOT NULL,
    day_of_week  VARCHAR2(3)  NOT NULL,
    start_time   VARCHAR2(5)  NOT NULL,
    end_time     VARCHAR2(5)  NOT NULL,
    room         VARCHAR2(20) NOT NULL,
    CONSTRAINT class_schedule_pk         PRIMARY KEY (schedule_id),
    CONSTRAINT class_schedule_slot_uk    UNIQUE (section_id, day_of_week, start_time),
    CONSTRAINT class_schedule_day_ck     CHECK (day_of_week IN ('SUN', 'MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT')),
    CONSTRAINT class_schedule_start_ck   CHECK (REGEXP_LIKE(start_time, '^([01][0-9]|2[0-3]):[0-5][0-9]$')),
    CONSTRAINT class_schedule_end_ck     CHECK (REGEXP_LIKE(end_time,   '^([01][0-9]|2[0-3]):[0-5][0-9]$')),
    CONSTRAINT class_schedule_order_ck   CHECK (end_time > start_time),
    CONSTRAINT class_schedule_section_fk FOREIGN KEY (section_id) REFERENCES section (section_id) ON DELETE CASCADE
);

CREATE TABLE enrollment (
    enrollment_id      VARCHAR2(10) DEFAULT ON NULL CAST('ENR' || LPAD(enrollment_seq.NEXTVAL, 6, '0') AS VARCHAR2(10)) NOT NULL,
    student_id         VARCHAR2(13) NOT NULL,
    section_id         VARCHAR2(20) NOT NULL,
    enrollment_date    DATE         DEFAULT SYSDATE NOT NULL,
    attendance_status  VARCHAR2(10) DEFAULT 'Good' NOT NULL,
    CONSTRAINT enrollment_pk         PRIMARY KEY (enrollment_id),
    CONSTRAINT enrollment_uk         UNIQUE (student_id, section_id),
    CONSTRAINT enrollment_status_ck  CHECK (attendance_status IN ('Good', 'Warning', 'At Risk')),
    CONSTRAINT enrollment_student_fk FOREIGN KEY (student_id) REFERENCES student (student_id) ON DELETE CASCADE,
    CONSTRAINT enrollment_section_fk FOREIGN KEY (section_id) REFERENCES section (section_id)
);

CREATE TABLE class_session (
    session_id       VARCHAR2(10) DEFAULT ON NULL CAST('SES' || LPAD(session_seq.NEXTVAL, 6, '0') AS VARCHAR2(10)) NOT NULL,
    section_id       VARCHAR2(20) NOT NULL,
    session_no       NUMBER(3)    NOT NULL,
    session_date     DATE         NOT NULL,
    topic            VARCHAR2(200),
    session_type     VARCHAR2(10) NOT NULL,
    status           VARCHAR2(10) DEFAULT 'Held' NOT NULL,
    CONSTRAINT class_session_pk         PRIMARY KEY (session_id),
    CONSTRAINT class_session_uk         UNIQUE (section_id, session_no),
    CONSTRAINT class_session_no_ck      CHECK (session_no > 0),
    CONSTRAINT class_session_type_ck    CHECK (session_type IN ('Lecture', 'Lab')),
    CONSTRAINT class_session_status_ck  CHECK (status IN ('Held', 'Cancelled', 'Makeup')),
    CONSTRAINT class_session_section_fk FOREIGN KEY (section_id) REFERENCES section (section_id)
);

CREATE TABLE attendance (
    attendance_id  VARCHAR2(10) DEFAULT ON NULL CAST('ATT' || LPAD(attendance_seq.NEXTVAL, 6, '0') AS VARCHAR2(10)) NOT NULL,
    session_id     VARCHAR2(10) NOT NULL,
    student_id     VARCHAR2(13) NOT NULL,
    status         VARCHAR2(10) DEFAULT 'Absent' NOT NULL,
    reason        VARCHAR2(200),
    marked_at      TIMESTAMP    DEFAULT SYSTIMESTAMP NOT NULL,
    marked_via     VARCHAR2(10) DEFAULT 'Faculty' NOT NULL,
    CONSTRAINT attendance_pk         PRIMARY KEY (attendance_id),
    CONSTRAINT attendance_uk         UNIQUE (session_id, student_id),
    CONSTRAINT attendance_status_ck  CHECK (status IN ('Present', 'Absent', 'Late', 'Excused')),
    CONSTRAINT attendance_via_ck     CHECK (marked_via IN ('Faculty', 'Self')),
    CONSTRAINT attendance_session_fk FOREIGN KEY (session_id) REFERENCES class_session (session_id),
    CONSTRAINT attendance_student_fk FOREIGN KEY (student_id) REFERENCES student (student_id) ON DELETE CASCADE
);

CREATE TABLE attendance_policy (
    policy_id             VARCHAR2(10) DEFAULT ON NULL CAST('POL' || LPAD(policy_seq.NEXTVAL, 6, '0') AS VARCHAR2(10)) NOT NULL,
    semester_id           VARCHAR2(10) NOT NULL,
    min_percentage        NUMBER(5,2)  NOT NULL,
    warning_percentage    NUMBER(5,2)  NOT NULL,
    lates_per_absence     NUMBER(2)    DEFAULT 3  NOT NULL,
    max_attendance_marks  NUMBER(4,2)  DEFAULT 5  NOT NULL,
    late_cutoff_minutes   NUMBER(3)    DEFAULT 10 NOT NULL,
    CONSTRAINT attendance_policy_pk          PRIMARY KEY (policy_id),
    CONSTRAINT attendance_policy_semester_uk UNIQUE (semester_id),
    CONSTRAINT attendance_policy_min_ck      CHECK (min_percentage BETWEEN 0 AND 100),
    CONSTRAINT attendance_policy_warn_ck     CHECK (warning_percentage > min_percentage AND warning_percentage <= 100),
    CONSTRAINT attendance_policy_lates_ck    CHECK (lates_per_absence > 0),
    CONSTRAINT attendance_policy_marks_ck    CHECK (max_attendance_marks >= 0),
    CONSTRAINT attendance_policy_cutoff_ck   CHECK (late_cutoff_minutes >= 0),
    CONSTRAINT attendance_policy_semester_fk FOREIGN KEY (semester_id) REFERENCES semester (semester_id)
);

CREATE TABLE leave_application (
    application_id  VARCHAR2(10)  DEFAULT ON NULL CAST('LVA' || LPAD(leave_seq.NEXTVAL, 6, '0') AS VARCHAR2(10)) NOT NULL,
    student_id      VARCHAR2(13)  NOT NULL,
    from_date       DATE          NOT NULL,
    to_date         DATE          NOT NULL,
    reason          VARCHAR2(300) NOT NULL,
    status          VARCHAR2(10)  DEFAULT 'Pending' NOT NULL,
    submitted_at    TIMESTAMP     DEFAULT SYSTIMESTAMP NOT NULL,
    reviewed_by     VARCHAR2(10),
    reviewed_at     TIMESTAMP,
    CONSTRAINT leave_application_pk          PRIMARY KEY (application_id),
    CONSTRAINT leave_application_dates_ck    CHECK (to_date >= from_date),
    CONSTRAINT leave_application_status_ck   CHECK (status IN ('Pending', 'Approved', 'Rejected')),
    CONSTRAINT leave_application_student_fk  FOREIGN KEY (student_id)  REFERENCES student (student_id) ON DELETE CASCADE,
    CONSTRAINT leave_application_reviewer_fk FOREIGN KEY (reviewed_by) REFERENCES faculty (faculty_id)
);

CREATE TABLE attendance_change_log (
    log_id         VARCHAR2(10) DEFAULT ON NULL CAST('LOG' || LPAD(change_log_seq.NEXTVAL, 6, '0') AS VARCHAR2(10)) NOT NULL,
    attendance_id  VARCHAR2(10) NOT NULL,
    old_status     VARCHAR2(10),
    new_status     VARCHAR2(10) NOT NULL,
    changed_by     VARCHAR2(50) NOT NULL,
    changed_at     TIMESTAMP    DEFAULT SYSTIMESTAMP NOT NULL,
    CONSTRAINT attendance_change_log_pk     PRIMARY KEY (log_id)
);

CREATE TABLE notification (
    notification_id  VARCHAR2(10)  DEFAULT ON NULL CAST('NTF' || LPAD(notification_seq.NEXTVAL, 6, '0') AS VARCHAR2(10)) NOT NULL,
    enrollment_id    VARCHAR2(10)  NOT NULL,
    notif_type       VARCHAR2(10)  NOT NULL,
    message          VARCHAR2(300) NOT NULL,
    created_at       TIMESTAMP     DEFAULT SYSTIMESTAMP NOT NULL,
    is_read          CHAR(1)       DEFAULT 'N' NOT NULL,
    CONSTRAINT notification_pk            PRIMARY KEY (notification_id),
    CONSTRAINT notification_type_ck       CHECK (notif_type IN ('Warning', 'At Risk')),
    CONSTRAINT notification_read_ck       CHECK (is_read IN ('Y', 'N')),
    CONSTRAINT notification_enrollment_fk FOREIGN KEY (enrollment_id) REFERENCES enrollment (enrollment_id) ON DELETE CASCADE
);

CREATE TABLE user_account (
    user_id        VARCHAR2(10) DEFAULT ON NULL CAST('USR' || LPAD(user_account_seq.NEXTVAL, 6, '0') AS VARCHAR2(10)) NOT NULL,
    username       VARCHAR2(30) NOT NULL,
    password_hash  VARCHAR2(64) NOT NULL,
    user_role      VARCHAR2(10) NOT NULL,
    student_id     VARCHAR2(13),
    faculty_id     VARCHAR2(10),
    is_active      CHAR(1)      DEFAULT 'Y' NOT NULL,
    CONSTRAINT user_account_pk          PRIMARY KEY (user_id),
    CONSTRAINT user_account_username_uk UNIQUE (username),
    CONSTRAINT user_account_student_uk  UNIQUE (student_id),
    CONSTRAINT user_account_faculty_uk  UNIQUE (faculty_id),
    CONSTRAINT user_account_role_ck     CHECK (user_role IN ('Admin', 'Faculty', 'Student')),
    CONSTRAINT user_account_active_ck   CHECK (is_active IN ('Y', 'N')),
    CONSTRAINT user_account_owner_ck    CHECK (
           (user_role = 'Student' AND student_id IS NOT NULL AND faculty_id IS NULL)
        OR (user_role = 'Faculty' AND faculty_id IS NOT NULL AND student_id IS NULL)
        OR (user_role = 'Admin'   AND student_id IS NULL     AND faculty_id IS NULL)
    ),
    CONSTRAINT user_account_student_fk  FOREIGN KEY (student_id) REFERENCES student (student_id) ON DELETE CASCADE,
    CONSTRAINT user_account_faculty_fk  FOREIGN KEY (faculty_id) REFERENCES faculty (faculty_id) ON DELETE CASCADE
);

-- =====================================================================
-- 07_delete_and_error_fixes.sql  (CSE302 Group 4 - EWU Attendance)
-- Deleting a student removes all of their records, using foreign keys
-- only (no procedure). Run on a database built before these FKs were
-- added to the create-table scripts.
-- =====================================================================

-- Child rows follow their parent on delete
ALTER TABLE attendance DROP CONSTRAINT attendance_student_fk;
ALTER TABLE attendance ADD CONSTRAINT attendance_student_fk
    FOREIGN KEY (student_id) REFERENCES student (student_id) ON DELETE CASCADE;

ALTER TABLE enrollment DROP CONSTRAINT enrollment_student_fk;
ALTER TABLE enrollment ADD CONSTRAINT enrollment_student_fk
    FOREIGN KEY (student_id) REFERENCES student (student_id) ON DELETE CASCADE;

ALTER TABLE leave_application DROP CONSTRAINT leave_application_student_fk;
ALTER TABLE leave_application ADD CONSTRAINT leave_application_student_fk
    FOREIGN KEY (student_id) REFERENCES student (student_id) ON DELETE CASCADE;

ALTER TABLE notification DROP CONSTRAINT notification_enrollment_fk;
ALTER TABLE notification ADD CONSTRAINT notification_enrollment_fk
    FOREIGN KEY (enrollment_id) REFERENCES enrollment (enrollment_id) ON DELETE CASCADE;

ALTER TABLE user_account DROP CONSTRAINT user_account_student_fk;
ALTER TABLE user_account ADD CONSTRAINT user_account_student_fk
    FOREIGN KEY (student_id) REFERENCES student (student_id) ON DELETE CASCADE;

ALTER TABLE user_account DROP CONSTRAINT user_account_faculty_fk;
ALTER TABLE user_account ADD CONSTRAINT user_account_faculty_fk
    FOREIGN KEY (faculty_id) REFERENCES faculty (faculty_id) ON DELETE CASCADE;

ALTER TABLE class_schedule DROP CONSTRAINT class_schedule_section_fk;
ALTER TABLE class_schedule ADD CONSTRAINT class_schedule_section_fk
    FOREIGN KEY (section_id) REFERENCES section (section_id) ON DELETE CASCADE;

-- The audit log keeps its rows after an attendance row is deleted
ALTER TABLE attendance_change_log DROP CONSTRAINT attendance_change_log_att_fk;

-- Note: T4 (trg_attendance_refresh) fires on INSERT/UPDATE only. A
-- statement trigger fired by ON DELETE CASCADE that reads the table would
-- raise ORA-04091 (mutating table), so T4 is not fired on DELETE.

-- =====================================================================
-- 09_late_reason.sql  (CSE302 Group 4 - EWU Attendance)
-- ATTENDANCE.REMARKS renamed to REASON, and a Late mark must have a reason.
-- Run after 02_sample_data.sql (the old sample Late rows have no reason,
-- so the rule is enabled NOVALIDATE: it applies to every new or changed row).
-- =====================================================================
-- Only for a database built before this change (the create scripts now use REASON):
-- ALTER TABLE attendance RENAME COLUMN remarks TO reason;

ALTER TABLE attendance ADD CONSTRAINT attendance_late_reason_ck
    CHECK (status <> 'Late' OR TRIM(reason) IS NOT NULL) ENABLE NOVALIDATE;

-- Then re-run 05_triggers.sql (T3 and T5 now write REASON) and
-- 10_take_attendance.sql (trigger T8 stores and requires the late reason).
-- Violations show ORA-02290 ATTENDANCE_LATE_REASON_CK.

# EWU Attendance Management System

CSE302 Database Systems mini project, Fall 2026, East West University — **Group 4**

Niloy Ghosh (2025-1-60-068) · Maisha Maliha (2025-1-60-075) · Ibrahim Anis (2025-1-60-080)
Instructor: Sanzana Karim Lora

An attendance management system built on **Oracle Database** and **Oracle APEX**. Teachers take attendance for a whole class in one save; the database enforces the rules, keeps an audit log, excuses absences when leave is approved, and calculates each student's attendance percentage, status (Good / Warning / At Risk) and final-exam eligibility.

- 16 tables in 3NF (16 PK, 20 FK, 13 UK, 33 CHECK constraints)
- 7 views and 8 triggers
- PL/SQL is used **only inside triggers** (no procedures, functions or packages)

![ER diagram](ER_Diagram.png)

## Run order (SQL Workshop → SQL Scripts)

| File | Contents |
| --- | --- |
| `sql/00_drop_and_create_tables.sql` | Optional: drops everything, then creates the schema (use to reset) |
| `sql/01_create_tables.sql` | Sequences and the 15 core tables with all constraints |
| `sql/02_sample_data.sql` | Sample data for the core departments |
| `sql/03_views_and_functions.sql` | `V_ATTENDANCE_SUMMARY` and `V_CLASS_ROUTINE` |
| `sql/05_triggers.sql` | Triggers T1–T7 |
| `sql/07_delete_and_error_fixes.sql` | `ON DELETE CASCADE` foreign keys |
| `sql/08_more_departments_data.sql` | More departments (incl. English), students, sections, attendance |
| `sql/09_late_reason.sql` | `REASON` column and the Late-needs-a-reason check |
| `sql/10_take_attendance.sql` | Take Attendance views, `RC_COMMAND` table and trigger T8 |
| `sql/11_attendance_register.sql` | Attendance Record views |
| `sql/12_update_student_phones.sql` | Phone number updates for the sample students |
| `sql/04_queries.sql` | Sample queries (categories A–E); run any time after the data |

`apex/f167853_EWU_Attendance.sql` is the exported APEX application (App Builder → Import to install it).

`app/` holds the JavaScript and CSS of the two custom APEX pages (Take Attendance and Attendance Record).

## Attendance rule

Attendance % = (Present + Late + Excused − ⌊Late ÷ 3⌋) ÷ classes held × 100.
Cancelled classes are not counted. Below 70% = At Risk / not eligible; 70–79.9% = Warning. Thresholds are stored per semester in `ATTENDANCE_POLICY`.

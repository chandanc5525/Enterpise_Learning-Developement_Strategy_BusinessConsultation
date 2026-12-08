# Business Rules Reference

Enterprise L&D Data Platform

This document is the human-readable reference for the cross-table business
logic that shapes this dataset -- each rule below explains *why* the data
looks the way it does, in plain language, for anyone reviewing the dataset.
See SOP-03 (Data Validation and QA) for how these rules were checked before
delivery.

## 1. Organizational hierarchy

- **An employee cannot be their own manager.** `employees.manager_employee_id`
  must never equal that row's own `employee_id`.
- **A department's head must belong to that department.**
  `departments.department_head_employee_id`, where set, must reference an
  employee whose own `employees.department_id` matches that department.

## 2. Employment lifecycle

- **Employment status vocabulary:** `Active`, `Resigned`, `Terminated`, `On
  Leave` (`employees.employment_status`). `Resigned` and `Terminated` are
  jointly treated as "separated" for reconciliation purposes.
- **Separation reconciliation:** every employee whose `employment_status`
  is `Resigned` or `Terminated` has exactly one corresponding row in
  `employee_exit`, and vice versa -- no orphans in either direction.
- **Date ordering:** an employee's `date_of_joining` must never be after
  their `employee_exit.last_working_date`.
- **Headcount trajectory:** cumulative hires by each configured year-end
  (`config.yaml`'s `simulation.year_end_headcount_targets`) must be within
  a wide (0.5x-1.5x) tolerance of the target -- this is a sanity check on
  the hiring simulation, not an exact-match requirement, since net active
  headcount also reflects attrition.

## 3. Compensation

- **Salary-band tolerance:** an employee's total compensation (`compensation.
  base_salary_inr` + `compensation.variable_pay_inr`) should generally fall
  within their role's `job_roles.min_salary_inr`..`max_salary_inr` band.
  A generous tolerance (15% under minimum, 20% over maximum) is applied
  before a record is flagged, and even flagged records are a **warning**,
  not an error -- a small share of real-world compensation (new-hire
  offers, market adjustments, internal equity constraints) legitimately
  sits outside the nominal band. See `DATA_QUALITY_REPORT.md` section 5 for
  the current measured rate.
- **Revision types:** `compensation.revision_type` includes `New Hire`,
  `Annual Increment`, `Promotion`, and `Market Correction` (the latter is
  applied when an employee transfers to a new role/department and their
  prior salary falls outside the new role's band).

## 4. Learning and training

- **Attendance traceability:** every `training_attendance` row must trace,
  via `training_enrolment.enrolment_id`, to a real `training_sessions` row.
  An attendance record with no resolvable session is a data integrity
  error, not a warning.
- **Feedback timing:** `training_feedback.feedback_date` is always on or
  after the session's own end date (feedback cannot predate the session it
  is about).

## 5. Projects and allocation

- **Allocation window:** a `project_allocation` row's `start_date` should
  not precede its `project_master` row's own `start_date` -- an employee
  cannot be allocated to a project before the project itself has started.
- **Project manager eligibility:** `project_master.project_manager_employee_id`
  is drawn from employees at job level L4 or above within the project's
  department, employed as of the project's start date.

## 6. Skills

- **Gap scoring:** `skill_gap_analysis.gap_score` = `required_proficiency_level`
  - `current_proficiency_level`. A positive score indicates a genuine
  skills gap (and, where one exists, `recommended_training_program_id`
  points to a training program targeting that skill).
- **Acquisition timing:** `employee_skills.acquired_date` is always on or
  after the employee's `date_of_joining` and never after the simulation's
  end date (2026-12-31) -- a skill cannot be "acquired" outside the
  dataset's own observed history.

## 7. Dates in general

- Every date/datetime column falls within the simulation window
  (2022-01-01 to 2026-12-31), **except** a documented, narrow set of
  columns where a forward-looking value is correct business behaviour
  (certification expiry dates, compliance due dates, forward-looking
  workforce-planning demand, and similar process fields that describe a
  future event by definition). This is a deliberate, documented exception,
  not a data-quality issue -- see `documentation/DATA_QUALITY_REPORT.md`
  for the full allowlist.

## 8. About this document

This reference describes the business logic actually reflected in the
delivered data -- every rule listed here was checked against the dataset
before delivery (see SOP-03), and the dataset ships with zero violations of
any rule above.

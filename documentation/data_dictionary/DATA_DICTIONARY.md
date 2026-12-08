# Data Dictionary

Enterprise L&D Data Platform

This is the authoritative column-level reference for all 57 tables, generated directly from the dataset's schema definition.

**Total datasets:** 57  
**Total columns:** 398

---

## A. Workforce Management

### `employees`

Master record of every person who has ever been employed by the client.

**Grain:** One row per employee (current or former).  
**Identifier format:** `EMP` + 5-digit zero-padded number (e.g. `EMP00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `employee_id` | TEXT | Yes |  | No | Unique employee identifier | EMP00001 |
| `first_name` | TEXT |  |  | No | Employee first name | Ananya |
| `last_name` | TEXT |  |  | No | Employee last name | Sharma |
| `gender` | CATEGORY |  |  | No | Self-identified gender | Female |
| `date_of_birth` | DATE |  |  | No | Date of birth | 1992-04-11 |
| `email` | TEXT |  |  | No | Corporate email | ananya.sharma@client-domain.example |
| `department_id` | TEXT |  | `departments.department_id` | No | Current department | DEP004 |
| `role_id` | TEXT |  | `job_roles.role_id` | No | Current job role | ROLE012 |
| `location_id` | TEXT |  | `locations.location_id` | No | Primary work location | LOC001 |
| `manager_employee_id` | TEXT |  | `employees.employee_id` | Yes | Direct manager (self-referencing) | EMP00014 |
| `date_of_joining` | DATE |  |  | No | Date employee joined the client | 2023-06-05 |
| `employment_status` | CATEGORY |  |  | No | Active, Resigned, Terminated, On Leave | Active |
| `employment_type` | CATEGORY |  |  | No | Full-Time, Part-Time, Contract, Intern | Full-Time |
| `gross_annual_salary_inr` | FLOAT |  |  | No | Current gross annual salary in INR | 1850000 |
| `highest_qualification` | CATEGORY |  |  | No | Highest academic qualification | M.Tech |
| `created_at` | DATETIME |  |  | No | Record creation timestamp | 2023-06-05 09:12:00 |

### `departments`

Organizational departments within the client.

**Grain:** One row per department.  
**Identifier format:** `DEP` + 3-digit zero-padded number (e.g. `DEP000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `department_id` | TEXT | Yes |  | No | Unique department identifier | DEP004 |
| `department_name` | TEXT |  |  | No | Name of the department | Data Science |
| `division` | CATEGORY |  |  | No | Parent division | Technology |
| `department_head_employee_id` | TEXT |  | `employees.employee_id` | Yes | Employee heading the department | EMP00014 |
| `location_id` | TEXT |  | `locations.location_id` | No | Primary location of the department | LOC001 |
| `date_established` | DATE |  |  | No | Date the department was established | 2022-01-10 |
| `annual_budget_inr` | FLOAT |  |  | Yes | Approved annual operating budget | 25000000 |
| `is_active` | BOOLEAN |  |  | No | Whether department is currently active | True |

### `job_roles`

Catalogue of job roles / titles used across the client.

**Grain:** One row per distinct job role.  
**Identifier format:** `ROLE` + 3-digit zero-padded number (e.g. `ROLE000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `role_id` | TEXT | Yes |  | No | Unique role identifier | ROLE012 |
| `role_title` | TEXT |  |  | No | Job title | Senior Data Scientist |
| `department_id` | TEXT |  | `departments.department_id` | No | Department the role typically belongs to | DEP004 |
| `job_level` | CATEGORY |  |  | No | L1 Associate ... L7 Director | L4 |
| `role_family` | CATEGORY |  |  | No | Engineering, Data, Product, Sales, HR, Finance, Consulting | Data |
| `min_salary_inr` | FLOAT |  |  | No | Band minimum annual salary | 1400000 |
| `max_salary_inr` | FLOAT |  |  | No | Band maximum annual salary | 2600000 |
| `date_introduced` | DATE |  |  | No | Date role was introduced at the client | 2022-01-10 |

### `locations`

Office locations operated by the client.

**Grain:** One row per office location.  
**Identifier format:** `LOC` + 3-digit zero-padded number (e.g. `LOC000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `location_id` | TEXT | Yes |  | No | Unique location identifier | LOC001 |
| `city` | TEXT |  |  | No | City | Bengaluru |
| `state` | TEXT |  |  | No | State | Karnataka |
| `country` | TEXT |  |  | No | Country | India |
| `office_type` | CATEGORY |  |  | No | Headquarters, Regional Office, Delivery Center, Remote Hub | Headquarters |
| `date_opened` | DATE |  |  | No | Date the office opened | 2022-01-01 |
| `seating_capacity` | INTEGER |  |  | Yes | Approximate seating capacity | 300 |

### `employment_history`

Historical log of role, department, location and status changes per employee.

**Grain:** One row per employment change event.  
**Identifier format:** `EMH` + 5-digit zero-padded number (e.g. `EMH00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `employment_history_id` | TEXT | Yes |  | No | Unique history record identifier | EMH00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee affected | EMP00001 |
| `event_type` | CATEGORY |  |  | No | Hire, Promotion, Transfer, Role Change, Department Change, Exit | Promotion |
| `effective_date` | DATE |  |  | No | Date the change took effect | 2024-04-01 |
| `previous_role_id` | TEXT |  | `job_roles.role_id` | Yes | Role before the change | ROLE009 |
| `new_role_id` | TEXT |  | `job_roles.role_id` | Yes | Role after the change | ROLE012 |
| `previous_department_id` | TEXT |  | `departments.department_id` | Yes | Department before the change | DEP002 |
| `new_department_id` | TEXT |  | `departments.department_id` | Yes | Department after the change | DEP004 |
| `approved_by_employee_id` | TEXT |  | `employees.employee_id` | Yes | Approving manager | EMP00014 |
| `remarks` | TEXT |  |  | Yes | Free-text remark | Promoted based on FY24 performance cycle |

### `compensation`

Annual compensation records including revisions per employee.

**Grain:** One row per employee per compensation revision.  
**Identifier format:** `COM` + 5-digit zero-padded number (e.g. `COM00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `compensation_id` | TEXT | Yes |  | No | Unique compensation record identifier | COM00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `effective_date` | DATE |  |  | No | Date the compensation became effective | 2024-04-01 |
| `base_salary_inr` | FLOAT |  |  | No | Annual base salary in INR | 1850000 |
| `variable_pay_inr` | FLOAT |  |  | Yes | Annual variable / bonus component | 185000 |
| `revision_type` | CATEGORY |  |  | No | New Hire, Annual Increment, Promotion, Market Correction | Annual Increment |
| `increment_percent` | FLOAT |  |  | Yes | Percentage increment over prior compensation | 11.5 |
| `currency` | CATEGORY |  |  | No | Currency code | INR |

### `employee_exit`

Exit records for employees who have left the client.

**Grain:** One row per exited employee.  
**Identifier format:** `EXT` + 5-digit zero-padded number (e.g. `EXT00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `exit_id` | TEXT | Yes |  | No | Unique exit record identifier | EXT00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee who exited | EMP00007 |
| `last_working_date` | DATE |  |  | No | Last working day | 2025-02-14 |
| `exit_type` | CATEGORY |  |  | No | Voluntary, Involuntary, Retirement, End of Contract | Voluntary |
| `exit_reason` | CATEGORY |  |  | No | Better Opportunity, Compensation, Relocation, Performance, Restructuring, Other | Better Opportunity |
| `exit_interview_conducted` | BOOLEAN |  |  | No | Whether an exit interview took place | True |
| `rehire_eligible` | BOOLEAN |  |  | No | Whether employee is eligible for rehire | True |
| `tenure_months` | INTEGER |  |  | No | Total tenure at the client in months | 27 |

## B. Skills and Competency Management

### `skills_master`

Master catalogue of all skills tracked across the client.

**Grain:** One row per distinct skill.  
**Identifier format:** `SKL` + 3-digit zero-padded number (e.g. `SKL000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `skill_id` | TEXT | Yes |  | No | Unique skill identifier | SKL045 |
| `skill_name` | TEXT |  |  | No | Name of the skill | LangGraph Orchestration |
| `skill_category` | CATEGORY |  |  | No | Technical, Functional, Leadership, Behavioural | Technical |
| `skill_domain` | CATEGORY |  |  | No | Generative AI, Agentic AI, Data Engineering, Cloud, ... | Agentic AI |
| `proficiency_scale` | CATEGORY |  |  | No | Scale used to assess the skill | 1-5 |
| `date_added` | DATE |  |  | No | Date skill was added to the catalogue | 2024-02-01 |
| `is_emerging_skill` | BOOLEAN |  |  | No | Flag for newly emerging technology skills | True |

### `employee_skills`

Skills held by each employee with current proficiency.

**Grain:** One row per employee-skill combination.  
**Identifier format:** `ESK` + 5-digit zero-padded number (e.g. `ESK00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `employee_skill_id` | TEXT | Yes |  | No | Unique identifier | ESK00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `skill_id` | TEXT |  | `skills_master.skill_id` | No | Skill held | SKL045 |
| `proficiency_level` | INTEGER |  |  | No | Proficiency on a 1-5 scale | 4 |
| `acquired_date` | DATE |  |  | No | Date skill was first recorded for the employee | 2024-03-15 |
| `last_assessed_date` | DATE |  |  | Yes | Date of most recent assessment | 2026-01-20 |
| `source` | CATEGORY |  |  | No | Training, Self-Declared, Manager Assessment, Certification | Training |

### `role_skill_requirements`

Required skills and target proficiency per job role.

**Grain:** One row per role-skill requirement.  
**Identifier format:** `RSR` + 3-digit zero-padded number (e.g. `RSR000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `role_skill_id` | TEXT | Yes |  | No | Unique identifier | RSR001 |
| `role_id` | TEXT |  | `job_roles.role_id` | No | Job role | ROLE012 |
| `skill_id` | TEXT |  | `skills_master.skill_id` | No | Required skill | SKL045 |
| `required_proficiency_level` | INTEGER |  |  | No | Minimum required proficiency (1-5) | 3 |
| `is_mandatory` | BOOLEAN |  |  | No | Whether the skill is mandatory for the role | True |
| `effective_date` | DATE |  |  | No | Date requirement became effective | 2024-01-01 |

### `skill_assessments`

Point-in-time formal skill assessment events.

**Grain:** One row per assessment event.  
**Identifier format:** `SAS` + 5-digit zero-padded number (e.g. `SAS00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `assessment_id` | TEXT | Yes |  | No | Unique assessment identifier | SAS00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee assessed | EMP00001 |
| `skill_id` | TEXT |  | `skills_master.skill_id` | No | Skill assessed | SKL045 |
| `assessment_date` | DATE |  |  | No | Date of assessment | 2026-01-20 |
| `assessment_type` | CATEGORY |  |  | No | Self, Manager, Peer, Certification Exam, Project-based | Manager |
| `score` | FLOAT |  |  | No | Score out of 100 | 82 |
| `resulting_proficiency_level` | INTEGER |  |  | No | Resulting proficiency level (1-5) | 4 |
| `assessor_employee_id` | TEXT |  | `employees.employee_id` | Yes | Employee who conducted the assessment | EMP00014 |

### `skill_gap_analysis`

Computed gap between an employee's current and required proficiency per role-skill.

**Grain:** One row per employee-skill gap snapshot.  
**Identifier format:** `SGA` + 5-digit zero-padded number (e.g. `SGA00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `gap_id` | TEXT | Yes |  | No | Unique identifier | SGA00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `skill_id` | TEXT |  | `skills_master.skill_id` | No | Skill evaluated | SKL045 |
| `snapshot_date` | DATE |  |  | No | Date of the gap analysis snapshot | 2026-01-31 |
| `current_proficiency_level` | INTEGER |  |  | No | Current proficiency (1-5) | 3 |
| `required_proficiency_level` | INTEGER |  |  | No | Required proficiency (1-5) | 4 |
| `gap_score` | INTEGER |  |  | No | Required minus current proficiency | 1 |
| `recommended_training_program_id` | TEXT |  | `training_programs.program_id` | Yes | Suggested training program to close the gap | TRN018 |

### `technology_stack`

Technology stack / tools in use at the client, mapped to skill domains.

**Grain:** One row per technology.  
**Identifier format:** `TEC` + 3-digit zero-padded number (e.g. `TEC000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `technology_id` | TEXT | Yes |  | No | Unique technology identifier | TEC021 |
| `technology_name` | TEXT |  |  | No | Name of the technology / tool | LangGraph |
| `category` | CATEGORY |  |  | No | Framework, Cloud Platform, Database, Language, Orchestration Tool | Orchestration Tool |
| `related_skill_id` | TEXT |  | `skills_master.skill_id` | Yes | Primary related skill | SKL045 |
| `adoption_date` | DATE |  |  | No | Date the client adopted the technology | 2024-06-01 |
| `is_strategic` | BOOLEAN |  |  | No | Whether marked as strategically important | True |

### `employee_technology_experience`

Hands-on experience employees have with specific technologies.

**Grain:** One row per employee-technology combination.  
**Identifier format:** `ETE` + 5-digit zero-padded number (e.g. `ETE00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `exp_id` | TEXT | Yes |  | No | Unique identifier | ETE00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `technology_id` | TEXT |  | `technology_stack.technology_id` | No | Technology | TEC021 |
| `experience_months` | INTEGER |  |  | No | Months of hands-on experience | 14 |
| `proficiency_level` | INTEGER |  |  | No | Proficiency on a 1-5 scale | 3 |
| `last_used_date` | DATE |  |  | Yes | Most recent date the technology was used | 2026-01-15 |

## C. Learning and Training Management

### `training_programs`

Catalogue of structured training programs offered at the client.

**Grain:** One row per training program.  
**Identifier format:** `TRN` + 3-digit zero-padded number (e.g. `TRN000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `program_id` | TEXT | Yes |  | No | Unique program identifier | TRN018 |
| `program_name` | TEXT |  |  | No | Name of the program | Agentic AI Fundamentals |
| `program_category` | CATEGORY |  |  | No | Technical, Leadership, Compliance, Onboarding, Soft Skills | Technical |
| `delivery_mode` | CATEGORY |  |  | No | Classroom, Virtual Live, Self-Paced, Blended | Blended |
| `duration_hours` | FLOAT |  |  | No | Total program duration in hours | 24 |
| `target_skill_id` | TEXT |  | `skills_master.skill_id` | Yes | Primary skill the program targets | SKL045 |
| `launch_date` | DATE |  |  | No | Date program was launched | 2024-07-01 |
| `is_mandatory` | BOOLEAN |  |  | No | Whether mandatory for eligible employees | False |
| `program_cost_inr` | FLOAT |  |  | Yes | Standard cost per cohort in INR | 150000 |

### `training_sessions`

Scheduled instances (batches) of a training program.

**Grain:** One row per scheduled training session.  
**Identifier format:** `SES` + 4-digit zero-padded number (e.g. `SES0000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `session_id` | TEXT | Yes |  | No | Unique session identifier | SES0101 |
| `program_id` | TEXT |  | `training_programs.program_id` | No | Associated training program | TRN018 |
| `trainer_id` | TEXT |  | `trainer_master.trainer_id` | No | Trainer delivering the session | TRR012 |
| `start_date` | DATE |  |  | No | Session start date | 2026-02-02 |
| `end_date` | DATE |  |  | No | Session end date | 2026-02-06 |
| `location_id` | TEXT |  | `locations.location_id` | Yes | Delivery location (if not virtual) | LOC001 |
| `max_capacity` | INTEGER |  |  | No | Maximum number of participants | 25 |
| `status` | CATEGORY |  |  | No | Scheduled, Completed, Cancelled, In Progress | Completed |

### `training_enrolment`

Employee enrolments into training sessions.

**Grain:** One row per employee enrolment in a session.  
**Identifier format:** `ENR` + 5-digit zero-padded number (e.g. `ENR00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `enrolment_id` | TEXT | Yes |  | No | Unique enrolment identifier | ENR00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Enrolled employee | EMP00001 |
| `session_id` | TEXT |  | `training_sessions.session_id` | No | Session enrolled into | SES0101 |
| `enrolment_date` | DATE |  |  | No | Date of enrolment | 2026-01-15 |
| `enrolment_source` | CATEGORY |  |  | No | Self-Nominated, Manager-Nominated, Mandatory Assignment | Manager-Nominated |
| `status` | CATEGORY |  |  | No | Enrolled, Waitlisted, Withdrawn, Completed | Completed |

### `training_attendance`

Day-wise attendance records for training sessions.

**Grain:** One row per employee per session day.  
**Identifier format:** `ATT` + 5-digit zero-padded number (e.g. `ATT00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `attendance_id` | TEXT | Yes |  | No | Unique identifier | ATT00001 |
| `enrolment_id` | TEXT |  | `training_enrolment.enrolment_id` | No | Related enrolment | ENR00001 |
| `session_date` | DATE |  |  | No | Specific date of the session day | 2026-02-03 |
| `attendance_status` | CATEGORY |  |  | No | Present, Absent, Late, Excused | Present |
| `hours_attended` | FLOAT |  |  | No | Hours attended on the day | 6 |

### `trainer_master`

Internal and external trainers who deliver sessions.

**Grain:** One row per trainer.  
**Identifier format:** `TRR` + 3-digit zero-padded number (e.g. `TRR000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `trainer_id` | TEXT | Yes |  | No | Unique trainer identifier | TRR012 |
| `trainer_name` | TEXT |  |  | No | Trainer name | Rohan Mehta |
| `trainer_type` | CATEGORY |  |  | No | Internal, External, Vendor-Affiliated | Internal |
| `employee_id` | TEXT |  | `employees.employee_id` | Yes | Linked employee record if internal trainer | EMP00031 |
| `vendor_id` | TEXT |  | `vendor_master.vendor_id` | Yes | Linked vendor if external trainer | VEN004 |
| `primary_expertise_domain` | CATEGORY |  |  | No | Primary subject-matter expertise | Agentic AI |
| `years_of_experience` | INTEGER |  |  | No | Years of training delivery experience | 8 |
| `standard_day_rate_inr` | FLOAT |  |  | Yes | Standard day rate for external trainers | 35000 |

### `training_calendar`

Planned annual/quarterly training calendar entries.

**Grain:** One row per planned calendar slot.  
**Identifier format:** `CAL` + 4-digit zero-padded number (e.g. `CAL0000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `calendar_id` | TEXT | Yes |  | No | Unique identifier | CAL0045 |
| `program_id` | TEXT |  | `training_programs.program_id` | No | Program being planned | TRN018 |
| `planned_quarter` | CATEGORY |  |  | No | e.g. 2026-Q1 | 2026-Q1 |
| `planned_batches` | INTEGER |  |  | No | Number of batches planned in the quarter | 3 |
| `target_department_id` | TEXT |  | `departments.department_id` | Yes | Primary target department (if any) | DEP004 |
| `owner_employee_id` | TEXT |  | `employees.employee_id` | No | L&D owner responsible | EMP00050 |

### `training_feedback`

Post-session feedback submitted by participants.

**Grain:** One row per feedback submission.  
**Identifier format:** `FBK` + 5-digit zero-padded number (e.g. `FBK00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `feedback_id` | TEXT | Yes |  | No | Unique identifier | FBK00001 |
| `enrolment_id` | TEXT |  | `training_enrolment.enrolment_id` | No | Related enrolment | ENR00001 |
| `feedback_date` | DATE |  |  | No | Date feedback was submitted | 2026-02-07 |
| `trainer_rating` | INTEGER |  |  | No | Trainer rating (1-5) | 5 |
| `content_rating` | INTEGER |  |  | No | Content quality rating (1-5) | 4 |
| `overall_rating` | INTEGER |  |  | No | Overall session rating (1-5) | 4 |
| `would_recommend` | BOOLEAN |  |  | No | Would recommend the session to peers | True |
| `comments` | TEXT |  |  | Yes | Free-text comments | Very practical, hands-on labs were useful |

## D. Learning Management System

### `courses`

Self-paced e-learning courses available in the LMS.

**Grain:** One row per LMS course.  
**Identifier format:** `CRS` + 3-digit zero-padded number (e.g. `CRS000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `course_id` | TEXT | Yes |  | No | Unique course identifier | CRS077 |
| `course_title` | TEXT |  |  | No | Title of the course | Introduction to Retrieval-Augmented Generation |
| `course_category` | CATEGORY |  |  | No | Technical, Compliance, Leadership, Product | Technical |
| `related_skill_id` | TEXT |  | `skills_master.skill_id` | Yes | Primary related skill | SKL045 |
| `duration_minutes` | INTEGER |  |  | No | Expected completion time in minutes | 90 |
| `difficulty_level` | CATEGORY |  |  | No | Beginner, Intermediate, Advanced | Intermediate |
| `publish_date` | DATE |  |  | No | Date published in LMS | 2024-09-01 |
| `is_mandatory` | BOOLEAN |  |  | No | Whether mandatory for eligible employees | False |

### `learning_activity`

Granular LMS interaction log (logins, module views, time spent).

**Grain:** One row per learning activity event.  
**Identifier format:** `LAC` + 6-digit zero-padded number (e.g. `LAC000000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `activity_id` | TEXT | Yes |  | No | Unique activity event identifier | LAC000001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `course_id` | TEXT |  | `courses.course_id` | No | Course interacted with | CRS077 |
| `activity_date` | DATETIME |  |  | No | Timestamp of the activity | 2026-01-12 19:40:00 |
| `activity_type` | CATEGORY |  |  | No | Login, Module View, Video Watched, Quiz Attempt, Download | Module View |
| `time_spent_minutes` | FLOAT |  |  | No | Time spent in the activity | 22.5 |

### `course_completion`

Completion status and scores for LMS courses per employee.

**Grain:** One row per employee-course completion record.  
**Identifier format:** `CCM` + 5-digit zero-padded number (e.g. `CCM00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `completion_id` | TEXT | Yes |  | No | Unique identifier | CCM00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `course_id` | TEXT |  | `courses.course_id` | No | Course | CRS077 |
| `enrolment_date` | DATE |  |  | No | Date enrolled in the course | 2026-01-05 |
| `completion_date` | DATE |  |  | Yes | Date course was completed | 2026-01-18 |
| `status` | CATEGORY |  |  | No | Not Started, In Progress, Completed, Overdue | Completed |
| `final_score` | FLOAT |  |  | Yes | Final assessment score (0-100) | 88 |
| `certificate_issued` | BOOLEAN |  |  | No | Whether a completion certificate was issued | True |

### `learning_content`

Individual content modules that make up a course.

**Grain:** One row per content module.  
**Identifier format:** `LCN` + 4-digit zero-padded number (e.g. `LCN0000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `content_id` | TEXT | Yes |  | No | Unique content identifier | LCN0501 |
| `course_id` | TEXT |  | `courses.course_id` | No | Parent course | CRS077 |
| `content_title` | TEXT |  |  | No | Title of the module | RAG Architecture Overview |
| `content_type` | CATEGORY |  |  | No | Video, Reading, Quiz, Lab, SCORM Package | Video |
| `sequence_number` | INTEGER |  |  | No | Order within the course | 2 |
| `duration_minutes` | INTEGER |  |  | No | Expected duration | 15 |

### `assessment_results`

Quiz / assessment attempt results within LMS courses.

**Grain:** One row per assessment attempt.  
**Identifier format:** `ASR` + 5-digit zero-padded number (e.g. `ASR00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `result_id` | TEXT | Yes |  | No | Unique identifier | ASR00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `course_id` | TEXT |  | `courses.course_id` | No | Course | CRS077 |
| `attempt_number` | INTEGER |  |  | No | Attempt number for this employee-course | 1 |
| `attempt_date` | DATETIME |  |  | No | Timestamp of the attempt | 2026-01-18 10:05:00 |
| `score` | FLOAT |  |  | No | Score achieved (0-100) | 88 |
| `passed` | BOOLEAN |  |  | No | Whether the attempt met the pass threshold | True |

### `knowledge_retention`

Follow-up knowledge-retention check results, typically 60-90 days after training.

**Grain:** One row per retention check.  
**Identifier format:** `KRT` + 5-digit zero-padded number (e.g. `KRT00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `retention_id` | TEXT | Yes |  | No | Unique identifier | KRT00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `course_id` | TEXT |  | `courses.course_id` | Yes | Related course (if applicable) | CRS077 |
| `program_id` | TEXT |  | `training_programs.program_id` | Yes | Related training program (if applicable) | TRN018 |
| `check_date` | DATE |  |  | No | Date of the retention check | 2026-04-20 |
| `days_since_training` | INTEGER |  |  | No | Days elapsed since original training | 75 |
| `retention_score` | FLOAT |  |  | No | Retention check score (0-100) | 72 |

## E. Employee Development

### `development_plans`

Individual development plans (IDPs) agreed between employee and manager.

**Grain:** One row per development plan.  
**Identifier format:** `DVP` + 5-digit zero-padded number (e.g. `DVP00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `plan_id` | TEXT | Yes |  | No | Unique plan identifier | DVP00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `plan_year` | INTEGER |  |  | No | Plan year | 2026 |
| `focus_area` | CATEGORY |  |  | No | Technical Depth, Leadership, Domain Expertise, Cross-Skilling | Technical Depth |
| `target_role_id` | TEXT |  | `job_roles.role_id` | Yes | Aspirational target role | ROLE018 |
| `created_date` | DATE |  |  | No | Date plan was created | 2026-01-10 |
| `status` | CATEGORY |  |  | No | Draft, Active, Completed, Abandoned | Active |
| `manager_employee_id` | TEXT |  | `employees.employee_id` | No | Manager who co-created the plan | EMP00014 |

### `coaching_sessions`

One-on-one coaching sessions linked to development plans.

**Grain:** One row per coaching session.  
**Identifier format:** `CCH` + 5-digit zero-padded number (e.g. `CCH00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `coaching_id` | TEXT | Yes |  | No | Unique identifier | CCH00001 |
| `plan_id` | TEXT |  | `development_plans.plan_id` | Yes | Related development plan | DVP00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Coachee | EMP00001 |
| `coach_employee_id` | TEXT |  | `employees.employee_id` | Yes | Internal coach (if any) | EMP00014 |
| `session_date` | DATE |  |  | No | Date of the session | 2026-02-02 |
| `topic` | CATEGORY |  |  | No | Career Growth, Technical Skills, Communication, Time Management | Career Growth |
| `duration_minutes` | INTEGER |  |  | No | Session duration | 45 |

### `mentoring_records`

Formal mentor-mentee pairings and their status.

**Grain:** One row per mentoring relationship.  
**Identifier format:** `MEN` + 5-digit zero-padded number (e.g. `MEN00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `mentoring_id` | TEXT | Yes |  | No | Unique identifier | MEN00001 |
| `mentee_employee_id` | TEXT |  | `employees.employee_id` | No | Mentee | EMP00002 |
| `mentor_employee_id` | TEXT |  | `employees.employee_id` | No | Mentor | EMP00014 |
| `start_date` | DATE |  |  | No | Start date of the pairing | 2025-09-01 |
| `end_date` | DATE |  |  | Yes | End date of the pairing, if concluded | 2026-03-01 |
| `program_type` | CATEGORY |  |  | No | Onboarding Buddy, Career Mentoring, Technical Mentoring, Leadership Mentoring | Technical Mentoring |
| `status` | CATEGORY |  |  | No | Active, Completed, Discontinued | Active |

### `career_progression`

Tracked career milestones and aspirations per employee.

**Grain:** One row per career progression record.  
**Identifier format:** `CPR` + 5-digit zero-padded number (e.g. `CPR00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `progression_id` | TEXT | Yes |  | No | Unique identifier | CPR00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `current_role_id` | TEXT |  | `job_roles.role_id` | No | Current role | ROLE012 |
| `aspired_role_id` | TEXT |  | `job_roles.role_id` | Yes | Aspired next role | ROLE018 |
| `readiness_level` | CATEGORY |  |  | No | Not Ready, Developing, Ready Now, Ready in 1 Year | Ready in 1 Year |
| `last_reviewed_date` | DATE |  |  | No | Date of last review | 2026-01-15 |

### `leadership_assessments`

Leadership potential / competency assessments for high-potential employees.

**Grain:** One row per leadership assessment.  
**Identifier format:** `LDA` + 5-digit zero-padded number (e.g. `LDA00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `assessment_id` | TEXT | Yes |  | No | Unique identifier | LDA00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee assessed | EMP00014 |
| `assessment_date` | DATE |  |  | No | Date of assessment | 2026-01-10 |
| `assessment_tool` | CATEGORY |  |  | No | 360-Degree Feedback, Psychometric Test, Panel Interview | 360-Degree Feedback |
| `overall_score` | FLOAT |  |  | No | Overall leadership score (0-100) | 78 |
| `potential_rating` | CATEGORY |  |  | No | Low, Medium, High, Top Talent | High |

### `succession_planning`

Succession candidates identified for critical roles.

**Grain:** One row per role-candidate succession mapping.  
**Identifier format:** `SUC` + 5-digit zero-padded number (e.g. `SUC00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `succession_id` | TEXT | Yes |  | No | Unique identifier | SUC00001 |
| `critical_role_id` | TEXT |  | `job_roles.role_id` | No | Critical role being planned for | ROLE003 |
| `incumbent_employee_id` | TEXT |  | `employees.employee_id` | Yes | Current incumbent | EMP00014 |
| `candidate_employee_id` | TEXT |  | `employees.employee_id` | No | Succession candidate | EMP00031 |
| `readiness_level` | CATEGORY |  |  | No | Ready Now, Ready in 1-2 Years, Ready in 3+ Years | Ready in 1-2 Years |
| `review_date` | DATE |  |  | No | Date of succession review | 2026-01-20 |

## F. Training Finance and Certification

### `training_budget`

Annual department-wise training budget allocation.

**Grain:** One row per department per fiscal year.  
**Identifier format:** `BUD` + 3-digit zero-padded number (e.g. `BUD000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `budget_id` | TEXT | Yes |  | No | Unique identifier | BUD012 |
| `department_id` | TEXT |  | `departments.department_id` | No | Department | DEP004 |
| `fiscal_year` | INTEGER |  |  | No | Fiscal year | 2026 |
| `allocated_budget_inr` | FLOAT |  |  | No | Total allocated training budget in INR | 2500000 |
| `approved_by_employee_id` | TEXT |  | `employees.employee_id` | Yes | Approver | EMP00005 |
| `approval_date` | DATE |  |  | No | Date of approval | 2026-01-02 |

### `training_expenses`

Actual training expenses incurred against the budget.

**Grain:** One row per expense transaction.  
**Identifier format:** `EXP` + 5-digit zero-padded number (e.g. `EXP00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `expense_id` | TEXT | Yes |  | No | Unique identifier | EXP00001 |
| `budget_id` | TEXT |  | `training_budget.budget_id` | No | Related budget line | BUD012 |
| `session_id` | TEXT |  | `training_sessions.session_id` | Yes | Related training session, if applicable | SES0101 |
| `vendor_id` | TEXT |  | `vendor_master.vendor_id` | Yes | Vendor paid, if applicable | VEN004 |
| `expense_date` | DATE |  |  | No | Date expense was incurred | 2026-02-06 |
| `expense_category` | CATEGORY |  |  | No | Trainer Fees, Venue, Materials, Licenses, Travel | Trainer Fees |
| `amount_inr` | FLOAT |  |  | No | Expense amount in INR | 175000 |

### `vendor_master`

External training vendors and partners.

**Grain:** One row per vendor.  
**Identifier format:** `VEN` + 3-digit zero-padded number (e.g. `VEN000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `vendor_id` | TEXT | Yes |  | No | Unique identifier | VEN004 |
| `vendor_name` | TEXT |  |  | No | Vendor name | NimbusLearn Solutions |
| `vendor_category` | CATEGORY |  |  | No | Training Provider, Certification Body, Content Platform, Consulting Partner | Training Provider |
| `contract_start_date` | DATE |  |  | No | Contract start date | 2023-04-01 |
| `contract_end_date` | DATE |  |  | Yes | Contract end date | 2026-03-31 |
| `is_active` | BOOLEAN |  |  | No | Whether vendor relationship is active | True |

### `vendor_performance`

Periodic performance scorecards for vendors.

**Grain:** One row per vendor review period.  
**Identifier format:** `VPF` + 4-digit zero-padded number (e.g. `VPF0000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `performance_id` | TEXT | Yes |  | No | Unique identifier | VPF0012 |
| `vendor_id` | TEXT |  | `vendor_master.vendor_id` | No | Vendor | VEN004 |
| `review_period` | CATEGORY |  |  | No | e.g. 2026-H1 | 2026-H1 |
| `quality_score` | FLOAT |  |  | No | Quality score (0-100) | 88 |
| `timeliness_score` | FLOAT |  |  | No | Timeliness score (0-100) | 92 |
| `overall_rating` | CATEGORY |  |  | No | Poor, Fair, Good, Excellent | Excellent |

### `certification_tracking`

Professional certifications earned by employees.

**Grain:** One row per employee certification record.  
**Identifier format:** `CRT` + 5-digit zero-padded number (e.g. `CRT00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `certification_record_id` | TEXT | Yes |  | No | Unique identifier | CRT00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `certification_name` | TEXT |  |  | No | Name of certification | AWS Certified Machine Learning - Specialty |
| `issuing_body` | TEXT |  |  | No | Certifying organization | Amazon Web Services |
| `issue_date` | DATE |  |  | No | Date certification was issued | 2025-11-10 |
| `expiry_date` | DATE |  |  | Yes | Expiry date, if any | 2028-11-10 |
| `status` | CATEGORY |  |  | No | Active, Expired, Revoked | Active |

### `certification_costs`

Costs reimbursed or paid for employee certifications.

**Grain:** One row per certification cost record.  
**Identifier format:** `CCT` + 5-digit zero-padded number (e.g. `CCT00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `cost_id` | TEXT | Yes |  | No | Unique identifier | CCT00001 |
| `certification_record_id` | TEXT |  | `certification_tracking.certification_record_id` | No | Related certification | CRT00001 |
| `exam_fee_inr` | FLOAT |  |  | No | Examination fee in INR | 24000 |
| `prep_material_cost_inr` | FLOAT |  |  | Yes | Preparation material cost in INR | 5000 |
| `reimbursed_by_company` | BOOLEAN |  |  | No | Whether cost was reimbursed by the client | True |
| `reimbursement_date` | DATE |  |  | Yes | Date of reimbursement | 2025-12-01 |

## G. Employee Performance and Business Outcomes

### `employee_performance`

Periodic performance review ratings per employee.

**Grain:** One row per employee per review cycle.  
**Identifier format:** `PRF` + 5-digit zero-padded number (e.g. `PRF00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `performance_id` | TEXT | Yes |  | No | Unique identifier | PRF00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `review_cycle` | CATEGORY |  |  | No | e.g. FY2026-Annual, FY2026-H1 | FY2026-Annual |
| `review_date` | DATE |  |  | No | Date review was finalized | 2026-04-15 |
| `overall_rating` | CATEGORY |  |  | No | Needs Improvement, Meets Expectations, Exceeds Expectations, Outstanding | Exceeds Expectations |
| `goal_achievement_percent` | FLOAT |  |  | No | Percentage of goals achieved | 112 |
| `reviewer_employee_id` | TEXT |  | `employees.employee_id` | No | Reviewing manager | EMP00014 |

### `project_master`

Client and internal projects delivered by the client.

**Grain:** One row per project.  
**Identifier format:** `PRJ` + 4-digit zero-padded number (e.g. `PRJ0000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `project_id` | TEXT | Yes |  | No | Unique identifier | PRJ0045 |
| `project_name` | TEXT |  |  | No | Project name | Retail Demand Forecasting Platform |
| `department_id` | TEXT |  | `departments.department_id` | No | Owning department | DEP004 |
| `project_type` | CATEGORY |  |  | No | Client Delivery, Internal R&D, Product Development, Consulting Engagement | Client Delivery |
| `start_date` | DATE |  |  | No | Project start date | 2025-06-01 |
| `end_date` | DATE |  |  | Yes | Project end date (if completed) | 2026-02-28 |
| `status` | CATEGORY |  |  | No | Planning, Active, On Hold, Completed, Cancelled | Active |
| `project_manager_employee_id` | TEXT |  | `employees.employee_id` | No | Project manager | EMP00022 |

### `project_allocation`

Employee allocation (staffing) to projects.

**Grain:** One row per employee-project allocation.  
**Identifier format:** `PAL` + 5-digit zero-padded number (e.g. `PAL00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `allocation_id` | TEXT | Yes |  | No | Unique identifier | PAL00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `project_id` | TEXT |  | `project_master.project_id` | No | Project | PRJ0045 |
| `allocation_percent` | FLOAT |  |  | No | Percentage of time allocated | 75 |
| `start_date` | DATE |  |  | No | Allocation start date | 2025-06-01 |
| `end_date` | DATE |  |  | Yes | Allocation end date | 2026-02-28 |
| `role_on_project` | TEXT |  |  | No | Role played on the project | Lead Data Scientist |

### `project_performance`

Delivery performance metrics per project.

**Grain:** One row per project performance snapshot.  
**Identifier format:** `PPF` + 4-digit zero-padded number (e.g. `PPF0000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `project_performance_id` | TEXT | Yes |  | No | Unique identifier | PPF0045 |
| `project_id` | TEXT |  | `project_master.project_id` | No | Project | PRJ0045 |
| `snapshot_date` | DATE |  |  | No | Date of the snapshot | 2026-01-31 |
| `on_time_delivery` | BOOLEAN |  |  | Yes | Whether milestone/project delivered on time | True |
| `budget_variance_percent` | FLOAT |  |  | Yes | Variance against budget (%) | -4.2 |
| `client_satisfaction_score` | FLOAT |  |  | Yes | Client satisfaction score (0-100) | 91 |

### `employee_productivity`

Monthly productivity metrics per employee.

**Grain:** One row per employee per month.  
**Identifier format:** `PRD` + 6-digit zero-padded number (e.g. `PRD000000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `productivity_id` | TEXT | Yes |  | No | Unique identifier | PRD000001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `reporting_month` | DATE |  |  | No | First day of reporting month | 2026-01-01 |
| `billable_hours` | FLOAT |  |  | No | Billable hours logged in the month | 150 |
| `utilization_percent` | FLOAT |  |  | No | Utilization percentage for the month | 88 |
| `output_quality_score` | FLOAT |  |  | Yes | Peer/manager-rated output quality (0-100) | 84 |

### `innovation_metrics`

Innovation contribution metrics (patents, publications, internal tools).

**Grain:** One row per innovation contribution record.  
**Identifier format:** `INM` + 5-digit zero-padded number (e.g. `INM00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `innovation_id` | TEXT | Yes |  | No | Unique identifier | INM00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Contributing employee | EMP00031 |
| `contribution_type` | CATEGORY |  |  | No | Internal Tool, Patent Filing, Publication, Process Improvement, Open Source | Internal Tool |
| `contribution_date` | DATE |  |  | No | Date of contribution | 2026-01-25 |
| `title` | TEXT |  |  | No | Title of the contribution | Automated Prompt-Eval Harness |
| `impact_level` | CATEGORY |  |  | No | Team, Department, Company-wide, External | Department |

### `business_impact`

Quantified business impact linked to training/skill development investments.

**Grain:** One row per business impact record.  
**Identifier format:** `BIM` + 5-digit zero-padded number (e.g. `BIM00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `impact_id` | TEXT | Yes |  | No | Unique identifier | BIM00001 |
| `department_id` | TEXT |  | `departments.department_id` | No | Department impacted | DEP004 |
| `program_id` | TEXT |  | `training_programs.program_id` | Yes | Related training program | TRN018 |
| `measurement_period` | CATEGORY |  |  | No | e.g. 2026-Q1 | 2026-Q1 |
| `impact_metric` | CATEGORY |  |  | No | Revenue Uplift, Cost Saving, Productivity Gain, Quality Improvement, Attrition Reduction | Productivity Gain |
| `impact_value_inr` | FLOAT |  |  | Yes | Quantified impact value in INR, where applicable | 1200000 |
| `impact_percent` | FLOAT |  |  | Yes | Quantified impact as a percentage, where applicable | 8.5 |

## H. Engagement and Compliance

### `employee_engagement`

Periodic engagement survey scores per employee.

**Grain:** One row per employee per survey cycle.  
**Identifier format:** `ENG` + 5-digit zero-padded number (e.g. `ENG00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `engagement_id` | TEXT | Yes |  | No | Unique identifier | ENG00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `survey_cycle` | CATEGORY |  |  | No | e.g. 2026-Annual-Pulse | 2026-Annual-Pulse |
| `survey_date` | DATE |  |  | No | Date survey was completed | 2026-01-20 |
| `engagement_score` | FLOAT |  |  | No | Overall engagement score (0-100) | 76 |
| `enps_score` | INTEGER |  |  | Yes | Employee Net Promoter Score (-100 to 100) | 34 |

### `behavioural_assessment`

Behavioural / culture-fit assessment results.

**Grain:** One row per behavioural assessment.  
**Identifier format:** `BHA` + 5-digit zero-padded number (e.g. `BHA00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `behavioural_id` | TEXT | Yes |  | No | Unique identifier | BHA00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `assessment_date` | DATE |  |  | No | Date of assessment | 2026-01-15 |
| `collaboration_score` | FLOAT |  |  | No | Collaboration score (0-100) | 82 |
| `integrity_score` | FLOAT |  |  | No | Integrity / values alignment score (0-100) | 90 |
| `adaptability_score` | FLOAT |  |  | No | Adaptability score (0-100) | 78 |

### `compliance_training`

Mandatory compliance training completion (POSH, data privacy, information security, etc.).

**Grain:** One row per employee per compliance module per cycle.  
**Identifier format:** `CPT` + 5-digit zero-padded number (e.g. `CPT00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `compliance_id` | TEXT | Yes |  | No | Unique identifier | CPT00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `compliance_module` | CATEGORY |  |  | No | POSH, Data Privacy, Information Security, Code of Conduct, Anti-Bribery | Information Security |
| `cycle_year` | INTEGER |  |  | No | Compliance cycle year | 2026 |
| `due_date` | DATE |  |  | No | Due date for completion | 2026-03-31 |
| `completion_date` | DATE |  |  | Yes | Actual completion date | 2026-02-10 |
| `status` | CATEGORY |  |  | No | Completed, Pending, Overdue, Exempted | Completed |

### `onboarding_training`

New-hire onboarding training completion tracking.

**Grain:** One row per new hire's onboarding record.  
**Identifier format:** `OBT` + 5-digit zero-padded number (e.g. `OBT00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `onboarding_id` | TEXT | Yes |  | No | Unique identifier | OBT00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | New hire | EMP00210 |
| `onboarding_start_date` | DATE |  |  | No | Onboarding start date (usually date of joining) | 2026-01-05 |
| `onboarding_completion_date` | DATE |  |  | Yes | Date onboarding was completed | 2026-01-19 |
| `modules_assigned` | INTEGER |  |  | No | Number of onboarding modules assigned | 12 |
| `modules_completed` | INTEGER |  |  | No | Number of onboarding modules completed | 12 |
| `buddy_employee_id` | TEXT |  | `employees.employee_id` | Yes | Assigned onboarding buddy | EMP00045 |

### `employee_satisfaction`

Satisfaction scores specific to L&D offerings (distinct from general engagement).

**Grain:** One row per employee per L&D satisfaction survey.  
**Identifier format:** `ESF` + 5-digit zero-padded number (e.g. `ESF00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `satisfaction_id` | TEXT | Yes |  | No | Unique identifier | ESF00001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `survey_date` | DATE |  |  | No | Date of survey | 2026-01-25 |
| `ld_satisfaction_score` | FLOAT |  |  | No | Satisfaction with L&D offerings (0-100) | 81 |
| `career_growth_satisfaction_score` | FLOAT |  |  | No | Satisfaction with career growth support (0-100) | 74 |

### `work_life_indicators`

Work-life balance indicators derived from attendance/leave/overtime patterns.

**Grain:** One row per employee per month.  
**Identifier format:** `WLI` + 6-digit zero-padded number (e.g. `WLI000000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `indicator_id` | TEXT | Yes |  | No | Unique identifier | WLI000001 |
| `employee_id` | TEXT |  | `employees.employee_id` | No | Employee | EMP00001 |
| `reporting_month` | DATE |  |  | No | First day of reporting month | 2026-01-01 |
| `average_weekly_hours` | FLOAT |  |  | No | Average hours worked per week | 46.5 |
| `leave_days_taken` | INTEGER |  |  | No | Leave days taken in the month | 1 |
| `burnout_risk_flag` | BOOLEAN |  |  | No | Flag derived from hours/leave patterns | False |

## I. Workforce Planning

### `workforce_planning`

Headcount plans per department per year.

**Grain:** One row per department per planning year.  
**Identifier format:** `WFP` + 3-digit zero-padded number (e.g. `WFP000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `plan_id` | TEXT | Yes |  | No | Unique identifier | WFP012 |
| `department_id` | TEXT |  | `departments.department_id` | No | Department | DEP004 |
| `planning_year` | INTEGER |  |  | No | Planning year | 2026 |
| `planned_headcount` | INTEGER |  |  | No | Planned year-end headcount | 85 |
| `actual_headcount` | INTEGER |  |  | Yes | Actual year-end headcount (if year closed) | 82 |
| `variance` | INTEGER |  |  | Yes | Actual minus planned headcount | -3 |

### `hiring_pipeline`

Active and historical hiring requisitions.

**Grain:** One row per hiring requisition.  
**Identifier format:** `HPL` + 5-digit zero-padded number (e.g. `HPL00000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `requisition_id` | TEXT | Yes |  | No | Unique identifier | HPL00001 |
| `department_id` | TEXT |  | `departments.department_id` | No | Hiring department | DEP004 |
| `role_id` | TEXT |  | `job_roles.role_id` | No | Role being hired for | ROLE012 |
| `opened_date` | DATE |  |  | No | Date requisition was opened | 2026-01-05 |
| `closed_date` | DATE |  |  | Yes | Date requisition was closed/filled | 2026-02-20 |
| `status` | CATEGORY |  |  | No | Open, In Progress, Filled, On Hold, Cancelled | Filled |
| `hired_employee_id` | TEXT |  | `employees.employee_id` | Yes | Employee hired against this requisition | EMP00210 |

### `future_skill_demand`

Forecasted future demand for specific skills across the company.

**Grain:** One row per skill per forecast period.  
**Identifier format:** `FSD` + 3-digit zero-padded number (e.g. `FSD000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `demand_id` | TEXT | Yes |  | No | Unique identifier | FSD018 |
| `skill_id` | TEXT |  | `skills_master.skill_id` | No | Skill forecasted | SKL045 |
| `forecast_year` | INTEGER |  |  | No | Forecast year | 2027 |
| `projected_demand_headcount` | INTEGER |  |  | No | Projected number of employees needing this skill | 60 |
| `current_supply_headcount` | INTEGER |  |  | No | Current number of employees with this skill | 38 |
| `priority_level` | CATEGORY |  |  | No | Low, Medium, High, Critical | Critical |

### `project_skill_demand`

Skill requirements forecasted at the project/pipeline level.

**Grain:** One row per project-skill demand line.  
**Identifier format:** `PSD` + 3-digit zero-padded number (e.g. `PSD000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `project_demand_id` | TEXT | Yes |  | No | Unique identifier | PSD027 |
| `project_id` | TEXT |  | `project_master.project_id` | Yes | Related project (if a confirmed project) | PRJ0045 |
| `skill_id` | TEXT |  | `skills_master.skill_id` | No | Skill required | SKL045 |
| `required_headcount` | INTEGER |  |  | No | Number of resources with this skill required | 4 |
| `required_by_date` | DATE |  |  | No | Date resources are required by | 2026-03-01 |

### `organisational_goals`

Top-level organisational OKRs/goals that L&D and workforce plans are linked to.

**Grain:** One row per organisational goal per year.  
**Identifier format:** `ORG` + 3-digit zero-padded number (e.g. `ORG000`)

| Column | Type | PK | FK | Nullable | Description | Example |
|---|---|---|---|---|---|---|
| `goal_id` | TEXT | Yes |  | No | Unique identifier | ORG009 |
| `goal_year` | INTEGER |  |  | No | Year the goal applies to | 2026 |
| `goal_title` | TEXT |  |  | No | Title of the organisational goal | Scale Agentic AI Delivery Capability |
| `goal_category` | CATEGORY |  |  | No | Growth, Capability Building, Efficiency, Client Satisfaction, Innovation | Capability Building |
| `owner_department_id` | TEXT |  | `departments.department_id` | No | Owning department | DEP004 |
| `target_metric` | TEXT |  |  | No | Metric used to track the goal | % employees certified in Agentic AI |
| `target_value` | FLOAT |  |  | Yes | Target value for the metric | 60 |

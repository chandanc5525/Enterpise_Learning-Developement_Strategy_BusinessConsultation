-- =====================================================================
-- Enterprise L&D Data Repository
-- SQLite schema for the L&D Intelligence Platform
-- =====================================================================

PRAGMA foreign_keys = ON;

-- Domain: A. Workforce Management
-- Master record of every person who has ever been employed by the client.
DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
    employee_id TEXT NOT NULL,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    gender TEXT NOT NULL,
    date_of_birth TEXT NOT NULL,
    email TEXT NOT NULL,
    department_id TEXT NOT NULL,
    role_id TEXT NOT NULL,
    location_id TEXT NOT NULL,
    manager_employee_id TEXT,
    date_of_joining TEXT NOT NULL,
    employment_status TEXT NOT NULL,
    employment_type TEXT NOT NULL,
    gross_annual_salary_inr REAL NOT NULL,
    highest_qualification TEXT NOT NULL,
    created_at TEXT NOT NULL,
    PRIMARY KEY (employee_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (role_id) REFERENCES job_roles(role_id),
    FOREIGN KEY (location_id) REFERENCES locations(location_id),
    FOREIGN KEY (manager_employee_id) REFERENCES employees(employee_id)
);

-- Domain: A. Workforce Management
-- Organizational departments within the client.
DROP TABLE IF EXISTS departments;
CREATE TABLE departments (
    department_id TEXT NOT NULL,
    department_name TEXT NOT NULL,
    division TEXT NOT NULL,
    department_head_employee_id TEXT,
    location_id TEXT NOT NULL,
    date_established TEXT NOT NULL,
    annual_budget_inr REAL,
    is_active INTEGER NOT NULL,
    PRIMARY KEY (department_id),
    FOREIGN KEY (department_head_employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (location_id) REFERENCES locations(location_id)
);

-- Domain: A. Workforce Management
-- Catalogue of job roles / titles used across the client.
DROP TABLE IF EXISTS job_roles;
CREATE TABLE job_roles (
    role_id TEXT NOT NULL,
    role_title TEXT NOT NULL,
    department_id TEXT NOT NULL,
    job_level TEXT NOT NULL,
    role_family TEXT NOT NULL,
    min_salary_inr REAL NOT NULL,
    max_salary_inr REAL NOT NULL,
    date_introduced TEXT NOT NULL,
    PRIMARY KEY (role_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Domain: A. Workforce Management
-- Office locations operated by the client.
DROP TABLE IF EXISTS locations;
CREATE TABLE locations (
    location_id TEXT NOT NULL,
    city TEXT NOT NULL,
    state TEXT NOT NULL,
    country TEXT NOT NULL,
    office_type TEXT NOT NULL,
    date_opened TEXT NOT NULL,
    seating_capacity INTEGER,
    PRIMARY KEY (location_id)
);

-- Domain: A. Workforce Management
-- Historical log of role, department, location and status changes per employee.
DROP TABLE IF EXISTS employment_history;
CREATE TABLE employment_history (
    employment_history_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    event_type TEXT NOT NULL,
    effective_date TEXT NOT NULL,
    previous_role_id TEXT,
    new_role_id TEXT,
    previous_department_id TEXT,
    new_department_id TEXT,
    approved_by_employee_id TEXT,
    remarks TEXT,
    PRIMARY KEY (employment_history_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (previous_role_id) REFERENCES job_roles(role_id),
    FOREIGN KEY (new_role_id) REFERENCES job_roles(role_id),
    FOREIGN KEY (previous_department_id) REFERENCES departments(department_id),
    FOREIGN KEY (new_department_id) REFERENCES departments(department_id),
    FOREIGN KEY (approved_by_employee_id) REFERENCES employees(employee_id)
);

-- Domain: A. Workforce Management
-- Annual compensation records including revisions per employee.
DROP TABLE IF EXISTS compensation;
CREATE TABLE compensation (
    compensation_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    effective_date TEXT NOT NULL,
    base_salary_inr REAL NOT NULL,
    variable_pay_inr REAL,
    revision_type TEXT NOT NULL,
    increment_percent REAL,
    currency TEXT NOT NULL,
    PRIMARY KEY (compensation_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Domain: A. Workforce Management
-- Exit records for employees who have left the client.
DROP TABLE IF EXISTS employee_exit;
CREATE TABLE employee_exit (
    exit_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    last_working_date TEXT NOT NULL,
    exit_type TEXT NOT NULL,
    exit_reason TEXT NOT NULL,
    exit_interview_conducted INTEGER NOT NULL,
    rehire_eligible INTEGER NOT NULL,
    tenure_months INTEGER NOT NULL,
    PRIMARY KEY (exit_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Domain: B. Skills and Competency Management
-- Master catalogue of all skills tracked across the client.
DROP TABLE IF EXISTS skills_master;
CREATE TABLE skills_master (
    skill_id TEXT NOT NULL,
    skill_name TEXT NOT NULL,
    skill_category TEXT NOT NULL,
    skill_domain TEXT NOT NULL,
    proficiency_scale TEXT NOT NULL,
    date_added TEXT NOT NULL,
    is_emerging_skill INTEGER NOT NULL,
    PRIMARY KEY (skill_id)
);

-- Domain: B. Skills and Competency Management
-- Skills held by each employee with current proficiency.
DROP TABLE IF EXISTS employee_skills;
CREATE TABLE employee_skills (
    employee_skill_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    skill_id TEXT NOT NULL,
    proficiency_level INTEGER NOT NULL,
    acquired_date TEXT NOT NULL,
    last_assessed_date TEXT,
    source TEXT NOT NULL,
    PRIMARY KEY (employee_skill_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (skill_id) REFERENCES skills_master(skill_id)
);

-- Domain: B. Skills and Competency Management
-- Required skills and target proficiency per job role.
DROP TABLE IF EXISTS role_skill_requirements;
CREATE TABLE role_skill_requirements (
    role_skill_id TEXT NOT NULL,
    role_id TEXT NOT NULL,
    skill_id TEXT NOT NULL,
    required_proficiency_level INTEGER NOT NULL,
    is_mandatory INTEGER NOT NULL,
    effective_date TEXT NOT NULL,
    PRIMARY KEY (role_skill_id),
    FOREIGN KEY (role_id) REFERENCES job_roles(role_id),
    FOREIGN KEY (skill_id) REFERENCES skills_master(skill_id)
);

-- Domain: B. Skills and Competency Management
-- Point-in-time formal skill assessment events.
DROP TABLE IF EXISTS skill_assessments;
CREATE TABLE skill_assessments (
    assessment_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    skill_id TEXT NOT NULL,
    assessment_date TEXT NOT NULL,
    assessment_type TEXT NOT NULL,
    score REAL NOT NULL,
    resulting_proficiency_level INTEGER NOT NULL,
    assessor_employee_id TEXT,
    PRIMARY KEY (assessment_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (skill_id) REFERENCES skills_master(skill_id),
    FOREIGN KEY (assessor_employee_id) REFERENCES employees(employee_id)
);

-- Domain: B. Skills and Competency Management
-- Computed gap between an employee's current and required proficiency per role-skill.
DROP TABLE IF EXISTS skill_gap_analysis;
CREATE TABLE skill_gap_analysis (
    gap_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    skill_id TEXT NOT NULL,
    snapshot_date TEXT NOT NULL,
    current_proficiency_level INTEGER NOT NULL,
    required_proficiency_level INTEGER NOT NULL,
    gap_score INTEGER NOT NULL,
    recommended_training_program_id TEXT,
    PRIMARY KEY (gap_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (skill_id) REFERENCES skills_master(skill_id),
    FOREIGN KEY (recommended_training_program_id) REFERENCES training_programs(program_id)
);

-- Domain: B. Skills and Competency Management
-- Technology stack / tools in use at the client, mapped to skill domains.
DROP TABLE IF EXISTS technology_stack;
CREATE TABLE technology_stack (
    technology_id TEXT NOT NULL,
    technology_name TEXT NOT NULL,
    category TEXT NOT NULL,
    related_skill_id TEXT,
    adoption_date TEXT NOT NULL,
    is_strategic INTEGER NOT NULL,
    PRIMARY KEY (technology_id),
    FOREIGN KEY (related_skill_id) REFERENCES skills_master(skill_id)
);

-- Domain: B. Skills and Competency Management
-- Hands-on experience employees have with specific technologies.
DROP TABLE IF EXISTS employee_technology_experience;
CREATE TABLE employee_technology_experience (
    exp_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    technology_id TEXT NOT NULL,
    experience_months INTEGER NOT NULL,
    proficiency_level INTEGER NOT NULL,
    last_used_date TEXT,
    PRIMARY KEY (exp_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (technology_id) REFERENCES technology_stack(technology_id)
);

-- Domain: C. Learning and Training Management
-- Catalogue of structured training programs offered at the client.
DROP TABLE IF EXISTS training_programs;
CREATE TABLE training_programs (
    program_id TEXT NOT NULL,
    program_name TEXT NOT NULL,
    program_category TEXT NOT NULL,
    delivery_mode TEXT NOT NULL,
    duration_hours REAL NOT NULL,
    target_skill_id TEXT,
    launch_date TEXT NOT NULL,
    is_mandatory INTEGER NOT NULL,
    program_cost_inr REAL,
    PRIMARY KEY (program_id),
    FOREIGN KEY (target_skill_id) REFERENCES skills_master(skill_id)
);

-- Domain: C. Learning and Training Management
-- Scheduled instances (batches) of a training program.
DROP TABLE IF EXISTS training_sessions;
CREATE TABLE training_sessions (
    session_id TEXT NOT NULL,
    program_id TEXT NOT NULL,
    trainer_id TEXT NOT NULL,
    start_date TEXT NOT NULL,
    end_date TEXT NOT NULL,
    location_id TEXT,
    max_capacity INTEGER NOT NULL,
    status TEXT NOT NULL,
    PRIMARY KEY (session_id),
    FOREIGN KEY (program_id) REFERENCES training_programs(program_id),
    FOREIGN KEY (trainer_id) REFERENCES trainer_master(trainer_id),
    FOREIGN KEY (location_id) REFERENCES locations(location_id)
);

-- Domain: C. Learning and Training Management
-- Employee enrolments into training sessions.
DROP TABLE IF EXISTS training_enrolment;
CREATE TABLE training_enrolment (
    enrolment_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    session_id TEXT NOT NULL,
    enrolment_date TEXT NOT NULL,
    enrolment_source TEXT NOT NULL,
    status TEXT NOT NULL,
    PRIMARY KEY (enrolment_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (session_id) REFERENCES training_sessions(session_id)
);

-- Domain: C. Learning and Training Management
-- Day-wise attendance records for training sessions.
DROP TABLE IF EXISTS training_attendance;
CREATE TABLE training_attendance (
    attendance_id TEXT NOT NULL,
    enrolment_id TEXT NOT NULL,
    session_date TEXT NOT NULL,
    attendance_status TEXT NOT NULL,
    hours_attended REAL NOT NULL,
    PRIMARY KEY (attendance_id),
    FOREIGN KEY (enrolment_id) REFERENCES training_enrolment(enrolment_id)
);

-- Domain: C. Learning and Training Management
-- Internal and external trainers who deliver sessions.
DROP TABLE IF EXISTS trainer_master;
CREATE TABLE trainer_master (
    trainer_id TEXT NOT NULL,
    trainer_name TEXT NOT NULL,
    trainer_type TEXT NOT NULL,
    employee_id TEXT,
    vendor_id TEXT,
    primary_expertise_domain TEXT NOT NULL,
    years_of_experience INTEGER NOT NULL,
    standard_day_rate_inr REAL,
    PRIMARY KEY (trainer_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (vendor_id) REFERENCES vendor_master(vendor_id)
);

-- Domain: C. Learning and Training Management
-- Planned annual/quarterly training calendar entries.
DROP TABLE IF EXISTS training_calendar;
CREATE TABLE training_calendar (
    calendar_id TEXT NOT NULL,
    program_id TEXT NOT NULL,
    planned_quarter TEXT NOT NULL,
    planned_batches INTEGER NOT NULL,
    target_department_id TEXT,
    owner_employee_id TEXT NOT NULL,
    PRIMARY KEY (calendar_id),
    FOREIGN KEY (program_id) REFERENCES training_programs(program_id),
    FOREIGN KEY (target_department_id) REFERENCES departments(department_id),
    FOREIGN KEY (owner_employee_id) REFERENCES employees(employee_id)
);

-- Domain: C. Learning and Training Management
-- Post-session feedback submitted by participants.
DROP TABLE IF EXISTS training_feedback;
CREATE TABLE training_feedback (
    feedback_id TEXT NOT NULL,
    enrolment_id TEXT NOT NULL,
    feedback_date TEXT NOT NULL,
    trainer_rating INTEGER NOT NULL,
    content_rating INTEGER NOT NULL,
    overall_rating INTEGER NOT NULL,
    would_recommend INTEGER NOT NULL,
    comments TEXT,
    PRIMARY KEY (feedback_id),
    FOREIGN KEY (enrolment_id) REFERENCES training_enrolment(enrolment_id)
);

-- Domain: D. Learning Management System
-- Self-paced e-learning courses available in the LMS.
DROP TABLE IF EXISTS courses;
CREATE TABLE courses (
    course_id TEXT NOT NULL,
    course_title TEXT NOT NULL,
    course_category TEXT NOT NULL,
    related_skill_id TEXT,
    duration_minutes INTEGER NOT NULL,
    difficulty_level TEXT NOT NULL,
    publish_date TEXT NOT NULL,
    is_mandatory INTEGER NOT NULL,
    PRIMARY KEY (course_id),
    FOREIGN KEY (related_skill_id) REFERENCES skills_master(skill_id)
);

-- Domain: D. Learning Management System
-- Granular LMS interaction log (logins, module views, time spent).
DROP TABLE IF EXISTS learning_activity;
CREATE TABLE learning_activity (
    activity_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    course_id TEXT NOT NULL,
    activity_date TEXT NOT NULL,
    activity_type TEXT NOT NULL,
    time_spent_minutes REAL NOT NULL,
    PRIMARY KEY (activity_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Domain: D. Learning Management System
-- Completion status and scores for LMS courses per employee.
DROP TABLE IF EXISTS course_completion;
CREATE TABLE course_completion (
    completion_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    course_id TEXT NOT NULL,
    enrolment_date TEXT NOT NULL,
    completion_date TEXT,
    status TEXT NOT NULL,
    final_score REAL,
    certificate_issued INTEGER NOT NULL,
    PRIMARY KEY (completion_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Domain: D. Learning Management System
-- Individual content modules that make up a course.
DROP TABLE IF EXISTS learning_content;
CREATE TABLE learning_content (
    content_id TEXT NOT NULL,
    course_id TEXT NOT NULL,
    content_title TEXT NOT NULL,
    content_type TEXT NOT NULL,
    sequence_number INTEGER NOT NULL,
    duration_minutes INTEGER NOT NULL,
    PRIMARY KEY (content_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Domain: D. Learning Management System
-- Quiz / assessment attempt results within LMS courses.
DROP TABLE IF EXISTS assessment_results;
CREATE TABLE assessment_results (
    result_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    course_id TEXT NOT NULL,
    attempt_number INTEGER NOT NULL,
    attempt_date TEXT NOT NULL,
    score REAL NOT NULL,
    passed INTEGER NOT NULL,
    PRIMARY KEY (result_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Domain: D. Learning Management System
-- Follow-up knowledge-retention check results, typically 60-90 days after training.
DROP TABLE IF EXISTS knowledge_retention;
CREATE TABLE knowledge_retention (
    retention_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    course_id TEXT,
    program_id TEXT,
    check_date TEXT NOT NULL,
    days_since_training INTEGER NOT NULL,
    retention_score REAL NOT NULL,
    PRIMARY KEY (retention_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    FOREIGN KEY (program_id) REFERENCES training_programs(program_id)
);

-- Domain: E. Employee Development
-- Individual development plans (IDPs) agreed between employee and manager.
DROP TABLE IF EXISTS development_plans;
CREATE TABLE development_plans (
    plan_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    plan_year INTEGER NOT NULL,
    focus_area TEXT NOT NULL,
    target_role_id TEXT,
    created_date TEXT NOT NULL,
    status TEXT NOT NULL,
    manager_employee_id TEXT NOT NULL,
    PRIMARY KEY (plan_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (target_role_id) REFERENCES job_roles(role_id),
    FOREIGN KEY (manager_employee_id) REFERENCES employees(employee_id)
);

-- Domain: E. Employee Development
-- One-on-one coaching sessions linked to development plans.
DROP TABLE IF EXISTS coaching_sessions;
CREATE TABLE coaching_sessions (
    coaching_id TEXT NOT NULL,
    plan_id TEXT,
    employee_id TEXT NOT NULL,
    coach_employee_id TEXT,
    session_date TEXT NOT NULL,
    topic TEXT NOT NULL,
    duration_minutes INTEGER NOT NULL,
    PRIMARY KEY (coaching_id),
    FOREIGN KEY (plan_id) REFERENCES development_plans(plan_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (coach_employee_id) REFERENCES employees(employee_id)
);

-- Domain: E. Employee Development
-- Formal mentor-mentee pairings and their status.
DROP TABLE IF EXISTS mentoring_records;
CREATE TABLE mentoring_records (
    mentoring_id TEXT NOT NULL,
    mentee_employee_id TEXT NOT NULL,
    mentor_employee_id TEXT NOT NULL,
    start_date TEXT NOT NULL,
    end_date TEXT,
    program_type TEXT NOT NULL,
    status TEXT NOT NULL,
    PRIMARY KEY (mentoring_id),
    FOREIGN KEY (mentee_employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (mentor_employee_id) REFERENCES employees(employee_id)
);

-- Domain: E. Employee Development
-- Tracked career milestones and aspirations per employee.
DROP TABLE IF EXISTS career_progression;
CREATE TABLE career_progression (
    progression_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    current_role_id TEXT NOT NULL,
    aspired_role_id TEXT,
    readiness_level TEXT NOT NULL,
    last_reviewed_date TEXT NOT NULL,
    PRIMARY KEY (progression_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (current_role_id) REFERENCES job_roles(role_id),
    FOREIGN KEY (aspired_role_id) REFERENCES job_roles(role_id)
);

-- Domain: E. Employee Development
-- Leadership potential / competency assessments for high-potential employees.
DROP TABLE IF EXISTS leadership_assessments;
CREATE TABLE leadership_assessments (
    assessment_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    assessment_date TEXT NOT NULL,
    assessment_tool TEXT NOT NULL,
    overall_score REAL NOT NULL,
    potential_rating TEXT NOT NULL,
    PRIMARY KEY (assessment_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Domain: E. Employee Development
-- Succession candidates identified for critical roles.
DROP TABLE IF EXISTS succession_planning;
CREATE TABLE succession_planning (
    succession_id TEXT NOT NULL,
    critical_role_id TEXT NOT NULL,
    incumbent_employee_id TEXT,
    candidate_employee_id TEXT NOT NULL,
    readiness_level TEXT NOT NULL,
    review_date TEXT NOT NULL,
    PRIMARY KEY (succession_id),
    FOREIGN KEY (critical_role_id) REFERENCES job_roles(role_id),
    FOREIGN KEY (incumbent_employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (candidate_employee_id) REFERENCES employees(employee_id)
);

-- Domain: F. Training Finance and Certification
-- Annual department-wise training budget allocation.
DROP TABLE IF EXISTS training_budget;
CREATE TABLE training_budget (
    budget_id TEXT NOT NULL,
    department_id TEXT NOT NULL,
    fiscal_year INTEGER NOT NULL,
    allocated_budget_inr REAL NOT NULL,
    approved_by_employee_id TEXT,
    approval_date TEXT NOT NULL,
    PRIMARY KEY (budget_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (approved_by_employee_id) REFERENCES employees(employee_id)
);

-- Domain: F. Training Finance and Certification
-- Actual training expenses incurred against the budget.
DROP TABLE IF EXISTS training_expenses;
CREATE TABLE training_expenses (
    expense_id TEXT NOT NULL,
    budget_id TEXT NOT NULL,
    session_id TEXT,
    vendor_id TEXT,
    expense_date TEXT NOT NULL,
    expense_category TEXT NOT NULL,
    amount_inr REAL NOT NULL,
    PRIMARY KEY (expense_id),
    FOREIGN KEY (budget_id) REFERENCES training_budget(budget_id),
    FOREIGN KEY (session_id) REFERENCES training_sessions(session_id),
    FOREIGN KEY (vendor_id) REFERENCES vendor_master(vendor_id)
);

-- Domain: F. Training Finance and Certification
-- External training vendors and partners.
DROP TABLE IF EXISTS vendor_master;
CREATE TABLE vendor_master (
    vendor_id TEXT NOT NULL,
    vendor_name TEXT NOT NULL,
    vendor_category TEXT NOT NULL,
    contract_start_date TEXT NOT NULL,
    contract_end_date TEXT,
    is_active INTEGER NOT NULL,
    PRIMARY KEY (vendor_id)
);

-- Domain: F. Training Finance and Certification
-- Periodic performance scorecards for vendors.
DROP TABLE IF EXISTS vendor_performance;
CREATE TABLE vendor_performance (
    performance_id TEXT NOT NULL,
    vendor_id TEXT NOT NULL,
    review_period TEXT NOT NULL,
    quality_score REAL NOT NULL,
    timeliness_score REAL NOT NULL,
    overall_rating TEXT NOT NULL,
    PRIMARY KEY (performance_id),
    FOREIGN KEY (vendor_id) REFERENCES vendor_master(vendor_id)
);

-- Domain: F. Training Finance and Certification
-- Professional certifications earned by employees.
DROP TABLE IF EXISTS certification_tracking;
CREATE TABLE certification_tracking (
    certification_record_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    certification_name TEXT NOT NULL,
    issuing_body TEXT NOT NULL,
    issue_date TEXT NOT NULL,
    expiry_date TEXT,
    status TEXT NOT NULL,
    PRIMARY KEY (certification_record_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Domain: F. Training Finance and Certification
-- Costs reimbursed or paid for employee certifications.
DROP TABLE IF EXISTS certification_costs;
CREATE TABLE certification_costs (
    cost_id TEXT NOT NULL,
    certification_record_id TEXT NOT NULL,
    exam_fee_inr REAL NOT NULL,
    prep_material_cost_inr REAL,
    reimbursed_by_company INTEGER NOT NULL,
    reimbursement_date TEXT,
    PRIMARY KEY (cost_id),
    FOREIGN KEY (certification_record_id) REFERENCES certification_tracking(certification_record_id)
);

-- Domain: G. Employee Performance and Business Outcomes
-- Periodic performance review ratings per employee.
DROP TABLE IF EXISTS employee_performance;
CREATE TABLE employee_performance (
    performance_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    review_cycle TEXT NOT NULL,
    review_date TEXT NOT NULL,
    overall_rating TEXT NOT NULL,
    goal_achievement_percent REAL NOT NULL,
    reviewer_employee_id TEXT NOT NULL,
    PRIMARY KEY (performance_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (reviewer_employee_id) REFERENCES employees(employee_id)
);

-- Domain: G. Employee Performance and Business Outcomes
-- Client and internal projects delivered by the client.
DROP TABLE IF EXISTS project_master;
CREATE TABLE project_master (
    project_id TEXT NOT NULL,
    project_name TEXT NOT NULL,
    department_id TEXT NOT NULL,
    project_type TEXT NOT NULL,
    start_date TEXT NOT NULL,
    end_date TEXT,
    status TEXT NOT NULL,
    project_manager_employee_id TEXT NOT NULL,
    PRIMARY KEY (project_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (project_manager_employee_id) REFERENCES employees(employee_id)
);

-- Domain: G. Employee Performance and Business Outcomes
-- Employee allocation (staffing) to projects.
DROP TABLE IF EXISTS project_allocation;
CREATE TABLE project_allocation (
    allocation_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    project_id TEXT NOT NULL,
    allocation_percent REAL NOT NULL,
    start_date TEXT NOT NULL,
    end_date TEXT,
    role_on_project TEXT NOT NULL,
    PRIMARY KEY (allocation_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (project_id) REFERENCES project_master(project_id)
);

-- Domain: G. Employee Performance and Business Outcomes
-- Delivery performance metrics per project.
DROP TABLE IF EXISTS project_performance;
CREATE TABLE project_performance (
    project_performance_id TEXT NOT NULL,
    project_id TEXT NOT NULL,
    snapshot_date TEXT NOT NULL,
    on_time_delivery INTEGER,
    budget_variance_percent REAL,
    client_satisfaction_score REAL,
    PRIMARY KEY (project_performance_id),
    FOREIGN KEY (project_id) REFERENCES project_master(project_id)
);

-- Domain: G. Employee Performance and Business Outcomes
-- Monthly productivity metrics per employee.
DROP TABLE IF EXISTS employee_productivity;
CREATE TABLE employee_productivity (
    productivity_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    reporting_month TEXT NOT NULL,
    billable_hours REAL NOT NULL,
    utilization_percent REAL NOT NULL,
    output_quality_score REAL,
    PRIMARY KEY (productivity_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Domain: G. Employee Performance and Business Outcomes
-- Innovation contribution metrics (patents, publications, internal tools).
DROP TABLE IF EXISTS innovation_metrics;
CREATE TABLE innovation_metrics (
    innovation_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    contribution_type TEXT NOT NULL,
    contribution_date TEXT NOT NULL,
    title TEXT NOT NULL,
    impact_level TEXT NOT NULL,
    PRIMARY KEY (innovation_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Domain: G. Employee Performance and Business Outcomes
-- Quantified business impact linked to training/skill development investments.
DROP TABLE IF EXISTS business_impact;
CREATE TABLE business_impact (
    impact_id TEXT NOT NULL,
    department_id TEXT NOT NULL,
    program_id TEXT,
    measurement_period TEXT NOT NULL,
    impact_metric TEXT NOT NULL,
    impact_value_inr REAL,
    impact_percent REAL,
    PRIMARY KEY (impact_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (program_id) REFERENCES training_programs(program_id)
);

-- Domain: H. Engagement and Compliance
-- Periodic engagement survey scores per employee.
DROP TABLE IF EXISTS employee_engagement;
CREATE TABLE employee_engagement (
    engagement_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    survey_cycle TEXT NOT NULL,
    survey_date TEXT NOT NULL,
    engagement_score REAL NOT NULL,
    enps_score INTEGER,
    PRIMARY KEY (engagement_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Domain: H. Engagement and Compliance
-- Behavioural / culture-fit assessment results.
DROP TABLE IF EXISTS behavioural_assessment;
CREATE TABLE behavioural_assessment (
    behavioural_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    assessment_date TEXT NOT NULL,
    collaboration_score REAL NOT NULL,
    integrity_score REAL NOT NULL,
    adaptability_score REAL NOT NULL,
    PRIMARY KEY (behavioural_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Domain: H. Engagement and Compliance
-- Mandatory compliance training completion (POSH, data privacy, information security, etc.).
DROP TABLE IF EXISTS compliance_training;
CREATE TABLE compliance_training (
    compliance_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    compliance_module TEXT NOT NULL,
    cycle_year INTEGER NOT NULL,
    due_date TEXT NOT NULL,
    completion_date TEXT,
    status TEXT NOT NULL,
    PRIMARY KEY (compliance_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Domain: H. Engagement and Compliance
-- New-hire onboarding training completion tracking.
DROP TABLE IF EXISTS onboarding_training;
CREATE TABLE onboarding_training (
    onboarding_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    onboarding_start_date TEXT NOT NULL,
    onboarding_completion_date TEXT,
    modules_assigned INTEGER NOT NULL,
    modules_completed INTEGER NOT NULL,
    buddy_employee_id TEXT,
    PRIMARY KEY (onboarding_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (buddy_employee_id) REFERENCES employees(employee_id)
);

-- Domain: H. Engagement and Compliance
-- Satisfaction scores specific to L&D offerings (distinct from general engagement).
DROP TABLE IF EXISTS employee_satisfaction;
CREATE TABLE employee_satisfaction (
    satisfaction_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    survey_date TEXT NOT NULL,
    ld_satisfaction_score REAL NOT NULL,
    career_growth_satisfaction_score REAL NOT NULL,
    PRIMARY KEY (satisfaction_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Domain: H. Engagement and Compliance
-- Work-life balance indicators derived from attendance/leave/overtime patterns.
DROP TABLE IF EXISTS work_life_indicators;
CREATE TABLE work_life_indicators (
    indicator_id TEXT NOT NULL,
    employee_id TEXT NOT NULL,
    reporting_month TEXT NOT NULL,
    average_weekly_hours REAL NOT NULL,
    leave_days_taken INTEGER NOT NULL,
    burnout_risk_flag INTEGER NOT NULL,
    PRIMARY KEY (indicator_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Domain: I. Workforce Planning
-- Headcount plans per department per year.
DROP TABLE IF EXISTS workforce_planning;
CREATE TABLE workforce_planning (
    plan_id TEXT NOT NULL,
    department_id TEXT NOT NULL,
    planning_year INTEGER NOT NULL,
    planned_headcount INTEGER NOT NULL,
    actual_headcount INTEGER,
    variance INTEGER,
    PRIMARY KEY (plan_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Domain: I. Workforce Planning
-- Active and historical hiring requisitions.
DROP TABLE IF EXISTS hiring_pipeline;
CREATE TABLE hiring_pipeline (
    requisition_id TEXT NOT NULL,
    department_id TEXT NOT NULL,
    role_id TEXT NOT NULL,
    opened_date TEXT NOT NULL,
    closed_date TEXT,
    status TEXT NOT NULL,
    hired_employee_id TEXT,
    PRIMARY KEY (requisition_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (role_id) REFERENCES job_roles(role_id),
    FOREIGN KEY (hired_employee_id) REFERENCES employees(employee_id)
);

-- Domain: I. Workforce Planning
-- Forecasted future demand for specific skills across the company.
DROP TABLE IF EXISTS future_skill_demand;
CREATE TABLE future_skill_demand (
    demand_id TEXT NOT NULL,
    skill_id TEXT NOT NULL,
    forecast_year INTEGER NOT NULL,
    projected_demand_headcount INTEGER NOT NULL,
    current_supply_headcount INTEGER NOT NULL,
    priority_level TEXT NOT NULL,
    PRIMARY KEY (demand_id),
    FOREIGN KEY (skill_id) REFERENCES skills_master(skill_id)
);

-- Domain: I. Workforce Planning
-- Skill requirements forecasted at the project/pipeline level.
DROP TABLE IF EXISTS project_skill_demand;
CREATE TABLE project_skill_demand (
    project_demand_id TEXT NOT NULL,
    project_id TEXT,
    skill_id TEXT NOT NULL,
    required_headcount INTEGER NOT NULL,
    required_by_date TEXT NOT NULL,
    PRIMARY KEY (project_demand_id),
    FOREIGN KEY (project_id) REFERENCES project_master(project_id),
    FOREIGN KEY (skill_id) REFERENCES skills_master(skill_id)
);

-- Domain: I. Workforce Planning
-- Top-level organisational OKRs/goals that L&D and workforce plans are linked to.
DROP TABLE IF EXISTS organisational_goals;
CREATE TABLE organisational_goals (
    goal_id TEXT NOT NULL,
    goal_year INTEGER NOT NULL,
    goal_title TEXT NOT NULL,
    goal_category TEXT NOT NULL,
    owner_department_id TEXT NOT NULL,
    target_metric TEXT NOT NULL,
    target_value REAL,
    PRIMARY KEY (goal_id),
    FOREIGN KEY (owner_department_id) REFERENCES departments(department_id)
);

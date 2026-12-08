# Entity Relationship Diagram

This diagram groups all 57 tables into their 9 business domains for readability; the full foreign-key list is in `DATA_DICTIONARY.md`.

```mermaid
erDiagram
    departments ||--o{ employees : "department"
    job_roles ||--o{ employees : "role"
    locations ||--o{ employees : "location"
    employees ||--o{ employees : "manager_employee"
    employees ||--o{ departments : "department_head_employee"
    locations ||--o{ departments : "location"
    departments ||--o{ job_roles : "department"
    employees ||--o{ employment_history : "employee"
    job_roles ||--o{ employment_history : "previous_role"
    job_roles ||--o{ employment_history : "new_role"
    departments ||--o{ employment_history : "previous_department"
    departments ||--o{ employment_history : "new_department"
    employees ||--o{ employment_history : "approved_by_employee"
    employees ||--o{ compensation : "employee"
    employees ||--o{ employee_exit : "employee"
    employees ||--o{ employee_skills : "employee"
    skills_master ||--o{ employee_skills : "skill"
    job_roles ||--o{ role_skill_requirements : "role"
    skills_master ||--o{ role_skill_requirements : "skill"
    employees ||--o{ skill_assessments : "employee"
    skills_master ||--o{ skill_assessments : "skill"
    employees ||--o{ skill_assessments : "assessor_employee"
    employees ||--o{ skill_gap_analysis : "employee"
    skills_master ||--o{ skill_gap_analysis : "skill"
    training_programs ||--o{ skill_gap_analysis : "recommended_training_program"
    skills_master ||--o{ technology_stack : "related_skill"
    employees ||--o{ employee_technology_experience : "employee"
    technology_stack ||--o{ employee_technology_experience : "technology"
    skills_master ||--o{ training_programs : "target_skill"
    training_programs ||--o{ training_sessions : "program"
    trainer_master ||--o{ training_sessions : "trainer"
    locations ||--o{ training_sessions : "location"
    employees ||--o{ training_enrolment : "employee"
    training_sessions ||--o{ training_enrolment : "session"
    training_enrolment ||--o{ training_attendance : "enrolment"
    employees ||--o{ trainer_master : "employee"
    vendor_master ||--o{ trainer_master : "vendor"
    training_programs ||--o{ training_calendar : "program"
    departments ||--o{ training_calendar : "target_department"
    employees ||--o{ training_calendar : "owner_employee"
    training_enrolment ||--o{ training_feedback : "enrolment"
    skills_master ||--o{ courses : "related_skill"
    employees ||--o{ learning_activity : "employee"
    courses ||--o{ learning_activity : "course"
    employees ||--o{ course_completion : "employee"
    courses ||--o{ course_completion : "course"
    courses ||--o{ learning_content : "course"
    employees ||--o{ assessment_results : "employee"
    courses ||--o{ assessment_results : "course"
    employees ||--o{ knowledge_retention : "employee"
    courses ||--o{ knowledge_retention : "course"
    training_programs ||--o{ knowledge_retention : "program"
    employees ||--o{ development_plans : "employee"
    job_roles ||--o{ development_plans : "target_role"
    employees ||--o{ development_plans : "manager_employee"
    development_plans ||--o{ coaching_sessions : "plan"
    employees ||--o{ coaching_sessions : "employee"
    employees ||--o{ coaching_sessions : "coach_employee"
    employees ||--o{ mentoring_records : "mentee_employee"
    employees ||--o{ mentoring_records : "mentor_employee"
    employees ||--o{ career_progression : "employee"
    job_roles ||--o{ career_progression : "current_role"
    job_roles ||--o{ career_progression : "aspired_role"
    employees ||--o{ leadership_assessments : "employee"
    job_roles ||--o{ succession_planning : "critical_role"
    employees ||--o{ succession_planning : "incumbent_employee"
    employees ||--o{ succession_planning : "candidate_employee"
    departments ||--o{ training_budget : "department"
    employees ||--o{ training_budget : "approved_by_employee"
    training_budget ||--o{ training_expenses : "budget"
    training_sessions ||--o{ training_expenses : "session"
    vendor_master ||--o{ training_expenses : "vendor"
    vendor_master ||--o{ vendor_performance : "vendor"
    employees ||--o{ certification_tracking : "employee"
    certification_tracking ||--o{ certification_costs : "certification_record"
    employees ||--o{ employee_performance : "employee"
    employees ||--o{ employee_performance : "reviewer_employee"
    departments ||--o{ project_master : "department"
    employees ||--o{ project_master : "project_manager_employee"
    employees ||--o{ project_allocation : "employee"
    project_master ||--o{ project_allocation : "project"
    project_master ||--o{ project_performance : "project"
    employees ||--o{ employee_productivity : "employee"
    employees ||--o{ innovation_metrics : "employee"
    departments ||--o{ business_impact : "department"
    training_programs ||--o{ business_impact : "program"
    employees ||--o{ employee_engagement : "employee"
    employees ||--o{ behavioural_assessment : "employee"
    employees ||--o{ compliance_training : "employee"
    employees ||--o{ onboarding_training : "employee"
    employees ||--o{ onboarding_training : "buddy_employee"
    employees ||--o{ employee_satisfaction : "employee"
    employees ||--o{ work_life_indicators : "employee"
    departments ||--o{ workforce_planning : "department"
    departments ||--o{ hiring_pipeline : "department"
    job_roles ||--o{ hiring_pipeline : "role"
    employees ||--o{ hiring_pipeline : "hired_employee"
    skills_master ||--o{ future_skill_demand : "skill"
    project_master ||--o{ project_skill_demand : "project"
    skills_master ||--o{ project_skill_demand : "skill"
    departments ||--o{ organisational_goals : "owner_department"
```

## Domains

### A. Workforce Management

- `employees` -- Master record of every person who has ever been employed by the client.
- `departments` -- Organizational departments within the client.
- `job_roles` -- Catalogue of job roles / titles used across the client.
- `locations` -- Office locations operated by the client.
- `employment_history` -- Historical log of role, department, location and status changes per employee.
- `compensation` -- Annual compensation records including revisions per employee.
- `employee_exit` -- Exit records for employees who have left the client.

### B. Skills and Competency Management

- `skills_master` -- Master catalogue of all skills tracked across the client.
- `employee_skills` -- Skills held by each employee with current proficiency.
- `role_skill_requirements` -- Required skills and target proficiency per job role.
- `skill_assessments` -- Point-in-time formal skill assessment events.
- `skill_gap_analysis` -- Computed gap between an employee's current and required proficiency per role-skill.
- `technology_stack` -- Technology stack / tools in use at the client, mapped to skill domains.
- `employee_technology_experience` -- Hands-on experience employees have with specific technologies.

### C. Learning and Training Management

- `training_programs` -- Catalogue of structured training programs offered at the client.
- `training_sessions` -- Scheduled instances (batches) of a training program.
- `training_enrolment` -- Employee enrolments into training sessions.
- `training_attendance` -- Day-wise attendance records for training sessions.
- `trainer_master` -- Internal and external trainers who deliver sessions.
- `training_calendar` -- Planned annual/quarterly training calendar entries.
- `training_feedback` -- Post-session feedback submitted by participants.

### D. Learning Management System

- `courses` -- Self-paced e-learning courses available in the LMS.
- `learning_activity` -- Granular LMS interaction log (logins, module views, time spent).
- `course_completion` -- Completion status and scores for LMS courses per employee.
- `learning_content` -- Individual content modules that make up a course.
- `assessment_results` -- Quiz / assessment attempt results within LMS courses.
- `knowledge_retention` -- Follow-up knowledge-retention check results, typically 60-90 days after training.

### E. Employee Development

- `development_plans` -- Individual development plans (IDPs) agreed between employee and manager.
- `coaching_sessions` -- One-on-one coaching sessions linked to development plans.
- `mentoring_records` -- Formal mentor-mentee pairings and their status.
- `career_progression` -- Tracked career milestones and aspirations per employee.
- `leadership_assessments` -- Leadership potential / competency assessments for high-potential employees.
- `succession_planning` -- Succession candidates identified for critical roles.

### F. Training Finance and Certification

- `training_budget` -- Annual department-wise training budget allocation.
- `training_expenses` -- Actual training expenses incurred against the budget.
- `vendor_master` -- External training vendors and partners.
- `vendor_performance` -- Periodic performance scorecards for vendors.
- `certification_tracking` -- Professional certifications earned by employees.
- `certification_costs` -- Costs reimbursed or paid for employee certifications.

### G. Employee Performance and Business Outcomes

- `employee_performance` -- Periodic performance review ratings per employee.
- `project_master` -- Client and internal projects delivered by the client.
- `project_allocation` -- Employee allocation (staffing) to projects.
- `project_performance` -- Delivery performance metrics per project.
- `employee_productivity` -- Monthly productivity metrics per employee.
- `innovation_metrics` -- Innovation contribution metrics (patents, publications, internal tools).
- `business_impact` -- Quantified business impact linked to training/skill development investments.

### H. Engagement and Compliance

- `employee_engagement` -- Periodic engagement survey scores per employee.
- `behavioural_assessment` -- Behavioural / culture-fit assessment results.
- `compliance_training` -- Mandatory compliance training completion (POSH, data privacy, information security, etc.).
- `onboarding_training` -- New-hire onboarding training completion tracking.
- `employee_satisfaction` -- Satisfaction scores specific to L&D offerings (distinct from general engagement).
- `work_life_indicators` -- Work-life balance indicators derived from attendance/leave/overtime patterns.

### I. Workforce Planning

- `workforce_planning` -- Headcount plans per department per year.
- `hiring_pipeline` -- Active and historical hiring requisitions.
- `future_skill_demand` -- Forecasted future demand for specific skills across the company.
- `project_skill_demand` -- Skill requirements forecasted at the project/pipeline level.
- `organisational_goals` -- Top-level organisational OKRs/goals that L&D and workforce plans are linked to.

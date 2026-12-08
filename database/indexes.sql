-- =====================================================================
-- Index definitions
-- Indexes every foreign key column plus commonly filtered date/status
-- columns, to keep analytical joins performant at target scale.
-- =====================================================================

CREATE INDEX IF NOT EXISTS idx_employees_department_id ON employees(department_id);
CREATE INDEX IF NOT EXISTS idx_employees_role_id ON employees(role_id);
CREATE INDEX IF NOT EXISTS idx_employees_location_id ON employees(location_id);
CREATE INDEX IF NOT EXISTS idx_employees_manager_employee_id ON employees(manager_employee_id);
CREATE INDEX IF NOT EXISTS idx_employees_employment_status ON employees(employment_status);

CREATE INDEX IF NOT EXISTS idx_departments_department_head_employee_id ON departments(department_head_employee_id);
CREATE INDEX IF NOT EXISTS idx_departments_location_id ON departments(location_id);

CREATE INDEX IF NOT EXISTS idx_job_roles_department_id ON job_roles(department_id);


CREATE INDEX IF NOT EXISTS idx_employment_history_employee_id ON employment_history(employee_id);
CREATE INDEX IF NOT EXISTS idx_employment_history_previous_role_id ON employment_history(previous_role_id);
CREATE INDEX IF NOT EXISTS idx_employment_history_new_role_id ON employment_history(new_role_id);
CREATE INDEX IF NOT EXISTS idx_employment_history_previous_department_id ON employment_history(previous_department_id);
CREATE INDEX IF NOT EXISTS idx_employment_history_new_department_id ON employment_history(new_department_id);
CREATE INDEX IF NOT EXISTS idx_employment_history_approved_by_employee_id ON employment_history(approved_by_employee_id);

CREATE INDEX IF NOT EXISTS idx_compensation_employee_id ON compensation(employee_id);

CREATE INDEX IF NOT EXISTS idx_employee_exit_employee_id ON employee_exit(employee_id);


CREATE INDEX IF NOT EXISTS idx_employee_skills_employee_id ON employee_skills(employee_id);
CREATE INDEX IF NOT EXISTS idx_employee_skills_skill_id ON employee_skills(skill_id);

CREATE INDEX IF NOT EXISTS idx_role_skill_requirements_role_id ON role_skill_requirements(role_id);
CREATE INDEX IF NOT EXISTS idx_role_skill_requirements_skill_id ON role_skill_requirements(skill_id);

CREATE INDEX IF NOT EXISTS idx_skill_assessments_employee_id ON skill_assessments(employee_id);
CREATE INDEX IF NOT EXISTS idx_skill_assessments_skill_id ON skill_assessments(skill_id);
CREATE INDEX IF NOT EXISTS idx_skill_assessments_assessor_employee_id ON skill_assessments(assessor_employee_id);

CREATE INDEX IF NOT EXISTS idx_skill_gap_analysis_employee_id ON skill_gap_analysis(employee_id);
CREATE INDEX IF NOT EXISTS idx_skill_gap_analysis_skill_id ON skill_gap_analysis(skill_id);
CREATE INDEX IF NOT EXISTS idx_skill_gap_analysis_recommended_training_program_id ON skill_gap_analysis(recommended_training_program_id);

CREATE INDEX IF NOT EXISTS idx_technology_stack_related_skill_id ON technology_stack(related_skill_id);

CREATE INDEX IF NOT EXISTS idx_employee_technology_experience_employee_id ON employee_technology_experience(employee_id);
CREATE INDEX IF NOT EXISTS idx_employee_technology_experience_technology_id ON employee_technology_experience(technology_id);

CREATE INDEX IF NOT EXISTS idx_training_programs_target_skill_id ON training_programs(target_skill_id);

CREATE INDEX IF NOT EXISTS idx_training_sessions_program_id ON training_sessions(program_id);
CREATE INDEX IF NOT EXISTS idx_training_sessions_trainer_id ON training_sessions(trainer_id);
CREATE INDEX IF NOT EXISTS idx_training_sessions_location_id ON training_sessions(location_id);
CREATE INDEX IF NOT EXISTS idx_training_sessions_status ON training_sessions(status);

CREATE INDEX IF NOT EXISTS idx_training_enrolment_employee_id ON training_enrolment(employee_id);
CREATE INDEX IF NOT EXISTS idx_training_enrolment_session_id ON training_enrolment(session_id);
CREATE INDEX IF NOT EXISTS idx_training_enrolment_status ON training_enrolment(status);

CREATE INDEX IF NOT EXISTS idx_training_attendance_enrolment_id ON training_attendance(enrolment_id);

CREATE INDEX IF NOT EXISTS idx_trainer_master_employee_id ON trainer_master(employee_id);
CREATE INDEX IF NOT EXISTS idx_trainer_master_vendor_id ON trainer_master(vendor_id);

CREATE INDEX IF NOT EXISTS idx_training_calendar_program_id ON training_calendar(program_id);
CREATE INDEX IF NOT EXISTS idx_training_calendar_target_department_id ON training_calendar(target_department_id);
CREATE INDEX IF NOT EXISTS idx_training_calendar_owner_employee_id ON training_calendar(owner_employee_id);

CREATE INDEX IF NOT EXISTS idx_training_feedback_enrolment_id ON training_feedback(enrolment_id);
CREATE INDEX IF NOT EXISTS idx_training_feedback_overall_rating ON training_feedback(overall_rating);

CREATE INDEX IF NOT EXISTS idx_courses_related_skill_id ON courses(related_skill_id);

CREATE INDEX IF NOT EXISTS idx_learning_activity_employee_id ON learning_activity(employee_id);
CREATE INDEX IF NOT EXISTS idx_learning_activity_course_id ON learning_activity(course_id);

CREATE INDEX IF NOT EXISTS idx_course_completion_employee_id ON course_completion(employee_id);
CREATE INDEX IF NOT EXISTS idx_course_completion_course_id ON course_completion(course_id);
CREATE INDEX IF NOT EXISTS idx_course_completion_status ON course_completion(status);

CREATE INDEX IF NOT EXISTS idx_learning_content_course_id ON learning_content(course_id);

CREATE INDEX IF NOT EXISTS idx_assessment_results_employee_id ON assessment_results(employee_id);
CREATE INDEX IF NOT EXISTS idx_assessment_results_course_id ON assessment_results(course_id);

CREATE INDEX IF NOT EXISTS idx_knowledge_retention_employee_id ON knowledge_retention(employee_id);
CREATE INDEX IF NOT EXISTS idx_knowledge_retention_course_id ON knowledge_retention(course_id);
CREATE INDEX IF NOT EXISTS idx_knowledge_retention_program_id ON knowledge_retention(program_id);

CREATE INDEX IF NOT EXISTS idx_development_plans_employee_id ON development_plans(employee_id);
CREATE INDEX IF NOT EXISTS idx_development_plans_target_role_id ON development_plans(target_role_id);
CREATE INDEX IF NOT EXISTS idx_development_plans_manager_employee_id ON development_plans(manager_employee_id);
CREATE INDEX IF NOT EXISTS idx_development_plans_status ON development_plans(status);

CREATE INDEX IF NOT EXISTS idx_coaching_sessions_plan_id ON coaching_sessions(plan_id);
CREATE INDEX IF NOT EXISTS idx_coaching_sessions_employee_id ON coaching_sessions(employee_id);
CREATE INDEX IF NOT EXISTS idx_coaching_sessions_coach_employee_id ON coaching_sessions(coach_employee_id);

CREATE INDEX IF NOT EXISTS idx_mentoring_records_mentee_employee_id ON mentoring_records(mentee_employee_id);
CREATE INDEX IF NOT EXISTS idx_mentoring_records_mentor_employee_id ON mentoring_records(mentor_employee_id);
CREATE INDEX IF NOT EXISTS idx_mentoring_records_status ON mentoring_records(status);

CREATE INDEX IF NOT EXISTS idx_career_progression_employee_id ON career_progression(employee_id);
CREATE INDEX IF NOT EXISTS idx_career_progression_current_role_id ON career_progression(current_role_id);
CREATE INDEX IF NOT EXISTS idx_career_progression_aspired_role_id ON career_progression(aspired_role_id);

CREATE INDEX IF NOT EXISTS idx_leadership_assessments_employee_id ON leadership_assessments(employee_id);

CREATE INDEX IF NOT EXISTS idx_succession_planning_critical_role_id ON succession_planning(critical_role_id);
CREATE INDEX IF NOT EXISTS idx_succession_planning_incumbent_employee_id ON succession_planning(incumbent_employee_id);
CREATE INDEX IF NOT EXISTS idx_succession_planning_candidate_employee_id ON succession_planning(candidate_employee_id);

CREATE INDEX IF NOT EXISTS idx_training_budget_department_id ON training_budget(department_id);
CREATE INDEX IF NOT EXISTS idx_training_budget_approved_by_employee_id ON training_budget(approved_by_employee_id);

CREATE INDEX IF NOT EXISTS idx_training_expenses_budget_id ON training_expenses(budget_id);
CREATE INDEX IF NOT EXISTS idx_training_expenses_session_id ON training_expenses(session_id);
CREATE INDEX IF NOT EXISTS idx_training_expenses_vendor_id ON training_expenses(vendor_id);


CREATE INDEX IF NOT EXISTS idx_vendor_performance_vendor_id ON vendor_performance(vendor_id);
CREATE INDEX IF NOT EXISTS idx_vendor_performance_overall_rating ON vendor_performance(overall_rating);

CREATE INDEX IF NOT EXISTS idx_certification_tracking_employee_id ON certification_tracking(employee_id);
CREATE INDEX IF NOT EXISTS idx_certification_tracking_status ON certification_tracking(status);

CREATE INDEX IF NOT EXISTS idx_certification_costs_certification_record_id ON certification_costs(certification_record_id);

CREATE INDEX IF NOT EXISTS idx_employee_performance_employee_id ON employee_performance(employee_id);
CREATE INDEX IF NOT EXISTS idx_employee_performance_reviewer_employee_id ON employee_performance(reviewer_employee_id);
CREATE INDEX IF NOT EXISTS idx_employee_performance_overall_rating ON employee_performance(overall_rating);

CREATE INDEX IF NOT EXISTS idx_project_master_department_id ON project_master(department_id);
CREATE INDEX IF NOT EXISTS idx_project_master_project_manager_employee_id ON project_master(project_manager_employee_id);
CREATE INDEX IF NOT EXISTS idx_project_master_status ON project_master(status);

CREATE INDEX IF NOT EXISTS idx_project_allocation_employee_id ON project_allocation(employee_id);
CREATE INDEX IF NOT EXISTS idx_project_allocation_project_id ON project_allocation(project_id);

CREATE INDEX IF NOT EXISTS idx_project_performance_project_id ON project_performance(project_id);

CREATE INDEX IF NOT EXISTS idx_employee_productivity_employee_id ON employee_productivity(employee_id);

CREATE INDEX IF NOT EXISTS idx_innovation_metrics_employee_id ON innovation_metrics(employee_id);

CREATE INDEX IF NOT EXISTS idx_business_impact_department_id ON business_impact(department_id);
CREATE INDEX IF NOT EXISTS idx_business_impact_program_id ON business_impact(program_id);

CREATE INDEX IF NOT EXISTS idx_employee_engagement_employee_id ON employee_engagement(employee_id);

CREATE INDEX IF NOT EXISTS idx_behavioural_assessment_employee_id ON behavioural_assessment(employee_id);

CREATE INDEX IF NOT EXISTS idx_compliance_training_employee_id ON compliance_training(employee_id);
CREATE INDEX IF NOT EXISTS idx_compliance_training_status ON compliance_training(status);

CREATE INDEX IF NOT EXISTS idx_onboarding_training_employee_id ON onboarding_training(employee_id);
CREATE INDEX IF NOT EXISTS idx_onboarding_training_buddy_employee_id ON onboarding_training(buddy_employee_id);

CREATE INDEX IF NOT EXISTS idx_employee_satisfaction_employee_id ON employee_satisfaction(employee_id);

CREATE INDEX IF NOT EXISTS idx_work_life_indicators_employee_id ON work_life_indicators(employee_id);

CREATE INDEX IF NOT EXISTS idx_workforce_planning_department_id ON workforce_planning(department_id);

CREATE INDEX IF NOT EXISTS idx_hiring_pipeline_department_id ON hiring_pipeline(department_id);
CREATE INDEX IF NOT EXISTS idx_hiring_pipeline_role_id ON hiring_pipeline(role_id);
CREATE INDEX IF NOT EXISTS idx_hiring_pipeline_hired_employee_id ON hiring_pipeline(hired_employee_id);
CREATE INDEX IF NOT EXISTS idx_hiring_pipeline_status ON hiring_pipeline(status);

CREATE INDEX IF NOT EXISTS idx_future_skill_demand_skill_id ON future_skill_demand(skill_id);

CREATE INDEX IF NOT EXISTS idx_project_skill_demand_project_id ON project_skill_demand(project_id);
CREATE INDEX IF NOT EXISTS idx_project_skill_demand_skill_id ON project_skill_demand(skill_id);

CREATE INDEX IF NOT EXISTS idx_organisational_goals_owner_department_id ON organisational_goals(owner_department_id);

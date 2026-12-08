# Dataset Inventory

Enterprise L&D Data Platform

Total datasets: **57** across **9** domains.

| # | Dataset | Domain | Grain | Columns | ID Format |
|---|---|---|---|---|---|
| 1 | `employees` | A. Workforce Management | One row per employee (current or former). | 16 | EMP00000 |
| 2 | `departments` | A. Workforce Management | One row per department. | 8 | DEP000 |
| 3 | `job_roles` | A. Workforce Management | One row per distinct job role. | 8 | ROLE000 |
| 4 | `locations` | A. Workforce Management | One row per office location. | 7 | LOC000 |
| 5 | `employment_history` | A. Workforce Management | One row per employment change event. | 10 | EMH00000 |
| 6 | `compensation` | A. Workforce Management | One row per employee per compensation revision. | 8 | COM00000 |
| 7 | `employee_exit` | A. Workforce Management | One row per exited employee. | 8 | EXT00000 |
| 8 | `skills_master` | B. Skills and Competency Management | One row per distinct skill. | 7 | SKL000 |
| 9 | `employee_skills` | B. Skills and Competency Management | One row per employee-skill combination. | 7 | ESK00000 |
| 10 | `role_skill_requirements` | B. Skills and Competency Management | One row per role-skill requirement. | 6 | RSR000 |
| 11 | `skill_assessments` | B. Skills and Competency Management | One row per assessment event. | 8 | SAS00000 |
| 12 | `skill_gap_analysis` | B. Skills and Competency Management | One row per employee-skill gap snapshot. | 8 | SGA00000 |
| 13 | `technology_stack` | B. Skills and Competency Management | One row per technology. | 6 | TEC000 |
| 14 | `employee_technology_experience` | B. Skills and Competency Management | One row per employee-technology combination. | 6 | ETE00000 |
| 15 | `training_programs` | C. Learning and Training Management | One row per training program. | 9 | TRN000 |
| 16 | `training_sessions` | C. Learning and Training Management | One row per scheduled training session. | 8 | SES0000 |
| 17 | `training_enrolment` | C. Learning and Training Management | One row per employee enrolment in a session. | 6 | ENR00000 |
| 18 | `training_attendance` | C. Learning and Training Management | One row per employee per session day. | 5 | ATT00000 |
| 19 | `trainer_master` | C. Learning and Training Management | One row per trainer. | 8 | TRR000 |
| 20 | `training_calendar` | C. Learning and Training Management | One row per planned calendar slot. | 6 | CAL0000 |
| 21 | `training_feedback` | C. Learning and Training Management | One row per feedback submission. | 8 | FBK00000 |
| 22 | `courses` | D. Learning Management System | One row per LMS course. | 8 | CRS000 |
| 23 | `learning_activity` | D. Learning Management System | One row per learning activity event. | 6 | LAC000000 |
| 24 | `course_completion` | D. Learning Management System | One row per employee-course completion record. | 8 | CCM00000 |
| 25 | `learning_content` | D. Learning Management System | One row per content module. | 6 | LCN0000 |
| 26 | `assessment_results` | D. Learning Management System | One row per assessment attempt. | 7 | ASR00000 |
| 27 | `knowledge_retention` | D. Learning Management System | One row per retention check. | 7 | KRT00000 |
| 28 | `development_plans` | E. Employee Development | One row per development plan. | 8 | DVP00000 |
| 29 | `coaching_sessions` | E. Employee Development | One row per coaching session. | 7 | CCH00000 |
| 30 | `mentoring_records` | E. Employee Development | One row per mentoring relationship. | 7 | MEN00000 |
| 31 | `career_progression` | E. Employee Development | One row per career progression record. | 6 | CPR00000 |
| 32 | `leadership_assessments` | E. Employee Development | One row per leadership assessment. | 6 | LDA00000 |
| 33 | `succession_planning` | E. Employee Development | One row per role-candidate succession mapping. | 6 | SUC00000 |
| 34 | `training_budget` | F. Training Finance and Certification | One row per department per fiscal year. | 6 | BUD000 |
| 35 | `training_expenses` | F. Training Finance and Certification | One row per expense transaction. | 7 | EXP00000 |
| 36 | `vendor_master` | F. Training Finance and Certification | One row per vendor. | 6 | VEN000 |
| 37 | `vendor_performance` | F. Training Finance and Certification | One row per vendor review period. | 6 | VPF0000 |
| 38 | `certification_tracking` | F. Training Finance and Certification | One row per employee certification record. | 7 | CRT00000 |
| 39 | `certification_costs` | F. Training Finance and Certification | One row per certification cost record. | 6 | CCT00000 |
| 40 | `employee_performance` | G. Employee Performance and Business Outcomes | One row per employee per review cycle. | 7 | PRF00000 |
| 41 | `project_master` | G. Employee Performance and Business Outcomes | One row per project. | 8 | PRJ0000 |
| 42 | `project_allocation` | G. Employee Performance and Business Outcomes | One row per employee-project allocation. | 7 | PAL00000 |
| 43 | `project_performance` | G. Employee Performance and Business Outcomes | One row per project performance snapshot. | 6 | PPF0000 |
| 44 | `employee_productivity` | G. Employee Performance and Business Outcomes | One row per employee per month. | 6 | PRD000000 |
| 45 | `innovation_metrics` | G. Employee Performance and Business Outcomes | One row per innovation contribution record. | 6 | INM00000 |
| 46 | `business_impact` | G. Employee Performance and Business Outcomes | One row per business impact record. | 7 | BIM00000 |
| 47 | `employee_engagement` | H. Engagement and Compliance | One row per employee per survey cycle. | 6 | ENG00000 |
| 48 | `behavioural_assessment` | H. Engagement and Compliance | One row per behavioural assessment. | 6 | BHA00000 |
| 49 | `compliance_training` | H. Engagement and Compliance | One row per employee per compliance module per cycle. | 7 | CPT00000 |
| 50 | `onboarding_training` | H. Engagement and Compliance | One row per new hire's onboarding record. | 7 | OBT00000 |
| 51 | `employee_satisfaction` | H. Engagement and Compliance | One row per employee per L&D satisfaction survey. | 5 | ESF00000 |
| 52 | `work_life_indicators` | H. Engagement and Compliance | One row per employee per month. | 6 | WLI000000 |
| 53 | `workforce_planning` | I. Workforce Planning | One row per department per planning year. | 6 | WFP000 |
| 54 | `hiring_pipeline` | I. Workforce Planning | One row per hiring requisition. | 7 | HPL00000 |
| 55 | `future_skill_demand` | I. Workforce Planning | One row per skill per forecast period. | 6 | FSD000 |
| 56 | `project_skill_demand` | I. Workforce Planning | One row per project-skill demand line. | 5 | PSD000 |
| 57 | `organisational_goals` | I. Workforce Planning | One row per organisational goal per year. | 7 | ORG000 |
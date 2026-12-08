-- =====================================================================
-- Analytical views
-- =====================================================================

DROP VIEW IF EXISTS vw_active_employees;
CREATE VIEW vw_active_employees AS
SELECT e.*, d.department_name, r.role_title, l.city, l.country
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN job_roles r ON e.role_id = r.role_id
JOIN locations l ON e.location_id = l.location_id
WHERE e.employment_status = 'Active';

DROP VIEW IF EXISTS vw_training_completion_summary;
CREATE VIEW vw_training_completion_summary AS
SELECT
    tp.program_id,
    tp.program_name,
    COUNT(te.enrolment_id) AS total_enrolments,
    SUM(CASE WHEN te.status = 'Completed' THEN 1 ELSE 0 END) AS total_completed
FROM training_programs tp
LEFT JOIN training_sessions ts ON ts.program_id = tp.program_id
LEFT JOIN training_enrolment te ON te.session_id = ts.session_id
GROUP BY tp.program_id, tp.program_name;

DROP VIEW IF EXISTS vw_department_headcount;
CREATE VIEW vw_department_headcount AS
SELECT
    d.department_id,
    d.department_name,
    COUNT(e.employee_id) AS active_headcount
FROM departments d
LEFT JOIN employees e
    ON e.department_id = d.department_id AND e.employment_status = 'Active'
GROUP BY d.department_id, d.department_name;

DROP VIEW IF EXISTS vw_skill_gap_summary;
CREATE VIEW vw_skill_gap_summary AS
SELECT
    sm.skill_id,
    sm.skill_name,
    AVG(sga.gap_score) AS avg_gap_score,
    COUNT(DISTINCT sga.employee_id) AS employees_assessed
FROM skill_gap_analysis sga
JOIN skills_master sm ON sm.skill_id = sga.skill_id
GROUP BY sm.skill_id, sm.skill_name;

DROP VIEW IF EXISTS vw_certification_summary;
CREATE VIEW vw_certification_summary AS
SELECT
    e.department_id,
    COUNT(ct.certification_record_id) AS total_certifications,
    SUM(CASE WHEN ct.status = 'Active' THEN 1 ELSE 0 END) AS active_certifications
FROM certification_tracking ct
JOIN employees e ON e.employee_id = ct.employee_id
GROUP BY e.department_id;

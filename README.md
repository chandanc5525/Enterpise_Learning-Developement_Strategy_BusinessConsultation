<p align="center">
  <img src="assets/banner.png" alt="Enterprise L&D Intelligence Platform" width="100%">
</p>

# Enterprise L&D Intelligence Platform

**A complete, internally-consistent dataset covering the full Learning &
Development function of our client, an AI / Data Science /
Software Engineering consultancy, from 2022 to 2026.**

> Built for a confidential client engagement -- the client's name and
> other identifying details are withheld; see
> [ABOUT_THE_CLIENT.md](documentation/ABOUT_THE_CLIENT.md) for the
> non-identifying business context behind this data.

[![Status](https://img.shields.io/badge/status-complete-brightgreen)]()
[![Tables](https://img.shields.io/badge/tables-57-blue)]()
[![Rows](https://img.shields.io/badge/rows-115%2C815-blue)]()
[![Validation](https://img.shields.io/badge/validation-0%20errors-brightgreen)]()
[![License](https://img.shields.io/badge/license-Apache%202.0-blue)](LICENSE)

---

## Contents

- [About the Client](documentation/ABOUT_THE_CLIENT.md)
- [What this is](#what-this-is)
- [At a glance](#at-a-glance)
- [Quick start](#quick-start)
- [The 9 business domains](#the-9-business-domains)
- [Output formats](#output-formats)
- [Data quality](#data-quality)
- [Repository structure](#repository-structure)
- [Documentation index](#documentation-index)
- [Design principles](#design-principles)
- [License and attribution](#license-and-attribution)

---

## What this is

Our client is an AI, Data Science, and Software Engineering
consultancy headquartered in Bengaluru, India. This repository
contains its entire Learning & Development data estate -- workforce,
skills, training, LMS activity, career development, training finance,
performance, engagement, and workforce planning -- as a fully relational,
57-table dataset spanning **2022-01-01 to 2026-12-31**, during which the
company grows from 45 to 500 employees.

**This is a dataset-and-documentation deliverable.** Every table is
pre-generated and committed, ready to query, in three formats (CSV, SQLite,
Excel). There is no application code, no machine learning model, no API, no
dashboard, and nothing to install or build -- just data, a prebuilt
database, and the documentation to make sense of both.

### What it's for

- Analytics / data-science training and practice (SQL, pandas, BI,
  dashboarding) against a realistic, relational, multi-domain dataset
- Data-engineering and dataset-design portfolio demonstration
- Teaching HR/L&D-analytics concepts -- skills-gap analysis, training ROI,
  engagement correlation, succession planning -- without touching real
  employee data
- Software testing against a dataset with genuine (not independently
  randomized) cross-table relationships

## At a glance

| | |
|---|---|
| **Client** | Confidential -- AI/Data/Software consultancy, Bengaluru HQ, India |
| **Currency** | INR |
| **Historical window** | 2022-01-01 to 2026-12-31 |
| **Headcount growth** | 45 → 500 employees |
| **Business domains** | 9 |
| **Tables** | 57 |
| **Total rows** | 115,815 |
| **Departments** | 14, across 5 locations (Bengaluru HQ, Pune, Hyderabad, Mumbai, Remote) |
| **Output formats** | CSV, SQLite, Excel (domain-grouped + consolidated) |
| **Validation status** | 0 errors, 1 documented warning ([see report](documentation/DATA_QUALITY_REPORT.md)) |

## Quick start

Everything ships pre-generated -- `data/raw/*.csv`, `data/database/client_ld.db`,
and `data/excel/*.xlsx` are already committed. Clone and start exploring,
no setup required:

```bash
git clone <repository-url>
cd Enterprise_LD_Intelligence_Platform

sqlite3 data/database/client_ld.db
sqlite> SELECT department_name, COUNT(*) FROM employees e
   ...> JOIN departments d USING(department_id)
   ...> WHERE employment_status='Active' GROUP BY 1 ORDER BY 2 DESC;
```

Or open any file under `data/excel/` directly in Excel/Google Sheets, or
load any CSV under `data/raw/` into pandas:

```python
import pandas as pd
employees = pd.read_csv("data/raw/workforce/employees.csv")
```

Full setup/access notes: [SOP-02](documentation/SOP/SOP-02-Environment-Setup-and-Data-Access.md).

## The 9 business domains

| Domain | Tables | Rows | Key entities |
|---|---:|---:|---|
| A. Workforce Management | 7 | 2,714 | employees, departments, job_roles, locations, employment_history, compensation, employee_exit |
| B. Skills and Competency Management | 7 | 9,487 | skills_master, employee_skills, role_skill_requirements, skill_gap_analysis, technology_stack |
| C. Learning and Training Management | 7 | 31,304 | training_programs, training_sessions, training_enrolment, training_attendance, trainer_master |
| D. Learning Management System | 6 | 33,284 | courses, course_completion, learning_activity, assessment_results, knowledge_retention |
| E. Employee Development | 6 | 1,704 | development_plans, coaching_sessions, mentoring_records, career_progression, succession_planning |
| F. Training Finance and Certification | 6 | 991 | training_budget, training_expenses, vendor_performance, certification_tracking |
| G. Employee Performance and Business Outcomes | 7 | 13,599 | project_master, project_allocation, employee_performance, employee_productivity, business_impact |
| H. Engagement and Compliance | 6 | 21,621 | employee_engagement, compliance_training, onboarding_training, work_life_indicators |
| I. Workforce Planning | 5 | 1,111 | workforce_planning, hiring_pipeline, future_skill_demand, organisational_goals |
| **Total** | **57** | **115,815** | |

Every table's full column list, types, keys, and example values are in
[`documentation/data_dictionary/DATA_DICTIONARY.md`](documentation/data_dictionary/DATA_DICTIONARY.md).
The full 57-table entity-relationship diagram is in
[`documentation/architecture/ERD.md`](documentation/architecture/ERD.md).

## Output formats

| Format | Where | Best for |
|---|---|---|
| **CSV** | `data/raw/<domain>/<table>.csv` | Scripting, pandas/R, git-diffable |
| **SQLite** | `data/database/client_ld.db` | SQL querying, joins, BI tool connection |
| **Excel** | `data/excel/LD_<X>_<domain>.xlsx` (×9) and `LD_Full_Dataset.xlsx` | Business-user review, filtering, sharing |

Every Excel worksheet has a styled frozen header row and an AutoFilter.
Full details in [SOP-05](documentation/SOP/SOP-05-CSV-Excel-Usage-Guide.md).

## Data quality

| Check | Result |
|---|---|
| Primary-key uniqueness & non-nullity | ✅ 0 violations |
| Foreign-key integrity (all 57 tables) | ✅ 0 violations |
| Full-row duplicates | ✅ 0 found |
| Required-column completeness | ✅ 0 missing values |
| Date validity & simulation-window range | ✅ 0 violations (documented forward-looking allowlist applied) |
| Cross-table business rules (9 rules) | ⚠️ 1 documented warning |

The one documented warning (~4-5% of compensation records sitting outside
a generous salary-band tolerance, disproportionately among new hires) is a
deliberate, realistic characteristic -- not hidden, explained in the
report's "Known Characteristics" section. Full detail, every finding, and
row counts by domain: **[documentation/DATA_QUALITY_REPORT.md](documentation/DATA_QUALITY_REPORT.md)**.
Methodology: [SOP-03](documentation/SOP/SOP-03-Data-Validation-and-QA.md).

## Repository structure

```
Enterprise_LD_Intelligence_Platform/
├── data/
│   ├── raw/                        # 57 CSVs, grouped into 9 domain subfolders
│   ├── excel/                      # 9 domain workbooks + 1 consolidated workbook
│   ├── database/                   # client_ld.db (SQLite, pre-built and pre-loaded)
│   └── reports/                    # copy of the data quality report
├── database/                       # schema.sql, indexes.sql, views.sql, erd.md
├── documentation/
│   ├── SOP/                        # 6 Standard Operating Procedures
│   ├── data_dictionary/            # DATA_DICTIONARY.md -- every column, every table
│   ├── architecture/               # ERD.md -- full entity-relationship diagram
│   ├── business_rules/             # human-readable cross-table business rule reference
│   ├── reports/                    # DATASET_INVENTORY.md
│   └── DATA_QUALITY_REPORT.md      # validation report
├── LICENSE
└── README.md
```

Every file here is either data, a database artifact, or documentation about
the data -- nothing to install, configure, or run.

## Documentation index

| Document | Covers |
|---|---|
| [ABOUT_THE_CLIENT.md](documentation/ABOUT_THE_CLIENT.md) | The client behind this platform -- profile, growth story, why the domains are structured this way |
| [SOP-01](documentation/SOP/SOP-01-Repository-Overview.md) | Repository overview and getting started |
| [SOP-02](documentation/SOP/SOP-02-Environment-Setup-and-Data-Access.md) | Opening and accessing the data |
| [SOP-03](documentation/SOP/SOP-03-Data-Validation-and-QA.md) | Validation layers and how to interpret findings |
| [SOP-04](documentation/SOP/SOP-04-Database-Usage-Guide.md) | SQLite usage, circular-FK note, querying |
| [SOP-05](documentation/SOP/SOP-05-CSV-Excel-Usage-Guide.md) | CSV/Excel usage and format selection |
| [SOP-06](documentation/SOP/SOP-06-Data-Usage-and-Ethics.md) | Permitted uses, data protection position |
| [DATA_DICTIONARY.md](documentation/data_dictionary/DATA_DICTIONARY.md) | Every column of every table |
| [ERD.md](documentation/architecture/ERD.md) | Full 57-table entity-relationship diagram |
| [BUSINESS_RULES.md](documentation/business_rules/BUSINESS_RULES.md) | Cross-table business logic, explained |
| [DATASET_INVENTORY.md](documentation/reports/DATASET_INVENTORY.md) | Flat list of all 57 tables with grain and row counts |
| [DATA_QUALITY_REPORT.md](documentation/DATA_QUALITY_REPORT.md) | Validation results |

## Design principles

1. **Real relationships, not independent randomization** -- every domain's
   data is consistent with the domains around it; an employee's
   compensation, training history, project allocations, and exit record
   (where applicable) all trace back to the same underlying person, not to
   independently randomized tables.
2. **Validated, not assumed** -- every table was checked against an
   explicit set of integrity and business rules before delivery; known
   imperfections are documented, not hidden.
3. **Consistent across formats** -- CSV, SQLite, and Excel all reflect the
   same underlying data, so you can pick whichever format suits your tool.
4. **Scoped deliberately** -- this is a dataset and its documentation. No
   ML model, API, dashboard, or agent is in scope, by design.

## License and attribution

Licensed under the **[Apache License 2.0](LICENSE)** -- free to use, modify,
and redistribute, including commercially, with attribution and the license
notice preserved. See [SOP-06](documentation/SOP/SOP-06-Data-Usage-and-Ethics.md)
for full usage terms.

---

*Built from a confidential client engagement; client-identifying details
have been withheld throughout this repository.*

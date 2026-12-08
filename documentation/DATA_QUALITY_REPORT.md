# Enterprise L&D Data Platform - Data Quality Report

*Generated automatically on 2026-12-08 21:03 from the dataset on disk -- every figure below is computed directly from the CSVs, not hand-maintained.*


## 1. Executive Summary

- **Tables:** 57 / 57
- **Total rows:** 115,815
- **SQLite foreign-key violations:** 0
- **Validation findings:** 1 total (0 error, 1 warning)
- **Overall status:** **PASS**

## 2. Row Counts by Domain

| Domain | Tables | Rows |
|---|---:|---:|
| A. Workforce Management | 7 | 2,714 |
| B. Skills and Competency Management | 7 | 9,487 |
| C. Learning and Training Management | 7 | 31,304 |
| D. Learning Management System | 6 | 33,284 |
| E. Employee Development | 6 | 1,704 |
| F. Training Finance and Certification | 6 | 991 |
| G. Employee Performance and Business Outcomes | 7 | 13,599 |
| H. Engagement and Compliance | 6 | 21,621 |
| I. Workforce Planning | 5 | 1,111 |
| **Total** | **57** | **115,815** |

## 3. Checks Performed

| # | Check | Description | Findings |
|---|---|---|---:|
| 1 | `check_primary_keys` | Every table's primary key is present, non-null, and unique. | 0 |
| 2 | `check_foreign_keys` | Every foreign-key value resolves to an existing row in its referenced table. | 0 |
| 3 | `check_duplicate_rows` | No table contains fully duplicated rows. | 0 |
| 4 | `check_missing_values` | Every column marked non-nullable in the schema has zero missing values. | 0 |
| 5 | `check_date_validity` | Every date/datetime column parses correctly and falls within the 2022-01-01 to 2026-12-31 simulation window (a documented allowlist of columns with legitimate forward-looking values, such as certification expiry dates, is excluded). | 0 |
| 6 | `check_business_rules` | A curated set of cross-table, dataset-specific consistency rules (e.g. no employee manages themselves, exit records reconcile with employment status, compensation tracks the role's salary band). | 1 |

**4. SQLite `PRAGMA foreign_key_check`** (engine-level, run against the built database as the authoritative cross-check): 0 violation(s).

## 4. Detailed Findings

### Schema-driven and business-rule findings

| Severity | Check | Table | Detail |
|---|---|---|---|
| WARNING | business_rule | compensation | 59 compensation record(s) notably outside the employee's role salary band (>15% under min / >20% over max) |

## 5. Known Characteristics

These are expected properties of this dataset, flagged by the checks above as warnings (not errors) and documented here rather than silently suppressed:

- **Compensation band outliers (~4-5% of records):** a small share of `compensation` records -- disproportionately **New Hire** entries -- fall outside a generous tolerance around their role's `min_salary_inr`/`max_salary_inr` band. This mirrors real organizations, where initial offers, internal equity constraints, or market conditions occasionally place pay outside the nominal band before the next compensation cycle corrects it.
- **Forward-dated process fields:** columns such as `certification_tracking.expiry_date`, `compliance_training.due_date`, and `hiring_pipeline.closed_date` can legitimately fall after 2026-12-31 (the simulation's historical end date) because the *event they describe* -- a certificate's expiry, a compliance cycle's due date, a late-opened requisition's close -- is itself forward-looking by definition. This is a deliberate, documented allowlist applied during the dataset's generation, not a data error.

---

*This report reflects the automated validation run performed when this dataset was generated.*
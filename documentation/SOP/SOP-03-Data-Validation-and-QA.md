# SOP-03: Data Validation and Quality Assurance

| | |
|---|---|
| **Document owner** | L&D Analytics / QA |
| **Applies to** | Anyone relying on this dataset's integrity |
| **Review cycle** | On any content update |

## 1. Purpose

Describes how this dataset's quality was verified before delivery, what each
check covers, and how to interpret the results you'll find in
`documentation/DATA_QUALITY_REPORT.md`.

## 2. Validation layers applied to this dataset

| Layer | What it checks |
|---|---|
| 1. Column-contract enforcement | Every table's columns match its defined schema exactly |
| 2. Foreign-key integrity | Every foreign key value resolves to an existing row in its referenced table, checked across all 57 tables simultaneously (SQLite `PRAGMA foreign_key_check`) |
| 3. Primary-key integrity | Every table's primary key is present, non-null, and unique |
| 4. Duplicate rows | No table contains a fully duplicated row |
| 5. Missing values | Every required (non-nullable) column has zero nulls |
| 6. Date validity | Every date/datetime column parses and falls within the 2022-01-01 to 2026-12-31 simulation window, except a documented allowlist of columns where a forward-looking value is correct business behaviour (e.g. a certification's expiry date) |
| 7. Business-rule checks | Nine cross-table rules specific to this dataset's semantics (section 3) |

## 3. Business rules checked

No employee manages themselves; separated employees (`Resigned`/
`Terminated`) have exactly one `employee_exit` row and vice versa; date of
joining never falls after the last working date; compensation falls within
the employee's role salary band (with a documented tolerance); training
attendance traces to a real session via enrolment; project allocations don't
start before their project; department heads belong to the department they
head; year-end headcount is within tolerance of the configured target. Full
detail in `documentation/business_rules/BUSINESS_RULES.md`.

## 4. Interpreting the results

Every finding in `documentation/DATA_QUALITY_REPORT.md` has a severity:

- **error** -- a real integrity problem. This dataset ships with **zero**.
- **warning** -- a real but *expected* characteristic of a realistic,
  large-scale dataset (e.g. a small percentage of new-hire compensation
  sitting outside the nominal salary band). This dataset ships with **one**,
  explained in the report's "Known Characteristics" section -- it is
  documented, not hidden.

## 5. Where to look

- Full results: `documentation/DATA_QUALITY_REPORT.md` (also copied to
  `data/reports/`).
- Table-by-table row counts: `documentation/reports/DATASET_INVENTORY.md`.
- Cross-table rules in plain language: `documentation/business_rules/BUSINESS_RULES.md`.

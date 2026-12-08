# SOP-01: Repository Overview and Getting Started

| | |
|---|---|
| **Document owner** | L&D Analytics |
| **Applies to** | Enterprise_LD_Intelligence_Platform repository |
| **Review cycle** | On any structural or content change |

## 1. Purpose

This SOP orients a new user or analyst to the repository: what it contains,
how it is organized, and where to go for a specific task. It is the intended
first document to read.

## 2. What this repository is

A complete, internally-consistent dataset covering the Learning &
Development (L&D) function of our client, an AI/Data
Science/Software Engineering consultancy (Bengaluru, India; INR
currency), from **2022-01-01 to 2026-12-31**, growing from 45 to 500
employees. It is a dataset-and-documentation deliverable: there is no machine
learning model, no API, no dashboard, and no agent anywhere in this
repository. It exists to be queried, analyzed, and taught from.

## 3. What this repository is NOT

- Not a live system. Nothing in `data/` reflects real-time or external data.
- Not a public reference to the client's actual systems -- the client's name
  and identifying details are withheld; only non-identifying business
  characteristics (industry, scale, location, growth trajectory) are shared.
- Not an ML/analytics application. There are no trained models, notebooks
  producing predictions, or deployed services here.

## 4. Top-level layout

```
Enterprise_LD_Intelligence_Platform/
├── data/
│   ├── raw/             # 57 CSVs, one subfolder per business domain
│   ├── excel/            # domain-grouped + consolidated .xlsx workbooks
│   ├── database/        # client_ld.db (SQLite, pre-built and pre-loaded)
│   └── reports/         # copy of the data quality report
├── database/             # schema.sql, indexes.sql, views.sql, erd.md
├── documentation/
│   ├── SOP/              # this folder -- 6 SOPs
│   ├── data_dictionary/  # DATA_DICTIONARY.md -- every column of every table
│   ├── architecture/     # ERD.md -- full entity-relationship diagram
│   ├── business_rules/   # human-readable cross-table business rule reference
│   └── reports/         # DATASET_INVENTORY.md, DATA_QUALITY_REPORT.md
├── LICENSE
└── README.md
```

Every file in this repository is either data, a database artifact, or
documentation about the data -- there is no application code to install,
run, or maintain.

## 5. The 9 business domains (57 tables)

| Code | Domain | Tables |
|---|---|---:|
| A | Workforce Management | 7 |
| B | Skills and Competency Management | 7 |
| C | Learning and Training Management | 7 |
| D | Learning Management System | 6 |
| E | Employee Development | 6 |
| F | Training Finance and Certification | 6 |
| G | Employee Performance and Business Outcomes | 7 |
| H | Engagement and Compliance | 6 |
| I | Workforce Planning | 5 |

See `documentation/reports/DATASET_INVENTORY.md` for the full table list and
`documentation/data_dictionary/DATA_DICTIONARY.md` for every column.

## 6. Where to go next

| I want to... | Read |
|---|---|
| Understand the client behind this data | [ABOUT_THE_CLIENT.md](../ABOUT_THE_CLIENT.md) |
| Set up my environment and open the data | SOP-02 |
| Understand/trust the data quality | SOP-03 |
| Query the data in SQLite | SOP-04 |
| Open the Excel/CSV files | SOP-05 |
| Understand permitted uses of this data | SOP-06 |

## 7. Quick start

```bash
git clone <repository-url>
cd Enterprise_LD_Intelligence_Platform
sqlite3 data/database/client_ld.db
```

Everything is pre-generated and committed -- there is nothing to build or run
before you start exploring.

# SOP-05: CSV and Excel Usage Guide

| | |
|---|---|
| **Document owner** | L&D Analytics |
| **Applies to** | Analysts consuming the dataset in spreadsheet tools |
| **Review cycle** | As needed |

## 1. Purpose

Describes the three delivered output formats, where each lives, and how to
choose between them.

## 2. Output formats at a glance

| Format | Location | Best for |
|---|---|---|
| CSV | `data/raw/<domain_folder>/<table>.csv` | Scripting, loading into pandas/R, version control diffing |
| SQLite | `data/database/client_ld.db` | SQL querying, joining across tables, BI tool connection (see SOP-04) |
| Excel | `data/excel/*.xlsx` | Business-user review, filtering/sorting by hand, sharing with non-technical stakeholders |

All three were generated from the same underlying data, so they are always
in sync with each other.

## 3. CSV layout

One CSV per table, grouped into subfolders by domain:

```
data/raw/
├── workforce/          # Domain A
├── skills/             # Domain B
├── training/           # Domain C
├── lms/                 # Domain D
├── development/         # Domain E
├── finance/             # Domain F
├── performance/         # Domain G
├── engagement/          # Domain H
└── planning/            # Domain I
```

Every CSV's header row exactly matches the column order documented in
`documentation/data_dictionary/DATA_DICTIONARY.md`.

## 4. Excel workbooks

Two kinds of workbook are provided in `data/excel/`:

1. **Nine domain workbooks** (`LD_A_workforce_management.xlsx` through
   `LD_I_workforce_planning.xlsx`) -- one per business domain, each with
   one worksheet per table in that domain. This is the recommended starting
   point for most users -- it groups related tables into a manageably-sized
   file.
2. **One consolidated workbook** -- `LD_Full_Dataset.xlsx`, all 57
   tables as separate sheets, for anyone who wants the entire dataset in a
   single file.

Every worksheet has a bold, dark-filled header row; a frozen header row (so
headers stay visible while scrolling); and an AutoFilter.

## 5. Choosing a format

| If you need to... | Use |
|---|---|
| Write a one-off SQL query joining 3+ tables | SQLite |
| Hand a single file to someone in Excel/Google Sheets | The relevant domain workbook |
| Load everything into pandas for analysis | CSV (fastest, no dependency on openpyxl) |
| Review/spot-check one table casually | The domain workbook (filter, sort, eyeball) |
| Version-control a change and diff it in git | CSV (Excel/SQLite are binary, not diff-friendly) |

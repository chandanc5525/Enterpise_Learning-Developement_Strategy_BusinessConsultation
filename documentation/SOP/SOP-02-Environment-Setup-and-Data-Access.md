# SOP-02: Environment Setup and Data Access

| | |
|---|---|
| **Document owner** | L&D Analytics |
| **Applies to** | Anyone opening or querying this dataset |
| **Review cycle** | As needed |

## 1. Purpose

Describes what's needed on your machine to open and query this dataset --
there is nothing to build or install to run code, since no code ships with
this repository.

## 2. Prerequisites

| Requirement | Notes |
|---|---|
| Disk space | ~500 MB for the full checkout (CSVs + SQLite DB + Excel workbooks) |
| OS | Linux / macOS / Windows -- no OS-specific considerations |
| A SQL client, or | DB Browser for SQLite, the `sqlite3` CLI (ships with most OSes), or any SQLite-compatible BI tool |
| Spreadsheet software, or | Excel, Google Sheets, LibreOffice Calc |
| Python (optional) | Only if you want to load the data with `pandas` for analysis -- not required to view or query it |

## 3. Opening the data, by format

```bash
git clone <repository-url>
cd Enterprise_LD_Intelligence_Platform
```

- **SQLite** -- open `data/database/client_ld.db` with `sqlite3`, DB Browser
  for SQLite, or any SQL client. See SOP-04.
- **Excel** -- open any file in `data/excel/` directly. See SOP-05.
- **CSV** -- open any file under `data/raw/<domain>/` directly, or load it
  into pandas/R. See SOP-05.

## 4. Optional: querying from Python

```bash
pip install pandas openpyxl
```

```python
import sqlite3, pandas as pd
conn = sqlite3.connect("data/database/client_ld.db")
df = pd.read_sql("SELECT * FROM employees LIMIT 100", conn)
```

This is the only "setup" this dataset needs, and only if you want to work in
Python -- SQLite and Excel access need nothing beyond what's in section 2.

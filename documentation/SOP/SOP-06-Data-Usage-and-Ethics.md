# SOP-06: Data Access and Usage Guidelines

| | |
|---|---|
| **Document owner** | L&D Analytics / Compliance |
| **Applies to** | Every consumer of this dataset |
| **Review cycle** | Annually, or on any licensing change |

## 1. Purpose

Establishes what this dataset is, what it may be used for, and the data
protection position that applies to it.

## 2. About this data

Our client's corporate email domain is `@client-domain.example` --
the `.example` TLD is reserved by IETF RFC 2606 specifically so it can
never resolve to a real domain, which keeps every record in this dataset
self-contained to this project.

This is a constructed case-study dataset, built for data-science training,
analytics practice, and portfolio/project work. It is not derived from, or
linked to, any real individual's personal data.

## 3. Permitted uses

This dataset is intended for:

- Analytics and data-science training and practice (SQL, pandas, BI tools,
  dashboarding -- using whatever tools you bring to it)
- Dataset design and data-engineering portfolio demonstration
- Teaching L&D/HR-analytics concepts (skills-gap analysis, training ROI,
  engagement correlation, succession planning, etc.)
- Software testing against a realistic, relational, multi-domain dataset

## 4. Usage guidelines

- Treat this as you would any internal company dataset: keep analysis and
  derived outputs scoped to the stated purpose.
- Don't attach this data to any real company, employee, or individual it
  wasn't built to represent.
- Carry forward attribution and the license terms (section 6) in anything
  you redistribute.

## 5. Data protection position

Because this dataset is not sampled, anonymized, or derived from any real
person's records, it carries no personal data under GDPR, DPDP Act 2023
(India), or any comparable regulation, and is not subject to data-subject
rights, retention limits, or breach-notification obligations. This
determination applies only to the data shipped in this repository -- it
does not extend to any real data a user might later load alongside it.

## 6. License and attribution

This repository (data and documentation) is licensed under
the **Apache License, Version 2.0** -- see the `LICENSE` file at the
repository root for the full text. In summary: you may use, copy, modify,
and redistribute this repository, including commercially, provided you
retain the copyright notice and license text and note any changes you make.
The license includes an explicit patent grant and comes with **no
warranty** -- see `LICENSE` Sections 7-8 for the full disclaimer.

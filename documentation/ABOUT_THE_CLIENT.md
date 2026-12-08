# About the Client

This page gives anyone exploring the platform the same business context a
real analyst on this engagement would have -- so the numbers in `data/`
read as a company's actual history, not just a pile of tables. The client's
name and other identifying details are withheld under the terms of this
engagement; what follows are the non-identifying business characteristics
needed to make sense of the data.

## Client profile

| | |
|---|---|
| **Industry** | AI, Data Science & Software Engineering consultancy |
| **Headquarters** | Bengaluru, Karnataka, India |
| **Other locations** | Pune, Hyderabad, Mumbai, and a distributed Remote workforce |
| **Engagement start** | 2022 |
| **Headcount** | 45 at the start of the engagement → 500 by end of 2026 |
| **Currency** | INR (₹) |

## The story this data tells

The client came to us in 2022 as a 45-person consultancy building AI and
data-engineering solutions for enterprise customers. Over five years it
scaled to 500 employees across four Indian cities plus a remote workforce,
organized into 14 departments. This platform captures that growth from the
Learning & Development function's point of view: as headcount scales 11x,
how does the company hire, train, develop, retain, and measure the
effectiveness of its people?

That lens is why the data is organized into 9 business domains rather than
a flat pile of tables -- each domain reflects a real function inside an
L&D organization of this kind:

| Domain | What it represents in the business |
|---|---|
| A. Workforce Management | The org chart itself -- who works where, reporting lines, compensation, tenure, exits |
| B. Skills and Competency Management | What skills the company has, what roles require, and where the gaps are |
| C. Learning and Training Management | The formal training calendar -- programs, sessions, trainers, attendance |
| D. Learning Management System | Self-directed learning -- courses, completions, assessments, retention |
| E. Employee Development | Coaching, mentoring, development plans, career progression, succession |
| F. Training Finance and Certification | What training costs, vendor performance, and certification tracking |
| G. Employee Performance and Business Outcomes | Projects, allocations, performance ratings, productivity, business impact |
| H. Engagement and Compliance | Engagement surveys, compliance training, onboarding, work-life indicators |
| I. Workforce Planning | Hiring pipeline, future skill demand, organizational goals |

## Why the data holds together the way it does

Every relationship in the data -- who reports to whom, which training led
to which skill gap closing, how engagement correlates with attrition -- is
internally consistent: an employee's compensation, training history,
project allocations, and exit record (where applicable) all trace back to
the same underlying person, not to independently assembled tables. That's
what makes it a reliable surface to build a real analytics project against
-- joins behave the way they would against a real operational dataset. See
[SOP-03](SOP/SOP-03-Data-Validation-and-QA.md) for how that consistency was
verified before delivery.

## Where this fits in the repository

This page is background, not a dependency -- nothing elsewhere in the
repository requires you to have read it. It's here for anyone who wants the
"why" behind the shape of the data before diving into
[the 9 domains](../README.md#the-9-business-domains) or
[the data dictionary](data_dictionary/DATA_DICTIONARY.md).

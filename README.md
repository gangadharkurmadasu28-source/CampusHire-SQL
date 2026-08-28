# CampusHire — Placement Risk & Employability Analytics (MySQL)

> A SQL analytics project that turns raw college placement data into decisions a **placement cell can act on** — identifying which factors actually drive placement, and flagging at-risk students *before* placement season ends.

---

## 📌 Overview

Most placement cells only know one number: *"X% of students got placed."* That's a scoreboard, not a strategy. The more useful questions are:

- **Which factors are actually associated with placement?**
- **Which students are at risk of going unplaced?**
- **Where should the placement cell focus its effort for the biggest impact?**

This project answers those questions using **MySQL** on a dataset of **10,000 students across 100 colleges**, and ends with a **risk-classification model** that separates students into actionable tiers.

---

## 📊 Dataset

- **Source:** [College Student Placement Factors Dataset — Kaggle (sahilislam007)](https://www.kaggle.com/datasets/sahilislam007/college-student-placement-factors-dataset)
- **Size:** 10,000 students · 100 colleges · 0 missing values
- **Columns:** `College_ID`, `IQ`, `Prev_Sem_Result`, `CGPA`, `Academic_Performance`, `Internship_Experience`, `Extra_Curricular_Score`, `Communication_Skills`, `Projects_Completed`, `Placement`

> This is a **public educational dataset** — see [Note on the Data](#-note-on-the-data) for an honest read on how to interpret the findings.

---

## 🗄️ Database Design

The flat CSV was modelled into a small **normalized relational schema** — a real design step, not just an import.

```
┌──────────────┐         ┌────────────────────────┐
│   colleges   │ 1 ──── N│        students        │
│──────────────│         │────────────────────────│
│ college_id PK│         │ student_id PK          │
└──────────────┘         │ college_id FK          │
                         │ iq, prev_sem_result    │
                         │ cgpa, academic_perf    │
                         │ internship_experience  │
                         │ extra_curricular_score │
                         │ communication_skills   │
                         │ projects_completed     │
                         │ placement              │
                         └────────────────────────┘
```

- **One college → many students** (1:N), enforced with a foreign key.
- A **surrogate `student_id`** primary key was added (the source data had none).
- Data-cleaning step: capped an impossible `CGPA > 10` value during load.

---

## 🛠️ Tech Stack

- **MySQL 9.4** — database & analysis
- **VS Code + SQLTools** — query editor & result grids
- Data imported via `LOAD DATA LOCAL INFILE`

---

## 🔍 Key Findings

| # | Question | Insight |
|---|----------|---------|
| 1 | Overall placement rate | Only **16.59%** placed (1,659 of 10,000) — a low base rate |
| 2 | Placement rate by college | Ranges **~8% to ~26%** across 100 colleges — a ~3× gap |
| 3 | Internship experience | **Almost no effect** — No: 16.8% vs Yes: 16.3% |
| 4 | CGPA | **Sharp jump at 8.0** — below 8 ~5%, 8+ ~33% (**~7×**) |
| 5 | Projects completed | **Threshold at 2** — 0–1 projects ~2%, 2+ ~23%, then plateaus |
| 6 | Communication skills | **Cliff at level 8** — below 8 ~6%, 8+ ~39% (strongest single factor) |
| 7 | Combined risk model | **Low Risk 99.65% placed · Medium 10.2% · High Risk 0%** |

**The story:** internship experience barely matters, but **CGPA, projects, and communication skills are decisive** — each with a sharp threshold. Combined, they predict placement almost perfectly.

---

## ⭐ The Risk Model (project highlight)

A single query classifies every student into a risk tier using the three decisive factors (`CGPA ≥ 8`, `projects ≥ 2`, `communication ≥ 8`):

| Risk tier | Students | Placement rate |
|-----------|:--------:|:--------------:|
| 🟢 **Low Risk** | 869 | **99.65%** |
| 🟡 **Medium Risk** | 7,765 | 10.21% |
| 🔴 **High Risk** | 1,366 | **0.00%** |

**Decision-support takeaway:** **1,366 students** fit a "High Risk" profile with a **0% placement rate** — this is the exact group a placement cell should prioritise for intervention (targeted training in projects and communication, CGPA support). Combining signals is dramatically more powerful than looking at any factor alone.

---

## 🧠 SQL Concepts Demonstrated

- Aggregation & `GROUP BY` / `HAVING`
- Conditional aggregation — `SUM(placement = 'Yes')`
- Subqueries
- `CASE` expressions for **bucketing** (CGPA bands) and **multi-condition classification** (risk tiers)
- `ROUND`, percentage calculations, `ORDER BY MIN()`
- Relational modelling — primary keys, foreign keys, normalization
- Schema-qualified queries & safe CSV import

---

## 📁 Repository Structure

```
CampusHire-SQL/
├── README.md
├── data/
│   └── college_student_placement_dataset.csv
├── er_diagram/
│   └── campushire_erd.png
└── SQL/
    ├── database.sql      # CREATE DATABASE
    ├── tables.sql        # CREATE TABLE (colleges, students) + constraints
    ├── queries.sql       # data loading / setup
    └── analysis.sql      # the 7 analysis queries (with insights)
```

---

## ▶️ How to Run

1. Create the database and tables:
   ```sql
   SOURCE SQL/database.sql;
   SOURCE SQL/tables.sql;
   ```
2. Load the dataset (`LOAD DATA LOCAL INFILE`) — see `SQL/queries.sql`.
3. Run the analysis:
   ```sql
   SOURCE SQL/analysis.sql;
   ```

---

## 🧾 Note on the Data

Several factors show *unusually clean* threshold effects (sharp jumps at round numbers like CGPA 8, communication 8, and 2 projects) with near-perfect 0% / 99.65% separation in the risk model. In real-world data, effects are noisier and more gradual — so this is almost certainly a **generated / educational dataset** where placement was produced from underlying rules.

That doesn't reduce the project's value as a **SQL and analytical showcase** — the combined risk model effectively **recovered the dataset's own logic**. The findings here demonstrate the *analysis approach*; they are not presented as real-world discoveries.

---

## 👤 Author

**Gangadhar Kurmadasu** — B.Tech, Computer Engineering
🔗 [LinkedIn](https://www.linkedin.com/in/gangadhar-kurmadasu)

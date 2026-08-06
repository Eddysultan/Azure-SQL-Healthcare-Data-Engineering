<p align="center">
  <img src="images/00_hero_banner.png" alt="Azure SQL Healthcare Data Engineering Pipeline" width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Azure-SQL%20Database-0078D4?style=flat-square&logo=microsoftazure&logoColor=white" alt="Azure SQL">
  <img src="https://img.shields.io/badge/SQL%20Server-SSMS-CC2927?style=flat-square&logo=microsoftsqlserver&logoColor=white" alt="SQL Server">
  <img src="https://img.shields.io/badge/SSMS-Management%20Studio-CC2927?style=flat-square" alt="SSMS">
  <img src="https://img.shields.io/badge/Dataset-MIMIC--III-6E56CF?style=flat-square" alt="MIMIC-III">
  <img src="https://img.shields.io/badge/Status-Complete-2EA043?style=flat-square" alt="Status: Complete">
  <img src="https://img.shields.io/badge/License-MIT-lightgrey?style=flat-square" alt="MIT License">
</p>

<h1 align="center">Azure SQL Healthcare Data Engineering Pipeline</h1>

<p align="center">
  End-to-end ETL pipeline that takes raw clinical data from the MIMIC-III Critical Care Database,
  validates and normalizes it in Azure SQL Database, and turns it into healthcare operational insights via SQL analytics.
</p>

<p align="center">
  <a href="#-highlights">Highlights</a> •
  <a href="#-key-metrics">Key Metrics</a> •
  <a href="#-architecture">Architecture</a> •
  <a href="#-featured-query">Featured Query</a> •
  <a href="#-what-i-learned">What I Learned</a> •
  <a href="#-skills-demonstrated">Skills</a> •
  <a href="docs/Azure_SQL_Healthcare_Flagship_Report.pdf">Full Report</a>
</p>

---

## ⚡ Highlights

*A 30-second summary for recruiters and hiring managers.*

- 🏗️ **Built a full ETL pipeline** — raw CSV → staging → validated → normalized production schema — on **Azure SQL Database**.
- ✅ **100% data integrity** — every one of the 2,632 source records reconciled successfully from staging to production (see [Data Reconciliation](#-data-reconciliation)).
- 🔗 **Enforced relational integrity** — primary/foreign key constraints across a 5-table normalized schema (patients, admissions, diagnoses, procedures, ICU stays).
- 📊 **Delivered operational healthcare insights** — length of stay, ICU utilization, readmissions, and mortality — using hand-written analytical SQL, not a BI tool doing the work for me.
- 🧪 **Validated data quality at every stage** — duplicate detection, NULL checks, candidate key validation, and referential integrity checks before anything touched production.
- 📁 **Fully documented and reproducible** — every step captured in versioned `.sql` scripts, an ERD, and a [written project report](docs/Azure_SQL_Healthcare_Flagship_Report.pdf).

---

## 📊 Key Metrics

<p align="center">

| 🧑‍⚕️ Patients | 🏥 Admissions | 🩺 Diagnoses | 🔧 Procedures | 🛏️ ICU Stays | ✅ Data Loss |
|:---:|:---:|:---:|:---:|:---:|:---:|
| **100** | **129** | **1,761** | **506** | **136** | **0%** |

</p>

All 2,632 records across five clinical entities migrated from staging to production with a **100% reconciliation match** — no dropped or duplicated rows at any stage of the pipeline.

---

## 🏗️ Architecture

<p align="center">
  <img src="images/01_architecture.png" alt="Pipeline Architecture" width="80%">
</p>

The pipeline follows a traditional enterprise ETL workflow:

```
MIMIC-III CSV Files
        │
        ▼
Azure SQL Database
        │
        ▼
Staging Schema  ──────────►  Data Profiling & Validation
        │                              │
        ▼                              ▼
Normalized Production Schema (dbo)  ◄──┘
        │
        ▼
SQL Analytics
        │
        ▼
Business Insights
```

### Tech Stack

| Layer | Technology | Purpose |
|---|---|---|
| ☁️ Cloud Infrastructure | Microsoft Azure | Hosting environment |
| 🗄️ Database | Azure SQL Database | Cloud-hosted relational database |
| 🛠️ Development | SQL Server Management Studio (SSMS) | Database development & administration |
| 📝 ETL & Analytics | T-SQL | Transformation, validation, and analysis |
| 📐 Documentation | Draw.io | Architecture and ERD diagrams |
| 🔀 Version Control | Git & GitHub | Source control and portfolio hosting |
| 📦 Dataset | MIMIC-III Critical Care Database | Real-world de-identified clinical data |

---

## 🗃️ Dataset

This project uses a subset of the **MIMIC-III Critical Care Database**, covering:

- Patients
- Admissions
- ICU Stays
- Diagnoses
- Procedures

---

## 🔄 Data Engineering Workflow

### Step 1 — Raw Data Import
Healthcare CSV files were imported into Azure SQL **staging** tables (`sql/01_Create_Staging.sql`):

`staging.patients` · `staging.admissions` · `staging.icustays` · `staging.diagnoses_icd` · `staging.procedures_icd`

### Step 2 — Data Profiling
Staged tables were profiled for structure, completeness, and candidate keys (`sql/02_Data_Profiling.sql`).

### Step 3 — Production Schema Creation
The normalized production schema (`dbo`) was created, with primary/foreign keys enforcing referential integrity (`sql/03_Create_Production_Tables.sql`):

`dbo.patients` · `dbo.admissions` · `dbo.diagnoses` · `dbo.procedures` · `dbo.icustays`

### Step 4 — Load to Production
Records were loaded from staging into the production schema (`sql/04_Load_Production.sql`).

<p align="center">
  <img src="images/04_database_structure.png" alt="Database Structure" width="80%">
</p>

### Step 5 — Data Validation & Reconciliation
Loaded data was validated and row counts reconciled between staging and production (`sql/05_Data_Validation.sql`):

- 🔁 Duplicate detection
- ❓ NULL validation
- 🔑 Candidate key validation
- 🆔 Primary key verification
- 🔗 Referential integrity verification

### Step 6 — SQL Analytics
Analytical queries were run against the validated production schema (`sql/06_SQL_Analytics.sql`), with output captured in [`/results`](results).

---

## 🧬 Entity Relationship Diagram

<p align="center">
  <img src="images/05_ERD.png" alt="Entity Relationship Diagram" width="80%">
</p>

**Relationships:**
- Patient → Admissions
- Admission → Diagnoses
- Admission → Procedures
- Admission → ICU Stays

---

## ✅ Data Reconciliation

Row counts were reconciled between staging and production after every load to confirm zero data loss:

| Table | Staging | Production | Match |
|---|:---:|:---:|:---:|
| Patients | 100 | 100 | ✅ |
| Admissions | 129 | 129 | ✅ |
| Diagnoses | 1,761 | 1,761 | ✅ |
| Procedures | 506 | 506 | ✅ |
| ICU Stays | 136 | 136 | ✅ |

<p align="center">
  <img src="images/06_data_validation_reconciliation.png" alt="Data Validation & Reconciliation" width="80%">
</p>

---

## 🔍 Featured Query

**Question:** *Does average hospital length of stay differ by admission type?*

This query joins the production `admissions` table, calculates length of stay in days, and aggregates by admission type — the kind of question a hospital operations team asks when planning staffing and bed capacity.

```sql
SELECT
    a.admission_type,
    COUNT(*)                                        AS total_admissions,
    ROUND(AVG(DATEDIFF(HOUR, a.admittime, a.dischtime)) / 24.0, 2) AS avg_length_of_stay_days
FROM dbo.admissions AS a
WHERE a.dischtime IS NOT NULL
GROUP BY a.admission_type
ORDER BY avg_length_of_stay_days DESC;
```

**Actual output** (see [`results/average_hospital_los_by_admission_type.csv`](results/average_hospital_los_by_admission_type.csv)):

| admission_type | total_admissions | avg_length_of_stay_days |
|---|:---:|:---:|
| ELECTIVE | 8 | 11.67 |
| EMERGENCY | 119 | 9.23 |
| URGENT | 2 | 6.26 |

*Full analytics suite (`sql/06_SQL_Analytics.sql`) also covers ICU utilization, most common diagnoses/procedures, 30-day readmission analysis, in-hospital mortality, and admission-type distribution — all with output captured in [`/results`](results).*

<p align="center">
  <img src="images/07_SQL_analytics_example.png" alt="SQL Analytics Example" width="80%">
</p>

---

## 💡 Example Operational Insights

*What the data in this sample actually shows — see [`/results`](results) for the full CSV output behind each figure.*

- 🚑 **Admissions skew heavily toward emergency** — 92.25% emergency vs. 6.2% elective vs. 1.55% urgent ([`admission_type_distribution.csv`](results/admission_type_distribution.csv)).
- 📅 **Average length of stay differs by admission type** — elective admissions averaged 11.67 days vs. 9.23 days for emergency ([`average_hospital_los_by_admission_type.csv`](results/average_hospital_los_by_admission_type.csv)).
- 🩺 **Top diagnosis codes identified** — hypertension (4019), atrial fibrillation (42731), and acute kidney injury (5849) were the three most frequent ([`top_10_most_frequent_diagnosis_codes.csv`](results/top_10_most_frequent_diagnosis_codes.csv)).
- 🛏️ **Average ICU length of stay: 4.45 days** ([`average_icu_length_of_stay.csv`](results/average_icu_length_of_stay.csv)) — the kind of metric that supports bed and capacity planning.
- 🔁 **30-day readmission rate: 8.53%** (11 of 129 eligible admissions) ([`thirty_day_readmission_analysis.csv`](results/thirty_day_readmission_analysis.csv)).
- ⚰️ **In-hospital mortality: 31.01%** (40 of 129 admissions) ([`in_hospital_mortality_by_admission.csv`](results/in_hospital_mortality_by_admission.csv)) — reflects the acuity of this ICU-derived MIMIC-III sample, not general hospital mortality.

---

## 🎓 What I Learned

Building this pipeline end-to-end — not just querying a clean dataset, but taking it from raw CSVs to a validated production schema — surfaced a few things you don't fully appreciate until you've done it yourself:

- **Data validation is most of the work.** Writing the analytical queries at the end was the easy part. The bulk of the effort — and the bulk of the real-world value — was in the staging layer: catching duplicates, NULLs, and broken candidate keys *before* they could corrupt downstream analysis.
- **Reconciliation isn't optional.** Row-count reconciliation between staging and production forced me to be honest about whether the ETL actually worked, rather than assuming it did because no error was thrown.
- **Normalization decisions have downstream consequences.** Structuring `admissions` as the central fact-like table (with diagnoses, procedures, and ICU stays hanging off it) made every analytical query afterward simpler — a schema decision made early paid off repeatedly later.
- **Documentation is part of the deliverable, not an afterthought.** Writing the ERD and workflow diagrams alongside the SQL (not after) kept the schema design honest and made the project genuinely reusable, not just a one-time script.
- **This mirrors real healthcare data engineering constraints.** Referential integrity and data quality aren't academic exercises in this domain — a broken foreign key or an unvalidated duplicate can quietly distort a mortality rate or readmission metric that someone downstream makes a real decision on.

---

## 📈 Results

Every analytical query's output is captured as a CSV in [`/results`](results), so every number in this README and the full report is independently checkable:

| File | Contents |
|---|---|
| `admission_type_distribution.csv` | Count and % share by admission type |
| `average_hospital_los_by_admission_type.csv` | Avg. length of stay by admission type |
| `average_icu_length_of_stay.csv` | Avg. ICU length of stay |
| `diagnoses_per_admission.csv` | Diagnosis count per admission |
| `in_hospital_mortality_by_admission.csv` | In-hospital mortality count and rate |
| `patients_with_multiple_admissions.csv` | Patients with more than one admission |
| `procedures_per_admission.csv` | Procedure count per admission |
| `thirty_day_readmission_analysis.csv` | 30-day readmission count and rate |
| `top_10_longest_hospital_stays.csv` | 10 longest admissions by length of stay |
| `top_10_most_frequent_diagnosis_codes.csv` | 10 most common ICD-9 codes |

---

## 🛠️ Skills Demonstrated

*Organized to match how these skills typically appear in Data Engineer job descriptions.*

**Cloud & Database Platforms**
`Azure SQL Database` · `Cloud Database Administration` · `SQL Server Management Studio (SSMS)`

**Data Engineering & ETL**
`ETL Pipeline Design` · `Staging-to-Production Workflows` · `Data Profiling` · `Data Validation` · `Data Reconciliation`

**Data Modeling**
`Relational/Dimensional Modeling` · `Schema Normalization` · `Primary/Foreign Key Design` · `Referential Integrity`

**SQL & Analytics**
`Advanced T-SQL` · `Aggregation & Window Functions` · `Healthcare Operational Analytics`

**Engineering Practice**
`Version Control (Git/GitHub)` · `Technical Documentation` · `Reproducible Workflows`

---

## 📁 Repository Structure

```
Azure-SQL-Healthcare-Data-Engineering
│
├── README.md
├── LICENSE
│
├── docs
│   ├── Azure_SQL_Healthcare_Flagship_Report.pdf
│   └── Azure_SQL_Healthcare_Report.docx
│
├── images
│   ├── 00_hero_banner.png
│   ├── 01_architecture.png
│   ├── 02_Azure_resource.png
│   ├── 03_azure_database_overview.png
│   ├── 04_database_structure.png
│   ├── 05_ERD.png
│   ├── 06_data_validation_reconciliation.png
│   ├── 07_SQL_analytics_example.png
│   └── healthcare data engineering architecture.drawio
│
├── results
│   ├── admission_type_distribution.csv
│   ├── average_hospital_los_by_admission_type.csv
│   ├── average_icu_length_of_stay.csv
│   ├── diagnoses_per_admission.csv
│   ├── in_hospital_mortality_by_admission.csv
│   ├── patients_with_multiple_admissions.csv
│   ├── procedures_per_admission.csv
│   ├── thirty_day_readmission_analysis.csv
│   ├── top_10_longest_hospital_stays.csv
│   └── top_10_most_frequent_diagnosis_codes.csv
│
└── sql
    ├── 01_Create_Staging.sql
    ├── 02_Data_Profiling.sql
    ├── 03_Create_Production_Tables.sql
    ├── 04_Load_Production.sql
    ├── 05_Data_Validation.sql
    └── 06_SQL_Analytics.sql
```

---

## 🚀 Future Enhancements

- [ ] Azure Data Factory pipeline automation
- [ ] Power BI dashboards on top of the production schema
- [ ] Stored procedures for repeatable analytics
- [ ] SQL indexing & performance optimization
- [ ] CI/CD deployment for schema changes
- [ ] Azure Synapse Analytics integration
- [ ] Microsoft Fabric Lakehouse + OneLake ingestion

---

## 👤 Author

**Edidiong Akpan**
Graduate Research Assistant · Data Engineer · Machine Learning Researcher

[GitHub](https://github.com/Eddysultan) · [LinkedIn](https://www.linkedin.com/in/edidiong-akpan-ea/)

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).

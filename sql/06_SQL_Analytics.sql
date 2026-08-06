/* Healthcare operational analytics. */

-- 1. Admission type distribution
SELECT admission_type,
       COUNT(*) AS admission_count,
       ROUND(100.0 * COUNT(*) /
             NULLIF((SELECT COUNT(*) FROM dbo.admissions), 0), 2)
             AS admission_percentage
FROM dbo.admissions
GROUP BY admission_type
ORDER BY admission_count DESC;
GO

-- 2. Average hospital LOS by admission type
SELECT admission_type,
       COUNT(*) AS admission_count,
       ROUND(AVG(DATEDIFF(MINUTE, admittime, dischtime) / 1440.0), 2)
           AS average_length_of_stay_days
FROM dbo.admissions
WHERE dischtime IS NOT NULL
GROUP BY admission_type
ORDER BY average_length_of_stay_days DESC;
GO

-- 3. Average ICU LOS
SELECT ROUND(AVG(CAST(los AS FLOAT)), 2) AS average_icu_los_days
FROM dbo.icustays
WHERE los IS NOT NULL;
GO

-- 4. Patients with multiple admissions
SELECT subject_id, COUNT(*) AS admission_count
FROM dbo.admissions
GROUP BY subject_id
HAVING COUNT(*) > 1
ORDER BY admission_count DESC;
GO

-- 5. Top 10 diagnosis codes
SELECT TOP 10 icd9_code, COUNT(*) AS diagnosis_count
FROM dbo.diagnoses
WHERE icd9_code IS NOT NULL
GROUP BY icd9_code
ORDER BY diagnosis_count DESC, icd9_code;
GO

-- 6. Diagnoses per admission
SELECT hadm_id, COUNT(*) AS diagnosis_count
FROM dbo.diagnoses
GROUP BY hadm_id
ORDER BY diagnosis_count DESC, hadm_id;
GO

-- 7. Procedures per admission
SELECT hadm_id, COUNT(*) AS procedure_count
FROM dbo.procedures
GROUP BY hadm_id
ORDER BY procedure_count DESC, hadm_id;
GO

-- 8. Top 10 longest hospital stays
SELECT TOP 10 hadm_id, subject_id,
       ROUND(DATEDIFF(MINUTE, admittime, dischtime) / 1440.0, 2)
           AS length_of_stay_days
FROM dbo.admissions
WHERE dischtime IS NOT NULL
ORDER BY length_of_stay_days DESC;
GO

-- 9. Unadjusted 30-day readmission analysis
WITH admission_sequence AS (
    SELECT subject_id, hadm_id, admittime, dischtime,
           LEAD(hadm_id) OVER (
               PARTITION BY subject_id ORDER BY admittime
           ) AS next_hadm_id,
           LEAD(admittime) OVER (
               PARTITION BY subject_id ORDER BY admittime
           ) AS next_admittime
    FROM dbo.admissions
    WHERE dischtime IS NOT NULL
),
readmission_flags AS (
    SELECT subject_id, hadm_id AS index_admission, next_hadm_id,
           CASE WHEN next_admittime > dischtime
                     AND next_admittime <= DATEADD(DAY, 30, dischtime)
                THEN 1 ELSE 0 END AS readmitted_within_30_days
    FROM admission_sequence
)
SELECT COUNT(*) AS eligible_index_admissions,
       SUM(readmitted_within_30_days) AS thirty_day_readmissions,
       ROUND(100.0 * SUM(readmitted_within_30_days) /
             NULLIF(COUNT(*), 0), 2) AS readmission_rate_percent
FROM readmission_flags;
GO

-- 10. Recorded patient mortality
SELECT COUNT(*) AS total_patients,
       SUM(CAST(expire_flag AS INT)) AS deceased_patients,
       ROUND(100.0 * SUM(CAST(expire_flag AS INT)) /
             NULLIF(COUNT(*), 0), 2) AS recorded_mortality_percent
FROM dbo.patients;
GO

-- 11. In-hospital mortality by admission
SELECT COUNT(*) AS total_admissions,
       SUM(CAST(hospital_expire_flag AS INT)) AS inpatient_deaths,
       ROUND(100.0 * SUM(CAST(hospital_expire_flag AS INT)) /
             NULLIF(COUNT(*), 0), 2) AS inpatient_mortality_percent
FROM dbo.admissions;
GO

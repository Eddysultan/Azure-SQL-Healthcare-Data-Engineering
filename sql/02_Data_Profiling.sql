/* Profiles staging tables and validates candidate keys. */

-- PATIENTS
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT subject_id) AS distinct_subject_ids,
       SUM(CASE WHEN subject_id IS NULL THEN 1 ELSE 0 END) AS null_subject_ids
FROM staging.patients;
GO

SELECT subject_id, COUNT(*) AS duplicate_count
FROM staging.patients
GROUP BY subject_id
HAVING COUNT(*) > 1;
GO

-- ADMISSIONS
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT row_id) AS distinct_row_ids,
       COUNT(DISTINCT subject_id) AS distinct_subject_ids,
       COUNT(DISTINCT hadm_id) AS distinct_hadm_ids,
       SUM(CASE WHEN hadm_id IS NULL THEN 1 ELSE 0 END) AS null_hadm_ids
FROM staging.admissions;
GO

SELECT hadm_id, COUNT(*) AS duplicate_count
FROM staging.admissions
GROUP BY hadm_id
HAVING COUNT(*) > 1;
GO

-- DIAGNOSES
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT row_id) AS distinct_row_ids,
       COUNT(DISTINCT hadm_id) AS distinct_hadm_ids,
       COUNT(DISTINCT seq_num) AS distinct_seq_numbers,
       COUNT(DISTINCT CONCAT(hadm_id, '-', seq_num)) AS distinct_composite_keys
FROM staging.diagnoses_icd;
GO

SELECT hadm_id, seq_num, COUNT(*) AS duplicate_count
FROM staging.diagnoses_icd
GROUP BY hadm_id, seq_num
HAVING COUNT(*) > 1;
GO

-- PROCEDURES
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT row_id) AS distinct_row_ids,
       COUNT(DISTINCT hadm_id) AS distinct_hadm_ids,
       COUNT(DISTINCT seq_num) AS distinct_seq_numbers,
       COUNT(DISTINCT CONCAT(hadm_id, '-', seq_num)) AS distinct_composite_keys
FROM staging.procedures_icd;
GO

SELECT hadm_id, seq_num, COUNT(*) AS duplicate_count
FROM staging.procedures_icd
GROUP BY hadm_id, seq_num
HAVING COUNT(*) > 1;
GO

-- ICU STAYS
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT icustay_id) AS distinct_icustay_ids,
       COUNT(DISTINCT hadm_id) AS distinct_admissions,
       COUNT(DISTINCT subject_id) AS distinct_subject_ids,
       SUM(CASE WHEN icustay_id IS NULL THEN 1 ELSE 0 END) AS null_icustay_ids
FROM staging.icustays;
GO

SELECT icustay_id, COUNT(*) AS duplicate_count
FROM staging.icustays
GROUP BY icustay_id
HAVING COUNT(*) > 1;
GO

SELECT hadm_id, COUNT(*) AS icu_stays
FROM staging.icustays
GROUP BY hadm_id
HAVING COUNT(*) > 1
ORDER BY icu_stays DESC, hadm_id;
GO

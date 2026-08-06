/* Validates the staging-to-production load. */
SELECT 'patients' AS table_name, COUNT(*) AS row_count FROM dbo.patients
UNION ALL SELECT 'admissions', COUNT(*) FROM dbo.admissions
UNION ALL SELECT 'diagnoses', COUNT(*) FROM dbo.diagnoses
UNION ALL SELECT 'procedures', COUNT(*) FROM dbo.procedures
UNION ALL SELECT 'icustays', COUNT(*) FROM dbo.icustays;
GO

SELECT 'patients' AS table_name,
       (SELECT COUNT(*) FROM staging.patients) AS staging_rows,
       (SELECT COUNT(*) FROM dbo.patients) AS production_rows
UNION ALL
SELECT 'admissions',
       (SELECT COUNT(*) FROM staging.admissions),
       (SELECT COUNT(*) FROM dbo.admissions)
UNION ALL
SELECT 'diagnoses',
       (SELECT COUNT(*) FROM staging.diagnoses_icd),
       (SELECT COUNT(*) FROM dbo.diagnoses)
UNION ALL
SELECT 'procedures',
       (SELECT COUNT(*) FROM staging.procedures_icd),
       (SELECT COUNT(*) FROM dbo.procedures)
UNION ALL
SELECT 'icustays',
       (SELECT COUNT(*) FROM staging.icustays),
       (SELECT COUNT(*) FROM dbo.icustays);
GO

SELECT a.subject_id
FROM dbo.admissions a
LEFT JOIN dbo.patients p ON a.subject_id = p.subject_id
WHERE p.subject_id IS NULL;
GO

SELECT d.hadm_id
FROM dbo.diagnoses d
LEFT JOIN dbo.admissions a ON d.hadm_id = a.hadm_id
WHERE a.hadm_id IS NULL;
GO

SELECT p.hadm_id
FROM dbo.procedures p
LEFT JOIN dbo.admissions a ON p.hadm_id = a.hadm_id
WHERE a.hadm_id IS NULL;
GO

SELECT i.hadm_id
FROM dbo.icustays i
LEFT JOIN dbo.admissions a ON i.hadm_id = a.hadm_id
WHERE a.hadm_id IS NULL;
GO

SELECT i.subject_id
FROM dbo.icustays i
LEFT JOIN dbo.patients p ON i.subject_id = p.subject_id
WHERE p.subject_id IS NULL;
GO

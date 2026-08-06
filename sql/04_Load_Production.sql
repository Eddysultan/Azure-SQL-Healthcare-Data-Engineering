/* Loads data from staging into dbo in parent-to-child order. */
INSERT INTO dbo.patients (subject_id, gender, dob, dod, expire_flag)
SELECT subject_id, gender, CAST(dob AS DATE), CAST(dod AS DATE), expire_flag
FROM staging.patients;
GO

INSERT INTO dbo.admissions (
    hadm_id, subject_id, admittime, dischtime, admission_type,
    admission_location, discharge_location, insurance, language,
    marital_status, ethnicity, hospital_expire_flag
)
SELECT hadm_id, subject_id, admittime, dischtime, admission_type,
       admission_location, discharge_location, insurance, language,
       marital_status, ethnicity, hospital_expire_flag
FROM staging.admissions;
GO

INSERT INTO dbo.diagnoses (hadm_id, seq_num, icd9_code)
SELECT hadm_id, seq_num, icd9_code
FROM staging.diagnoses_icd;
GO

INSERT INTO dbo.procedures (hadm_id, seq_num, icd9_code)
SELECT hadm_id, seq_num, icd9_code
FROM staging.procedures_icd;
GO

INSERT INTO dbo.icustays (icustay_id, hadm_id, subject_id, intime, outtime, los)
SELECT icustay_id, hadm_id, subject_id, intime, outtime, los
FROM staging.icustays;
GO

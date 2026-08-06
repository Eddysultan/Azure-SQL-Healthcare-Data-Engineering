/*
Creates the final normalized dbo production tables.
Run only when rebuilding from a clean database.
*/
CREATE TABLE dbo.patients (
    subject_id INT NOT NULL,
    gender CHAR(1) NULL,
    dob DATE NULL,
    dod DATE NULL,
    expire_flag TINYINT NULL,
    CONSTRAINT PK_patients PRIMARY KEY (subject_id)
);
GO

CREATE TABLE dbo.admissions (
    hadm_id INT NOT NULL,
    subject_id INT NOT NULL,
    admittime DATETIME NULL,
    dischtime DATETIME NULL,
    admission_type VARCHAR(50) NULL,
    admission_location VARCHAR(50) NULL,
    discharge_location VARCHAR(50) NULL,
    insurance VARCHAR(50) NULL,
    language VARCHAR(20) NULL,
    marital_status VARCHAR(20) NULL,
    ethnicity VARCHAR(100) NULL,
    hospital_expire_flag TINYINT NULL,
    CONSTRAINT PK_admissions PRIMARY KEY (hadm_id),
    CONSTRAINT FK_admissions_patients
        FOREIGN KEY (subject_id) REFERENCES dbo.patients(subject_id)
);
GO

CREATE TABLE dbo.diagnoses (
    hadm_id INT NOT NULL,
    seq_num INT NOT NULL,
    icd9_code VARCHAR(10) NULL,
    CONSTRAINT PK_diagnoses PRIMARY KEY (hadm_id, seq_num),
    CONSTRAINT FK_diagnoses_admissions
        FOREIGN KEY (hadm_id) REFERENCES dbo.admissions(hadm_id)
);
GO

CREATE TABLE dbo.procedures (
    hadm_id INT NOT NULL,
    seq_num INT NOT NULL,
    icd9_code VARCHAR(10) NULL,
    CONSTRAINT PK_procedures PRIMARY KEY (hadm_id, seq_num),
    CONSTRAINT FK_procedures_admissions
        FOREIGN KEY (hadm_id) REFERENCES dbo.admissions(hadm_id)
);
GO

CREATE TABLE dbo.icustays (
    icustay_id INT NOT NULL,
    hadm_id INT NOT NULL,
    subject_id INT NOT NULL,
    intime DATETIME NULL,
    outtime DATETIME NULL,
    los NUMERIC(10,2) NULL,
    CONSTRAINT PK_icustays PRIMARY KEY (icustay_id),
    CONSTRAINT FK_icustays_admissions
        FOREIGN KEY (hadm_id) REFERENCES dbo.admissions(hadm_id),
    CONSTRAINT FK_icustays_patients
        FOREIGN KEY (subject_id) REFERENCES dbo.patients(subject_id)
);
GO

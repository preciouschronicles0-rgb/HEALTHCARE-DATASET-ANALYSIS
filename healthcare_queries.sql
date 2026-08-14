CREATE TABLE healthcaredb (
    Name VARCHAR(255),
    Age INT,
    Gender VARCHAR(50),
    Blood_Type VARCHAR(50),
    Medical_Condition TEXT,
    Date_of_Admission DATE,
    Doctor VARCHAR(255),
    Hospital VARCHAR(255),
    Insurance_Provider VARCHAR(255),
    Billing_Amount DECIMAL(10, 2),
    Room_Number INT,
    Admission_Type VARCHAR(100),
    Discharge_Date DATE,
    Medication TEXT,
    Test_Results TEXT
);
COPY healthcaredb
 FROM 'C:\temp\healthcare_dataset.csv' 
 DELIMITER ','
  CSV HEADER;

**COUNTING MISSINGVALUES**
  SELECT
SUM(CASE WHEN Name IS NULL THEN 1 ELSE 0 END) AS Missing_Name,
SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS Missing_Age,
SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS Missing_Gender
FROM healthcaredb;

**COUNTING DUPLICATES**
Select *,
COUNT(*)
FROM healthcaredb
GROUP BY Name, Age, Gender, Blood_Type, Medical_Condition, Date_of_Admission, Doctor, Hospital, Insurance_Provider, Billing_Amount, Room_Number, Admission_Type, Discharge_Date, Medication, Test_Results
HAVING COUNT(*) > 1;

** MEDICAL CONDITIONS**
SELECT DISTINCT Medical_Condition
FROM healthcaredb;

** AGE **
SELECT
MIN(Age),
MAX(Age),
AVG(Age)
FROM healthcaredb;

**PATIENTS**
SELECT COUNT(*)
FROM healthcaredb;

**GENDER**
SELECT Gender,
COUNT(*) AS Patients
FROM healthcaredb
GROUP BY Gender;

**BLOOD_TYPE**
SELECT Blood_Type,
COUNT(*) AS Total
FROM healthcaredb
GROUP BY Blood_Type
ORDER BY Total DESC;

**MEDICAL CONDITIONS**
SELECT Medical_Condition,
COUNT(*) AS Cases
FROM healthcaredb
GROUP BY Medical_Condition
ORDER BY Cases DESC;

**AVERAGE AGE BYGENDER**
SELECT
Gender,
AVG(Age) AS Average_Age
FROM healthcaredb
GROUP BY Gender;

**HOSPITALS**
SELECT
Hospital,
COUNT(*) AS Patients
FROM healthcaredb
GROUP BY Hospital
ORDER BY Patients DESC;

**INSURANCE PROVIDERS**
SELECT
Insurance_Provider,
COUNT(*) AS Total
FROM healthcaredb
GROUP BY Insurance_Provider
ORDER BY Total DESC;

**AVERAGE BILLING AMOUNTBY MEDICAL CONDITION**
SELECT
Medical_Condition,
ROUND(AVG(Billing_Amount),2) AS Avg_Bill
FROM healthcaredb
GROUP BY Medical_Condition
ORDER BY Avg_Bill DESC;

**TOP10 PATIENTSBY BILLING AMOUNT**
SELECT
Name,
Medical_Condition,
Billing_Amount
FROM healthcaredb
ORDER BY Billing_Amount DESC
LIMIT 10;

**TOP10 DOCTORS BYNUMBER OF PATIENTS**
SELECT
Doctor,
COUNT(*) AS Patients
FROM healthcaredb
GROUP BY Doctor
ORDER BY Patients DESC;

**AVERAGELENGTH OF STAY**
SELECT
AVG(Discharge_Date - Date_of_Admission) 
AS Average_Stay
FROM healthcaredb;

**AVERAGELENGTH OF STAYBY MEDICAL CONDITION**
SELECT
Medical_Condition,
AVG(Discharge_Date - Date_of_Admission) 
AS Avg_Days
FROM healthcaredb
GROUP BY Medical_Condition
ORDER BY Avg_Days DESC;

**ADMISSIONTYPE**
SELECT
Admission_Type,
COUNT(*) AS Total
FROM healthcaredb
GROUP BY Admission_Type;

**REVENUEBY INSURANCEPROVIDER**
SELECT
Insurance_Provider,
SUM(Billing_Amount) AS Revenue
FROM healthcaredb
GROUP BY Insurance_Provider
ORDER BY Revenue DESC;

**REVENUEBY HOSPITAL**
SELECT *,
RANK() OVER(ORDER BY Billing_Amount DESC)
 AS Ranking
FROM healthcaredb;


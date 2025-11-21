-- ============================================
-- HOSPITAL MANAGEMENT SYSTEM
-- Database Schema and Query Implementation
-- ============================================

-- Create Database
CREATE DATABASE Project_FINAL;
USE Project_FINAL;

-- ============================================
-- TABLE CREATION
-- ============================================

-- 1. Patients Table
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    dob DATE,
    gender ENUM('Male', 'Female', 'Other'),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    address TEXT,
    registration_date DATE DEFAULT (CURRENT_DATE)
);

-- 2. Doctors Table
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    available_days VARCHAR(50),
    consultation_fee DECIMAL(10, 2)
);

-- 3. Appointments Table
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status ENUM('Scheduled', 'Completed', 'Cancelled'),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

-- 4. Medical_Records Table
CREATE TABLE Medical_Records (
    record_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    diagnosis TEXT,
    prescription TEXT,
    treatment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

-- 5. Billing Table
CREATE TABLE Billing (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    appointment_id INT,
    amount DECIMAL(10, 2),
    payment_status ENUM('Paid', 'Pending', 'Cancelled'),
    payment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

-- 6. Departments Table
CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL
);

-- 7. Doctor_Department Mapping Table
CREATE TABLE Doctor_Department (
    doctor_id INT,
    department_id INT,
    PRIMARY KEY (doctor_id, department_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- ============================================
-- SAMPLE DATA INSERTION
-- ============================================

-- Insert Departments
INSERT INTO Departments (department_name) VALUES
('Cardiology'),
('Neurology'),
('Dermatology'),
('Pediatrics'),
('Orthopedics');

-- Insert Doctors
INSERT INTO Doctors (name, specialization, phone_number, email, available_days, consultation_fee) VALUES
('Dr. Sarah Johnson', 'Cardiology', '555-0101', 'sarah.j@hospital.com', 'Mon-Fri', 1500.00),
('Dr. Michael Chen', 'Neurology', '555-0102', 'michael.c@hospital.com', 'Tue-Sat', 1200.00),
('Dr. Emily Davis', 'Dermatology', '555-0103', 'emily.d@hospital.com', 'Mon-Wed', 800.00),
('Dr. James Wilson', 'Cardiology', '555-0104', 'james.w@hospital.com', 'Mon-Fri', 1400.00),
('Dr. Lisa Anderson', 'Pediatrics', '555-0105', 'lisa.a@hospital.com', 'Wed-Sun', 900.00);

-- Map Doctors to Departments
INSERT INTO Doctor_Department (doctor_id, department_id) VALUES
(1, 1), (2, 2), (3, 3), (4, 1), (5, 4);

-- Insert Patients
INSERT INTO Patients (name, dob, gender, phone_number, email, address, registration_date) VALUES
('John Smith', '1985-03-15', 'Male', '555-1001', 'john.s@email.com', '123 Main St', '2024-01-15'),
('Maria Garcia', '1990-07-22', 'Female', '555-1002', 'maria.g@email.com', '456 Oak Ave', '2024-02-20'),
('David Lee', '1978-11-30', 'Male', '555-1003', 'david.l@email.com', '789 Pine Rd', '2024-03-10'),
('Susan Brown', '1995-05-18', 'Female', '555-1004', 'susan.b@email.com', '321 Elm St', '2023-12-05'),
('Robert Taylor', '1982-09-25', 'Male', '555-1005', 'robert.t@email.com', '654 Maple Dr', '2024-04-12');

SELECT * FROM Patients;

-- Insert Appointments
INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status) VALUES
(1, 1, '2024-10-15', 'Completed'),
(2, 3, '2024-10-20', 'Scheduled'),
(3, 2, '2024-09-25', 'Completed'),
(4, 1, '2024-11-05', 'Scheduled'),
(5, 4, '2024-08-10', 'Cancelled'),
(1, 2, '2024-11-10', 'Scheduled'),
(2, 1, '2024-10-30', 'Completed');

SELECT * FROM Appoinments;


-- Insert Medical Records
INSERT INTO Medical_Records (patient_id, doctor_id, diagnosis, prescription, treatment_date) VALUES
(1, 1, 'Hypertension', 'Amlodipine 5mg daily', '2024-10-15'),
(3, 2, 'Migraine', 'Sumatriptan 50mg as needed', '2024-09-25'),
(4, 1, 'Arrhythmia', 'Beta-blocker medication', '2024-01-20'),
(1, 1, 'High cholesterol', 'Statin therapy', '2024-03-10'),
(2, 3, 'Eczema', 'Topical corticosteroid', '2024-10-30'),
(4, 4, 'Chest pain evaluation', 'Aspirin therapy', '2024-02-15');

SELECT * FROM Medical_Records;


-- Insert Billing Records
INSERT INTO Billing (patient_id, appointment_id, amount, payment_status, payment_date) VALUES
(1, 1, 1500.00, 'Paid', '2024-10-15'),
(2, 2, 800.00, 'Pending', NULL),
(3, 3, 1200.00, 'Paid', '2024-09-25'),
(4, 4, 1500.00, 'Pending', NULL),
(5, 5, 1400.00, 'Cancelled', NULL),
(1, 6, 1200.00, 'Paid', '2024-11-10'),
(2, 7, 1500.00, 'Paid', '2024-10-30');

SELECT * FROM Billing;

-- ============================================
-- TASK 1: CRUD OPERATIONS (Low Weightage)
-- ============================================

-- Insert new patient
INSERT INTO Patients (name, dob, gender, phone_number, email, address) 
VALUES ('Alice Williams', '1988-04-12', 'Female', '555-1006', 'alice.w@email.com', '987 Cedar Ln');

-- Insert new doctor
INSERT INTO Doctors (name, specialization, phone_number, email, available_days, consultation_fee)
VALUES ('Dr. Thomas Martin', 'Orthopedics', '555-0106', 'thomas.m@hospital.com', 'Mon-Fri', 1100.00);

-- Insert new appointment
INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status)
VALUES (1, 3, '2024-12-01', 'Scheduled');

-- Update patient address when they change addresses
UPDATE Patients 
SET address = '999 New Address St' 
WHERE patient_id = 1;

-- Delete cancelled appointments older than 6 months
DELETE FROM Appointments 
WHERE status = 'Cancelled' 
  AND appointment_date < DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

-- ============================================
-- TASK 2: SQL CLAUSES (Low Weightage)
-- ============================================

-- Find all patients registered in the last year
SELECT * FROM Patients 
WHERE registration_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

-- Get the top 5 highest-paying patients
SELECT p.patient_id, p.name, SUM(b.amount) as total_paid
FROM Patients p
JOIN Billing b ON p.patient_id = b.patient_id
WHERE b.payment_status = 'Paid'
GROUP BY p.patient_id, p.name
ORDER BY total_paid DESC
LIMIT 5;

-- Retrieve doctors who charge more than 1000
SELECT * FROM Doctors 
WHERE consultation_fee > 1000;

-- ============================================
-- TASK 3: SQL OPERATORS (Medium Weightage)
-- ============================================

-- Find appointments where status = 'Scheduled' AND doctor_id = 3
SELECT * FROM Appointments 
WHERE status = 'Scheduled' AND doctor_id = 3;

-- Retrieve doctors who specialize in Cardiology OR Neurology
SELECT * FROM Doctors 
WHERE specialization = 'Cardiology' OR specialization = 'Neurology';

-- Get patients who have NOT visited in the past year
SELECT p.* FROM Patients p
WHERE NOT EXISTS (
    SELECT 1 FROM Appointments a 
    WHERE a.patient_id = p.patient_id 
      AND a.appointment_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
);

-- ============================================
-- TASK 4: SORTING & GROUPING (Medium Weightage)
-- ============================================

-- List all doctors sorted by specialization
SELECT * FROM Doctors 
ORDER BY specialization;

-- Display the number of patients assigned to each doctor
SELECT d.doctor_id, d.name, d.specialization, COUNT(DISTINCT a.patient_id) as patient_count
FROM Doctors d
LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name, d.specialization
ORDER BY patient_count DESC;

-- Show total revenue generated per department
SELECT dep.department_name, SUM(b.amount) as total_revenue
FROM Departments dep
JOIN Doctor_Department dd ON dep.department_id = dd.department_id
JOIN Doctors d ON dd.doctor_id = d.doctor_id
JOIN Appointments a ON d.doctor_id = a.doctor_id
JOIN Billing b ON a.appointment_id = b.appointment_id
WHERE b.payment_status = 'Paid'
GROUP BY dep.department_name
ORDER BY total_revenue DESC;

-- ============================================
-- TASK 5: AGGREGATE FUNCTIONS (High Weightage)
-- ============================================

-- Find the total revenue collected
SELECT SUM(amount) as total_revenue 
FROM Billing 
WHERE payment_status = 'Paid';

-- Identify the most visited doctor
SELECT d.doctor_id, d.name, d.specialization, COUNT(a.appointment_id) as visit_count
FROM Doctors d
JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name, d.specialization
ORDER BY visit_count DESC
LIMIT 1;

-- Calculate the average consultation fee
SELECT AVG(consultation_fee) as avg_consultation_fee 
FROM Doctors;

-- ============================================
-- TASK 6: PRIMARY & FOREIGN KEYS (High Weightage)
-- ============================================

-- Ensure medical records are linked to correct patients and doctors
SELECT mr.record_id, p.name as patient_name, d.name as doctor_name, 
       mr.diagnosis, mr.treatment_date
FROM Medical_Records mr
JOIN Patients p ON mr.patient_id = p.patient_id
JOIN Doctors d ON mr.doctor_id = d.doctor_id
ORDER BY mr.treatment_date DESC;

-- Establish relationships between invoices and appointments
SELECT b.invoice_id, p.name as patient_name, a.appointment_date, 
       b.amount, b.payment_status
FROM Billing b
JOIN Patients p ON b.patient_id = p.patient_id
JOIN Appointments a ON b.appointment_id = a.appointment_id
ORDER BY b.invoice_id;

-- ============================================
-- TASK 7: IMPLEMENT JOINS (High Weightage)
-- ============================================

-- Retrieve a list of doctors along with their department names using INNER JOIN
SELECT d.doctor_id, d.name, d.specialization, dep.department_name
FROM Doctors d
INNER JOIN Doctor_Department dd ON d.doctor_id = dd.doctor_id
INNER JOIN Departments dep ON dd.department_id = dep.department_id
ORDER BY dep.department_name, d.name;

-- Get all patients who have completed appointments using LEFT JOIN
SELECT p.patient_id, p.name, a.appointment_date, a.status
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id = a.patient_id
WHERE a.status = 'Completed'
ORDER BY a.appointment_date DESC;

-- Find appointments that have no payments using RIGHT JOIN
SELECT a.appointment_id, a.appointment_date, p.name as patient_name, b.invoice_id
FROM Billing b
RIGHT JOIN Appointments a ON b.appointment_id = a.appointment_id
LEFT JOIN Patients p ON a.patient_id = p.patient_id
WHERE b.invoice_id IS NULL AND a.status != 'Cancelled';

-- Show patients who have never booked an appointment using FULL OUTER JOIN
-- MySQL doesn't support FULL OUTER JOIN directly, so we use UNION
SELECT p.patient_id, p.name, a.appointment_id
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL
UNION
SELECT p.patient_id, p.name, a.appointment_id
FROM Appointments a
RIGHT JOIN Patients p ON a.patient_id = p.patient_id
WHERE a.appointment_id IS NULL;

-- ============================================
-- TASK 8: USE SUBQUERIES (High Weightage)
-- ============================================

-- Find doctors who have handled more than 50 patients
SELECT d.doctor_id, d.name, d.specialization,
       (SELECT COUNT(DISTINCT a.patient_id) 
        FROM Appointments a 
        WHERE a.doctor_id = d.doctor_id) as patient_count
FROM Doctors d
WHERE (SELECT COUNT(DISTINCT a.patient_id) 
       FROM Appointments a 
       WHERE a.doctor_id = d.doctor_id) > 50;

-- Identify the patient who has spent the most on treatments
SELECT p.patient_id, p.name, 
       (SELECT SUM(b.amount) 
        FROM Billing b 
        WHERE b.patient_id = p.patient_id 
          AND b.payment_status = 'Paid') as total_spent
FROM Patients p
ORDER BY total_spent DESC
LIMIT 1;

-- Get appointments where the doctor specializes in Dermatology
SELECT a.*, p.name as patient_name, d.name as doctor_name
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
WHERE a.doctor_id IN (
    SELECT doctor_id FROM Doctors WHERE specialization = 'Dermatology'
);

-- ============================================
-- TASK 9: DATE & TIME FUNCTIONS (High Weightage)
-- ============================================

-- Extract the month from appointment_date to count visits per month
SELECT MONTH(appointment_date) as month, MONTHNAME(appointment_date) as month_name,
       COUNT(*) as visit_count
FROM Appointments
WHERE YEAR(appointment_date) = YEAR(CURDATE())
GROUP BY MONTH(appointment_date), MONTHNAME(appointment_date)
ORDER BY MONTH(appointment_date);

-- Calculate the total hospital stay duration (admission to discharge)
-- Note: Adding admission_date and discharge_date columns for this example
ALTER TABLE Medical_Records ADD COLUMN admission_date DATE;
ALTER TABLE Medical_Records ADD COLUMN discharge_date DATE;

-- Sample calculation query
SELECT patient_id, record_id, 
       DATEDIFF(discharge_date, admission_date) as stay_duration_days
FROM Medical_Records
WHERE admission_date IS NOT NULL AND discharge_date IS NOT NULL;

-- Format treatment_date as DD-MM-YYYY
SELECT record_id, patient_id, 
       DATE_FORMAT(treatment_date, '%d-%m-%Y') as formatted_date,
       diagnosis
FROM Medical_Records;

-- ============================================
-- TASK 10: STRING MANIPULATION (High Weightage)
-- ============================================

-- Convert all patient names to uppercase
SELECT patient_id, UPPER(name) as name_uppercase, email, phone_number
FROM Patients;

-- Trim whitespace from doctor names
SELECT doctor_id, TRIM(name) as trimmed_name, specialization
FROM Doctors;

-- Replace missing phone numbers with "Not Available"
SELECT patient_id, name, 
       COALESCE(phone_number, 'Not Available') as phone_number
FROM Patients;

-- ============================================
-- TASK 11: WINDOW FUNCTIONS (Very High Weightage)
-- ============================================

-- Rank doctors based on the number of patients they have treated
SELECT d.doctor_id, d.name, d.specialization,
       COUNT(DISTINCT a.patient_id) as patient_count,
       RANK() OVER (ORDER BY COUNT(DISTINCT a.patient_id) DESC) as doctor_rank
FROM Doctors d
LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name, d.specialization;

-- Show the cumulative revenue per month
SELECT DATE_FORMAT(payment_date, '%Y-%m') as month,
       SUM(amount) as monthly_revenue,
       SUM(SUM(amount)) OVER (ORDER BY DATE_FORMAT(payment_date, '%Y-%m')) as cumulative_revenue
FROM Billing
WHERE payment_status = 'Paid' AND payment_date IS NOT NULL
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY month;

-- Display the running total of appointments made
SELECT appointment_id, patient_id, doctor_id, appointment_date,
       ROW_NUMBER() OVER (ORDER BY appointment_date) as appointment_number,
       COUNT(*) OVER (ORDER BY appointment_date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) as running_total
FROM Appointments
ORDER BY appointment_date;

-- ============================================
-- TASK 12: SQL CASE EXPRESSIONS (Very High Weightage)
-- ============================================

-- Assign a Patient_Risk_Level based on number of medical records
SELECT p.patient_id, p.name,
       COUNT(mr.record_id) as record_count,
       CASE 
           WHEN COUNT(mr.record_id) > 5 THEN 'High'
           WHEN COUNT(mr.record_id) BETWEEN 3 AND 5 THEN 'Medium'
           ELSE 'Low'
       END as Patient_Risk_Level
FROM Patients p
LEFT JOIN Medical_Records mr ON p.patient_id = mr.patient_id
GROUP BY p.patient_id, p.name
ORDER BY record_count DESC;

-- Categorize doctors by experience level based on consultation fee
SELECT doctor_id, name, specialization, consultation_fee,
       CASE 
           WHEN consultation_fee > 1500 THEN 'Senior'
           WHEN consultation_fee BETWEEN 1000 AND 1500 THEN 'Mid-Level'
           ELSE 'Junior'
       END as Experience_Level
FROM Doctors
ORDER BY consultation_fee DESC;

-- ============================================
-- ADDITIONAL USEFUL QUERIES
-- ============================================

-- View complete patient history
SELECT p.name as patient_name, p.dob, p.gender,
       a.appointment_date, a.status as appointment_status,
       d.name as doctor_name, d.specialization,
       mr.diagnosis, mr.prescription, mr.treatment_date,
       b.amount, b.payment_status
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id = a.patient_id
LEFT JOIN Doctors d ON a.doctor_id = d.doctor_id
LEFT JOIN Medical_Records mr ON p.patient_id = mr.patient_id AND d.doctor_id = mr.doctor_id
LEFT JOIN Billing b ON a.appointment_id = b.appointment_id
ORDER BY p.patient_id, a.appointment_date DESC;

-- Department performance analysis
SELECT dep.department_name,
       COUNT(DISTINCT dd.doctor_id) as doctor_count,
       COUNT(DISTINCT a.appointment_id) as appointment_count,
       SUM(CASE WHEN b.payment_status = 'Paid' THEN b.amount ELSE 0 END) as total_revenue
FROM Departments dep
LEFT JOIN Doctor_Department dd ON dep.department_id = dd.department_id
LEFT JOIN Doctors d ON dd.doctor_id = d.doctor_id
LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
LEFT JOIN Billing b ON a.appointment_id = b.appointment_id
GROUP BY dep.department_name
ORDER BY total_revenue DESC;

-- Monthly appointment trends
SELECT DATE_FORMAT(appointment_date, '%Y-%m') as month,
       COUNT(*) as total_appointments,
       SUM(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END) as completed,
       SUM(CASE WHEN status = 'Scheduled' THEN 1 ELSE 0 END) as scheduled,
       SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) as cancelled
FROM Appointments
GROUP BY DATE_FORMAT(appointment_date, '%Y-%m')
ORDER BY month DESC;
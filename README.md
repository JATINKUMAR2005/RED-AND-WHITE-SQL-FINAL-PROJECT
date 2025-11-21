# Hospital Management System

## Project Overview

A comprehensive MySQL-based Hospital Management System that enables administrators to manage patient records, doctor schedules, appointments, billing, and medical reports. The system supports complete CRUD operations, filtering, sorting, aggregation, key relationships, joins, subqueries, and advanced SQL functions.

---

## Database Schema

### Tables and Relationships

#### 1. **Patients**
Stores patient information and registration details.

| Column | Type | Description |
|--------|------|-------------|
| patient_id | INT (PK) | Unique identifier for each patient |
| name | VARCHAR(100) | Patient's full name |
| dob | DATE | Date of birth |
| gender | ENUM | Gender (Male, Female, Other) |
| phone_number | VARCHAR(15) | Contact number |
| email | VARCHAR(100) | Email address |
| address | TEXT | Residential address |
| registration_date | DATE | Date of registration |

#### 2. **Doctors**
Contains doctor profiles and specializations.

| Column | Type | Description |
|--------|------|-------------|
| doctor_id | INT (PK) | Unique identifier for each doctor |
| name | VARCHAR(100) | Doctor's full name |
| specialization | VARCHAR(100) | Medical specialization |
| phone_number | VARCHAR(15) | Contact number |
| email | VARCHAR(100) | Email address |
| available_days | VARCHAR(50) | Days available for consultation |
| consultation_fee | DECIMAL(10,2) | Consultation charge |

#### 3. **Appointments**
Manages appointment scheduling between patients and doctors.

| Column | Type | Description |
|--------|------|-------------|
| appointment_id | INT (PK) | Unique identifier for each appointment |
| patient_id | INT (FK) | References Patients table |
| doctor_id | INT (FK) | References Doctors table |
| appointment_date | DATE | Scheduled appointment date |
| status | ENUM | Status (Scheduled, Completed, Cancelled) |

#### 4. **Medical_Records**
Stores diagnosis and treatment information.

| Column | Type | Description |
|--------|------|-------------|
| record_id | INT (PK) | Unique identifier for each record |
| patient_id | INT (FK) | References Patients table |
| doctor_id | INT (FK) | References Doctors table |
| diagnosis | TEXT | Medical diagnosis |
| prescription | TEXT | Prescribed medications |
| treatment_date | DATE | Date of treatment |

#### 5. **Billing**
Tracks patient invoices and payment status.

| Column | Type | Description |
|--------|------|-------------|
| invoice_id | INT (PK) | Unique identifier for each invoice |
| patient_id | INT (FK) | References Patients table |
| appointment_id | INT (FK) | References Appointments table |
| amount | DECIMAL(10,2) | Invoice amount |
| payment_status | ENUM | Status (Paid, Pending, Cancelled) |
| payment_date | DATE | Date of payment |

#### 6. **Departments**
Lists hospital departments.

| Column | Type | Description |
|--------|------|-------------|
| department_id | INT (PK) | Unique identifier for each department |
| department_name | VARCHAR(100) | Name of the department |

#### 7. **Doctor_Department** (Mapping Table)
Links doctors to their respective departments.

| Column | Type | Description |
|--------|------|-------------|
| doctor_id | INT (FK) | References Doctors table |
| department_id | INT (FK) | References Departments table |

---

## Entity-Relationship Diagram

```
Patients (1) ----< (M) Appointments (M) >---- (1) Doctors
    |                      |                        |
    |                      |                        |
    |                      |                        |
    v                      v                        v
Medical_Records        Billing              Doctor_Department
                                                    |
                                                    v
                                              Departments
```

---

## Key Features Implemented

### 1. **CRUD Operations** (Low Weightage)
- Insert new patients, doctors, and appointments
- Update patient details when addresses change
- Delete cancelled appointments older than 6 months

### 2. **SQL Clauses** (Low Weightage)
- WHERE: Filter patients registered in the last year
- HAVING: Not explicitly used but incorporated in grouping queries
- LIMIT: Get top 5 highest-paying patients

### 3. **SQL Operators** (Medium Weightage)
- AND: Find scheduled appointments for specific doctor
- OR: Retrieve doctors in Cardiology or Neurology
- NOT: Get patients who haven't visited in the past year

### 4. **Sorting & Grouping** (Medium Weightage)
- ORDER BY: Sort doctors by specialization
- GROUP BY: Count patients per doctor, revenue per department

### 5. **Aggregate Functions** (High Weightage)
- SUM: Calculate total revenue
- COUNT: Identify most visited doctor
- AVG: Calculate average consultation fee
- MAX/MIN: Used in various analytical queries

### 6. **Primary & Foreign Key Relationships** (High Weightage)
- All tables have proper primary keys
- Foreign key constraints ensure data integrity
- Queries demonstrate linked records across tables

### 7. **JOIN Operations** (High Weightage)
- **INNER JOIN**: Doctors with department names
- **LEFT JOIN**: All patients with completed appointments
- **RIGHT JOIN**: Appointments without payments
- **FULL OUTER JOIN**: Patients who never booked (using UNION)

### 8. **Subqueries** (High Weightage)
- Find doctors handling >50 patients
- Identify highest-spending patient
- Get appointments for specific specializations

### 9. **Date & Time Functions** (High Weightage)
- MONTH/MONTHNAME: Extract month from appointment dates
- DATEDIFF: Calculate hospital stay duration
- DATE_FORMAT: Format dates as DD-MM-YYYY

### 10. **String Manipulation Functions** (High Weightage)
- UPPER: Convert patient names to uppercase
- TRIM: Remove whitespace from doctor names
- COALESCE: Replace NULL phone numbers with "Not Available"

### 11. **Window Functions** (Very High Weightage)
- RANK: Rank doctors by patient count
- SUM OVER: Calculate cumulative monthly revenue
- ROW_NUMBER: Display running total of appointments

### 12. **CASE Expressions** (Very High Weightage)
- Patient Risk Level: High (>5 records), Medium (3-5), Low (<3)
- Doctor Experience: Senior (>₹1500), Mid-Level (₹1000-1500), Junior (<₹1000)

---

## Installation Instructions

### Prerequisites
- MySQL Server 5.7+ or 8.0+
- MySQL Workbench (optional, for GUI)
- Command-line access to MySQL

### Setup Steps

1. **Clone or Download the SQL Script**
   ```bash
   # Save the hospital_management.sql file to your local machine
   ```

2. **Connect to MySQL**
   ```bash
   mysql -u root -p
   ```

3. **Execute the Script**
   ```sql
   SOURCE /path/to/hospital_management.sql;
   ```
   
   Or import via MySQL Workbench:
   - File > Run SQL Script
   - Select the `hospital_management.sql` file
   - Click "Run"

4. **Verify Installation**
   ```sql
   USE hospital_management;
   SHOW TABLES;
   ```

---

## Usage Examples

### Query Examples

**Find all scheduled appointments:**
```sql
SELECT p.name as patient, d.name as doctor, a.appointment_date
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
WHERE a.status = 'Scheduled';
```

**Get department-wise revenue:**
```sql
SELECT dep.department_name, SUM(b.amount) as revenue
FROM Departments dep
JOIN Doctor_Department dd ON dep.department_id = dd.department_id
JOIN Doctors d ON dd.doctor_id = d.doctor_id
JOIN Appointments a ON d.doctor_id = a.doctor_id
JOIN Billing b ON a.appointment_id = b.appointment_id
WHERE b.payment_status = 'Paid'
GROUP BY dep.department_name;
```

**Patient medical history:**
```sql
SELECT p.name, mr.diagnosis, mr.prescription, mr.treatment_date, d.name as doctor
FROM Medical_Records mr
JOIN Patients p ON mr.patient_id = p.patient_id
JOIN Doctors d ON mr.doctor_id = d.doctor_id
WHERE p.patient_id = 1
ORDER BY mr.treatment_date DESC;
```

---

## Sample Data

The database includes sample data for:
- **5 Patients** with realistic demographic information
- **5 Doctors** across different specializations
- **5 Departments** (Cardiology, Neurology, Dermatology, Pediatrics, Orthopedics)
- **7 Appointments** with various statuses
- **6 Medical Records** with diagnoses and prescriptions
- **7 Billing Records** with payment tracking

---

## Advanced Features

### Performance Analytics
- Monthly appointment trends
- Department performance comparison
- Doctor productivity rankings
- Patient risk stratification

### Data Integrity
- Foreign key constraints prevent orphaned records
- ENUM types ensure data consistency
- Primary keys guarantee unique records
- Date validations for logical consistency

### Scalability Considerations
- Indexed primary and foreign keys for fast lookups
- Normalized schema reduces data redundancy
- Flexible design allows easy addition of new features

---

## Task Completion Summary

| Task # | Task Description | Weightage | Status |
|--------|------------------|-----------|--------|
| 1 | CRUD Operations | Low | ✅ Complete |
| 2 | SQL Clauses (WHERE, HAVING, LIMIT) | Low | ✅ Complete |
| 3 | SQL Operators (AND, OR, NOT) | Medium | ✅ Complete |
| 4 | Sorting & Grouping | Medium | ✅ Complete |
| 5 | Aggregate Functions | High | ✅ Complete |
| 6 | Primary & Foreign Keys | High | ✅ Complete |
| 7 | JOIN Operations | High | ✅ Complete |
| 8 | Subqueries | High | ✅ Complete |
| 9 | Date & Time Functions | High | ✅ Complete |
| 10 | String Manipulation | High | ✅ Complete |
| 11 | Window Functions | Very High | ✅ Complete |
| 12 | CASE Expressions | Very High | ✅ Complete |

---

## Future Enhancements

Potential additions to the system:
1. **Inventory Management**: Track medical supplies and equipment
2. **Staff Management**: Manage nurses, technicians, and admin staff
3. **Lab Results**: Store and track laboratory test results
4. **Insurance Integration**: Handle insurance claims and coverage
5. **Bed Management**: Track hospital bed availability
6. **Pharmacy Module**: Manage medication inventory and prescriptions
7. **Audit Logs**: Track all data modifications for compliance
8. **Reporting Dashboard**: Generate comprehensive reports

---

## Technical Notes

### MySQL Version Compatibility
- Tested on MySQL 8.0
- Window functions require MySQL 8.0+
- For MySQL 5.7, remove or modify window function queries

### Character Encoding
```sql
ALTER DATABASE hospital_management CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### Backup Recommendations
```bash
mysqldump -u root -p hospital_management > hospital_backup.sql
```

---

## License
This project is created for educational purposes as part of a SQL learning curriculum.

## Author
Created as part of the Hospital Management System project for Red & White Skill Education.

## Contact
For questions or improvements, please refer to the project documentation or contact your instructor.

---

**Note**: This is a demonstration system. For production use, additional security measures, user authentication, and data encryption should be implemented.

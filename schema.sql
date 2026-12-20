CREATE DATABASE IF NOT EXISTS fbs_hospital CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE fbs_hospital;
CREATE TABLE IF NOT EXISTS FBS_users (
 id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100) NOT NULL, email VARCHAR(150) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL, role ENUM('Admin','Nurse','Doctor') NOT NULL, active TINYINT(1) NOT NULL DEFAULT 1,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS FBS_wards (
 id INT AUTO_INCREMENT PRIMARY KEY, ward_name VARCHAR(100) NOT NULL UNIQUE, ward_type VARCHAR(80) NOT NULL,
 floor_no INT NOT NULL DEFAULT 0, daily_charge DECIMAL(10,2) NOT NULL DEFAULT 0,
 description TEXT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CHECK(daily_charge>=0)
);
CREATE TABLE IF NOT EXISTS FBS_beds (
 id INT AUTO_INCREMENT PRIMARY KEY, ward_id INT NOT NULL, bed_number VARCHAR(30) NOT NULL,
 status ENUM('Available','Occupied','Maintenance') NOT NULL DEFAULT 'Available',
 UNIQUE(ward_id,bed_number), CONSTRAINT fk_bed_ward FOREIGN KEY(ward_id) REFERENCES FBS_wards(id) ON DELETE RESTRICT
);
CREATE TABLE IF NOT EXISTS FBS_patients (
 id INT AUTO_INCREMENT PRIMARY KEY, patient_code VARCHAR(30) NOT NULL UNIQUE, full_name VARCHAR(120) NOT NULL,
 gender ENUM('Male','Female','Other') NOT NULL, dob DATE NULL, phone VARCHAR(20) NOT NULL,
 address TEXT NULL, emergency_contact VARCHAR(20) NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS FBS_admissions (
 id INT AUTO_INCREMENT PRIMARY KEY, patient_id INT NOT NULL, doctor_id INT NOT NULL, admitted_by INT NOT NULL,
 bed_id INT NOT NULL, admission_date DATETIME NOT NULL, discharge_date DATETIME NULL,
 diagnosis TEXT NOT NULL, status ENUM('Admitted','Discharged') NOT NULL DEFAULT 'Admitted',
 CONSTRAINT fk_adm_patient FOREIGN KEY(patient_id) REFERENCES FBS_patients(id),
 CONSTRAINT fk_adm_doctor FOREIGN KEY(doctor_id) REFERENCES FBS_users(id),
 CONSTRAINT fk_adm_user FOREIGN KEY(admitted_by) REFERENCES FBS_users(id),
 CONSTRAINT fk_adm_bed FOREIGN KEY(bed_id) REFERENCES FBS_beds(id),
 INDEX(status,admission_date), INDEX(doctor_id,status)
);
CREATE TABLE IF NOT EXISTS FBS_nurse_roster (
 id INT AUTO_INCREMENT PRIMARY KEY, nurse_id INT NOT NULL, ward_id INT NOT NULL,
 shift_date DATE NOT NULL, shift ENUM('Morning','Evening','Night') NOT NULL,
 start_time TIME NOT NULL, end_time TIME NOT NULL, notes VARCHAR(255) NULL,
 UNIQUE(nurse_id,shift_date,shift),
 FOREIGN KEY(nurse_id) REFERENCES FBS_users(id), FOREIGN KEY(ward_id) REFERENCES FBS_wards(id)
);
CREATE TABLE IF NOT EXISTS FBS_bills (
 id INT AUTO_INCREMENT PRIMARY KEY, admission_id INT NOT NULL UNIQUE, days INT NOT NULL,
 daily_rate DECIMAL(10,2) NOT NULL, total_amount DECIMAL(12,2) NOT NULL,
 generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(admission_id) REFERENCES FBS_admissions(id)
);
INSERT IGNORE INTO FBS_users(name,email,password_hash,role) VALUES
('System Admin','admin@fbs.local','$2y$12$cnhnrLvE8XZJ3IHHdMCgaeYX4hMef/dkbkuqctK2WwZvFBct3ccWK','Admin'),
('Nurse Demo','nurse@fbs.local','$2y$12$BFeWVrV4nfQE04sg02GZ8uH7Xwtwz9mMpuEiGOwAPMxwZ6A9VC7ne','Nurse'),
('Dr. Demo','doctor@fbs.local','$2y$12$ceI3a5u49Ek0wVMvdRaWoevskcnvEUHfWa77FZ7F9oks45q//tzwC','Doctor');

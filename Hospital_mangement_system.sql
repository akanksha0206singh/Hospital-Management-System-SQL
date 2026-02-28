CREATE DATABASE hospital_db;
USE hospital_db;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15),
    address VARCHAR(100)
);
Show Tables;

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    specialization VARCHAR(50),
    experience_years INT
);
SHOW TABLES;

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);
SHOW TABLES;

CREATE TABLE Treatments (
    treatment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT,
    diagnosis VARCHAR(100),
    cost DECIMAL(10,2),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);
SHOW TABLES;

CREATE TABLE Billing (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);
SHOW TABLES;

INSERT INTO Patients (name, age, gender, phone, address) VALUES
('Nancy singh',30,'Female','9000000001','Delhi'),
('Priya Verma',25,'Female','9000000002','Mumbai'),
('Amit Singh',40,'Male','9000000003','Lucknow'),
('Neha Gupta',35,'Female','9000000004','Jaipur'),
('Shivam Kumar',28,'Male','9000000005','Delhi'),
('Anjali Mehta',32,'Female','9000000006','Ahmedabad'),
('RAHUL Yadav',45,'Male','9000000007','Patna'),
('Sneha Reddy',27,'Female','9000000008','Hyderabad'),
('Karan Patel',50,'Male','9000000009','Surat'),
('Pooja Sharma',29,'Female','9000000010','Chandigarh'),
('Arjun Nair',34,'Male','9000000011','Kochi'),
('Meera Iyer',31,'Female','9000000012','Chennai'),
('Deepak Kumar',38,'Male','9000000013','Delhi'),
('Kavita Singh',42,'Female','9000000014','Lucknow'),
('Manish Gupta',36,'Male','9000000015','Jaipur'),
('Ritu Jain',33,'Female','9000000016','Indore'),
('Suresh Patel',48,'Male','9000000017','Ahmedabad'),
('Nisha Khan',26,'Female','9000000018','Bhopal'),
('Ajay Verma',39,'Male','9000000019','Kanpur'),
('Simran Kaur',24,'Female','9000000020','Amritsar'),
('Varun Malhotra',37,'Male','9000000021','Delhi'),
('Alok Mishra',41,'Male','9000000022','Varanasi'),
('Payal Das',27,'Female','9000000023','Kolkata'),
('Nitin Joshi',35,'Male','9000000024','Dehradun'),
('Shreya Sen',29,'Female','9000000025','Kolkata'),
('Rajesh Khanna',52,'Male','9000000026','Mumbai'),
('Tanvi Shah',23,'Female','9000000027','Pune'),
('Mohit Agarwal',44,'Male','9000000028','Delhi'),
('Isha Kapoor',28,'Female','9000000029','Mumbai'),
('Gaurav Singh',34,'Male','9000000030','Noida'),
('Rakesh Das',46,'Male','9000000031','Kolkata'),
('Divya Nair',22,'Female','9000000032','Kochi'),
('Sunil Kumar',49,'Male','9000000033','Delhi'),
('Aarti Patel',30,'Female','9000000034','Surat'),
('Vivek Sharma',38,'Male','9000000035','Jaipur'),
('Neelam Verma',41,'Female','9000000036','Lucknow'),
('Harsh Gupta',27,'Male','9000000037','Delhi'),
('Kritika Singh',26,'Female','9000000038','Mumbai'),
('Rohan Mehta',35,'Male','9000000039','Ahmedabad'),
('Pallavi Jain',33,'Female','9000000040','Indore'),
('Ankit Yadav',29,'Male','9000000041','Patna'),
('Sonal Khan',31,'Female','9000000042','Bhopal'),
('Aman Malhotra',37,'Male','9000000043','Delhi'),
('Rekha Iyer',45,'Female','9000000044','Chennai'),
('Kunal Patel',28,'Male','9000000045','Surat'),
('Sneha Das',24,'Female','9000000046','Kolkata'),
('Pradeep Kumar',50,'Male','9000000047','Delhi'),
('Pooja Reddy',34,'Female','9000000048','Hyderabad'),
('Sanjay Singh',47,'Male','9000000049','Lucknow'),
('Maya Shah',29,'Female','9000000050','Pune');

INSERT INTO Doctors (name, specialization, experience_years) VALUES
('Dr. kumar','Cardiologist',12),
('Dr. sia','Neurologist',10),
('Dr. Khan','Orthopedic',8),
('Dr. Patel','Dermatologist',6),
('Dr. Reddy','General Physician',15),
('Dr. Iyer','Pediatrician',9),
('Dr. Verma','ENT Specialist',7),
('Dr. Gupta','Psychiatrist',11),
('Dr. Nair','Oncologist',13),
('Dr. Das','Gynecologist',10);

select * from Patients;
select * from doctors;

INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status) VALUES
(1,1,'2026-01-05','Completed'),
(2,2,'2026-01-06','Completed'),
(3,3,'2026-01-07','Completed'),
(4,4,'2026-01-08','Cancelled'),
(5,5,'2026-01-09','Completed'),
(6,6,'2026-01-10','Completed'),
(7,7,'2026-01-11','Pending'),
(8,8,'2026-01-12','Completed'),
(9,9,'2026-01-13','Completed'),
(10,10,'2026-01-14','Completed'),
(11,1,'2026-02-01','Completed'),
(12,2,'2026-02-02','Completed'),
(13,3,'2026-02-03','Cancelled'),
(14,4,'2026-02-04','Completed'),
(15,5,'2026-02-05','Completed'),
(16,6,'2026-02-06','Pending'),
(17,7,'2026-02-07','Completed'),
(18,8,'2026-02-08','Completed'),
(19,9,'2026-02-09','Completed'),
(20,10,'2026-02-10','Completed'),
(21,1,'2065-03-01','Completed'),
(22,2,'2026-03-02','Completed'),
(23,3,'2026-03-03','Pending'),
(24,4,'2026-03-04','Completed'),
(25,5,'2026-03-05','Completed'),
(26,6,'2026-03-06','Completed'),
(27,7,'2026-03-07','Cancelled'),
(28,8,'2026-03-08','Completed'),
(29,9,'2026-03-09','Completed'),
(30,10,'2026-03-10','Completed'),
(31,1,'2026-03-11','Completed'),
(32,2,'2026-03-12','Completed'),
(33,3,'2026-03-13','Completed'),
(34,4,'2026-03-14','Pending'),
(35,5,'2026-03-15','Completed'),
(36,6,'2026-03-16','Completed'),
(37,7,'2026-03-17','Completed'),
(38,8,'2026-03-18','Cancelled'),
(39,9,'2026-03-19','Completed'),
(40,10,'2026-03-20','Completed');

SELECT * FROM Appointments;

INSERT INTO Treatments (appointment_id, diagnosis, cost) VALUES
(1,'Fever',500),
(2,'Migraine',800),
(3,'Fracture',3000),
(4,'Skin Allergy',700),
(5,'Heart Checkup',2500),
(6,'Child Fever',600),
(7,'ENT Infection',900),
(8,'Depression Counseling',1500),
(9,'Cancer Screening',4000),
(10,'Pregnancy Checkup',2000),
(11,'Fever',500),
(12,'Migraine',800),
(13,'Fracture',3200),
(14,'Skin Allergy',700),
(15,'Heart Checkup',2600),
(16,'Viral Infection',600),
(17,'ENT Infection',950),
(18,'Depression Counseling',1500),
(19,'Cancer Screening',4200),
(20,'Pregnancy Checkup',2100),
(21,'Fever',550),
(22,'Migraine',850),
(23,'Fracture',3100),
(24,'Skin Allergy',750),
(25,'Heart Checkup',2700),
(26,'Child Fever',650),
(27,'ENT Infection',1000),
(28,'Depression Counseling',1600),
(29,'Cancer Screening',4300),
(30,'Pregnancy Checkup',2200),
(31,'Fever',500),
(32,'Migraine',800),
(33,'Fracture',3000),
(34,'Skin Allergy',700),
(35,'Heart Checkup',2500),
(36,'Child Fever',600),
(37,'ENT Infection',900),
(38,'Depression Counseling',1500),
(39,'Cancer Screening',4000),
(40,'Pregnancy Checkup',2000);

SELECT * FROM Treatments;

INSERT INTO Billing (patient_id, total_amount, payment_status) VALUES
(1,500,'Paid'),
(2,800,'Paid'),
(3,3000,'Pending'),
(4,700,'Paid'),
(5,2500,'Paid'),
(6,600,'Paid'),
(7,900,'Pending'),
(8,1500,'Paid'),
(9,4000,'Paid'),
(10,2000,'Paid'),
(11,500,'Paid'),
(12,800,'Paid'),
(13,3200,'Pending'),
(14,700,'Paid'),
(15,2600,'Paid'),
(16,600,'Paid'),
(17,950,'Paid'),
(18,1500,'Pending'),
(19,4200,'Paid'),
(20,2100,'Paid'),
(21,550,'Paid'),
(22,850,'Paid'),
(23,3100,'Pending'),
(24,750,'Paid'),
(25,2700,'Paid'),
(26,650,'Paid'),
(27,1000,'Pending'),
(28,1600,'Paid'),
(29,4300,'Paid'),
(30,2200,'Paid'),
(31,500,'Paid'),
(32,800,'Paid'),
(33,3000,'Paid'),
(34,700,'Pending'),
(35,2500,'Paid'),
(36,600,'Paid'),
(37,900,'Paid'),
(38,1500,'Pending'),
(39,4000,'Paid'),
(40,2000,'Paid');

SELECT * FROM billing;

-- Total Patients in Hospital
SELECT COUNT(*) AS total_patients 
FROM Patients;

-- Total Revenue Generated
SELECT SUM(total_amount) AS total_revenue 
FROM Billing 
WHERE payment_status = 'Paid';

-- Pending Payments
SELECT SUM(total_amount) AS pending_amount
FROM Billing
WHERE payment_status = 'Pending';

-- Doctor with Most Appointments
SELECT d.name, COUNT(a.appointment_id) AS total_appointments
FROM Doctors d
JOIN Appointments a 
ON d.doctor_id = a.doctor_id
GROUP BY d.name
ORDER BY total_appointments DESC;

-- Revenue Generated by Each Doctor
SELECT d.name, SUM(t.cost) AS revenue
FROM Treatments t
JOIN Appointments a ON t.appointment_id = a.appointment_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
GROUP BY d.name
ORDER BY revenue DESC;

SELECT COUNT(*) FROM Treatments;
SELECT COUNT(*) FROM Appointments;

SELECT appointment_id FROM Treatments;
SELECT MIN(appointment_id), MAX(appointment_id) FROM Appointments;

SELECT * FROM Treatments LIMIT 5;

-- Cost of each treatment according to doctors
SELECT d.name, t.cost
FROM Treatments t
JOIN Appointments a 
ON t.appointment_id = a.appointment_id
JOIN Doctors d 
ON a.doctor_id = d.doctor_id;

-- Top 5 Highest Paying Patients
SELECT p.name, b.total_amount
FROM Patients p
JOIN Billing b 
ON p.patient_id = b.patient_id
ORDER BY b.total_amount DESC
LIMIT 5;

-- Cancelled Appointments
SELECT COUNT(*) AS cancelled
FROM Appointments
WHERE status = 'Cancelled';






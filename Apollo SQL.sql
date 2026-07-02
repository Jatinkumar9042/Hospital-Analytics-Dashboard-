create database apollo_hospital;
use apollo_hospital;




create table Patients (
patient_id int auto_increment primary key ,
name varchar(100) not null,
gender enum ("M","F","O"),
age int, 
phone varchar(15),
address varchar(200));



create table Doctors(
doctor_id int auto_increment primary key ,
name varchar(100)not null,
specialization varchar(100),
phone varchar(15));




create table Appointments (
appointment_id int primary key auto_increment,
patient_id int,
doctor_id int,
appointment_date date ,
status enum('Scheduled','Completed','Cancelled') default 'Scheduled',
foreign key(patient_id) references Patients(patient_id),
foreign key(doctor_id) references Doctors(doctor_id));




create table Billing (
bill_id int primary key auto_increment,
patient_id int ,
amount decimal(10,2),
bill_date date default(current_date),
status enum("Paid","Unpaid") default"Unpaid",
foreign key(patient_id) references Patients(patient_id));




create table prescriptions (
prescription_id int auto_increment primary key,
patient_id int,
doctor_id int ,
medicine varchar(200),
dosage varchar(100),
prescription_date date default(current_date),
foreign key (patient_id) references Patients(patient_id),
foreign key (doctor_id) references Doctors(doctor_id));




create table address (
address_id int primary key auto_increment,
patient_id int ,
city varchar(100),
area varchar(100),
visit_date date ,
foreign key (patient_id) references patients(patient_id));


insert into Doctors (name ,specialization , phone )values 
("Dr.Ramesh Gupta","Cardiologist","9876543210"),
("Dr.Neha Sharma","Dermoaologist","9876501234"),
("Dr.Arjun Mehta","Neurologist","9123456780"),
("Dr.Kavita Iyer","Pediatrician","9988776655"),
("Dr.Rajesh Patel","Orthopedic","9812345678");
Select * from Doctors;



INSERT INTO Patients (name, gender, age, phone, address) VALUES
('Amit Kumar', 'M', 34, '9871112233', 'Delhi'),
('Sneha Verma', 'F', 28, '9872223344', 'Mumbai'),
('Rahul Singh', 'M', 45, '9873334455', 'Kolkata'),
('Priya Nair', 'F', 52, '9874445566', 'Chennai'),
('Vikram Desai', 'M', 39, '9875556677', 'Ahmedabad'),
('Anjali Gupta', 'F', 23, '9876667788', 'Lucknow'),
('Suresh Reddy', 'M', 60, '9877778899', 'Hyderabad'),
('Meena Joshi', 'F', 30, '9878889900', 'Pune'),
('Ravi Shankar', 'M', 48, '9879990011', 'Bengaluru'),
('Kiran Bedi', 'F', 36, '9870001122', 'Delhi'),
('Rajesh Kumar', 'M', 41, '9871112234', 'Jaipur'),
('Pooja Sharma', 'F', 29, '9872223345', 'Patna'),
('Ankit Verma', 'M', 33, '9873334456', 'Bhopal'),
('Ritika Singh', 'F', 25, '9874445567', 'Indore'),
('Manish Gupta', 'M', 38, '9875556678', 'Kanpur'),
('Neha Reddy', 'F', 27, '9876667789', 'Vijayawada'),
('Sandeep Mehta', 'M', 50, '9877778890', 'Surat'),
('Kavita Nair', 'F', 31, '9878889901', 'Trivandrum'),
('Arjun Patel', 'M', 46, '9879990012', 'Rajkot'),
('Divya Joshi', 'F', 34, '9870001123', 'Ahmedabad'),
('Vikram Sharma', 'M', 42, '9871112235', 'Lucknow'),
('Sonal Gupta', 'F', 28, '9872223346', 'Patiala'),
('Rohit Kumar', 'M', 37, '9873334457', 'Jaipur'),
('Priya Reddy', 'F', 26, '9874445568', 'Hyderabad'),
('Aakash Verma', 'M', 44, '9875556679', 'Bhopal'),
('Megha Singh', 'F', 32, '9876667790', 'Chandigarh'),
('Saurabh Patel', 'M', 39, '9877778891', 'Ahmedabad'),
('Ananya Sharma', 'F', 24, '9878889902', 'Delhi'),
('Rajat Mehta', 'M', 47, '9879990013', 'Surat'),
('Nisha Gupta', 'F', 33, '9870001124', 'Mumbai'),
('Karan Reddy', 'M', 51, '9871112236', 'Vijayawada'),
('Swati Joshi', 'F', 30, '9872223347', 'Pune'),
('Amit Mehra', 'M', 36, '9873334458', 'Delhi'),
('Shreya Nair', 'F', 29, '9874445569', 'Trivandrum'),
('Deepak Sharma', 'M', 43, '9875556680', 'Lucknow'),
('Ritu Verma', 'F', 27, '9876667791', 'Patna'),
('Sanjay Kumar', 'M', 40, '9877778892', 'Jaipur'),
('Priyanka Gupta', 'F', 25, '9878889903', 'Chennai'),
('Vivek Reddy', 'M', 35, '9879990014', 'Hyderabad'),
('Anjali Sharma', 'F', 28, '9870001125', 'Delhi'),
('Rahul Mehta', 'M', 38, '9871112237', 'Surat'),
('Sneha Nair', 'F', 31, '9872223348', 'Trivandrum'),
('Aman Patel', 'M', 45, '9873334459', 'Rajkot'),
('Divya Gupta', 'F', 29, '9874445570', 'Mumbai'),
('Rakesh Verma', 'M', 50, '9875556681', 'Bhopal'),
('Meera Joshi', 'F', 26, '9876667792', 'Ahmedabad'),
('Ajay Singh', 'M', 39, '9877778893', 'Chandigarh'),
('Neha Sharma', 'F', 32, '9878889904', 'Delhi'),
('Siddharth Reddy', 'M', 41, '9879990015', 'Hyderabad'),
('Anita Patel', 'F', 30, '9870001126', 'Rajkot'),
('Rohan Mehra', 'M', 37, '9871112238', 'Mumbai'),
('Swati Gupta', 'F', 28, '9872223349', 'Pune'),
('Vikas Sharma', 'M', 44, '9873334460', 'Jaipur'),
('Kiran Nair', 'F', 25, '9874445571', 'Trivandrum'),
('Manoj Kumar', 'M', 46, '9875556682', 'Lucknow'),
('Pooja Verma', 'F', 27, '9876667793', 'Patna'),
('Ramesh Reddy', 'M', 49, '9877778894', 'Hyderabad'),
('Nidhi Joshi', 'F', 33, '9878889905', 'Delhi'),
('Ankit Patel', 'M', 36, '9879990016', 'Rajkot'),
('Sweta Sharma', 'F', 29, '9870001127', 'Chennai'),
('Vikram Mehta', 'M', 42, '9871112239', 'Surat'),
('Neha Gupta', 'F', 31, '9872223350', 'Mumbai'),
('Rajat Reddy', 'M', 38, '9873334461', 'Hyderabad'),
('Priya Joshi', 'F', 26, '9874445572', 'Pune'),
('Sanjay Patel', 'M', 45, '9875556683', 'Rajkot'),
('Ananya Sharma', 'F', 28, '9876667794', 'Delhi'),
('Amit Verma', 'M', 40, '9877778895', 'Bhopal'),
('Ritika Gupta', 'F', 25, '9878889906', 'Ahmedabad'),
('Rohit Reddy', 'M', 37, '9879990017', 'Hyderabad'),
('Meena Joshi', 'F', 30, '9870001128', 'Pune'),
('Vivek Patel', 'M', 43, '9871112240', 'Rajkot'),
('Swati Sharma', 'F', 29, '9872223351', 'Chennai'),
('Deepak Gupta', 'M', 39, '9873334462', 'Mumbai'),
('Anjali Verma', 'F', 32, '9874445573', 'Delhi'),
('Rakesh Mehta', 'M', 41, '9875556684', 'Surat'),
('Nisha Reddy', 'F', 27, '9876667795', 'Hyderabad'),
('Ajay Sharma', 'M', 36, '9877778896', 'Lucknow'),
('Kavita Joshi', 'F', 30, '9878889907', 'Pune'),
('Saurabh Patel', 'M', 44, '9879990018', 'Rajkot'),
('Priya Gupta', 'F', 28, '9870001129', 'Mumbai'),
('Rohit Verma', 'M', 38, '9871112241', 'Bhopal'),
('Megha Sharma', 'F', 26, '9872223352', 'Delhi');
select * from  patients;




INSERT INTO Address (patient_id, city, area, visit_date) VALUES
(1, 'Delhi', 'Sarita Vihar', '2026-01-05'),
(2, 'Delhi', 'Indraprastha', '2026-01-08'),
(3, 'Chennai', 'Greams Road', '2026-01-10'),
(4, 'Hyderabad', 'Jubilee Hills', '2026-01-12'),
(5, 'Bengaluru', 'Bannerghatta Road', '2026-01-15'),
(6, 'Mumbai', 'Navi Mumbai', '2026-01-18'),
(7, 'Hyderabad', 'Secunderabad', '2026-01-20'),
(8, 'Chennai', 'OMR', '2026-01-22'),
(9, 'Delhi', 'Noida Sector 26', '2026-01-25'),
(10, 'Bengaluru', 'Electronic City', '2026-01-28'),
(11, 'Hyderabad', 'Jubilee Hills', '2026-02-01'),
(12, 'Chennai', 'Greams Road', '2026-02-03'),
(13, 'Delhi', 'Sarita Vihar', '2026-02-05'),
(14, 'Mumbai', 'Chembur', '2026-02-07'),
(15, 'Bengaluru', 'Bannerghatta Road', '2026-02-10'),
(16, 'Hyderabad', 'Secunderabad', '2026-02-12'),
(17, 'Chennai', 'OMR', '2026-02-14'),
(18, 'Delhi', 'Indraprastha', '2026-02-16'),
(19, 'Mumbai', 'Navi Mumbai', '2026-02-18'),
(20, 'Bengaluru', 'Electronic City', '2026-02-20');
select * from  appointments;
use apollo_hospital;
-- book appointment
insert into  appointments (patient_id, doctor_id, appointment_date )
values
(1,2,"2025-10-05");

-- Assign doctor & prescription
insert into prescriptions(patient_id,doctor_id,medicine,dosage)
values (1,2,"paracetamoal 500mg","1 tablet twice daily");

-- Generate bill
insert into billing (patient_id,amount, status)
values
(1,500.00,"Unpaid");

select *from Patients;
-- list all patients with thier phone numbers 
select name , phone from patients;


-- count the total number of patients
select count(*) as total_patients from patients;

select count(patient_id) as total_patients from patients;
 
 -- show all doctors specializing in "cardiologist"
 select name , phone from doctors where specialization = "Cardiologist";
 

INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status)
VALUES
(1, 1, CURDATE(), 'Scheduled'),
(5, 3, CURDATE(), 'Scheduled'),
(10, 2, CURDATE(), 'Scheduled');

-- Book Appointment
INSERT INTO Appointments (patient_id, doctor_id, appointment_date)
VALUES (4, 2, CURRENT_DATE());
select * from appointments;

-- Find all appointments scheduled for today
SELECT * 
FROM Appointments
WHERE appointment_date = CURDATE();

-- View all appointments
SELECT * 
FROM Appointments;

-- Insert another appointment
INSERT INTO Appointments (patient_id, doctor_id, appointment_date)
VALUES (5, 2, CURDATE());

-- Check today's appointments again
SELECT * 
FROM Appointments
WHERE appointment_date = CURDATE();

-- List patients who have appointments with 'Dr. Neha Sharma'
SELECT p.name 
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
WHERE d.name = 'Dr. Neha Sharma';

-- Count how many appointments each doctor has
SELECT d.name, COUNT(a.appointment_id) AS total_appointments
FROM Doctors d
LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id;

-- List all unpaid bills
SELECT b.bill_id, p.name, b.amount, b.bill_date
FROM Billing b
JOIN Patients p ON b.patient_id = p.patient_id
WHERE b.status = 'Unpaid';

-- Find patients who have never had an appointment
SELECT name 
FROM Patients
WHERE patient_id NOT IN (
    SELECT patient_id FROM Appointments
);

-- Insert prescriptions (Dr. Arjun Mehta)
INSERT INTO Prescriptions (patient_id, doctor_id, medicine, dosage, prescription_date)
VALUES
(3, 3, 'Aspirin 75mg', '1 tablet daily', '2026-01-10'),
(7, 3, 'Neurobion Forte', '1 tablet after meal', '2026-02-05');

-- List prescriptions given by 'Dr. Arjun Mehta'
SELECT pr.medicine, pr.dosage, p.name AS patient_name
FROM Prescriptions pr
JOIN Patients p ON pr.patient_id = p.patient_id
JOIN Doctors d ON pr.doctor_id = d.doctor_id
WHERE d.name = 'Dr. Arjun Mehta';

-- Insert another prescription
INSERT INTO Prescriptions (patient_id, doctor_id, medicine, dosage)
VALUES (1, 2, 'Paracetamol 500mg', '1 tablet twice daily');

-- Insert another prescription
INSERT INTO Prescriptions (patient_id, doctor_id, medicine, dosage)
VALUES (1, 3, 'Aspirin 75mg', '1 tablet daily');
 
 
 select p.name,sum(b.amount) as total_bill
 from patients p 
 join billing b on p.patient_id = b.patient_id
 group by p.patient_id;
 select * from patients;
   
 select * from billing;
select name , age from patients where age >40;

-- show appointment with status "Completed"
use apollo_hospital;
insert into appointments (patient_id,doctor_id,appointment_date )
value 
(1,2,"2025-10-05");
update appointments set status = "completed" where appointment_id = 1;
insert into appointments (patient_id, doctor_id, appointment_date, status)
values
(2,1,curdate(), "Completed"),
(3,3,curdate(),"Cancelled"),
(4,2,curdate(),"Scheduled");

select * from appointments;

select a.appointment_id , p.name ,d.name as doctor_name ,a.appointment_date from appointments a 
join patients p on a.patient_id = p.patient_id
join doctors d on a.doctor_id = d.doctor_id
where a.status = "Completed";


-- find the patient with highest single bill 
SELECT p.name, b.amount
FROM Billing b
JOIN Patients p ON b.patient_id = p.patient_id
ORDER BY b.amount DESC
LIMIT 1;


-- count how many male and female patients
SELECT gender, COUNT(*) AS total
FROM Patients
GROUP BY gender;
select gender,count(gender) as total from patients
group by gender;
select count(gender) as total from patients
group by gender;


-- list appointment in the next 7 days 
SELECT a.appointment_id, p.name, d.name AS doctor_name, a.appointment_date
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
WHERE a.appointment_date 
BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY);

-- show all doctor how have been not assigned any appointents 
SELECT name
FROM Doctors
WHERE doctor_id NOT IN (
    SELECT doctor_id FROM Appointments
);

-- find total number of prescriptions issued by each doctor 
SELECT d.name, COUNT(pr.prescription_id) AS total_prescriptions
FROM Doctors d
LEFT JOIN Prescriptions pr ON d.doctor_id = pr.doctor_id
GROUP BY d.doctor_id;


-- List patients who have bills above 1000
INSERT INTO Billing (patient_id, amount, status) VALUES
(2, 1500.00, 'Paid'),
(3, 2000.00, 'Unpaid'),
(4, 1200.00, 'Paid');

SELECT * FROM Billing;

INSERT INTO Billing (patient_id, amount, bill_date, status) VALUES
(3, 2500, '2026-01-10', 'Paid'),
(7, 1800, '2026-01-18', 'Unpaid'),
(10, 3200, '2026-02-05', 'Paid'),
(15, 1500, '2026-02-12', 'Unpaid');

SELECT p.name, b.amount
FROM Patients p
JOIN Billing b ON p.patient_id = b.patient_id
WHERE b.amount > 1000;

-- Find patients who have multiple appointments
SELECT p.name, COUNT(a.appointment_id) AS appointment_count
FROM Patients p
JOIN Appointments a ON p.patient_id = a.patient_id
GROUP BY p.patient_id
HAVING COUNT(a.appointment_id) > 1;

-- Show all appointments with patient name, doctor name, and status
SELECT a.appointment_id, p.name AS patient_name, d.name AS doctor_name, a.status
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id;



-- 1. List patients who have both prescriptions and bills
SELECT DISTINCT p.name
FROM Patients p
JOIN Prescriptions pr ON p.patient_id = pr.patient_id
JOIN Billing b ON p.patient_id = b.patient_id;

-- 2. Find average age of patients
SELECT AVG(age) AS average_age
FROM Patients;

-- 3. List top 5 patients with highest total billing
SELECT p.name, SUM(b.amount) AS total_bill
FROM Patients p
JOIN Billing b ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.name
ORDER BY total_bill DESC
LIMIT 5;
SELECT p.name, SUM(b.amount) AS total_bill
FROM Patients p
JOIN Billing b ON p.patient_id = b.patient_id
GROUP BY  p.name
ORDER BY total_bill DESC
LIMIT 5;

-- 4. Count appointments per status
SELECT status, COUNT(*) AS total
FROM Appointments
GROUP BY status;            

-- 5. Insert prescription data
INSERT INTO Prescriptions (patient_id, doctor_id, medicine, dosage)
VALUES
(7, 1, 'Aspirin 75mg', '1 tablet daily'),
(4, 3, 'Vitamin D', '1 capsule daily'),
(22, 2, 'Metformin 500mg', '1 tablet twice daily');

-- 6. Show all prescriptions
SELECT * FROM Prescriptions;


-- 7. Show prescriptions for patients above 50 years
SELECT p.name, pr.medicine, pr.dosage
FROM Prescriptions pr
JOIN Patients p ON pr.patient_id = p.patient_id
WHERE p.age > 50;


 select p.name,a.city,a.area,a.visit_date 
 from patients p
 join address a on p.patient_id = a.patient_id;
 
 
 select a.city,count(a.patient_id) as total_patients from address a 
 where a.visit_date between "2026-01-01" and "2026-02-28"
 group by a.city 
 order by total_patients desc;
 
 select city , area ,count(patient_id) as visit_count 
 from address
 group by city ,area 
 having count(patient_id) >1
 order by visit_count desc;
 
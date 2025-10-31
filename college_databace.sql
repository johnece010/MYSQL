create database college;

use college;

create table students(
StudentID int primary key auto_increment,
FirstName varchar(50) not null,
LastName varchar(50) not null,
Date_of_birth varchar(20), 
Email varchar(50) unique,
Phone varchar(50) unique,
Address varchar(300),
Department varchar(50) not null,
EnrollmentYear varchar(50) not null
);

insert into students(StudentID,FirstName,LastName,Date_of_birth,Email,Phone,Address,Department,EnrollmentYear)
values('00001','Christina','Rose','23-01-2003','jamesveronica@gmail.com','(906)200-7508','225 Russell Ford, South Kathyville,ME 97550','BBA','2016'),
('00002','Natalie','Butler','06-07-2000','robbinsdan@hotmail.com','+1-700-914-2815','Ashlee Springs,South Robertomouth,NC 13450','CSE','2017'),
('00003','Joshua','Sheppard','26-02-2001','christinegray@gmail.com','442.303.6181','8331 Rodgers Bypass, Brownshire, DE 28879','CSE','2018'),
('00004','David','Anderson','12-08-2005','tburton@gmail.com','(456)224-8504','PSC 9514,Box 1240, APO AP 24643','BBA','2017'),
('00005','Donna','Hensley','06-01-2002','thomaspearson@campbell-johnson.info',438-895-2654,'864 Christensen Shores Suite 880, Danielburgh, KS 55848','Architecture','2021');

select * from students;

create table faculty(
facultyID int primary key auto_increment,
faculty_Name varchar(50) not null,
Phone varchar(50) unique,
Address varchar(300),
Dept_name varchar(50) unique
);

insert into faculty(facultyID,faculty_Name,Phone,Address,Dept_name)
values	(001,'xavior',9436468468,'215,anna nagar,trichy','Mechanical'),
		(002,'antony',9564781237,'321,kk nagar,trichy','EEE'),
        (003,'Joseph',9613448754,'946,thillainagar,trichy','ECE'),
        (004,'William',9465781243,'451,uraiyur,trichy','Civil'),
        (005,'Albert',9845672135,'154,tolgate,trichy','CSE');

select * from faculty;
        
create table department(
dept_id int primary key auto_increment,
dept_name VARCHAR(50),
hod_id int not null,
hod_name varchar(20) not null,
foreign key (dept_name) references faculty(Dept_name)
);

insert into department(dept_id,dept_name,hod_id,hod_name)
 values(1,'Mechanical',111,'Johnson'),
 (2,'EEE',112,'Jayaseelan'),
 (3,'ECE',113,'Kutty'),
 (4,'Civil',114,'Sahayaraj'),
 (5,'CSE',115,'Vijay');
 
 select * from department;
 
 show tables;
 
 create table attendance(
 att_id int primary key auto_increment,
 StudentID int,
 dept_id int,
 foreign key (StudentID) references students(StudentID),
 foreign key (dept_id) references department(dept_id),
 date timestamp default current_timestamp,
 status varchar(20) default'present'
 );
 
insert into attendance(att_id,StudentID,dept_id,date,status)
values	(1210,00001,01,'2025-10-27 08:20:40','present'),
		(1211,00002,02,'2025-10-27 08:20:40','present'),
        (1212,00003,03,'2025-10-27 08:20:40','present'),
        (1213,00004,04,'2025-10-27 08:20:40','present'),
        (1214,00005,05,'2025-10-27 08:20:40','present');

 select * from attendance;
 
 create table enrollments(
enroll_id INT PRIMARY KEY AUTO_INCREMENT,
StudentID int,
dept_id int,
FOREIGN KEY (StudentID) references students(StudentID),
FOREIGN KEY (dept_id) references department(dept_id),
semester VARCHAR(10) NOT NULL,
year int not NULL
 );
 
 insert into enrollments(enroll_id,StudentID,dept_id,semester,year)
 values	(210,00001,01,'first',2025),
		(211,00002,02,'first',2025),
        (212,00003,03,'first',2025),
        (213,00004,04,'first',2025),
        (214,00005,05,'first',2025);
 
 CREATE TABLE marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT,
    dept_id INT,
    internal_marks INT,
    external_marks INT,
    total_marks INT,
    FOREIGN KEY (StudentID) REFERENCES students(StudentID),
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

insert into marks (StudentID, dept_id, internal_marks, external_marks, total_marks) 
VALUES	(00001,01, 25, 60, 85),
		(00002,02, 20, 55, 75),
		(00003,03, 22, 65, 87),
		(00004,04, 18, 70, 88),
		(00005,05, 23, 60, 83);
        
CREATE TABLE fees (
    fees_id INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT,
    total_fee DECIMAL(10,2),
    paid_amount DECIMAL(10,2),
    balance_amount DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (StudentID) REFERENCES students(StudentID)
);

INSERT INTO fees (StudentID, total_fee, paid_amount, balance_amount, payment_date) 
VALUES	(00001, 50000, 25000, 25000, '2025-07-01'),
		(00002, 50000, 50000, 0, '2025-07-02'),
		(00003, 45000, 30000, 15000, '2025-07-03'),
		(00004, 55000, 55000, 0, '2025-07-04'),
		(00005, 48000, 20000, 28000, '2025-07-05');
 
 select * from students;
 select * from attendance;
 select * from faculty;
 select * from department;
 select * from enrollments;
 select * from marks; 
 select * from fees;
 
select * from students, attendance where students.StudentID = attendance.StudentID;
select * from students s, attendance a where s.StudentID = a.StudentID;
select * from students s, attendance a, faculty f, department d where s.StudentID = a.StudentID and f.Dept_name = d.Dept_name and d.dept_id = a.dept_id;
 
select * from attendance RIGHT JOIN students ON students.StudentID = attendance.StudentID;
select * from students RIGHT JOIN attendance ON students.StudentID = attendance.StudentID;
SELECT *FROM students s INNER JOIN attendance a ON s.StudentID = a.StudentID INNER JOIN department d ON d.dept_id = a.dept_id;


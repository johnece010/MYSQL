create database cur_student;

use cur_student;

create table students1(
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

insert into students1(StudentID,FirstName,LastName,Date_of_birth,Email,Phone,Address,Department,EnrollmentYear)
values('00001','Christina','Rose','23-01-2003','jamesveronica@gmail.com','(906)200-7508','225 Russell Ford, South Kathyville,ME 97550','BBA','2016'),
('00002','Natalie','Butler','06-07-2000','robbinsdan@hotmail.com','+1-700-914-2815','Ashlee Springs,South Robertomouth,NC 13450','CSE','2017'),
('00003','Joshua','Sheppard','26-02-2001','christinegray@gmail.com','442.303.6181','8331 Rodgers Bypass, Brownshire, DE 28879','CSE','2018'),
('00004','David','Anderson','12-08-2005','tburton@gmail.com','(456)224-8504','PSC 9514,Box 1240, APO AP 24643','BBA','2017'),
('00005','Donna','Hensley','06-01-2002','thomaspearson@campbell-johnson.info',438-895-2654,'864 Christensen Shores Suite 880, Danielburgh, KS 55848','Architecture','2021');


select * from students1;

delimiter %%
create procedure show_student_names1()
begin
	declare done int default false;
    declare sname varchar(50);
    
    declare cur_students cursor for select FirstName from students1;
    declare continue handler for not found set done = true;
    
    open cur_students;
    
    read_loop: LOOP
		fetch cur_students into sname;
        if done then leave read_loop;
        end if;
        
        select sname as "Student Name";
	end LOOP;
    
    close cur_students;
    
end %%
delimiter ;

CALL show_student_names1();

SELECT * FROM students1 WHERE StudentID = 1;

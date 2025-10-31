use college;

create view view_students AS  
select StudentID, FirstName, Email, Department, EnrollmentYear from students;
select * from view_students;

create view view_all AS 
select StudentID, FirstName, faculty_Name, Dept_name from students, faculty;
select * from view_all;
    
create view view_students_attendance AS 
select  s.StudentID, s.FirstName, s.Department, s.EnrollmentYear, a.att_id, a.dept_id, a.date, a.status, d.hod_id, d.hod_name
from students s INNER JOIN attendance a ON s.StudentID = a.StudentID INNER JOIN department d ON d.dept_id = a.dept_id;
        
select * from view_students_attendance;

DELIMITER $$
create procedure student ()
begin
select StudentID, FirstName, Email, Department, EnrollmentYear from students;
end $$
DELIMITER ;

call student();

DELIMITER %%
create procedure all_tables()
begin
select s.StudentID, s.FirstName, s.Department, s.EnrollmentYear, a.att_id, a.dept_id, a.date, a.status, d.hod_id, d.hod_name
from students s INNER JOIN attendance a ON s.StudentID = a.StudentID INNER JOIN department d ON d.dept_id = a.dept_id;
end %% 
DELIMITER ;

call all_tables();

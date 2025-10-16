create database school;
USE school;
create table students(
id int auto_increment,
name varchar(50),
age int,
grade varchar(10),
primary key (id)
);

insert into students (name,age,grade)
values ('John',34,'10th'),
		('jai',32,'9th'),
        ('kutty',30,'8th');

select * from students;
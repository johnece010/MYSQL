create database js;

use js;

create table employees(
id int auto_increment,
name varchar(50),
age int,
salary int,
primary key(id)
);

insert into employees (name,age,salary)
values ('john',30,10000),('arul',28,10000),('gopi',30,10000);

select * from employees;




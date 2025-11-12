create database jack;

use jack;

create table users(
sno int primary key,
first_name varchar(30),
user_name varchar(30),
password varchar(50),
create_at datetime default current_timestamp,
location varchar (20) 
);

insert into users(sno,first_name,user_name,password,create_at,location)
values(1,'Johnson','Kutty','john@123','2025-10-22 10:55:33','Trichy'),
		(2,'Jayaseelan','Prasanna','jai@123','2025-05-17 16:30:33','Chennai');
        
select * from users;

update users set user_name = 'Raju' where sno = 2;


drop database if exists CompanyDB;
create database CompanyDB;
use CompanyDB;

create table Department (
dept_id int auto_increment primary key not null,
dept_name VARCHAR(100) NOT NULL,
location VARCHAR(100) not null

);

create table Employee (
emp_id  int auto_increment primary key not null,
emp_name VARCHAR(100) NOT NULL,
gender int default 1 ,
birth_date date,
salary decimal(10,2) not null check (salary>=0),
dept_id int ,

constraint dk_dep
foreign key (dept_id)
references Department(dept_id)
);

create table Project (
project_id  int auto_increment primary key not null,
project_name VARCHAR(100) NOT NULL,
emp_id int,
start_date datetime  default current_timestamp,
end_date date ,

constraint fk_em
foreign key (emp_id) references Employee(emp_id)
);

alter table Employee 
add email varchar(100) ;
alter table Employee
modify email varchar(100) not null unique;

insert into Department(dept_id, dept_name, location)
values
(1, 'IT', 'Ha Noi'),
(2, 'HR', 'HCM'),
(3, 'Marketing', 'Da Nang');

insert into Employee
(emp_id, emp_name, gender, birth_date, salary, dept_id, email)
values
(1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
(2, 'Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
(3, 'Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
(4, 'Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');

insert into Project
(project_id, project_name, emp_id, start_date, end_date)
values
(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
(102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
(103, 'Marketing Campaign', 4, '2024-03-01', NULL);

select * from Employee;




alter table Project 
modify project_name  VARCHAR(200) ;

alter table Project 
add constraint ch_date 
check  (end_date > start_date);


update Employee 
set salary = salary + 200
where dept_id="1";

set sql_safe_updates =0;
update Project
set end_date ="2024-12-31"
where end_date is null ;
select * from Project;

delete from   Project
where start_date <  '2024-02-01';

select emp_name,  email , case when gender ="1" then "nam " when gender="0"then "nuxw" else "gay " end  as gender_name from Employee;

select upper(emp_name) as NAME , (2024 - year( birth_date))  age from Employee;

select e.emp_name, e.salary , d.dept_name  from Employee e inner join Department d on e.dept_id=d.dept_id;

select * from Employee
order by salary desc
limit 2;

select *from Employee
where salary > (select avg(salary) as tb from Employee );


select * from Employee 	where emp_id in (select emp_id from Project where emp_id=emp_id );

 





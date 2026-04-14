-- Active: 1776161346251@@127.0.0.1@3306@mysql
-- Create Department Table
create table departments(
    dept_id int primary key,
    dept_name varchar(50)
);


-- Create Employee Table
create table employee(
    emp_id int primary key,
    emp_name varchar(50),
    salary int,
    dept_id int,
    foreign key (dept_id) references departments(dept_id)
)

-- Insert data into Department Table
insert into departments values(101,'HR');
insert into departments values(102,'IT');
insert into departments values(103,'Finance');

-- Insert data into Employee Table
insert into employee values(1,'Alice',50000,101);
insert into employee values(2,'Bob',60000,102);
insert into employee values(3,'Charlie',55000,103);
insert into employee values(4,'David',70000,102);

-- Query to find all employees with their department names
select e.emp_name,d.dept_name
from employee e
join departments d on e.dept_id=d.dept_id;

-- Highest salary employee
select * from employee
where salary =(Select max(salary) from employee);

-- Average salary by department
select d.dept_name, avg(e.salary) as Avg_sal
from employee e
join departments d on e.dept_id=d.dept_id
group by d.dept_name;


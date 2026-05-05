create database db_ss10;
use db_ss10;

create table departments (
    dept_id int primary key,
    dept_name varchar(100)
);

create table invoices (
    invoice_id int primary key,
    patient_id int,
    dept_id int,
    amount decimal(10, 2)
);

insert into departments values (1, 'nội'), (2, 'ngoại');
insert into invoices values 
    (101, 1, 1, 500.00), 
    (102, 2, 1, 300.00), 
    (103, 3, 2, 1000.00);
    
create view department_revenue_view as
select 
    d.dept_name as ten_khoa,
    count(i.patient_id) as tong_so_benh_nhan,
    sum(i.amount) as tong_doanh_thu
from departments as d
join invoices as i on d.dept_id = i.dept_id
group by d.dept_name;

select * from department_revenue_view;

update department_revenue_view 
set tong_doanh_thu = 5000.00 
where ten_khoa = 'nội';
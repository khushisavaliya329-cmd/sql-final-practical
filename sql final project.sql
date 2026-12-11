create database hospital_management_system;

use hospital_management_system;

create table patients (
pat_id int primary key,
pat_name varchar(50),
dob date,
gender varchar(10),
phone_no varchar(12),
e_mail varchar(50),
addr varchar(100),
reg_date date
);

create table doctors (
doc_id int primary key,
doc_name varchar(50),
spec varchar(30),
phone_no varchar(20),
e_mail varchar(50),
ava_days int,
cont_fees int,
years_exp int
);

create table appointments (
app_id int primary key,
pat_id int,
doc_id int,
appo_date date,
status enum('scheduled','completed','cancelled'),
foreign key (pat_id) references patients(pat_id),
foreign key (doc_id) references doctors(doc_id)
);

create table medical_records (
record_id int primary key,
pat_id int,
doc_id int,
diagnosis varchar(100),
prescription varchar(100),
treatment_date date,
admission_date date,
discharge_date date,
foreign key (pat_id) references patients(pat_id),
foreign key (doc_id) references doctors(doc_id)
);

create table billing (
invoice_id int primary key,
pat_id int,
app_id int,
amount int,
payment_status enum('paid','pending','cancelled'),
payment_date date,
foreign key (pat_id) references patients(pat_id),
foreign key (app_id) references appointments(app_id)
);

create table departments (
dept_id int primary key,
dept_name varchar(50)
);

create table doctor_department (
doc_id int,
dept_id int,
primary key (doc_id, dept_id),
foreign key (doc_id) references doctors(doc_id),
foreign key (dept_id) references departments(dept_id)
);

insert into patients values
(1,'rahul sharma','1995-05-12','male','9876543210','rahul@gmail.com','surat','2026-01-10'),
(2,'priya patel','1998-08-20','female','9876543211','priya@gmail.com','ahmedabad','2026-02-15'),
(3,'amit shah','1985-03-10','male','9876543212','amit@gmail.com','vadodara','2025-06-12'),
(4,'neha desai','2000-11-25','female','9876543213','neha@gmail.com','surat','2025-08-20'),
(5,'karan mehta','1992-07-18','male',null,'karan@gmail.com','rajkot','2026-04-10'),
(6,'anjali joshi','1990-02-14','female','9876543215','anjali@gmail.com','surat','2024-03-15'),
(7,'riya shah','2002-09-09','female','9876543216','riya@gmail.com','navsari','2026-05-12'),
(8,'vishal patel','1999-06-10','male','9999999999','vishal@gmail.com','surat','2026-10-01');

insert into doctors values
(1,'dr. amit verma','cardiology','9000000001','amit@hospital.com',2,1500,20),
(2,'dr. neha patel','neurology','9000000002','neha@hospital.com',2,1800,12),
(3,'dr. raj shah','dermatology','9000000003','raj@hospital.com',2,1200,8),
(4,'dr. priya mehta','orthopedics','9000000004','priya@hospital.com',2,1000,3),
(5,'dr. karan joshi','cardiology','9000000005','karan@hospital.com',2,2000,18),
(6,'dr. rohan shah','general medicine','9000000006','rohan@hospital.com',2,900,2);

insert into departments values
(1,'cardiology'),
(2,'neurology'),
(3,'dermatology'),
(4,'orthopedics'),
(5,'general medicine');

insert into doctor_department values
(1,1),
(2,2),
(3,3),
(4,4),
(5,1),
(6,5);

insert into appointments values
(1,1,1,'2026-01-15','completed'),
(2,2,2,'2026-02-20','completed'),
(3,3,3,'2025-07-10','completed'),
(4,4,4,'2025-09-15','cancelled'),
(5,5,1,'2026-04-15','scheduled'),
(6,6,5,'2024-04-20','completed'),
(7,1,2,'2026-05-10','completed'),
(8,2,3,'2026-06-12','scheduled'),
(9,3,1,'2026-07-15','completed'),
(10,4,2,'2026-08-20','completed'),
(11,5,3,'2026-09-10','cancelled'),
(12,6,4,'2024-05-20','completed');

insert into medical_records values
(1,1,1,'heart problem','medicine a','2026-01-15','2026-01-15','2026-01-18'),
(2,2,2,'migraine','medicine b','2026-02-20',null,null),
(3,3,3,'skin allergy','cream a','2025-07-10',null,null),
(4,4,4,'bone injury','medicine c','2025-09-15','2025-09-15','2025-09-22'),
(5,5,1,'blood pressure','medicine d','2026-04-15',null,null),
(6,6,5,'heart disease','medicine e','2024-04-20','2024-04-20','2024-04-25'),
(7,1,2,'headache','medicine f','2026-05-10',null,null),
(8,2,3,'skin infection','cream b','2026-06-12',null,null),
(9,3,1,'heart checkup','medicine g','2026-07-15',null,null);

insert into billing values
(1,1,1,5000,'paid','2026-01-15'),
(2,2,2,3500,'paid','2026-02-20'),
(3,3,3,2000,'paid','2025-07-10'),
(4,4,4,1500,'pending',null),
(5,6,6,6000,'paid','2024-04-20'),
(6,1,7,2500,'paid','2026-05-10'),
(7,2,8,1800,'pending',null),
(8,3,9,4000,'paid','2026-07-15');

insert into patients values
(9,'mehul shah','1997-04-12','male','9876543218','mehul@gmail.com','surat','2026-11-01');

insert into doctors values
(7,'dr. jay patel','general medicine','9000000007','jay@hospital.com',2,950,5);

insert into doctor_department values
(7,5);

insert into appointments values
(13,9,7,'2026-11-05','scheduled');

update patients
set addr = 'mumbai'
where pat_id = 1;

delete from appointments
where status = 'cancelled'
and appo_date < date_sub(curdate(), interval 6 month)
and not exists (
select 1
from billing
where billing.app_id = appointments.app_id
);

select * from patients;

select * from doctors;

select * from appointments;

select *
from patients
where reg_date >= date_sub(curdate(), interval 1 year);

select pat_id, sum(amount) as total_payment
from billing
where payment_status = 'paid'
group by pat_id
order by total_payment desc
limit 5;

select *
from doctors
where cont_fees > 1000;

select *
from appointments
where status = 'scheduled'
and doc_id = 3;

select *
from doctors
where spec = 'cardiology'
or spec = 'neurology';

select *
from patients p
where not exists (
select 1
from appointments a
where a.pat_id = p.pat_id
and a.appo_date >= date_sub(curdate(), interval 1 year)
and a.status = 'completed'
);

select *
from doctors
order by spec asc;

select d.doc_id, d.doc_name,
count(distinct a.pat_id) as total_patients
from doctors d
left join appointments a
on d.doc_id = a.doc_id
group by d.doc_id, d.doc_name;

select dep.dept_name,
sum(b.amount) as total_revenue
from departments dep
join doctor_department dd
on dep.dept_id = dd.dept_id
join appointments a
on dd.doc_id = a.doc_id
join billing b
on a.app_id = b.app_id
where b.payment_status = 'paid'
group by dep.dept_id, dep.dept_name;

select sum(amount) as total_revenue
from billing
where payment_status = 'paid';

select d.doc_id, d.doc_name,
count(a.app_id) as total_visits
from doctors d
join appointments a
on d.doc_id = a.doc_id
where a.status = 'completed'
group by d.doc_id, d.doc_name
order by total_visits desc
limit 1;

select avg(cont_fees) as average_fee
from doctors;

select max(cont_fees) as maximum_fee
from doctors;

select min(cont_fees) as minimum_fee
from doctors;

select count(*) as total_patients
from patients;

select p.pat_id, p.pat_name,
m.record_id, m.diagnosis
from patients p
inner join medical_records m
on p.pat_id = m.pat_id;

select a.app_id, a.pat_id,
b.invoice_id, b.amount, b.payment_status
from appointments a
left join billing b
on a.app_id = b.app_id;

select a.app_id, a.pat_id,
b.invoice_id, b.payment_status
from billing b
right join appointments a
on b.app_id = a.app_id
where b.invoice_id is null;

select p.pat_id, p.pat_name, a.app_id
from patients p
left join appointments a
on p.pat_id = a.pat_id
where a.app_id is null

union

select p.pat_id, p.pat_name, a.app_id
from patients p
right join appointments a
on p.pat_id = a.pat_id
where p.pat_id is null;

select d.doc_id, d.doc_name
where d.doc_id in (
select doc_id
from appointments
where status = 'completed'
group by doc_id
having count(distinct pat_id) > 50
);

select p.pat_id, p.pat_name,
sum(b.amount) as total_spent
from patients p
join billing b
on p.pat_id = b.pat_id
where b.payment_status = 'paid'
group by p.pat_id, p.pat_name
having sum(b.amount) = (
select max(total_amount)
 from (
select sum(amount) as total_amount
from billing
where payment_status = 'paid'
group by pat_id
) as patient_spending
);

select *
from appointments
where doc_id in (
select doc_id
from doctors
where spec = 'dermatology'
);

select
month(appo_date) as month_number,
monthname(appo_date) as month_name,
count(*) as total_visits
from appointments
group by month(appo_date), monthname(appo_date)
order by month_number;

select record_id, pat_id,
admission_date, discharge_date,
datediff(discharge_date, admission_date) as stay_duration_days
from medical_records
where admission_date is not null
and discharge_date is not null;

select record_id,
date_format(treatment_date, '%d-%m-%Y') as formatted_date
from medical_records;

select upper(pat_name) as patient_name
from patients;

select trim(doc_name) as doctor_name
from doctors;

select pat_name,
coalesce(phone_no, 'not available') as phone_number
from patients;

select
d.doc_id,
d.doc_name,
count(distinct a.pat_id) as total_patients,
rank() over (
order by count(distinct a.pat_id) desc
) as doctor_rank
from doctors d
left join appointments a
on d.doc_id = a.doc_id
and a.status = 'completed'
group by d.doc_id, d.doc_name;

with monthly_revenue as (
select
date_format(payment_date, '%Y-%m') as revenue_month,
sum(amount) as total_revenue
from billing
where payment_status = 'paid'
group by date_format(payment_date, '%Y-%m')
)

select
revenue_month,
total_revenue,
sum(total_revenue) over (
order by revenue_month
) as cumulative_revenue
from monthly_revenue;

select
app_id,
appo_date,
count(*) over (
order by appo_date, app_id
) as running_total
from appointments;

select
p.pat_id,
p.pat_name,
count(m.record_id) as total_records,
case
when count(m.record_id) > 5 then 'high'
when count(m.record_id) between 3 and 5 then 'medium'
else 'low'
end as patient_risk_level
from patients p
left join medical_records m
on p.pat_id = m.pat_id
group by p.pat_id, p.pat_name;

select
doc_id,
doc_name,
years_exp,
case
when years_exp > 15 then 'senior'
when years_exp between 5 and 15 then 'mid-level'
else 'junior'
end as doctor_category
from doctors;

show tables;

select * from patients;

select * from doctors;

select * from appointments;

select * from medical_records;

select * from billing;

select * from departments;

select * from doctor_department;

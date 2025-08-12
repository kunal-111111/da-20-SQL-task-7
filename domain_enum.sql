create table students (
id serial primary key,
name varchar,
mob phone_number,
age int,
college_id int,
email_address varchar unique
)
select * from students

insert into students (name,mob,age,college_id,email_address) 
values 
('stud1',1231231212,23,1,'student.ki@gmail.com'),
('stud2',1231241212,24,2,'student.gi@gmail.com'),
('stud3',1231241212,25,3,'student.go@gmail.com')

select * from students

create type student_status as enum ('pass','fail','grace')

alter table students  add column status student_status

select * from students 

update students set status = 'pass' where id = 3

select * from students

create type student_grade as enum ('grade_A','grade_B','grade_C')

alter table students  add column grade student_grade

update students set grade = 'grade_C' where  id = 3



create type student_subject as enum ('science','math','english')

alter table students  add column subject student_subject 

update students set subject = 'english'where  id = 3

select * from students

--- DOMAIN

update students set email_address = 'student.g@gmail.com' where id = 2


CREATE DOMAIN student_gender AS VARCHAR(10)
CHECK (VALUE IN ('Male', 'Female', 'Other'));

CREATE DOMAIN phone_number AS VARCHAR(20)
CHECK (VALUE ~ '^[0-9]{10}$');

select * from students

alter table students add column student student_gender  

update students set student = 'Female' where id = 3

CREATE DOMAIN prof_age AS INTEGER
CHECK (VALUE >= 25 AND VALUE <= 45);

alter table students add column prof prof_age

update students set prof = '28' where id = 1

select * from students








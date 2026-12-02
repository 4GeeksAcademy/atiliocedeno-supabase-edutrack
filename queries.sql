/*Q1*/
select student_name, student_email, course_title, completion_percentage 
from enrollments where course_title = 'Intro to Python';

/*Q2*/
select student_name, student_email, course_title, completion_percentage 
from enrollments where completion_percentage < 10;

/*Q3*/
select id,course_title,instructor 
from enrollments where instructor is null;

/*Q4*/
select student_name,completion_percentage,passed 
from enrollments where passed = false order by completion_percentage desc
limit 5;

/*Q5*/
select student_name,enrollment_date,passed 
from enrollments where enrollment_date >= '2024-07-01' order by enrollment_date desc;

/*Q6*/
insert into enrollments (id, student_id, student_name, student_email, course_id, course_title, category, enrollment_date, completion_percentage, passed, monthly_fee_paid, instructor)
values
 (18,  3, 'Lucia Fernandes',   'lucia.fernandes@student.edutrack.com', 5, 'Advanced Python',        'Programming', '2025-04-01',
   0, false, 69.99, 'Carlos Vega');

/*Q7*/
update enrollments
set instructor = 'Pending assignment'
where instructor is null;

/*Q8*/
select *
from enrollments
where student_email like '%@test.com';

delete from enrollments
where student_email like '%@test.com';

/*Q9*/
select category, count(*) as total_inscripciones
from enrollments
group by category;
 

/*10*/
select course_title, avg(completion_percentage) as average
from enrollments
group by course_title
order by average;

/*Q11*/
select course_title, count(*) as total
from enrollments
group by course_title
having count(*) > 3;

/*Q12*/
select category, sum(monthly_fee_paid) as ingresos
from enrollments
group by category
order by ingresos desc;

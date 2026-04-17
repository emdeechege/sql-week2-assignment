-- ============================================ 
-- Section A: Datetime Functions 
-- Name: Tom Chege  
-- Date: 17-04-2026 
-- ============================================ 
set search_path to nairobi_academy;

show search_path;

select * from exam_results;
select * from students;
select * from subjects;

-- Write a query to extract the birth year, birth month, and birth day from each student's 
-- date_of_birth as three separate columns. Show first_name alongside them. 

select
	first_name,
	extract(year from date_of_birth) as birth_year,
	extract(month from date_of_birth) as birth_month,
	extract(day from date_of_birth) as birth_day
from students;

-- Write a query to show each student's full name, their date_of_birth, and their age in 
-- complete years. Order from oldest to youngest.
select 
	concat(first_name, ' ', last_name) as full_name,
	extract(year from age(current_date, date_of_birth)) AS age
from students
order by age desc;
	
-- Write a query to display each exam date in this exact format: 'Friday, 15th March 2024'.. Call 
-- the column formatted_date.
select 
	er.result_id,
	er.exam_date,
	TO_CHAR(exam_date, 'Day, DDth Month YYYY') as formatted_date
from
	exam_results er ;
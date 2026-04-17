-- ============================================ 
-- Section A: Set Operators Functions 
-- Name: Tom Chege  
-- Date: 17-04-2026 
-- ============================================ 
set search_path to nairobi_academy;
show search_path;
-- UNION returns all unique cities from both tables (students OR patients). 
-- INTERSECT returns only cities present in both tables (students AND patients). 
-- Write a UNION query to show a combined list of all unique cities from the students table and 
-- the patients table. Order alphabetically. UNION --> combines querries and returns data without duplicates
select city
from students s
union
select city
from city_hospital.patients p
order by city;
-- Write a UNION ALL query to combine all student first names and all patient full names into 
-- one list. Add a second column called source that says 'Student' or 'Patient' so you can tell 
-- where each name came from. 
select concat(first_name, ' ', last_name) as full_name,
	'Students' as person_type
from students s
union all
select full_name,
	'Patients' as person_type
from city_hospital.patients p;
-- Write an INTERSECT query to find cities that appear in BOTH the students table and the 
-- patients table - cities that are home to both students and patients. 
select city
from students
intersect
select city
from city_hospital.patients
order by city;
-- Write a query that combines all of the following into one result using UNION ALL - student 
-- names (labelled 'Student'), patient full names (labelled 'Patient'), and doctor full names 
-- (labelled 'Doctor'). Order the final result by the source label, then by name.
select concat(first_name, ' ', last_name) as full_name,
	'Students' as person_type
from students s
union all
select p.full_name as full_name,
	'Patients' as person_type
from city_hospital.patients p
union all
select d.full_name as full_name,
	'Doctors' as person_type
from city_hospital.doctors d
order by person_type desc,
	full_name;
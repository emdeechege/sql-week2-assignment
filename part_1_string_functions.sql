-- ============================================ 
-- Section A: String Functions 
-- Name: Tom Chege  
-- Date: 17-04-2026 
-- ============================================ 


set search_path to nairobi_academy;

show search_path;

select * from exam_results;
select * from students;
select * from subjects;
-- Write a query to display each student's full name in UPPERCASE and their city in lowercase. 
-- Name the columns upper_name and lower_city.
select 
	upper(concat(first_name, ' ', last_name)) as upper_name, 
	LOWER(city) as lower_city
from students s ;

-- Write a query to show each student's first name and the LENGTH of their first name. Order 
-- the results from longest to shortest name.
select 
	first_name , 
	length(first_name) as first_name_length
from students s 
	order by first_name_length desc;

-- Write a query to show each subject's name and a short version - the first 4 characters of the 
-- subject name ... called short_name. Also show the full subject name length.
select 
	s.subject_name,
	left(s.subject_name ,4) as subj_abbrev,
	length(s.subject_name ) as subject_name_length
from subjects s ;

/* Write a query using CONCAT to produce a sentence for each student in this format: 'Amina 
Wanjiku is in Form 3 and comes from Nairobi'. Call the column student_summary. */
select 
	concat(first_name, ' ', last_name, ' is in ', class, ' ', 'and comes from ', city) as student_details
from students ;




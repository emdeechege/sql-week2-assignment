-- ============================================ 
-- Section A: Window Functions 
-- Name: Tom Chege  
-- Date: 17-04-2026 
-- ============================================ 
set search_path to nairobi_academy;

show search_path;

select * from exam_results;
select * from students;
select * from subjects;
-- Write a query using ROW_NUMBER() to assign a unique rank to each exam result, ordered 
-- from highest mark to lowest. Show result_id, student_id, marks, and row_num. 
select 
	result_id, 
	student_id, 
	marks,
	row_number() over(order by marks desc) as row_num
from exam_results er ;



-- Write a query using RANK() and DENSE_RANK() on exam results ordered by marks 
-- descending. Show both columns side by side so the difference between them is visible. 

select
	marks,
	rank() over(order by marks desc) as rank_marks, --> 3,4,4,6
	dense_rank() over(order by marks desc) as dense_ranked_marks --> 3,4,4,5
from exam_results;

-- Write a query using NTILE(3) to divide all exam results into 3 performance bands (1 = top, 2 = 
-- middle, 3 = bottom). Show result_id, marks, and band. 
select
	result_id,
	student_id,
	marks,
	ntile(3) over(order by marks desc) as performance_band
from
	exam_results;


-- Write a query using AVG() OVER(PARTITION BY student_id) to show each exam result 
-- alongside that student's personal average mark. Show student_id, marks, and student_avg 
-- rounded to 2 decimal places. 
select
	student_id,
	marks,
	ROUND(AVG(marks) over (partition by student_id), 2) as student_avg
from
	exam_results;

-- Write a query using LAG() to show each exam result alongside the previous result's marks for 
--the same student. Also calculate the improvement (current marks minus previous marks). 
--Use PARTITION BY student_id. 

select
	result_id,
	student_id,
	marks,
	lag(marks) over(partition by student_id order by result_id) as previous_mark,
	marks - lag(marks) over(partition by student_id order by result_id) as improvement	
from exam_results
order by student_id, result_id;
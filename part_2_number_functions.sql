-- ============================================ 
-- Section A: Number Functions 
-- Name: Tom Chege  
-- Date: 17-04-2026 
-- ============================================ 
set search_path to nairobi_academy;

show search_path;

select * from exam_results;
select * from students;
select * from subjects;

-- Part 2- Number Functions  (using: Nairobi_academy)  
-- Write a query to show each exam result alongside the mark rounded to 1 decimal place, the 
-- mark rounded UP to the nearest 10 using CEIL, and the mark rounded DOWN using FLOOR. 
select
	er.result_id,
	er.marks,
	ROUND(er.marks, 2) as mark_rounded_1dp,
	CEIL(er.marks / 10.0) * 10 as mark_rounded_up_to_10,
	FLOOR(er.marks) as mark_rounded_down
from
	exam_results er;

-- Write a query to calculate the following summary statistics for exam_results in one query: 
-- total number of results (COUNT), average mark (AVG rounded to 2 decimal places), highest mark (MAX), lowest mark (MIN), and total marks added together (SUM). 

select 
	count(result_id) as total_no_results,
	round(avg(marks), 2) as average_marks,
	max(marks) as highest_mark,
	min(marks) as lowest_mark
from exam_results;

-- The school wants to apply a 10% bonus to all marks. Write a query to show each result_id, 
-- the original marks, and the new boosted_mark rounded to the nearest whole number. 

select result_id,
	marks as original_marks,
    round(marks * 1.10, 0) as boosted_marks
from exam_results;
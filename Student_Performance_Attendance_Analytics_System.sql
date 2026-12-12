--- Building the Student Performance & Attendance Analytics System 
Create database Student_Analytics;
use Student_Analytics;

--- Creating tbe CLASSES TABLE
CREATE TABLE Classes(
Class_id INT PRIMARY KEY ,
Class_name VARCHAR(20) NOT NULL,
Grade_name VARCHAR(20) NOT NULL
);

--- Creating the STUDENTS TABLE 
CREATE TABLE Students(
Student_id INT PRIMARY KEY,
Student_name VARCHAR(100) NOT NULL,
Gender VARCHAR(20) NOT NULL,
Date_of_Birth DATE,
Class_id INT,
FOREIGN KEY (Class_id) REFERENCES Classes(Class_id)
);

--- Creating the ATTENDANCE TABLE 
CREATE TABLE Attendance(
Attendance_id INT PRIMARY KEY,
Student_id INT NOT NULL,
Attendance_date DATE NOT NULL,
Attendance_status VARCHAR(20) NOT 
NULL,
FOREIGN KEY( Student_id)
References Students(Student_id)
);

--- Creating the ASSESSMENTS TABLE 

create table assessments(
Assessment_id INT PRIMARY KEY,
Student_id INT NOT NULL,
subjects VARCHAR(50) NOT NULL,
Assessment_type VARCHAR(30) NOT
NULL,
Score DECIMAL(5,2),
Assessment_date DATE,
FOREIGN KEY(Student_id)
REFERENCES Students(Student_id)
);

--- inputing data into our tables 

INSERT INTO classes (class_id, Class_name, Grade_name)
VALUES
(1, 'JSS1A', 'JSS1'),
(2, 'JSS1B', 'JSS1'),
(3, 'JSS2A', 'JSS2'),
(4, 'JSS2B', 'JSS2'),
(5, 'JSS3A', 'JSS3');

---- inputing data into our students table

INSERT INTO students
(student_id, student_name, gender, date_of_birth, class_id)
VALUES
(1, 'Adebayo Daniel', 'Male', '2012-03-14', 1),
(2, 'Adeyemi Esther', 'Female', '2012-07-22', 1),
(3, 'Afolabi Michael', 'Male', '2012-01-09', 1),
(4, 'Ajayi Grace', 'Female', '2012-11-18', 1),
(5, 'Akande Samuel', 'Male', '2012-05-30', 1),
(6, 'Akinola Favour', 'Female', '2012-09-12', 1),
(7, 'Alabi Joshua', 'Male', '2012-02-25', 1),
(8, 'Balogun Deborah', 'Female', '2012-06-17', 1),
(9, 'Bamidele David', 'Male', '2012-10-05', 1),
(10, 'Bankole Mary', 'Female', '2012-04-28', 1),

(11, 'Bello Ibrahim', 'Male', '2012-08-16', 2),
(12, 'Dada Esther', 'Female', '2012-03-21', 2),
(13, 'Eze Chinedu', 'Male', '2012-12-02', 2),
(14, 'Fashola Temitope', 'Female', '2012-05-11', 2),
(15, 'Gbadebo Peter', 'Male', '2012-09-27', 2),
(16, 'Ibrahim Aisha', 'Female', '2012-01-19', 2),
(17, 'Johnson Caleb', 'Male', '2012-07-08', 2),
(18, 'Lawal Mercy', 'Female', '2012-02-14', 2),
(19, 'Ojo Emmanuel', 'Male', '2012-06-23', 2),
(20, 'Okafor Jennifer', 'Female', '2012-10-31', 2),

(21, 'Adebisi Victor', 'Male', '2011-04-15', 3),
(22, 'Adesina Peace', 'Female', '2011-08-09', 3),
(23, 'Akinyemi Joseph', 'Male', '2011-02-18', 3),
(24, 'Babatunde Favour', 'Female', '2011-11-26', 3),
(25, 'Ekunola Samuel', 'Male', '2011-06-13', 3),
(26, 'Ifeanyi Blessing', 'Female', '2011-09-04', 3),
(27, 'Kolawole Daniel', 'Male', '2011-01-22', 3),
(28, 'Musa Rahma', 'Female', '2011-05-17', 3),
(29, 'Nwachukwu Paul', 'Male', '2011-10-10', 3),
(30, 'Olawale Esther', 'Female', '2011-03-29', 3),

(31, 'Abiodun Samuel', 'Male', '2011-07-12', 4),
(32, 'Adekunle Ruth', 'Female', '2011-12-05', 4),
(33, 'Chukwuemeka David', 'Male', '2011-04-27', 4),
(34, 'Falade Joy', 'Female', '2011-08-21', 4),
(35, 'Ige Michael', 'Male', '2011-02-06', 4),
(36, 'Jimoh Amina', 'Female', '2011-06-19', 4),
(37, 'Makanjuola Joseph', 'Male', '2011-09-28', 4),
(38, 'Ogunleye Favour', 'Female', '2011-01-15', 4),
(39, 'Salami David', 'Male', '2011-05-08', 4),
(40, 'Yusuf Zainab', 'Female', '2011-10-24', 4),

(41, 'Adeola Emmanuel', 'Male', '2010-03-16', 5),
(42, 'Adewale Esther', 'Female', '2010-07-29', 5),
(43, 'Bello Ibrahim', 'Male', '2010-01-11', 5),
(44, 'Daniel Favour', 'Female', '2010-11-07', 5),
(45, 'Eze Michael', 'Male', '2010-05-23', 5),
(46, 'Ogunyemi Grace', 'Female', '2010-09-14', 5),
(47, 'Okeke Samuel', 'Male', '2010-02-20', 5),
(48, 'Olawuyi Mercy', 'Female', '2010-06-08', 5),
(49, 'Taiwo Joshua', 'Male', '2010-10-17', 5),
(50, 'Usman Aisha', 'Female', '2010-04-02', 5);

----- inputing data into our attendance table 

INSERT INTO attendance     
(attendance_id, student_id, attendance_date, attendance_status)
SELECT
    ROW_NUMBER() OVER (
        ORDER BY s.student_id, d.attendance_date
    ) AS attendance_id,
    s.student_id,
    d.attendance_date,
    CASE
        WHEN MOD(s.student_id + DAY(d.attendance_date), 17) = 0
            THEN 'Absent'
        WHEN MOD(s.student_id + DAY(d.attendance_date), 11) = 0
            THEN 'Late'
        ELSE 'Present'
    END AS attendance_status
FROM students s
CROSS JOIN (
    SELECT CAST('2026-09-01' AS DATE) AS attendance_date
    UNION ALL SELECT CAST('2026-09-02' AS DATE)
    UNION ALL SELECT CAST('2026-09-03' AS DATE)
    UNION ALL SELECT CAST('2026-09-04' AS DATE)
    UNION ALL SELECT CAST('2026-09-07' AS DATE)
    UNION ALL SELECT CAST('2026-09-08' AS DATE)
    UNION ALL SELECT CAST('2026-09-09' AS DATE)
    UNION ALL SELECT CAST('2026-09-10' AS DATE)
    UNION ALL SELECT CAST('2026-09-11' AS DATE)
    UNION ALL SELECT CAST('2026-09-14' AS DATE)
) AS d;

---- inputing data into our assessment table

INSERT INTO Assessments
(assessment_id, student_id, subjects, assessment_type, score, assessment_date)
SELECT
    ROW_NUMBER() OVER (
        ORDER BY s.student_id, sub.subjects, a.assessment_type
    ) AS assessment_id,

    s.student_id,
    sub.subjects,
    a.assessment_type,

    CASE
        WHEN a.assessment_type = 'Assignment'
            THEN 50 + MOD(s.student_id * 7 + CHAR_LENGTH(sub.subjects), 46)

        WHEN a.assessment_type = 'Test'
            THEN 45 + MOD(s.student_id * 9 + CHAR_LENGTH(sub.subjects), 51)

        ELSE
            40 + MOD(s.student_id * 11 + CHAR_LENGTH(sub.subjects), 61)
    END AS score,

    CASE
        WHEN a.assessment_type = 'Assignment'
            THEN '2026-09-04'

        WHEN a.assessment_type = 'Test'
            THEN '2026-09-10'

        ELSE '2026-09-14'
    END AS assessment_date

FROM students s

CROSS JOIN (
    SELECT 'Mathematics' AS subjects
    UNION ALL SELECT 'English'
    UNION ALL SELECT 'Basic Science'
    UNION ALL SELECT 'Social Studies'
) AS sub

CROSS JOIN (
    SELECT 'Assignment' AS assessment_type
    UNION ALL SELECT 'Test'
    UNION ALL SELECT 'Exam'
) AS a;


---- using our database to generate insight 

select * from Students;
select * from assessments;
select * from classes;
select * from attendance;

---- updating New THE STUDENT ANALYTICS DATABASE

describe Students;
insert INTO students
(Student_id,Student_name,Gender,Date_of_Birth,Class_id)
values
(51,'Daniel Okafor','Male','2011-04-12',1),
(52,'Esther Bello','Female','2011-08-23',1),
(53,'Samuel Adeyemi','Male','2012-02-15',2),
(54,'Grace Eze','Female','2012-06-09',1),
(55,'David Ibrahim','Male','2011-11-18',2),
(56,'Mary Johnson','Female','2013-06-09',1),
(57,'Peter Adebayo','Male','2011-09-14',1),
(58,'Faith Nwosu','Female','2010-01-04',2),
(59,'Adegoke Daniel','Male','2012-07-05',1),
(60,'Emmanuel Davis','Male','2012-11-28',1);

---- inserting NEW STUDENTS ASSESSMENT RECORDS

INSERT INTO Assessments
(assessment_id, student_id, subjects, assessment_type, score, assessment_date)
SELECT
   600 + ROW_NUMBER() OVER (
        ORDER BY s.student_id, sub.subjects, a.Assessment_type
    ),
    s.Student_id,
    sub.subjects,
    a.Assessment_type,

    CASE
    when s.Student_id between 51 and 53
    then 25 + mod(
    s.Student_id * 7 +
    char_length(sub.subjects)
    +
    char_length(a.assessment_type),20
    )
    else
    60+mod(
    s.student_id * 9+
    char_length(sub.subjects)
    +
    char_length(a.assessment_type),36
    )
    end as score,
		case
        WHEN a.assessment_type = 'Assignment'
            THEN '2026-09-04'

        WHEN a.assessment_type = 'Test'
            THEN '2026-09-10'

        ELSE '2026-09-14'
    END AS assessment_date

FROM students s

CROSS JOIN (
    SELECT 'Mathematics' AS subjects
    UNION ALL SELECT 'English'
    UNION ALL SELECT 'Basic Science'
    UNION ALL SELECT 'Social Studies'
) sub

CROSS JOIN (
    SELECT 'Assignment' AS assessment_type
    UNION ALL SELECT 'Test'
    UNION ALL SELECT 'Exam'
) AS a
where s.student_id between 51 and 58;

---- inserting  NEW STUDENTS Attendance Records
describe attendance;
INSERT INTO attendance     
(attendance_id, student_id, attendance_date, attendance_status)
SELECT
   500 + ROW_NUMBER() OVER (
        ORDER BY s.student_id, d.attendance_date
    ) AS attendance_id,
    s.student_id,
    d.attendance_date,
    CASE
        WHEN MOD(s.student_id + DAY(d.attendance_date), 17) = 0
            THEN 'Absent'
        WHEN MOD(s.student_id + DAY(d.attendance_date), 11) = 0
            THEN 'Late'
        ELSE 'Present'
    END AS attendance_status
FROM students s
CROSS JOIN (
    SELECT CAST('2026-09-01' AS DATE) AS attendance_date
    UNION ALL SELECT CAST('2026-09-02' AS DATE)
    UNION ALL SELECT CAST('2026-09-03' AS DATE)
    UNION ALL SELECT CAST('2026-09-04' AS DATE)
    UNION ALL SELECT CAST('2026-09-07' AS DATE)
    UNION ALL SELECT CAST('2026-09-08' AS DATE)
    UNION ALL SELECT CAST('2026-09-09' AS DATE)
    UNION ALL SELECT CAST('2026-09-10' AS DATE)
    UNION ALL SELECT CAST('2026-09-11' AS DATE)
    UNION ALL SELECT CAST('2026-09-14' AS DATE)
) AS d
where s.student_id between 51 and 60;

---- updating new students Classes record
select* from classes;
update Students
set Class_id = case
when Student_id in (51,52) then 1
when Student_id in (53,54) then 2
when Student_id in (55,56,57) then 3
when Student_id in (58,59,60) then 4
end
where Student_id between 51 and 60;

---- testing Database
select Class_id, count(*) as Student_count 
from students
group by Class_id
order by Class_id;

SELECT COUNT(*) AS TotalStudents
From students;

describe assessments;

Select 
Student_id, COUNT(*) AS Assessment_Count,
round(avg(score),2) as avg_score
from assessments
where Student_id between 51 and 58
group by Student_id
order by Student_id;
select distinct subjects, Assessment_type 
from assessments
order by subjects;


--- insigts 1: How many Students are enrolled in each class ?
select c.class_name, count(s.student_id) as student_count
from classes c
join students s
on c.Class_id = s.Class_id
GROUP BY C.class_name 
order by student_count desc;

--- insight 2: What is the gender distribution accross each class?
select c.class_name, s.gender, count(s.student_id) as student_count
from classes c
join students s
on c.Class_id = s.Class_id
GROUP BY C.class_name, s.gender
order by C.class_name, s.gender;

--- insight 3: Which subjects are students performing well in, and whch subjects may need additional academic attention?
select  subjects, round(avg(score),2) as average_score
from assessments
group by subjects
order by average_score desc;

---- insight 4: Which classes are performing best?
select c.class_name, round(avg(a.score),2) as average_score
from classes c
join students s
on c.class_id = s.Class_id
join assessments a
on s.Student_id = a.Student_id
group by c.class_name, a.subjects
order by c.Class_name desc;

--- which subjects perform best in each class?
select c.class_name, a.subjects, round(avg(a.score),2) as average_score
from classes c
join students s
on c.class_id = s.Class_id
join assessments a
on s.Student_id = a.Student_id
group by c.class_name,a.subjects
order by c.class_name,average_score desc;


--- Insight 6: Which Students are performing below the target?
select s.student_id,s.student_name,c.class_name, round(avg(a.score),2) as average_score
from students s
join assessments a 
on s.student_id = a.student_id
join classes c
on s.class_id = c.class_id
group by s.student_id, s.student_name
having avg(a.score) <60
order by average_score;

--- insight 7: Which students have attendance concerns?
---- query 7a: students with >= 80 																																	
select s.student_id, s.student_name, round(count(
case
when a.attendance_status = 'Present' then a.attendance_id 
end)
/ count(a.attendance_id) * 100,
2
) as attendance_rate
from students s
join attendance a
on s.student_id = a.student_id
group by s.student_id,s.student_name
order by attendance_rate;

---- query 7B: students with < 80% ATTENDANCE 
select Student_id, Student_name, Attendance_rate
from (
select s.student_id, s.student_name, round(count(
case
when a.attendance_status = 'Present' then a.attendance_id 
end)
/ count(a.attendance_id) * 100,
2
) as attendance_rate
from students s
join attendance a
on s.student_id = a.student_id
group by s.student_id, s.student_name) as Attendance_Summary
where attendance_rate < 80
order by attendance_rate;

--- Insight 8: Does attendance relate to academic performance?
select s.student_id,s.student_name,
round(count(case 
when att.attendance_status = 'present'
then att.attendance_id
end) / count(att.attendance_id) * 100,
2
) as attendance_rate,
round(avg(ass.score),2) as average_score
from students s
join attendance att
on s.student_id = att.Student_id
join assessments ass
on s.student_id = ass.student_id 
group by s.student_id, s.student_name
order by attendance_rate asc;

--- insight 9:  Students below the performance target
select s.student_id,s.student_name,
round(count(case 
when att.attendance_status = 'present'
then att.attendance_id
end) / count(att.attendance_id) * 100,
2
) as attendance_rate,
round(avg(ass.score),2) as average_score
from students s
join attendance att
on s.student_id = att.Student_id
join assessments ass
on s.student_id = ass.student_id 
group by s.student_id, s.student_name
having avg(ass.score) < 60
order by average_score;

----- Learnt query debugging 

--- insight 10: Which classes need the most attention?
select c.class_name, s.student_name, round(avg(a.score,2) as average_score,
count(distinct att.attendance_date) as attendance_days
from students s
join Classes c
on s.class_id = c.class_id
join assessments a
on s.student_id = a.student_id
join attendance att
on s.student_id = att.student_id
group by c.class_name
order by average_score;

---- step 1: Join all four tables to ensure there is no issue 
select s.student_name,c.class_name,a.score,att.attendance_date,att.attendance_status
from students s
join classes c
on s.class_id = c.class_id
join assessments a
on s.student_id = a.student_id
join attendance att
on s.student_id = att.student_id;

---- join all tables to achieve the desired result if error debug the two disconditions individually
select s.student_name,c.class_name, round(avg(a.score), 2) as average_score,
count( distinct case 
when att.attendance_status = 'present'
then att.attendance_date
end) as days_present, 
count( distinct att.attendance_date) as total_days 
from students s
join classes c
on s.Class_id = c.Class_id
join assessments a
on s.Student_id = a.student_id
join attendance att
on s.Student_id = att.Attendance_id
group by s.Student_name, c.Class_name;

----- seperate the conditions into two queries 
---- query 1: checking total days and days present 

select student_id, count(*) as total_days, 
count( case
when Attendance_status = 'present' 
then 1
end) as days_present
  from attendance
group by student_id;

----- query 2: confirming the average score of each students 

select student_id, round(avg(score),2)  as average_score
from assessments
group by student_id;

---- combine the two seperate query to debug the issue successfully 

select c.class_name,s.student_name,p.average_score, att.total_days,att.days_present
from students s
join classes c
on s.class_id = c.class_id
join (
select student_id, round(avg(score),2)  as average_score
from assessments
group by student_id) p
on s.student_id = p.student_id
join (
select student_id, count(*) as total_days, 
count( case
when Attendance_status = 'present' 
then 1
end) as days_present
  from attendance
group by student_id) att
on s.Student_id = att.student_id;

---- Final query : what score did each student get in each subjects 
select s.student_id,s.student_name, c.class_name,a.subjects,
round(avg(a.score),2) as average_score
from students s
join classes c
on s.student_id = c.class_id
join assessments a
on s.Student_id= a.Student_id
group by s.student_id,s.student_name,c.Class_name,a.subjects
order by c.Class_name,s.Student_name,a.subjects;

select s.student_id,s.student_name, c.class_name,

sum(case 
when a.subjects = 'Mathematics'
then a.score
else 0
end) as Mathematics,

sum(case 
when a.subjects = 'English'
then a.score
else 0
end) as English,
 
sum(case 
when a.subjects = 'Social_Studies'
then a.score
else 0
end) as Social_Studies, 

sum(case 
when a.subjects = 'Basic_Science'
then a.score
else 0
end) as Basic_Science

from students s
join classes c
on s.student_id = c.class_id
left join assessments a
on s.Student_id= a.Student_id
group by s.student_id,s.student_name,c.Class_name
order by c.Class_name,s.Student_name;

select subjects, count(*) as record_count,
count(score) as scores_recorded,
sum(score) as total_score
from assessments
group by subjects;

select  distinct
subjects,
length(subjects) as subject_length,
hex(subjects) as subject_hex
from assessments;

select count(distinct student_id) as 
students_with_assessments
from assessments;

select s.student_id, s.student_name,c.class_name,a.subjects,a.score
from students s
join classes c
on s.class_id = c.class_id
join assessments a
on s.Student_id = a.Student_id
order by s.Student_id;

select s.student_id,s.student_name, c.class_name,
max (case 
when a.subjects = 'Mathematics' and a.assessment_type = 'Assignment'
then a.score else 0 end)
 as Mathematics,

sum(case 
when a.subjects = 'English'
then a.score
else 0
end) as English,
 
sum(case 
when a.subjects = 'Social_Studies'
then a.score
else 0
end) as Social_Studies, 

sum(case 
when a.subjects = 'Basic_Science'
then a.score
else 0
end) as Basic_Science

from students s
join classes c
on s.student_id = c.class_id
left join assessments a
on s.Student_id= a.Student_id
group by s.student_id,s.student_name,c.Class_name
order by c.Class_name,s.Student_name;


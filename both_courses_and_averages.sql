-- Person 5: Students who took both Linux and Python
SELECT s.student_id, s.student_name
FROM students s
JOIN linux_grades l ON s.student_id = l.student_id
JOIN python_grades p ON s.student_id = p.student_id;

-- Person 5: Average grade per course (Linux)
SELECT course_name, AVG(grade_obtained) AS avg_grade
FROM linux_grades
GROUP BY course_name;

-- Person 5: Average grade per course (Python)
SELECT course_name, AVG(grade_obtained) AS avg_grade
FROM python_grades
GROUP BY course_name;

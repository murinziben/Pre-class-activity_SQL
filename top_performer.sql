-- Person 6: Identify the top-performing student across both courses
SELECT s.student_id, s.student_name, 
       AVG(all_grades.grade_obtained) AS overall_avg
FROM students s
JOIN (
     SELECT student_id, grade_obtained FROM linux_grades
     UNION ALL
     SELECT student_id, grade_obtained FROM python_grades
) all_grades
ON s.student_id = all_grades.student_id
GROUP BY s.student_id, s.student_name
ORDER BY overall_avg DESC
LIMIT 1;

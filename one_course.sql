-- Person 4: Students who took only one course (Linux or Python, not both)

SELECT s.student_id, s.student_name
FROM students s
WHERE s.student_id IN (SELECT student_id FROM linux_grades)
AND s.student_id NOT IN (SELECT student_id FROM python_grades)
UNION
SELECT s.student_id, s.student_name
FROM students s
WHERE s.student_id IN (SELECT student_id FROM python_grades)
AND s.student_id NOT IN (SELECT student_id FROM linux_grades);

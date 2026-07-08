SELECT students.name AS studet_name, teachers.name AS teacher_name, GROUP_CONCAT(DISTINCT subjects.name) AS subject_name
FROM grades
INNER JOIN students ON students.id = grades.student_id
INNER JOIN subjects ON subjects.id = grades.subject_id
INNER JOIN teachers ON teachers.id = subjects.teacher_id
WHERE students.id = 1 AND teachers.id = 2
GROUP BY students.id, students.name, teachers.id, teachers.name
SELECT students.name, teachers.name, AVG(grades.grade)
FROM grades
INNER JOIN students ON students.id = grades.student_id
INNER JOIN subjects ON subjects.id = grades.subject_id
INNER JOIN teachers ON teachers.id = subjects.teacher_id
WHERE students.id = 5 AND teachers.id = 2
GROUP BY students.id, students.name, teachers.id, teachers.name
SELECT teachers.name AS teacher_name, GROUP_CONCAT(subjects.name) AS subject_name, AVG(grades.grade) AS grade_avg
FROM grades
INNER JOIN subjects ON subjects.id = grades.subject_id
INNER JOIN teachers ON teachers.id = subjects.teacher_id
WHERE teachers.name = 'Фартушняк Ярема Андрійович'
GROUP BY teachers.id, teachers.name
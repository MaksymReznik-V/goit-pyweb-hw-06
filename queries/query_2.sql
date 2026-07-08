SELECT students.name AS studets_name, subjects.name AS subjects_name, AVG(grades.grade) AS avegare_grade_subject
FROM grades
INNER JOIN students ON students.id = grades.student_id
INNER JOIN subjects ON subjects.id = grades.subject_id
WHERE subjects.name = 'Математика'
GROUP BY students.id, students.name
ORDER BY avegare_grade_subject DESC
LIMIT 1
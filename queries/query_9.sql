SELECT students.name AS staudents_name, GROUP_CONCAT(DISTINCT subjects.name) AS subject_name
FROM grades
INNER JOIN students ON students.id = grades.student_id
INNER JOIN subjects ON subjects.id = grades.subject_id
GROUP BY students.id, students.name
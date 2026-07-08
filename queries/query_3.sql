SELECT groups.name AS group_name, subjects.name, AVG(grades.grade) AS avegare_grade_subject
FROM grades
INNER JOIN students ON students.id = grades.student_id
INNER JOIN groups ON groups.id = students.group_id
INNER JOIN subjects ON subjects.id = grades.subject_id
WHERE subjects.name = 'История'
GROUP BY groups.id, groups.name, subjects.name
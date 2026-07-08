SELECT groups.name, students.name, subjects.name, grades.grade
FROM grades
INNER JOIN subjects ON subjects.id = grades.subject_id
INNER JOIN students ON students.id = grades.student_id
INNER JOIN groups ON groups.id = students.group_id
WHERE subjects.name = 'Физика' AND groups.name = 'Group_2'
ORDER BY grades.grade DESC
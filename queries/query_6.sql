SELECT groups.name AS groups_name, students.name AS srudents_name
FROM students
INNER JOIN groups ON groups.id = students.group_id
WHERE groups.name = 'Group_3'
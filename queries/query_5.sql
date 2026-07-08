SELECT teachers.name AS teacher_name, GROUP_CONCAT(subjects.name) AS subjects_name
FROM subjects
INNER JOIN teachers ON teachers.id = subjects.teacher_id
WHERE teachers.name = 'Ліза Тарасенко'
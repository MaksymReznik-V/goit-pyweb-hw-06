SELECT groups.name, subjects.name, students.name, grades.grade, grades.grade_date
FROM grades
INNER JOIN subjects ON subjects.id = grades.subject_id
INNER JOIN students ON students.id = grades.student_id
INNER JOIN groups ON groups.id = students.group_id
WHERE groups.id = 3
    AND subjects.id = 2
    AND grades.grade_date = (
    SELECT MAX(grades.grade_date)
    FROM grades
    INNER JOIN students ON students.id = grades.student_id
    WHERE students.group_id = 3
        AND grades.subject_id = 2
    )
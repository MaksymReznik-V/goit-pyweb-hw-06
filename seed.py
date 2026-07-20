import sqlite3
from faker import Faker
from random import randint, choice

DB_NAME = 'hw06.db'

fake = Faker('uk_UA')

groups = [
    ('Group_1',),
    ('Group_2',),
    ('Group_3',)
]

subjects_name = [
    'Математика',
    'Физика',
    'История',
    'Биология',
    'Право',
    'Химия',
    'Литература',
    'Немецкий язык'
]

def seed_tables():
    students = []
    teachers = []
    subjects = []
    grades = []

    with sqlite3.connect(DB_NAME) as conn_db:
        cursor = conn_db.cursor()

        cursor.execute("DELETE FROM grades")
        cursor.execute("DELETE FROM students")
        cursor.execute("DELETE FROM subjects")
        cursor.execute("DELETE FROM teachers")
        cursor.execute("DELETE FROM groups")

        cursor.executemany(
            """INSERT INTO groups(name) VALUES (?)""",
            groups
        )

        for _ in range(30):
            group_id = randint(1, 3)
            students.append((fake.name(), group_id))

        cursor.executemany(
            """INSERT INTO students(name, group_id) VALUES(?, ?)""",
            students
        )

        for _ in range(5):
            teachers.append((fake.name(),))
        cursor.executemany(
            """INSERT INTO teachers(name) VALUES(?)""",
            teachers
        )

        for subject in subjects_name:
            teacher_id = randint(1, 5)
            subjects.append((subject, teacher_id))

        cursor.executemany(
            """INSERT INTO subjects(name, teacher_id) VALUES(?, ?)""",
            subjects
        )

        for student_id in range(1, 31):
            for _ in range(randint(10, 20)):
                subject_id = randint(1, len(subjects))
                grade = randint(1, 12)
                grade_date = fake.date_between(
                    start_date="-1y",
                    end_date="today"
                )
                grades.append((student_id, subject_id, grade, grade_date))

        cursor.executemany(
            """INSERT INTO grades(student_id, subject_id, grade, grade_date) VALUES(?, ?, ?, ?)""",
            grades
        )



if __name__ == '__main__':
    seed_tables()

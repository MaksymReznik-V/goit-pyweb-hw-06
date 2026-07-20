## Встановлення

Створіть та активуйте віртуальне середовище:

```bash
python -m venv .venv
```

Встановіть залежності:

```bash
pip install -r requirements.txt
```

## Створення бази даних

```bash
python create_db.py
```

## Заповнення бази тестовими даними

```bash
python seed.py
```

## Виконання SQL-запитів

Наприклад:

```bash
python run_queries.py query_1.sql
```

Для запуску інших запитів замініть `query_1.sql` на потрібний файл із папки `queries`.
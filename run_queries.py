import sqlite3
import sys

DB_HOME = 'hw06.db'

def run_queries_sql(file_query):

    with sqlite3.connect(DB_HOME) as conn_db:
        cursor = conn_db.cursor()

        with open(file_query, 'r', encoding='utf-8') as query:
            sql = query.read()

        cursor.execute(sql)

        query_rows = cursor.fetchall()

        for num, row in enumerate(query_rows, start=1):
            print(f'{num}.', *row)

if __name__ == '__main__':

    query_path = f'queries/{sys.argv[1]}'
    run_queries_sql(query_path)

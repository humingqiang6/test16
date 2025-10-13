import sqlite3
import random
import string

def random_table_name():
    """Generates a random table name."""
    return 'table_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

def create_random_table():
    # Connect to SQLite database (or create it)
    conn = sqlite3.connect('example.db')
    cursor = conn.cursor()

    # Generate a random table name
    table_name = random_table_name()
    print(f"Creating table: {table_name}")

    # Create the table with the random name
    create_table_sql = f"""
    CREATE TABLE IF NOT EXISTS {table_name} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        value REAL
    );
    """
    cursor.execute(create_table_sql)

    # Commit the changes and close the connection
    conn.commit()
    conn.close()
    print(f"Table '{table_name}' created successfully in 'example.db'.")

if __name__ == "__main__":
    create_random_table()

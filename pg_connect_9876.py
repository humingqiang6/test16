import psycopg2
from psycopg2 import sql

# Database connection parameters
conn_params = {
    "host": "localhost",          # or the host where your PostgreSQL is running
    "database": "your_database",  # replace with your database name
    "user": "your_username",      # replace with your username
    "password": "your_password",  # replace with your password
    "port": "5432"                # default PostgreSQL port
}

def connect_to_db():
    """Connects to the PostgreSQL database using psycopg2."""
    try:
        print("Attempting to connect to the database...")
        conn = psycopg2.connect(**conn_params)
        print("Connection successful!")
        return conn
    except psycopg2.OperationalError as e:
        print(f"Error connecting to database: {e}")
        return None

if __name__ == "__main__":
    connection = connect_to_db()
    if connection:
        print("Connected to database successfully.")
        # Example: Create a cursor to perform database operations
        cur = connection.cursor()
        # Example: Execute a simple query
        cur.execute('SELECT version();')
        db_version = cur.fetchone()
        print(f"PostgreSQL database version: {db_version}")
        # Close the cursor and connection
        cur.close()
        connection.close()
        print("Database connection closed.")
    else:
        print("Failed to establish a database connection.")
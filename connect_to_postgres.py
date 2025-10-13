import psycopg2
from psycopg2 import sql

def connect_to_db():
  """Connects to the PostgreSQL database."""
  try:
    # Connection parameters - replace with your actual database credentials
    connection_params = {
      'host': 'localhost',      # e.g., 'localhost' or an IP address
      'database': 'your_db_name',
      'user': 'your_username',
      'password': 'your_password',
      'port': '5432'            # Default PostgreSQL port
    }

    connection = psycopg2.connect(**connection_params)
    print("Successfully connected to the database!")
    return connection

  except psycopg2.OperationalError as e:
    print(f"Error connecting to database: {e}")
    return None

def main():
  """Main function to demonstrate the connection."""
  conn = connect_to_db()
  if conn:
    # Example: Create a cursor and execute a simple query
    cursor = conn.cursor()
    cursor.execute('SELECT version();')
    db_version = cursor.fetchone()
    print(f"PostgreSQL Database version: {db_version[0]}")

    # Close the cursor and connection
    cursor.close()
    conn.close()
    print("Database connection closed.")

if __name__ == "__main__":
  main()
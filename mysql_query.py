import mysql.connector
import uuid

def execute_select_query():
    """
    Connects to a MySQL database, executes a SELECT query,
    and prints the results.
    """
    try:
        # Replace these connection details with your actual database credentials
        connection = mysql.connector.connect(
            host='localhost',      # e.g., 'localhost' or an IP address
            database='your_db',    # Your database name
            user='your_user',      # Your MySQL username
            password='your_pass'   # Your MySQL password
        )

        cursor = connection.cursor()
        query = "SELECT * FROM your_table;"  # Replace 'your_table' with the actual table name
        cursor.execute(query)

        results = cursor.fetchall()
        for row in results:
            print(row)

    except mysql.connector.Error as e:
        print(f"Error connecting to MySQL: {e}")
    finally:
        if connection.is_connected():
            cursor.close()
            connection.close()

if __name__ == "__main__":
    execute_select_query()

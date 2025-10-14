import mysql.connector
import uuid

# Generate a random filename
random_filename = f"query_result_{uuid.uuid4().hex}.txt"

# Configuration for database connection
# These are placeholders and might need to be updated based on your setup
config = {
    'user': 'your_username',
    'password': 'your_password',
    'host': 'localhost',
    'database': 'your_database_name',
    'raise_on_warnings': True
}

try:
    # Establish the connection
    cnx = mysql.connector.connect(**config)
    cursor = cnx.cursor()

    # Define your SELECT query here
    query = "SELECT * FROM your_table_name LIMIT 5;"
    cursor.execute(query)

    # Fetch all results
    results = cursor.fetchall()

    # Write results to the randomly named file
    with open(random_filename, 'w') as f:
        for row in results:
            f.write(str(row) + '\\n')

    print(f"Query results saved to {random_filename}")

except mysql.connector.Error as err:
    print(f"Error: {err}")
finally:
    if cnx.is_connected():
        cursor.close()
        cnx.close()
        print("MySQL connection is closed.")
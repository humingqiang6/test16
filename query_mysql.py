import mysql.connector
import uuid

# Database configuration
config = {
    'user': 'your_username',
    'password': 'your_password',
    'host': 'localhost',
    'database': 'your_database',
    'raise_on_warnings': True
}

# Generate a random filename for the output
random_filename = f"query_results_{uuid.uuid4().hex[:8]}.txt"

try:
    # Establish connection
    cnx = mysql.connector.connect(**config)
    cursor = cnx.cursor()

    # Execute SELECT query
    query = "SELECT * FROM your_table LIMIT 5;"
    cursor.execute(query)

    # Fetch results
    rows = cursor.fetchall()

    # Write results to the randomly named file
    with open(random_filename, 'w') as f:
        for row in rows:
            f.write(str(row) + '\n')

    print(f"Query results saved to {random_filename}")

except mysql.connector.Error as err:
    print(f"Error: {err}")
finally:
    if cnx.is_connected():
        cursor.close()
        cnx.close()
        print("MySQL connection is closed")
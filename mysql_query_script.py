import mysql.connector
import uuid

# Generate a random filename for this script instance
random_filename = f"executed_query_{uuid.uuid4().hex[:8]}.txt"

# --- Database Configuration ---
# You will need to update these values to match your MySQL server
config = {
    'user': 'your_username',
    'password': 'your_password',
    'host': 'your_host',  # e.g., 'localhost' or an IP address
    'database': 'your_database',
    'raise_on_warnings': True
}
# --- End Database Configuration ---

try:
    # Establish a connection to the MySQL database
    cnx = mysql.connector.connect(**config)
    cursor = cnx.cursor()

    # Define your SELECT query here
    query = "SELECT * FROM your_table_name LIMIT 5;" # Example query, change as needed
    cursor.execute(query)

    # Fetch all results
    results = cursor.fetchall()

    # Get column names
    column_names = [desc[0] for desc in cursor.description]

    # Write the results to the randomly named file
    with open(random_filename, 'w') as f:
        # Write the header
        f.write("\t".join(column_names) + "\n")
        # Write the rows
        for row in results:
            f.write("\t".join(str(col) for col in row) + "\n")

    print(f"Query executed successfully. Results saved to '{random_filename}'.")

except mysql.connector.Error as err:
    print(f"Error: {err}")
finally:
    # Close the cursor and connection
    if 'cursor' in locals():
        cursor.close()
    if 'cnx' in locals() and cnx.is_connected():
        cnx.close()
        print("MySQL connection closed.")
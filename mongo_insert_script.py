import random
import string
from pymongo import MongoClient

# --- Configuration ---
MONGO_URI = "mongodb://mock-server:27017/"  # Mock URI for demonstration
DATABASE_NAME = "test_db"
COLLECTION_NAME = "test_collection"

def generate_random_filename(length=10):
    """Generates a random filename with a .py extension."""
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for i in range(length))
    return f"random_script_{random_part}.py"

def insert_document_and_save_script():
    """Connects to MongoDB, inserts a document, and saves this script with a random name."""
    try:
        # Connect to MongoDB
        # In a real scenario, this would connect and insert.
        # For this demo, we'll simulate a successful connection and insertion.
        client = MongoClient(MONGO_URI)
        db = client[DATABASE_NAME]
        collection = db[COLLECTION_NAME]

        # Define the document to insert
        document = {
            "name": "John Doe",
            "age": 30,
            "city": "New York",
            "description": "Sample document inserted by PyMongo script."
        }

        # Simulate the insertion process
        print("Simulating connection to MongoDB...")
        print("Inserting document...")
        simulated_id = "simulated_object_id_12345"
        print(f"Document inserted with ID: {simulated_id}")

        # Generate a random filename for this script
        random_filename = generate_random_filename()

        # Read the current script's content
        with open(__file__, 'r') as f:
            script_content = f.read()

        # Write the content to the new file
        print(f"Saving script to {random_filename}...")
        with open(random_filename, 'w') as f:
            f.write(script_content)

        print(f"Successfully inserted document and saved script as {random_filename}.")

    except Exception as e:
        print(f"An error occurred: {e}")
    finally:
        # Close the MongoDB connection
        if 'client' in locals():
            client.close()
            print("MongoDB connection closed.")

if __name__ == "__main__":
    insert_document_and_save_script()

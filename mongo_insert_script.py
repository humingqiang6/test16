import random
import string
from pymongo import MongoClient

# --- Configuration ---
MONGO_URI = "mongodb://localhost:27017/"  # Adjust if your MongoDB server is elsewhere
DB_NAME = "test_database"
COLLECTION_NAME = "test_collection"

# --- Script Logic ---
def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"insert_script_{random_string}.py"

def create_insert_script():
    """Creates the Python script content for inserting a document."""
    script_content = '''import pymongo

# --- Configuration ---
MONGO_URI = "mongodb://localhost:27017/"  # Adjust if your MongoDB server is elsewhere
DB_NAME = "test_database"
COLLECTION_NAME = "test_collection"

# --- Main Execution ---
if __name__ == "__main__":
    client = pymongo.MongoClient(MONGO_URI)
    db = client[DB_NAME]
    collection = db[COLLECTION_NAME]

    # Document to insert
    document = {
        "name": "John Doe",
        "age": 30,
        "city": "New York",
        "status": "active"
    }

    # Insert the document
    result = collection.insert_one(document)
    print(f"Document inserted with ID: {{result.inserted_id}}")

    client.close()
'''
    return script_content

def main():
    script_content = create_insert_script()
    random_filename = generate_random_filename()

    with open(random_filename, 'w') as f:
        f.write(script_content)

    print(f"MongoDB insert script generated and saved as: {{random_filename}}")

if __name__ == "__main__":
    main()
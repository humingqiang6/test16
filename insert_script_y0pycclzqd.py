import pymongo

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

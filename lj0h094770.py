import pymongo
from pymongo import MongoClient

# Connect to MongoDB (assumes MongoDB is running locally)
client = MongoClient('mongodb://localhost:27017/')

# Create or access a database
db = client['sample_database']

# Create or access a collection
collection = db['sample_collection']

# Document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "email": "john.doe@example.com",
    "city": "New York"
}

# Insert the document
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection
client.close()

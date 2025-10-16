from pymongo import MongoClient
import random
import string

# Connect to MongoDB (assumes MongoDB is running locally on default port)
client = MongoClient('mongodb://localhost:27017/')

# Create/access a database
db = client['test_database']

# Create/access a collection
collection = db['test_collection']

# Generate a random document to insert
random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
document = {
    'name': f'User_{random_id}',
    'email': f'{random_id}@example.com',
    'age': random.randint(18, 80),
    'created_at': '2023-01-01'
}

# Insert the document into the collection
result = collection.insert_one(document)

# Print the ID of the inserted document
print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection
client.close()

import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_pymongo_script(filename):
    """Create a PyMongo script with the specified filename."""
    script_content = '''from pymongo import MongoClient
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
'''
    
    with open(filename, 'w') as file:
        file.write(script_content)
    
    print(f"PyMongo script saved to: {filename}")

# Generate a random filename and create the script
random_filename = generate_random_filename()
create_pymongo_script(random_filename)
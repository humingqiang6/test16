import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample PyMongo script that inserts a document
    script_content = '''import pymongo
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
'''

    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"PyMongo script created successfully: {random_filename}")
    print("The script will insert a sample document into MongoDB when executed.")

if __name__ == "__main__":
    main()
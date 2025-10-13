from fastapi import FastAPI
import uuid

app = FastAPI()

@app.post("/")
def create_item():
    # Generate a random filename
    random_filename = f"file_{uuid.uuid4().hex}.py"
    
    # Content for the new file (a simple placeholder)
    file_content = '''# This is a randomly generated Python file.
print("Hello from the randomly generated file!")'''

    # Write the content to the new file
    with open(random_filename, 'w') as f:
        f.write(file_content)
    
    return {"message": f"File created successfully!", "filename": random_filename}

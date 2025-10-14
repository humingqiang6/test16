from fastapi import FastAPI
import uuid

app = FastAPI()

@app.post("/")
def create_item():
    # Generate a random filename
    random_filename = f"file_{uuid.uuid4().hex}.py"
    
    # Content for the new file
    file_content = '''# This is a randomly generated Python file.
# It was created by the FastAPI application.

def hello_from_generated_file():
    print("Hello from the generated file!")
'''
    
    # Write the content to the new file
    with open(random_filename, 'w') as f:
        f.write(file_content)
    
    return {"message": f"File {random_filename} created successfully!"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
from fastapi import FastAPI
import random
import os

app = FastAPI()

@app.post("/")
async def create_item():
    # Generate a random filename
    random_filename = f"fastapi_endpoint_{random.randint(1000, 9999)}.py"
    
    # Define the content for the new file
    file_content = '''from fastapi import FastAPI

app = FastAPI()

@app.post("/webhook")
def receive_post(data: dict):
    # Process the received data here
    print("Received POST data:", data)
    return {"message": "Data received successfully", "received_data": data}
'''

    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(file_content)
    
    return {"message": f"FastAPI endpoint saved to {random_filename}", "filename": random_filename}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
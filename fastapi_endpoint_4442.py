from fastapi import FastAPI

app = FastAPI()

@app.post("/webhook")
def receive_post(data: dict):
    # Process the received data here
    print("Received POST data:", data)
    return {"message": "Data received successfully", "received_data": data}

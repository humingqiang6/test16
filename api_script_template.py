import requests
import json
import os
import uuid

def call_api_and_save():
    # Example API endpoint (JSONPlaceholder)
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the GET request
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes

        # Parse the JSON response
        data = response.json()

        # Generate a random filename
        random_filename = f"api_response_{uuid.uuid4().hex}.json"

        # Save the response to the file
        with open(random_filename, 'w', encoding='utf-8') as f:
            json.dump(data, f, indent=4)

        print(f"API response saved to {random_filename}")

    except requests.exceptions.RequestException as e:
        print(f"An error occurred while calling the API: {e}")
    except IOError as e:
        print(f"An error occurred while writing the file: {e}")

if __name__ == "__main__":
    call_api_and_save()
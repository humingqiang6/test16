import requests
import random
import string

def call_rest_api():
    """
    Calls a REST API and prints the response
    """
    # Example API - JSONPlaceholder (a fake REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(api_url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        
        print("API Response:")
        print(response.json())
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()

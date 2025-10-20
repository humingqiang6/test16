#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and saves the response to a file.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def call_rest_api(url):
    """Call a REST API and return the response"""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error calling API: {e}")
        return None

def save_response_to_random_file(data):
    """Save the API response to a randomly named .py file"""
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as f:
        f.write("# API Response Data\n")
        f.write("api_data = ")
        f.write(json.dumps(data, indent=2))
        f.write("\n")
    
    print(f"API response saved to: {random_filename}")
    return random_filename

def main():
    # Example API - JSONPlaceholder (a fake REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Calling API: {api_url}")
    api_response = call_rest_api(api_url)
    
    if api_response:
        random_file = save_response_to_random_file(api_response)
        print(f"Data successfully saved to {random_file}")
    else:
        print("Failed to retrieve data from API")

if __name__ == "__main__":
    main()
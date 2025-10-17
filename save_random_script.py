import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_api_script_to_random_file():
    """Save the API script to a randomly named .py file"""
    # Content of the API script
    api_script_content = '''import requests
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
'''
    
    # Generate random filename
    random_filename = generate_random_filename()
    full_path = os.path.join("/workspace", random_filename)
    
    # Write the content to the random filename
    with open(full_path, 'w') as file:
        file.write(api_script_content)
    
    print(f"API script saved to: {full_path}")
    return full_path

if __name__ == "__main__":
    save_api_script_to_random_file()
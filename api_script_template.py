import requests
import json
import os
import random
import string

def call_and_save_api(url, output_dir="./", headers=None):
  """
  Calls a REST API, checks for success, and saves the response to a JSON file.
  The output filename is a random string.

  Args:
    url (str): The URL of the REST API endpoint.
    output_dir (str): The directory to save the output file. Defaults to current directory.
    headers (dict, optional): A dictionary of headers to send with the request.

  Returns:
    str: The path to the saved file, or None on failure.
  """
  try:
    response = requests.get(url, headers=headers)
    response.raise_for_status()  # Raises an HTTPError for bad responses (4xx or 5xx)

    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.json'
    output_path = os.path.join(output_dir, random_filename)

    # Parse the response as JSON
    data = response.json()

    # Write the JSON data to the file
    with open(output_path, 'w', encoding='utf-8') as f:
      json.dump(data, f, indent=4)

    print(f"API call successful. Data saved to: {output_path}")
    return output_path

  except requests.exceptions.HTTPError as http_err:
    print(f"HTTP error occurred: {http_err}")
    print(f"Response content: {response.text}")
  except requests.exceptions.RequestException as req_err:
    print(f"Request error occurred: {req_err}")
  except json.JSONDecodeError as json_err:
    print(f"Error decoding JSON response: {json_err}")
  except Exception as e:
    print(f"An unexpected error occurred: {e}")

  return None

if __name__ == "__main__":
  # Example usage:
  # Replace 'https://jsonplaceholder.typicode.com/posts/1' with your target API endpoint
  API_URL = "https://jsonplaceholder.typicode.com/posts/1"
  HEADERS = {} # Example: {"Authorization": "Bearer YOUR_TOKEN_HERE"}

  saved_file = call_and_save_api(API_URL, headers=HEADERS)
  if saved_file:
    print(f"Data successfully saved to {saved_file}")
  else:
    print("Failed to save API data.")
import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Setup the Chrome driver using webdriver-manager
service = Service(ChromeDriverManager().install())
driver = webdriver.Chrome(service=service)

try:
    # Navigate to Google
    driver.get("https://www.google.com")

    # Wait for a few seconds to see the page load (optional)
    driver.implicitly_wait(5)

    # Generate a random filename
    filename = generate_random_filename()

    # Save a simple script to the randomly named file
    with open(filename, 'w') as f:
        f.write('# This is a test script\n')
        f.write('print("Hello from the test script!")\n')

    print(f"Selenium test run successfully. Script saved as {filename}.")

finally:
    # Close the browser
    driver.quit()

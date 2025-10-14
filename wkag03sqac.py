from selenium import webdriver
from selenium.webdriver.common.by import By
import time
import random
import string

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Initialize the Chrome WebDriver
driver = webdriver.Chrome()

try:
    # Navigate to Google
    driver.get("https://www.google.com")

    # Wait a little for the page to load (optional)
    time.sleep(2)

    # Example of interacting with the page: find the search box
    search_box = driver.find_element(By.NAME, "q")
    print(f"Found search box on {driver.current_url}")

    # You can add more interactions here

finally:
    # Close the browser
    driver.quit()

print(f"Selenium test completed and would have been saved to {random_filename}")

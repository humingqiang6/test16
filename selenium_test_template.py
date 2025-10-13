from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.firefox.service import Service
from selenium.webdriver.firefox.options import Options
import time
import random
import string

def run_test():
    # Set up Firefox options for headless operation
    firefox_options = Options()
    firefox_options.add_argument("--headless")  # Run in background

    # Initialize the Firefox WebDriver
    driver = webdriver.Firefox(options=firefox_options)

    try:
        # Open Google
        driver.get("https://www.google.com")
        print("Opened Google")

        # Add a small delay to see the page
        time.sleep(2)

    finally:
        # Close the browser
        driver.quit()
        print("Browser closed")

if __name__ == "__main__":
    run_test()
import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_title(url):
    """Scrapes the title from a given URL."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        soup = BeautifulSoup(response.content, 'html.parser')
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text(strip=True)
        else:
            return "No title found"
    except requests.exceptions.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

if __name__ == "__main__":
    # Example URL, you can modify this or make it an input
    url = "https://www.example.com"
    title = scrape_title(url)

    if title:
        # Generate a random filename
        filename = generate_random_filename()
        print(f"Scraped title: {title}")
        print(f"Saving script to: {filename}")

        # This script saves *itself* to the random filename.
        # A more typical use case would be to save the *data* (the title) to a file.
        # For example, you could replace the following lines with:
        # with open(filename, 'w') as f:
        #     f.write(f"Title: {title}\nURL: {url}\n")
        with open(filename, 'w') as f:
            f.write(f"# Scraped title: {title}\n# URL: {url}\n")
            f.write("# This is a placeholder for the actual scraping script.\n")

        print(f"Script saved successfully to {filename}!")

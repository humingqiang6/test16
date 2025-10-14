"""
A simple Python script to scrape the title from a given webpage URL using BeautifulSoup.
This script is saved to /workspace/scrape_titles.py.
"""
import requests
from bs4 import BeautifulSoup

def get_page_title(url):
    """
    Fetches the title of the webpage at the given URL.

    Args:
        url (str): The URL of the webpage.

    Returns:
        str: The title of the webpage, or an error message if it fails.
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes (4xx or 5xx)

        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')

        if title_tag:
            return title_tag.get_text(strip=True)
        else:
            return "Title tag not found"

    except requests.exceptions.RequestException as e:
        return f"An error occurred while fetching the page: {e}"
    except Exception as e:
        return f"An unexpected error occurred: {e}"

if __name__ == "__main__":
    # Example usage
    url = input("Enter the URL to scrape the title from: ")
    title = get_page_title(url)
    print(f"The title of the page is: {title}")

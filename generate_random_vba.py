import os
import random
import string
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random string of letters and numbers
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"macro_{random_string}_{timestamp}.vba"

def main():
    # Read the content of our VBA macro
    with open('/workspace/format_excel_macro.bas', 'r') as f:
        vba_content = f.read()
    
    # Generate a random filename with .vba extension
    random_filename = generate_random_vba_filename()
    random_filepath = os.path.join('/workspace', random_filename)
    
    # Write the VBA content to the randomly named file
    with open(random_filepath, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    main()
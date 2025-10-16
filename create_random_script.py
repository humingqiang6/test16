import random
import string
import os

# Get the content of the image processor script
with open('/workspace/image_processor.py', 'r') as f:
    script_content = f.read()

# Generate a random filename with .py extension
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
random_filename = f"{random_name}.py"

# Write the content to the new random filename
with open(f'/workspace/{random_filename}', 'w') as f:
    f.write(script_content)

print(f"OpenCV script saved to: /workspace/{random_filename}")
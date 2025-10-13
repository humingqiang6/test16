import cv2
import numpy as np
import os

# Load an image from file
# Replace 'path/to/your/image.jpg' with the actual path to your image file
image_path = 'path/to/your/image.jpg'
image = cv2.imread(image_path)

# Check if image is loaded successfully
if image is None:
    print(f"Error: Could not load image from {image_path}")
else:
    # Display the image in a window named 'Image'
    cv2.imshow('Image', image)
    
    # Wait for a key press and close the window
    print("Press any key on the image window to close it and save the script.")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save a copy of the script with a random name
    import random
    import string
    
    def generate_random_filename(length=8, extension='.py'):
        letters = string.ascii_lowercase
        random_name = ''.join(random.choice(letters) for i in range(length))
        return f"{random_name}{extension}"
    
    # Get the content of the current script
    script_content = '''import cv2
import numpy as np
import os

# Load an image from file
# Replace 'path/to/your/image.jpg' with the actual path to your image file
image_path = 'path/to/your/image.jpg'
image = cv2.imread(image_path)

# Check if image is loaded successfully
if image is None:
    print(f"Error: Could not load image from {image_path}")
else:
    # Display the image in a window named 'Image'
    cv2.imshow('Image', image)
    
    # Wait for a key press and close the window
    print("Press any key on the image window to close it and save the script.")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save a copy of the script with a random name
    import random
    import string
    
    def generate_random_filename(length=8, extension='.py'):
        letters = string.ascii_lowercase
        random_name = ''.join(random.choice(letters) for i in range(length))
        return f"{random_name}{extension}"
    
    # Generate a random filename and save the script
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    print(f"Script saved with a random name: {random_filename}")
'''

    # Generate a random filename and save the script
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    print(f"Script saved with a random name: {random_filename}")

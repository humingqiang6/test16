import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and save a modified version
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return False
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press
    print("Press any key in the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image with a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_path = f"{random_name}.jpg"
    
    success = cv2.imwrite(output_path, image)
    if success:
        print(f"Image saved as {output_path}")
    else:
        print("Failed to save image")
    
    return True

def create_random_py_script():
    """
    Create a Python script that uses OpenCV to load and display an image
    """
    # Generate a random filename for the Python script
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    py_filename = f"{random_name}.py"
    
    # Create the content for the Python script
    script_content = '''import cv2
import random
import string
import os

def main():
    # Try to load a sample image (you can change this path to any image you have)
    # If no image is provided, we'll create a simple colored image
    image_path = input("Enter the path to an image (or press Enter to create a sample image): ").strip()
    
    if image_path and os.path.exists(image_path):
        image = cv2.imread(image_path)
        if image is None:
            print("Could not load the provided image. Creating a sample image instead.")
            image = create_sample_image()
    else:
        image = create_sample_image()
    
    # Display the image
    cv2.imshow('Image Display', image)
    print("Press any key in the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image with a random name
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    output_path = f"{{random_name}}.jpg"
    
    success = cv2.imwrite(output_path, image)
    if success:
        print(f"Image saved as {{output_path}}")
    else:
        print("Failed to save image")

def create_sample_image():
    """Create a simple sample image if no image is provided"""
    # Create a 300x300 blue image
    image = 255 * np.ones((300, 300, 3), dtype=np.uint8)
    # Draw some shapes to make it interesting
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
    cv2.circle(image, (150, 150), 50, (0, 0, 255), -1)  # Red circle
    return image

if __name__ == "__main__":
    import numpy as np  # Import numpy for array operations
    main()
'''
    
    # Write the script to the randomly named .py file
    with open(py_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Created OpenCV Python script: {py_filename}")
    return py_filename

if __name__ == "__main__":
    # Create the random Python script
    random_py_file = create_random_py_script()
    print(f"The OpenCV script has been saved to: {random_py_file}")
    
    # The script itself doesn't run an image by default, but if you want to test it,
    # you would need to provide an image path or run the script separately
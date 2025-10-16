import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(ext=".py"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{ext}"

def main():
    # Create a simple test image (a white square with a black circle)
    img = 255 * np.ones((400, 400, 3), dtype=np.uint8)
    cv2.circle(img, (200, 200), 100, (0, 0, 0), -1)
    
    # Since we can't display in headless environment, we'll skip the display part
    print("Image created successfully (skipping display in headless environment)")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the script to a randomly named .py file
    script_content = '''import cv2
import numpy as np

def main():
    # Create a simple test image (a white square with a black circle)
    img = 255 * np.ones((400, 400, 3), dtype=np.uint8)
    cv2.circle(img, (200, 200), 100, (0, 0, 0), -1)
    
    # Since we can't display in headless environment, we'll skip the display part
    print("Image created and saved successfully")
    
    # Save the processed image to a file
    cv2.imwrite('processed_image.jpg', img)
    print("Image saved as processed_image.jpg")

if __name__ == "__main__":
    main()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as {random_filename}")
    
    # Save the processed image to a file
    cv2.imwrite('processed_image.jpg', img)
    print("Image saved as processed_image.jpg")

if __name__ == "__main__":
    main()
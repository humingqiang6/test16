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
    # Load an image (using a placeholder path - you'll need to update this)
    # For demonstration, we'll create a simple image instead of loading one
    # since we don't know what images exist in the workspace
    
    # Create a simple test image (a white square with a black circle)
    img = 255 * np.ones((400, 400, 3), dtype=np.uint8)
    cv2.circle(img, (200, 200), 100, (0, 0, 0), -1)
    
    # Display the image
    cv2.imshow('Image', img)
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the script to a randomly named .py file
    script_content = '''import cv2
import numpy as np

def main():
    # Load an image (using a placeholder path - you'll need to update this)
    # For demonstration, we'll create a simple image instead of loading one
    # since we don't know what images exist in the workspace
    
    # Create a simple test image (a white square with a black circle)
    img = 255 * np.ones((400, 400, 3), dtype=np.uint8)
    cv2.circle(img, (200, 200), 100, (0, 0, 0), -1)
    
    # Display the image
    cv2.imshow('Image', img)
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window
    
    # Save the processed image to a file
    cv2.imwrite('processed_image.jpg', img)
    print(f"Image saved as processed_image.jpg")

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
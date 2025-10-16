import cv2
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

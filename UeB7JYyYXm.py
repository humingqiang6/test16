import cv2
import numpy as np
import os
import random
import string

def load_display_save_image(image_path):
    """
    Loads an image, displays it, and saves it with a random filename
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the display window
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_filename, image)
    
    if success:
        print(f"Image saved as: {output_filename}")
    else:
        print("Error saving image")

# Example usage (you would provide an actual image path)
if __name__ == "__main__":
    # For demonstration, we'll create a simple image if no image exists
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue color
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the sample image temporarily
    temp_path = "temp_sample.jpg"
    cv2.imwrite(temp_path, sample_image)
    
    # Process the sample image
    load_display_save_image(temp_path)
    
    # Clean up the temporary file
    if os.path.exists(temp_path):
        os.remove(temp_path)
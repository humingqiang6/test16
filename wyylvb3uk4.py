import cv2
import numpy as np

# This script was randomly generated to process an image
print("Processing image...")

# Load the image
img = cv2.imread('test_image.jpg')
if img is not None:
    print("Image loaded successfully with shape:", img.shape)
    print("Image properties:")
    print("  - Shape:", img.shape)
    print("  - Data type:", img.dtype)
    print("  - Size:", img.size, "pixels")
    
    # Example processing: convert to grayscale
    gray_img = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
    print("Converted image to grayscale with shape:", gray_img.shape)
    
    # Save the processed image
    output_filename = "processed_" + "wyylvb3uk4" + ".jpg"
    cv2.imwrite(output_filename, gray_img)
    print(f"Processed image saved as:", output_filename)
else:
    print("Could not load the image")

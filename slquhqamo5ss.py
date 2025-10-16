import cv2
import numpy as np
import random
import string

def main():
    # Load and display the image
    img = cv2.imread('temp_test_image.jpg')
    
    if img is not None:
        print("Successfully loaded image with shape:", img.shape)
        print("Displaying image information instead of GUI window:")
        print("  - Height:", img.shape[0], "pixels")
        print("  - Width:", img.shape[1], "pixels")
        print("  - Channels:", img.shape[2])
        print("  - Data type:", img.dtype)
        
        # Example processing: flip the image horizontally
        flipped_img = cv2.flip(img, 1)
        output_name = "flipped_" + "slquhqamo5ss" + ".jpg"
        cv2.imwrite(output_name, flipped_img)
        print(f"Created flipped image: {output_name}")
    else:
        print("Could not load image")

if __name__ == "__main__":
    main()

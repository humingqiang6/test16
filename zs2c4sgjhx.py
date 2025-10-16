import cv2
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

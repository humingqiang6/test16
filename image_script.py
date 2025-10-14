import cv2
import numpy as np
import os

# Load an image from the web or a local file.
# For this example, we'll create a simple synthetic image if a file isn't available.
# In a real scenario, you would load with cv2.imread('path_to_image.jpg')
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 128, 0]  # Fill with orange color



# Save the image to a new file with a random name
random_filename = f"output_image_{np.random.randint(10000, 99999)}.jpg"
cv2.imwrite(random_filename, image)
print(f"Image saved as {random_filename}")

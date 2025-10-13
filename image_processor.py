import cv2
import numpy as np
import os
import sys

# Load an image from the system (you can replace 'path_to_image' with an actual path)
# For this example, we'll create a simple synthetic image if no path is provided.
image_path = sys.argv[1] if len(sys.argv) > 1 else None

if image_path and os.path.exists(image_path):
    image = cv2.imread(image_path)
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        sys.exit()
else:
    print("No valid image path provided, creating a sample image...")
    # Create a simple 300x300 RGB image with a rectangle
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green rectangle

# Display the image in a window
cv2.imshow('Loaded Image', image)
cv2.waitKey(0)  # Wait for a key press
cv2.destroyAllWindows()  # Close the window

# Save the script itself to a randomly named .py file
import random
import string

random_name = "script_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"
with open(random_name, 'w') as f:
    f.write('''import cv2
import numpy as np
import os
import sys

# Load an image from the system (you can replace 'path_to_image' with an actual path)
# For this example, we'll create a simple synthetic image if no path is provided.
image_path = sys.argv[1] if len(sys.argv) > 1 else None

if image_path and os.path.exists(image_path):
    image = cv2.imread(image_path)
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        sys.exit()
else:
    print("No valid image path provided, creating a sample image...")
    # Create a simple 300x300 RGB image with a rectangle
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green rectangle

# Display the image in a window
cv2.imshow('Loaded Image', image)
cv2.waitKey(0)  # Wait for a key press
cv2.destroyAllWindows()  # Close the window

# Save the script itself to a randomly named .py file
import random
import string

random_name = "script_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"
with open(random_name, 'w') as f:
    f.write(<file_content>)
''')

print(f"Script saved as {random_name}")

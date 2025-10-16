import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    return f"{random_name}.py"

def create_test_image():
    """Create a simple test image to work with"""
    img = np.zeros((300, 400, 3), dtype=np.uint8)
    img[:] = [200, 200, 200]  # Light gray background
    
    # Draw some shapes to make the image interesting
    cv2.rectangle(img, (50, 50), (150, 150), (0, 255, 0), -1)  # Green square
    cv2.circle(img, (250, 100), 40, (255, 0, 0), -1)  # Blue circle
    cv2.putText(img, 'OpenCV', (100, 250), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)
    
    cv2.imwrite('temp_test_image.jpg', img)
    return img

def main():
    # Create a test image to work with
    img = create_test_image()
    print(f"Created test image with shape: {img.shape}")
    
    # Instead of GUI display (which doesn't work in this environment), we'll print image info
    print("Image loaded successfully")
    print(f"Image shape: {img.shape}")
    print(f"Image data type: {img.dtype}")
    
    # Generate a random filename for a Python script
    random_script_name = generate_random_filename()
    
    # Create a Python script that will load and process the image
    with open(random_script_name, 'w') as f:
        f.write(f'''import cv2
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
        output_name = "flipped_" + "{random_script_name.replace('.py', '')}" + ".jpg"
        cv2.imwrite(output_name, flipped_img)
        print(f"Created flipped image: {{output_name}}")
    else:
        print("Could not load image")

if __name__ == "__main__":
    main()
''')
    
    print(f"Created randomly named Python script: {random_script_name}")
    
    # Save the original image with a new name too
    output_img_name = f"output_{random_script_name.replace('.py', '.jpg')}"
    cv2.imwrite(output_img_name, img)
    print(f"Saved processed image as: {output_img_name}")

if __name__ == "__main__":
    main()
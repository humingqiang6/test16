<?php
/**
 * Form Processing Script
 * Handles form submission and saves data
 */

// Function to generate a random filename
function generateRandomFilename($extension = 'txt') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if the form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $formData = [];
    
    // Process all POST data
    foreach ($_POST as $key => $value) {
        if (is_array($value)) {
            $formData[$key] = array_map('htmlspecialchars', $value);
        } else {
            $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
        }
    }
    
    // Generate a random filename
    $randomFileName = generateRandomFilename('txt');
    $filePath = __DIR__ . '/' . $randomFileName;
    
    // Save form data to file
    $dataToSave = "Form Submission Data:\n";
    $dataToSave .= "Timestamp: " . date('Y-m-d H:i:s') . "\n";
    $dataToSave .= "------------------------\n";
    
    foreach ($formData as $field => $value) {
        if (is_array($value)) {
            $dataToSave .= $field . ": " . implode(', ', $value) . "\n";
        } else {
            $dataToSave .= $field . ": " . $value . "\n";
        }
    }
    
    $dataToSave .= "\n";
    
    // Write to file
    if (file_put_contents($filePath, $dataToSave, FILE_APPEND | LOCK_EX)) {
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Data saved to file: <strong>" . htmlspecialchars($randomFileName) . "</strong></p>";
        echo "<p>File location: " . htmlspecialchars($filePath) . "</p>";
    } else {
        echo "<h2>Error saving form data!</h2>";
        echo "<p>Could not write to file.</p>";
    }
} else {
    // Display a simple form for testing
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Form Processing Example</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea, select { width: 100%; padding: 8px; box-sizing: border-box; }
            button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Form Processing Example</h1>
        <form method="POST" action="">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5"></textarea>
            </div>
            
            <div class="form-group">
                <label for="age">Age:</label>
                <select id="age" name="age">
                    <option value="18-25">18-25</option>
                    <option value="26-35">26-35</option>
                    <option value="36-45">36-45</option>
                    <option value="46+">46+</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Interests:</label>
                <label><input type="checkbox" name="interests[]" value="technology"> Technology</label>
                <label><input type="checkbox" name="interests[]" value="sports"> Sports</label>
                <label><input type="checkbox" name="interests[]" value="music"> Music</label>
            </div>
            
            <button type="submit">Submit Form</button>
        </form>
    </body>
    </html>
    <?php
}
?>
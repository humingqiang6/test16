<?php
// Set the request method to POST to simulate form submission
$_SERVER['REQUEST_METHOD'] = 'POST';

// Simulate form data
$_POST = [
    'name' => 'John Doe',
    'email' => 'john@example.com',
    'message' => 'Hello World, this is a test message!',
    'age' => '26-35',
    'interests' => ['technology', 'music']
];

// Include the form handler script
include 'form_handler.php';
?>
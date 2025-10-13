<?php
// Database configuration
$servername = "localhost"; // or your MySQL server address
$username = "your_username"; // your MySQL username
$password = "your_password"; // your MySQL password
$dbname = "your_database"; // your database name

// Create connection using MySQLi
$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
echo "Connected successfully using MySQLi";

// Close connection
$conn->close();

?>
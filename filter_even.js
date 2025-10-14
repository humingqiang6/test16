// Function to filter even numbers from an array
function filterEvenNumbers(inputArray) {
  if (!Array.isArray(inputArray)) {
    throw new Error("Input must be an array.");
  }
  return inputArray.filter(num => typeof num === 'number' && num % 2 === 0);
}

// Function to save data to a file with a random name
function saveToFile(data, prefix = 'output') {
  const fs = require('fs');
  const path = require('path');

  // Generate a random filename
  const randomSuffix = Math.floor(Math.random() * 1000000).toString();
  const filename = `${prefix}_${randomSuffix}.txt`;
  const filepath = path.join(__dirname, filename);

  // Convert data to string and write to file
  const dataString = JSON.stringify(data, null, 2);
  fs.writeFileSync(filepath, dataString);

  console.log(`Data saved to ${filepath}`);
  return filepath;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evenNumbers = filterEvenNumbers(numbers);
const savedFilePath = saveToFile(evenNumbers, 'even_numbers');

console.log('Original array:', numbers);
console.log('Filtered even numbers:', evenNumbers);
console.log('File saved at:', savedFilePath);

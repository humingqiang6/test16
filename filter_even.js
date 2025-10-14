// Function to filter even numbers from an array
function filterEvenNumbers(inputArray) {
  if (!Array.isArray(inputArray)) {
    throw new Error("Input must be an array.");
  }
  return inputArray.filter(num => typeof num === 'number' && num % 2 === 0);
}

// Example usage
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evenNumbers = filterEvenNumbers(numbers);
console.log("Original array:", numbers);
console.log("Even numbers:", evenNumbers);

// Generate a random filename
const randomFileName = `filtered_evens_${Math.floor(Math.random() * 1000000)}.txt`;

// Write the result to the file
const fs = require('fs');
const outputContent = `Original array: [${numbers.join(', ')}]\nFiltered even numbers: [${evenNumbers.join(', ')}]\n`;
fs.writeFileSync(randomFileName, outputContent);

console.log(`Results saved to ${randomFileName}`);

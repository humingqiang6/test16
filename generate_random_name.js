const fs = require('fs');
const path = require('path');

// Generate a random string
function generateRandomString() {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  let result = '';
  for (let i = 0; i < 10; i++) {
    result += chars.charAt(Math.floor(Math.random() * chars.length));
  }
  return result;
}

// Create a random filename with .yml extension
const randomFileName = `serverless_${generateRandomString()}.yml`;
const sourceFile = '/workspace/serverless.yml';
const destFile = `/workspace/${randomFileName}`;

// Copy the file
fs.copyFileSync(sourceFile, destFile);

console.log(`Serverless configuration saved to: ${destFile}`);
# Load a CSV file and print summary statistics

# Load the CSV file. Assumes the file is named 'data.csv' and is in the current directory.
# You can change the file path as needed.
data <- read.csv("data.csv")

# Print the first few rows of the data frame
print("First 6 rows of the data:")
print(head(data))

# Print summary statistics for each column
print("Summary statistics:")
print(summary(data))

# Print the structure of the data frame
print("Data structure:")
print(str(data))
# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: You'll need to specify the correct path to your CSV file
csv_file <- "your_data.csv"  # Replace with your actual file path
data <- read.csv(csv_file)

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print structure of the data
print("Data Structure:")
print(str(data))

# Print first few rows
print("First 6 rows:")
print(head(data))

# If the dataset is numeric, calculate additional statistics
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  numeric_data <- data[, numeric_cols, drop=FALSE]
  print("Mean values for numeric columns:")
  print(sapply(numeric_data, mean, na.rm=TRUE))
  
  print("Standard deviations for numeric columns:")
  print(sapply(numeric_data, sd, na.rm=TRUE))
}
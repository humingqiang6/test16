# Script to create a scatter plot and save it to a random named file
# Generate random data
set.seed(123) # For reproducible random results
x <- rnorm(100)
y <- rnorm(100)

# Create a scatter plot
plot(x, y, main="Scatter Plot", xlab="X-axis", ylab="Y-axis", pch=19, col="blue")

# Save the plot to a PNG file with a random name
filename <- "scatter_plot_output_12a8ceec-0daa-43c8-8e76-14584a35b755.png"
png(filename=filename, width=800, height=600)
plot(x, y, main="Scatter Plot", xlab="X-axis", ylab="Y-axis", pch=19, col="blue")
dev.off()

cat("Scatter plot saved to:", filename, "\n")
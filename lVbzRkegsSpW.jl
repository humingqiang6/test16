# Julia script for basic array operations

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum
sum_result = sum(arr)
println("Sum of array elements: ", sum_result)

# Calculate mean
mean_result = mean(arr)
println("Mean of array elements: ", mean_result)

# Calculate other basic statistics
max_val = maximum(arr)
min_val = minimum(arr)
println("Maximum value: ", max_val)
println("Minimum value: ", min_val)

# Calculate length
len = length(arr)
println("Length of array: ", len)

# Create another array for additional operations
arr2 = [2, 4, 6, 8, 10]

println("\nSecond array: ", arr2)

# Element-wise operations
elementwise_sum = arr2 .+ 5  # Add 5 to each element
println("Second array + 5: ", elementwise_sum)

# Element-wise multiplication
elementwise_mult = arr2 .* 2  # Multiply each element by 2
println("Second array * 2: ", elementwise_mult)

# Using different array types
float_arr = Float64[1.5, 2.7, 3.2, 4.8, 5.1]
println("\nFloat array: ", float_arr)
println("Sum of float array: ", sum(float_arr))
println("Mean of float array: ", mean(float_arr))

# Matrix operations
matrix = [1 2 3; 4 5 6; 7 8 9]
println("\nMatrix:")
display(matrix)
println("Sum of matrix elements: ", sum(matrix))
println("Mean of matrix elements: ", mean(matrix))
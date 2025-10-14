# 定义一个矩阵
matrix = [1 2 3; 4 5 6]

println("原始矩阵:")
display(matrix)
println()

# 计算转置矩阵
transposed_matrix = transpose(matrix)

println("转置后的矩阵:")
display(transposed_matrix)
println()

# 也可以使用 ' 来进行转置 (conjugate transpose for complex, transpose for real)
transposed_matrix_prime = matrix'
println("使用 ' 运算符转置后的矩阵 (结果应相同):")
display(transposed_matrix_prime)
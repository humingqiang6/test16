# 使用Ruby块遍历数组并打印元素

# 定义一个数组
my_array = [1, 2, 3, 4, 5, 'hello', 'world']

# 使用 each 块遍历数组并打印每个元素
puts "使用 each 块遍历数组:"
my_array.each do |element|
  puts element
end

# 另一种写法，使用花括号
puts "\n使用花括号块遍历数组:"
my_array.each { |element| puts element }
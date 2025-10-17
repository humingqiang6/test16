# 完整示例：展示如何使用编译时信息宏

# 首先引入宏定义
Code.compile_file("/workspace/compile_info_macro.ex")

defmodule ExampleUsage do
  require CompileInfoMacro

  # 在模块级别使用宏
  CompileInfoMacro.print_compile_info("Module-level compile info")

  # 定义一个函数并使用宏
  def hello(name) do
    CompileInfoMacro.print_detailed_compile_info("Inside hello function")
    "Hello, #{name}!"
  end

  # 另一个函数示例
  def goodbye do
    CompileInfoMacro.print_compile_info("Inside goodbye function")
    "Goodbye!"
  end

  # 嵌套函数调用
  def complex_function do
    CompileInfoMacro.print_detailed_compile_info("Inside complex function start")
    
    result = 
      case hello("World") do
        str when is_binary(str) ->
          CompileInfoMacro.print_compile_info("In case clause")
          String.upcase(str)
        _ ->
          "Unexpected"
      end
      
    CompileInfoMacro.print_compile_info("Inside complex function end")
    result
  end
end

# 测试函数调用
IO.puts("Testing functions...")

result1 = ExampleUsage.hello("Elixir")
IO.puts("Result 1: #{result1}")

result2 = ExampleUsage.goodbye()
IO.puts("Result 2: #{result2}")

result3 = ExampleUsage.complex_function()
IO.puts("Result 3: #{result3}")

IO.puts("All tests completed!")
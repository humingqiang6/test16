# 引入宏定义
defmodule Example do
  require CompileInfoMacro

  # 使用宏打印编译时信息
  CompileInfoMacro.print_compile_info("This is a test message")

  def hello do
    # 在函数内部使用宏
    CompileInfoMacro.print_detailed_compile_info("Inside hello function")
    "Hello, world!"
  end

  def detailed_example do
    # 使用详细信息宏
    CompileInfoMacro.print_detailed_compile_info("Detailed compile info example")
    :ok
  end
end

# 编译模块以触发宏
IO.puts("Compiling Example module...")
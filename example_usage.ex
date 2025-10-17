# 引入CompileTimeLogger模块
defmodule Example do
  require CompileTimeLogger

  # 使用宏记录编译时信息
  CompileTimeLogger.log_compile_info("This is a compile-time message")
  
  def hello do
    "Hello from Example module"
  end
end

# 另一个使用示例
defmodule AnotherExample do
  require CompileTimeLogger

  CompileTimeLogger.log_compile_info("Another compile-time event")
  
  def world do
    "World from AnotherExample module"
  end
end
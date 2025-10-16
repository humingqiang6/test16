# 测试Elixir宏打印编译时信息并保存到随机命名的.ex文件中

defmodule TestModule do
  require MacroDebug

  # 使用宏打印编译时信息并保存到随机命名的.ex文件中
  MacroDebug.print_and_save_compile_info(TestModule)

  # 使用另一个宏进行调试信息输出
  MacroDebug.debug_info("Testing the debug macro")
  
  def hello do
    IO.puts("Hello from TestModule!")
  end
  
  def get_info do
    get_compile_info_TestModule()
  end
end

# 创建另一个模块以测试多个使用场景
defmodule AnotherModule do
  require MacroDebug

  # 使用宏打印编译时信息并保存到随机命名的.ex文件中
  MacroDebug.print_and_save_compile_info(AnotherModule)

  # 使用另一个宏进行调试信息输出
  MacroDebug.debug_info("Another test module")
  
  def hello do
    IO.puts("Hello from AnotherModule!")
  end
  
  def get_info do
    get_compile_info_AnotherModule()
  end
end

# 测试模块功能
TestModule.hello()
AnotherModule.hello()

# 获取编译时信息
IO.inspect(TestModule.get_info(), label: "TestModule Compile Info")
IO.inspect(AnotherModule.get_info(), label: "AnotherModule Compile Info")

# 获取调试信息
IO.inspect(TestModule.get_debug_info(), label: "TestModule Debug Info")
IO.inspect(AnotherModule.get_debug_info(), label: "AnotherModule Debug Info")

IO.puts("查看当前目录下生成的随机命名的.ex文件:")
System.cmd("ls", ["-la", "*.ex"])
|> elem(0)
|> String.split("\n")
|> Enum.each(&IO.puts/1)
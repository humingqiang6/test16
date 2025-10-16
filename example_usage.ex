defmodule Example do
  require MacroDebug

  # 使用宏打印编译时信息并保存到随机命名的.ex文件中
  MacroDebug.print_and_save_compile_info(Example)

  # 使用另一个宏进行调试信息输出
  MacroDebug.debug_info("This is a test module")
  
  def hello do
    IO.puts("Hello from Example module!")
  end
end
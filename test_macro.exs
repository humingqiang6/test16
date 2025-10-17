# 测试宏的脚本

# 首先引入宏定义
Code.compile_file("/workspace/compile_info_macro.ex")

defmodule TestModule do
  require CompileInfoMacro

  # 使用宏打印编译时信息
  CompileInfoMacro.print_compile_info("Testing compile-time macro")

  def test_function do
    # 在函数内部使用宏
    CompileInfoMacro.print_detailed_compile_info("Inside test function")
    :ok
  end
end

# 调用函数以触发可能的运行时输出
TestModule.test_function()

IO.puts("Macro test completed.")
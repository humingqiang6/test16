defmodule CompileTimeLogger do
  @moduledoc """
  一个用于在编译时打印信息并将其保存到文件的模块
  """

  defmacro log_compile_info(message) do
    # 获取当前时间戳
    timestamp = DateTime.utc_now() |> DateTime.to_string()
    
    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16() |> String.downcase()
    filename = "compile_info_#{random_name}.ex"
    
    # 编译时打印信息
    IO.puts("Compile-time log: #{message} at #{timestamp}")
    
    # 准备要写入文件的内容
    content = """
    # Compile-time information generated at: #{timestamp}
    # Message: #{message}
    
    defmodule CompileInfo do
      def get_info do
        %{
          message: "#{message}",
          timestamp: "#{timestamp}",
          source_file: "#{filename}"
        }
      end
    end
    """
    
    # 将信息写入随机命名的.ex文件
    File.write!(filename, content)
    IO.puts("Compile-time information saved to: #{filename}")
    
    # 返回宏的AST（在运行时什么都不做）
    quote do
      :ok
    end
  end
end
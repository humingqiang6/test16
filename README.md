# Elixir Compile-Time Logger

这是一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 功能说明

`CompileTimeLogger` 模块包含一个名为 `log_compile_info/1` 的宏，它具有以下功能：

1. 在编译时打印指定的消息和时间戳
2. 生成一个随机命名的.ex文件
3. 将编译时信息保存到该文件中

## 使用方法

1. 首先需要定义宏模块（`compile_time_logger.ex`）:

```elixir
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
```

2. 在你的代码中使用宏（`example_usage.ex`）:

```elixir
defmodule Example do
  require CompileTimeLogger

  # 使用宏记录编译时信息
  CompileTimeLogger.log_compile_info("This is a compile-time message")
  
  def hello do
    "Hello from Example module"
  end
end

defmodule AnotherExample do
  require CompileTimeLogger

  CompileTimeLogger.log_compile_info("Another compile-time event")
  
  def world do
    "World from AnotherExample module"
  end
end
```

## 预期行为

当编译使用了 `log_compile_info/1` 宏的代码时：

1. 在控制台输出编译时信息
2. 生成随机命名的.ex文件（例如：`compile_info_a1b2c3d4e5.ex`）
3. 在生成的文件中包含时间戳和消息信息

## 安装和运行

要运行此代码，您需要安装Elixir：

```bash
# 在Ubuntu/Debian上
curl -fsSL https://packages.erlang-solutions.com/ubuntu/erlang_solutions.asc | sudo apt-key add -
sudo apt update
sudo apt install esl-elixir

# 或者使用其他安装方法
# 参见 https://elixir-lang.org/install.html
```

然后编译和运行代码：

```bash
elixir example_usage.ex
```

这将触发宏的执行，并生成包含编译时信息的随机命名文件。
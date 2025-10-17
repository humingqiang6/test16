defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(message) do
    # 获取编译时信息
    file = __CALLER__.file
    line = __CALLER__.line
    module = __CALLER__.module
    function = elem(__CALLER__.function || {:undefined, 0}, 0)
    
    # 创建编译时信息
    compile_info = %{
      file: file,
      line: line,
      module: module,
      function: function,
      message: message,
      timestamp: DateTime.utc_now(),
      node: Node.self()
    }
    
    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(16) |> Base.encode16(case: :lower)
    filename = Path.join(System.tmp_dir() || "/tmp", "#{random_name}.ex")
    
    # 将信息保存到文件
    File.write!(filename, """
    # Compile Time Information
    # Generated at: #{DateTime.to_iso8601(compile_info.timestamp)}
    # File: #{compile_info.file}
    # Line: #{compile_info.line}
    # Module: #{compile_info.module}
    # Function: #{compile_info.function}
    # Node: #{compile_info.node}
    # Message: #{compile_info.message}
    
    # Compile Info Data:
    #{inspect(compile_info)}
    """)
    
    quote do
      IO.puts([
        "Compile Info - ",
        "File: #{unquote(file)}:",
        "Line: #{unquote(line)}, ",
        "Module: #{unquote(inspect(module))}, ",
        "Function: #{unquote(inspect(function))}, ",
        "Message: #{unquote(message)}, ",
        "Saved to: #{unquote(filename)}"
      ])
    end
  end
  
  # 辅助函数：生成包含更多信息的宏
  defmacro print_detailed_compile_info(message \\ "") do
    env = __CALLER__
    
    # 安全地获取函数信息
    function_info = 
      case env.function do
        {func_name, arity} when is_atom(func_name) and is_integer(arity) ->
          {func_name, arity}
        nil ->
          {:undefined, 0}
        other ->
          other
      end
    
    # 收集各种编译时信息
    compile_info = %{
      file: env.file,
      line: env.line,
      module: env.module,
      function: function_info,
      aliases: env.aliases,
      requires: env.requires,
      macros: env.macros,
      functions: env.functions,
      message: message,
      timestamp: DateTime.utc_now(),
      elixir_version: System.version(),
      otp_version: System.otp_release()
    }
    
    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(16) |> Base.encode16(case: :lower)
    filename = Path.join(System.tmp_dir() || "/tmp", "#{random_name}.ex")
    
    # 将信息保存到文件
    function_str = 
      case function_info do
        {func_name, arity} when is_atom(func_name) and is_integer(arity) ->
          "#{inspect(func_name)}/#{arity}"
        other ->
          inspect(other)
      end
    
    File.write!(filename, """
    # Detailed Compile Time Information
    # Generated at: #{DateTime.to_iso8601(compile_info.timestamp)}
    # File: #{compile_info.file}
    # Line: #{compile_info.line}
    # Module: #{compile_info.module}
    # Function: #{function_str}
    # Elixir Version: #{compile_info.elixir_version}
    # OTP Version: #{compile_info.otp_version}
    # Message: #{compile_info.message}
    # Aliases: #{inspect(compile_info.aliases)}
    # Requires: #{inspect(compile_info.requires)}
    
    # Compile Info Data:
    #{inspect(compile_info, pretty: true)}
    """)
    
    function_name = elem(function_info, 0)
    arity = elem(function_info, 1)
    
    quote do
      function_info_str = 
        case {unquote(function_name), unquote(arity)} do
          {func_name, func_arity} when is_atom(func_name) and is_integer(func_arity) ->
            "#{inspect(func_name)}/#{func_arity}"
          other ->
            inspect(other)
        end
      IO.puts([
        "Detailed Compile Info - ",
        "File: #{unquote(env.file)}:",
        "Line: #{unquote(env.line)}, ",
        "Module: #{unquote(inspect(env.module))}, ",
        "Function: #{function_info_str}, ",
        "Message: #{unquote(message)}, ",
        "Elixir: #{unquote(System.version())}, ",
        "Saved to: #{unquote(filename)}"
      ])
    end
  end
end
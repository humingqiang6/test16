defprotocol Greetable do
  @moduledoc """
  Протокол для приветствия различных типов данных
  """
  
  @doc "Приветствие для типа данных"
  def greet(data)
end

defimpl Greetable, for: BitString do
  def greet(name) when is_binary(name) do
    "Привет, #{name}!"
  end
end

defimpl Greetable, for: Atom do
  def greet(name) do
    "Привет, #{to_string(name)}!"
  end
end

defimpl Greetable, for: Integer do
  def greet(number) do
    greetings = [
      "Привет, число #{number}!",
      "Здравствуй, #{number}!",
      "Число #{number}, рады видеть!",
      "Приветик, #{number}!"
    ]
    
    Enum.random(greetings)
  end
end

defimpl Greetable, for: List do
  def greet([]), do: "Привет, пустой список!"
  
  def greet(items) do
    case items do
      [name] -> "Привет, #{name}!"
      [name | _] -> "Привет, #{name} и другие!"
    end
  end
end

defimpl Greetable, for: Map do
  def greet(%{name: name}), do: "Привет, #{name}!"
  def greet(%{"name" => name}), do: "Привет, #{name}!"
  def greet(map) when map_size(map) == 0, do: "Привет, пустая карта!"
  def greet(_), do: "Привет, карта данных!"
end

defmodule GreetingContext do
  @moduledoc """
  Контекст для работы с приветствиями
  """
  
  defdelegate greet(data), to: Greetable
  
  def greet_all(items) do
    items
    |> Enum.map(&greet/1)
    |> Enum.join("\n")
  end
  
  def safe_greet(data) do
    try do
      greet(data)
    rescue
      _ -> "Привет, неопознанный тип данных!"
    end
  end
end

defmodule User do
  @moduledoc """
  Пример структуры пользователя
  """
  defstruct [:name, :age, :email]
  
  defimpl Greetable, for: __MODULE__ do
    def greet(%User{name: name}) when not is_nil(name) do
      "Привет, #{name}!"
    end
    
    def greet(%User{}) do
      "Привет, пользователь без имени!"
    end
  end
end

# Примеры использования
IO.puts "=== Приветствия для различных типов данных ==="
IO.puts Greetable.greet("Александр")
IO.puts Greetable.greet(:maria)
IO.puts Greetable.greet(42)
IO.puts Greetable.greet([1, 2, 3])
IO.puts Greetable.greet(%{name: "Иван"})
IO.puts Greetable.greet(%{"name" => "Ольга"})
IO.puts Greetable.greet(%{})
IO.puts Greetable.greet([])

IO.puts "\n=== Использование через контекст ==="
IO.puts GreetingContext.greet("Елена")
IO.puts GreetingContext.safe_greet(123)

IO.puts "\n=== Приветствие пользователя ==="
user = %User{name: "Дмитрий", age: 30, email: "dmitry@example.com"}
IO.puts Greetable.greet(user)

IO.puts "\n=== Приветствие нескольких элементов ==="
items = ["Анна", :petr, 777]
IO.puts GreetingContext.greet_all(items)
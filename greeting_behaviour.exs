defmodule GreetingBehaviour do
  @moduledoc """
  Поведение для различных реализаций приветствий
  """
  
  @doc """
  Обязательная функция для реализации приветствия
  """
  @callback greet(String.t()) :: String.t()
  
  @doc """
  Обязательная функция для реализации приветствия с дополнительными опциями
  """
  @callback greet(String.t(), keyword()) :: String.t()
end

defmodule FormalGreeting do
  @moduledoc """
  Формальная реализация приветствия
  """
  
  @behaviour GreetingBehaviour
  
  def greet(name) when is_binary(name) do
    "Уважаемый(ая) #{name}, рады приветствовать вас!"
  end
  
  def greet(name, opts) when is_binary(name) and is_list(opts) do
    greeting = Keyword.get(opts, :greeting, "Добро пожаловать")
    punctuation = Keyword.get(opts, :punctuation, "!")
    title = Keyword.get(opts, :title, "")
    
    title_part = if title != "", do: "#{title} ", else: ""
    
    "#{greeting}, #{title_part}#{name}#{punctuation}"
  end
end

defmodule CasualGreeting do
  @moduledoc """
  Неформальная реализация приветствия
  """
  
  @behaviour GreetingBehaviour
  
  def greet(name) when is_binary(name) do
    "Привет, #{name}! Как дела?"
  end
  
  def greet(name, opts) when is_binary(name) and is_list(opts) do
    emoji = Keyword.get(opts, :emoji, "")
    greeting = Keyword.get(opts, :greeting, "Йоу")
    
    "#{greeting}, #{name} #{emoji}"
  end
end

defmodule GreetingFactory do
  @moduledoc """
  Фабрика для создания различных типов приветствий
  """
  
  def create_greeting(:formal), do: &FormalGreeting.greet/1
  def create_greeting(:casual), do: &CasualGreeting.greet/1
  def create_greeting(:random), do: Enum.random([&FormalGreeting.greet/1, &CasualGreeting.greet/1])
  
  def greet_with_strategy(strategy, name) do
    case strategy do
      :formal -> FormalGreeting.greet(name)
      :casual -> CasualGreeting.greet(name)
      :random -> 
        random_strategy = Enum.random([:formal, :casual])
        greet_with_strategy(random_strategy, name)
    end
  end
end

# Примеры использования
IO.puts "=== Формальные приветствия ==="
IO.puts FormalGreeting.greet("Иван")
IO.puts FormalGreeting.greet("Мария", greeting: "Салют", title: "г-жа", punctuation: " :)")
IO.puts FormalGreeting.greet("Алексей", greeting: "Добро пожаловать", title: "доктор")

IO.puts "\n=== Неформальные приветствия ==="
IO.puts CasualGreeting.greet("Ольга")
IO.puts CasualGreeting.greet("Дмитрий", greeting: "Хай", emoji: "👋")
IO.puts CasualGreeting.greet("Анна", greeting: "Приветики", emoji: "😊")

IO.puts "\n=== Приветствия через фабрику ==="
formal_fn = GreetingFactory.create_greeting(:formal)
IO.puts formal_fn.("Петр")

casual_fn = GreetingFactory.create_greeting(:casual)
IO.puts casual_fn.("Елена")

IO.puts GreetingFactory.greet_with_strategy(:random, "Сергей")
IO.puts GreetingFactory.greet_with_strategy(:random, "Татьяна")
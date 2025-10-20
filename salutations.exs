defmodule Salutations do
  @moduledoc """
  Модуль для различных форм приветствия
  """

  defstruct [:name, :title, :time_of_day]

  @doc """
  Приветствие с использованием структуры
  """
  def greet(%Salutations{name: name, title: title, time_of_day: time_of_day}) do
    greeting = case time_of_day do
      hour when hour in 5..11 -> "Доброе утро"
      hour when hour in 12..17 -> "Добрый день" 
      hour when hour in 18..22 -> "Добрый вечер"
      _ -> "Доброй ночи"
    end
    
    "#{greeting}, #{title} #{name}!"
  end

  @doc """
  Приветствие с использованием ключевых слов
  """
  def greet(name: name, title: title \\ "г-н/г-жа") do
    "Приветствую, #{title} #{name}!"
  end

  @doc """
  Приветствие с использованием анонимных функций
  """
  def create_greeter do
    fn 
      name when is_binary(name) -> "Рады видеть вас, #{name}!"
      _ -> "Привет, незнакомец!"
    end
  end

  @doc """
  Приветствие с использованием макросов и условий
  """
  defmacro conditional_greet(name, condition) do
    quote do
      if unquote(condition) do
        "Приветствуем, #{unquote(name)}!"
      else
        "Пока, #{unquote(name)}!"
      end
    end
  end

  @doc """
  Приветствие с использованием потоков (streams)
  """
  def greet_multiple(names) do
    names
    |> Stream.map(&"Привет, #{&1}!")
    |> Enum.to_list()
  end
end

# Примеры использования
person = %Salutations{name: "Сидоров", title: "г-н", time_of_day: 14}
IO.puts Salutations.greet(person)

IO.puts Salutations.greet(name: "Петрова", title: "г-жа")

greeter = Salutations.create_greeter()
IO.puts greeter.("Анна")
IO.puts greeter.(42)

IO.puts Salutations.conditional_greet("Иван", true)
IO.puts Salutations.conditional_greet("Мария", false)

IO.puts inspect Salutations.greet_multiple(["Алексей", "Елена", "Дмитрий"])
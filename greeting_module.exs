defmodule GreetingModule do
  @doc """
  Функция приветствия - выводит простое приветствие
  """
  def greet(name) do
    "Привет, #{name}!"
  end

  @doc """
  Функция приветствия без параметров - возвращает общее приветствие
  """
  def greet do
    "Привет, мир!"
  end
end

# Пример использования
IO.puts GreetingModule.greet("Пользователь")
IO.puts GreetingModule.greet()
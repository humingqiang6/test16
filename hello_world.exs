defmodule HelloWorld do
  @doc """
  Функция для приветствия пользователя
  """
  def hello(name \\ "мир") do
    "Привет, #{name}!"
  end

  @doc """
  Функция для формального приветствия
  """
  def formal_hello(name) do
    "Добро пожаловать, #{name}. Рады вас видеть."
  end
end

# Примеры использования
IO.puts HelloWorld.hello("Иван")
IO.puts HelloWorld.hello()
IO.puts HelloWorld.formal_hello("Анна")
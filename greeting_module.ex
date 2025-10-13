defmodule GreetingModule do
  @doc "Приветствует заданного пользователя."
  def greet(name) do
    "Привет, #{name}!"
  end
end
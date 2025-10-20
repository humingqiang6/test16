defmodule WelcomeModule do
  @moduledoc """
  Модуль для приветствия пользователей
  """

  @doc """
  Простое приветствие
  """
  def welcome do
    "Добро пожаловать!"
  end

  @doc """
  Приветствие с именем
  """
  def welcome(name) when is_binary(name) do
    "Добро пожаловать, #{name}!"
  end

  @doc """
  Приветствие с именем и профессией
  """
  def welcome(name, profession) when is_binary(name) and is_binary(profession) do
    "Добро пожаловать, #{name}! Рады видеть #{profession}а."
  end

  @doc """
  Приветствие с опциональными параметрами
  """
  def welcome_with_options(name, opts \\ []) do
    greeting = opts[:greeting] || "Привет"
    punctuation = opts[:punctuation] || "!"
    
    "#{greeting}, #{name}#{punctuation}"
  end
end

# Примеры использования
IO.puts WelcomeModule.welcome()
IO.puts WelcomeModule.welcome("Алексей")
IO.puts WelcomeModule.welcome("Мария", "программист")
IO.puts WelcomeModule.welcome_with_options("Ольга", greeting: "Здравствуйте", punctuation: " :)")
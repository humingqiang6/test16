defmodule Greetz do
  @moduledoc """
  Модуль для различных способов приветствия
  """

  alias Greetz.{Helper, Formatter}

  @doc """
  Приветствие с использованием приватной функции
  """
  def greet(name) do
    name 
    |> clean_name()
    |> do_greet()
  end

  @doc """
  Приветствие с выбором языка
  """
  def greet_in_language(name, :ru), do: "Привет, #{name}!"
  def greet_in_language(name, :en), do: "Hello, #{name}!"
  def greet_in_language(name, :de), do: "Hallo, #{name}!"
  def greet_in_language(name, _), do: "Привет, #{name}!"

  @doc """
  Приветствие с подсчетом
  """
  def greet_with_count(name) do
    count = 
      :ets.new(:greet_counter, [:set, :public, :named_table])
      |> update_counter(name)
    
    "#{greet(name)} (Вы были здесь #{count} раз)"
  end

  # Приватные функции
  defp clean_name(name) when is_binary(name), do: String.trim(name)
  defp clean_name(_), do: "Друг"

  defp do_greet(name), do: "Привет, #{name}!"

  defp update_counter(table, name) do
    case :ets.lookup(table, name) do
      [{_name, count}] -> 
        new_count = count + 1
        :ets.insert(table, {name, new_count})
        new_count
      [] -> 
        :ets.insert(table, {name, 1})
        1
    end
  end
end

# Примеры использования
IO.puts Greetz.greet("  Петр  ")
IO.puts Greetz.greet_in_language("Иван", :ru)
IO.puts Greetz.greet_in_language("John", :en)
IO.puts Greetz.greet_in_language("Hans", :de)
IO.puts Greetz.greet_in_language("Yuki", :jp)
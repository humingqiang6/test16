defmodule MultilingualGreeting do
  @moduledoc """
  Модуль для приветствия на разных языках с использованием gettext
  """
  
  # Карта приветствий на разных языках
  @greetings %{
    "en" => %{
      "formal" => "Dear {name}, welcome!",
      "casual" => "Hi {name}, how are you?",
      "farewell" => "Goodbye {name}!"
    },
    "es" => %{
      "formal" => "Estimado {name}, bienvenido/a!",
      "casual" => "¡Hola {name}, ¿cómo estás?",
      "farewell" => "¡Adiós {name}!"
    },
    "fr" => %{
      "formal" => "Cher/Chère {name}, bienvenue!",
      "casual" => "Salut {name}, comment allez-vous?",
      "farewell" => "Au revoir {name}!"
    },
    "de" => %{
      "formal" => "Sehr geehrte/r {name}, willkommen!",
      "casual" => "Hallo {name}, wie geht's?",
      "farewell" => "Auf Wiedersehen {name}!"
    },
    "it" => %{
      "formal" => "Gentile {name}, benvenuto/a!",
      "casual" => "Ciao {name}, come stai?",
      "farewell" => "Arrivederci {name}!"
    },
    "ja" => %{
      "formal" => "{name}様、こんにちは",
      "casual" => "{name}、元気ですか？",
      "farewell" => "{name}、さようなら"
    },
    "ru" => %{
      "formal" => "Уважаемый(ая) {name}, добро пожаловать!",
      "casual" => "Привет, {name}, как дела?",
      "farewell" => "До свидания, {name}!"
    },
    "zh" => %{
      "formal" => "{name}，欢迎光临",
      "casual" => "{name}，你好吗？",
      "farewell" => "{name}，再见"
    }
  }

  @supported_languages Map.keys(@greetings)

  @doc """
  Основная функция приветствия
  """
  def greet(name, language \\ "en", style \\ :formal)
  
  def greet(name, language, style) when is_binary(name) and is_binary(language) and is_atom(style) do
    case Map.get(@greetings, language) do
      nil -> 
        # Если язык не поддерживается, используем английский по умолчанию
        format_greeting(Map.get(@greetings["en"], to_string(style)), name)
      greetings_map ->
        format_greeting(Map.get(greetings_map, to_string(style)), name)
    end
  end

  def greet(_, _, _), do: "Invalid parameters provided to greet/3"

  @doc """
  Приветствие с автоматическим определением языка
  """
  def auto_greet(name, style \\ :formal) do
    # Простое определение языка по кириллице
    language = 
      if String.match?(name, ~r/[а-яё]/i) do
        "ru"
      else
        "en"
      end
    
    greet(name, language, style)
  end

  @doc """
  Получение списка поддерживаемых языков
  """
  def supported_languages, do: @supported_languages

  @doc """
  Приветствие на всех поддерживаемых языках
  """
  def greet_everywhere(name) do
    @supported_languages
    |> Enum.map(fn lang -> {lang, greet(name, lang)} end)
    |> Enum.into(%{})
  end

  @doc """
  Приветствие с выбором случайного языка
  """
  def random_greeting(name) do
    random_lang = Enum.random(@supported_languages)
    {random_lang, greet(name, random_lang)}
  end

  @doc """
  Приветствие с таймером (для демонстрации асинхронности)
  """
  def delayed_greet(name, delay_ms \\ 1000) do
    Task.async(fn ->
      :timer.sleep(delay_ms)
      auto_greet(name)
    end)
  end

  # Вспомогательная функция для форматирования приветствия
  defp format_greeting(nil, _name), do: "Unsupported greeting style"
  defp format_greeting(template, name), do: String.replace(template, "{name}", name)
end

# Примеры использования
IO.puts "=== Приветствия на разных языках ==="
IO.puts MultilingualGreeting.greet("John", "en", :formal)
IO.puts MultilingualGreeting.greet("Marie", "fr", :casual)
IO.puts MultilingualGreeting.greet("Иван", "ru", :formal)
IO.puts MultilingualGreeting.greet("田中", "ja", :casual)

IO.puts "\n=== Автоматическое определение языка ==="
IO.puts MultilingualGreeting.auto_greet("Александр")
IO.puts MultilingualGreeting.auto_greet("Alexander")

IO.puts "\n=== Приветствия на всех языках ==="
IO.inspect MultilingualGreeting.greet_everywhere("Анна")

IO.puts "\n=== Случайное приветствие ==="
{lang, greeting} = MultilingualGreeting.random_greeting("Мария")
IO.puts "#{lang}: #{greeting}"

IO.puts "\n=== Асинхронное приветствие ==="
async_greeting = MultilingualGreeting.delayed_greet("Елена", 500)
IO.puts "Приветствие будет готово через 500мс..."
# Ждем результата асинхронной операции
result = Task.await(async_greeting)
IO.puts "Асинхронное приветствие: #{result}"
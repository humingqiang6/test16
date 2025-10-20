defmodule GreetingsApp do
  @moduledoc """
  Приложение для приветствий с использованием GenServer
  """

  use GenServer

  # Публичный интерфейс
  def start_link(opts \\ []) do
    GenServer.start_link(__MODULE__, :ok, opts)
  end

  def greet(pid, name) do
    GenServer.call(pid, {:greet, name})
  end

  def get_greeting_count(pid) do
    GenServer.call(pid, :get_count)
  end

  def reset_counter(pid) do
    GenServer.cast(pid, :reset)
  end

  # GenServer callbacks
  @impl true
  def init(:ok) do
    {:ok, %{count: 0, greetings: []}}
  end

  @impl true
  def handle_call({:greet, name}, _from, state) do
    greeting = create_greeting(name)
    new_count = state.count + 1
    new_greetings = [greeting | state.greetings]
    new_state = %{state | count: new_count, greetings: new_greetings}
    
    {:reply, greeting, new_state}
  end

  @impl true
  def handle_call(:get_count, _from, state) do
    {:reply, state.count, state}
  end

  @impl true
  def handle_cast(:reset, _state) do
    {:noreply, %{count: 0, greetings: []}}
  end

  # Вспомогательные функции
  defp create_greeting(name) when is_binary(name) do
    greetings = [
      "Привет, #{name}!",
      "Рад видеть вас, #{name}!",
      "Добро пожаловать, #{name}!",
      "Здравствуйте, #{name}!",
      "Приветствую, #{name}!"
    ]
    
    Enum.random(greetings)
  end

  defp create_greeting(_), do: "Привет, незнакомец!"
end

# Примеры использования GenServer
{:ok, pid} = GreetingsApp.start_link()

IO.puts GreetingsApp.greet(pid, "Александр")
IO.puts GreetingsApp.greet(pid, "Марина")
IO.puts GreetingsApp.greet(pid, "Виктория")

IO.puts "Количество приветствий: #{GreetingsApp.get_greeting_count(pid)}"

# Пример с агентом
defmodule GreetingAgent do
  @moduledoc """
  Агент для хранения приветствий
  """

  def start_link do
    Agent.start_link(fn -> [] end, name: __MODULE__)
  end

  def add_greeting(greeting) do
    Agent.update(__MODULE__, fn greetings -> [greeting | greetings] end)
  end

  def get_greetings do
    Agent.get(__MODULE__, fn greetings -> Enum.reverse(greetings) end)
  end

  def greet(name) do
    greeting = "Привет, #{name}!"
    add_greeting(greeting)
    greeting
  end
end

# Примеры использования агента
GreetingAgent.start_link()

IO.puts GreetingAgent.greet("Ольга")
IO.puts GreetingAgent.greet("Дмитрий")
IO.puts inspect GreetingAgent.get_greetings()
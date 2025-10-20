defmodule GreetingSupervisor do
  @moduledoc """
  Супервизор для управления процессами приветствий
  """
  
  use Supervisor
  
  def start_link(opts \\ []) do
    Supervisor.start_link(__MODULE__, :ok, opts)
  end
  
  @impl true
  def init(:ok) do
    children = [
      {GreetingServer, name: GreetingServer},
      {GreetingCache, name: GreetingCache},
      {GreetingAnalytics, name: GreetingAnalytics}
    ]
    
    Supervisor.init(children, strategy: :one_for_one)
  end
  
  def greet(name) do
    GenServer.call(GreetingServer, {:greet, name})
  end
  
  def get_stats do
    GenServer.call(GreetingAnalytics, :get_stats)
  end
end

defmodule GreetingServer do
  @moduledoc """
  Сервер для обработки приветствий
  """
  
  use GenServer
  
  def start_link(opts) do
    GenServer.start_link(__MODULE__, :ok, opts)
  end
  
  @impl true
  def init(:ok) do
    {:ok, %{}}
  end
  
  @impl true
  def handle_call({:greet, name}, _from, state) do
    greeting = generate_greeting(name)
    
    # Обновляем статистику
    GreetingAnalytics.update_greeting_count()
    
    # Кэшируем результат
    GreetingCache.put(name, greeting)
    
    {:reply, greeting, state}
  end
  
  defp generate_greeting(name) when is_binary(name) do
    greetings = [
      "Привет, #{name}!",
      "Здравствуйте, #{name}!",
      "Рады видеть вас, #{name}!",
      "Добро пожаловать, #{name}!",
      "Приветик, #{name}!",
      "Привет, #{name}! Рады знакомству!",
      "Вітаю, #{name}!",
      "¡Hola, #{name}!",
      "Ciao, #{name}!",
      "Guten Tag, #{name}!"
    ]
    
    Enum.random(greetings)
  end
  
  defp generate_greeting(_), do: "Привет, незнакомец!"
end

defmodule GreetingCache do
  @moduledoc """
  Кэш для хранения приветствий
  """
  
  use GenServer
  
  def start_link(opts) do
    GenServer.start_link(__MODULE__, :ok, opts)
  end
  
  @impl true
  def init(:ok) do
    {:ok, %{}}
  end
  
  def put(key, value) do
    GenServer.cast(__MODULE__, {:put, key, value})
  end
  
  def get(key) do
    case GenServer.call(__MODULE__, {:get, key}) do
      nil -> {:error, :not_found}
      value -> {:ok, value}
    end
  end
  
  @impl true
  def handle_cast({:put, key, value}, state) do
    new_state = Map.put(state, key, value)
    {:noreply, new_state}
  end
  
  @impl true
  def handle_call({:get, key}, _from, state) do
    {:reply, Map.get(state, key), state}
  end
end

defmodule GreetingAnalytics do
  @moduledoc """
  Модуль для сбора статистики по приветствиям
  """
  
  use GenServer
  
  def start_link(opts) do
    GenServer.start_link(__MODULE__, :ok, opts)
  end
  
  @impl true
  def init(:ok) do
    {:ok, %{count: 0, greetings: [], timestamp: DateTime.utc_now()}}
  end
  
  def update_greeting_count do
    GenServer.cast(__MODULE__, :update_count)
  end
  
  def get_stats do
    GenServer.call(__MODULE__, :get_stats)
  end
  
  @impl true
  def handle_cast(:update_count, state) do
    new_count = state.count + 1
    new_state = %{state | count: new_count}
    {:noreply, new_state}
  end
  
  @impl true
  def handle_call(:get_stats, _from, state) do
    {:reply, state, state}
  end
end

# Запуск супервизора и примеры использования
{:ok, _pid} = GreetingSupervisor.start_link()

IO.puts "=== Примеры приветствий ==="
IO.puts GreetingSupervisor.greet("Александр")
IO.puts GreetingSupervisor.greet("Мария")
IO.puts GreetingSupervisor.greet("Дмитрий")

IO.puts "\n=== Проверка кэша ==="
case GreetingCache.get("Александр") do
  {:ok, cached_greeting} -> IO.puts "Кэшированное приветствие: #{cached_greeting}"
  {:error, :not_found} -> IO.puts "Приветствие не найдено в кэше"
end

IO.puts "\n=== Статистика ==="
stats = GreetingSupervisor.get_stats()
IO.puts "Количество приветствий: #{stats.count}"
IO.puts "Время запуска: #{DateTime.to_string(stats.timestamp)}"
import random
import os

def process_numbers(numbers):
    """Функция для обработки списка чисел: вычисление суммы, среднего, минимума и максимума."""
    if not numbers:
        return None
    sum_val = sum(numbers)
    avg = sum(numbers) / len(numbers)
    min_val = min(numbers)
    max_val = max(numbers)
    return sum_val, avg, min_val, max_val

def generate_random_filename(extension):
    """Генерация случайного имени файла."""
    random_part = random.randint(100000, 999999)
    return f"output_{random_part}{extension}"

# Входной список чисел
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Обработка списка
results = process_numbers(numbers)

# Формирование строки результата
if results:
    sum_val, avg, min_val, max_val = results
    output_text = f"Список: {numbers}\nСумма: {sum_val}\nСреднее: {avg:.2f}\nМинимум: {min_val}\nМаксимум: {max_val}\n"
else:
    output_text = "Список чисел пуст.\n"

# Генерация имени файла
file_name = generate_random_filename(".txt")
file_path = os.path.join(os.getcwd(), file_name)

# Запись в файл
with open(file_path, 'w', encoding='utf-8') as f:
    f.write(output_text)

print(f"Результаты обработки списка чисел сохранены в файл: {file_path}")
print(output_text)
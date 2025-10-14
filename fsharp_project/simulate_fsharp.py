import random

def process_numbers(numbers):
    """Функция для обработки списка чисел: вычисление суммы и нахождение максимального значения."""
    if not numbers:
        return 0, None
    total = sum(numbers)
    max_val = max(numbers)
    return total, max_val

# Пример списка чисел
numbers = [1, 5, -2, 8, 3, 9, -1, 7]

# Обработка списка
total, max_value = process_numbers(numbers)

# Вывод результатов в консоль (симуляция)
print(f"Исходный список: {numbers}")
print(f"Сумма: {total}")
if max_value is not None:
    print(f"Максимальное значение: {max_value}")
else:
    print("Максимальное значение: отсутствует")

# Генерация случайного имени файла
file_name = f"results_{random.randint(1000, 9999)}.txt"

# Формирование строки результата
result_text = f"Source List: {numbers}\nSum: {total}\nMax Value: {max_value}"

# Сохранение результата в файл
with open(file_name, 'w', encoding='utf-8') as f:
    f.write(result_text)

print(f"Результаты сохранены в файл: {file_name}")
import random
import string

# Класс, эквивалентный структуре Rust
class User:
    def __init__(self, name: str, age: int):
        self.name = name
        self.age = age

    def __repr__(self):
        return f"User(name='{self.name}', age={self.age})"

# Создание экземпляра класса
user = User(name="Alice", age=30)

# Генерация случайного имени файла
random_filename = "user_data_" + ''.join(random.choices(string.ascii_letters + string.digits, k=8)) + ".txt"

# Сохранение данных в файл
with open(random_filename, 'w', encoding='utf-8') as f:
    f.write(f"User: {user}\n")

print(f"Данные пользователя сохранены в файл: {random_filename}")
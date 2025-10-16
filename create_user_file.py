import json
import random
import string
from datetime import datetime

# Определяем класс, аналогичный Rust-структуре User
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age
    
    def to_dict(self):
        return {
            'name': self.name,
            'age': self.age
        }

# Создаем экземпляр пользователя
user = User("Alice", 30)

# Генерируем случайное имя файла
random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
random_filename = f"user_data_{timestamp}_{random_string}.json"

# Сохраняем данные пользователя в файл
with open(random_filename, 'w') as file:
    json.dump(user.to_dict(), file, indent=2)

print(f"User data saved to file: {random_filename}")
print(f"User data: {user.to_dict()}")
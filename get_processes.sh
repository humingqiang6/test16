#!/bin/bash

# Получаем список процессов
processes=$(ps aux)

# Генерируем случайное имя файла
random_filename="processes_$(date +%s%N | tail -c 6).csv"

# Сохраняем список процессов в файл
echo "$processes" > "$random_filename"

echo "Список процессов сохранен в файл: $random_filename"
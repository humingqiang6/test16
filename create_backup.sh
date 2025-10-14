#!/usr/bin/env bash

# Функция для создания резервной копии файла с случайным именем
create_random_backup() {
    local source_file="$1"

    # Проверяем, существует ли файл и является ли он файлом
    if [[ ! -f "$source_file" ]]; then
        echo "Ошибка: '$source_file' не существует или не является файлом." >&2
        return 1
    fi

    local dir_name
    dir_name=$(dirname "$source_file")
    local base_name
    base_name=$(basename "$source_file")

    # Генерируем случайное имя файла в той же директории
    # mktemp использует шаблон, чтобы избежать конфликта имён
    local backup_path
    backup_path=$(mktemp "$dir_name/${base_name}_backup_XXXXXX")

    # Копируем файл
    cp "$source_file" "$backup_path"

    echo "Резервная копия создана: $backup_path"
}

# Проверяем, передан ли аргумент
if [[ $# -ne 1 ]]; then
    echo "Использование: $0 <путь_к_файлу>"
    exit 1
fi

# Вызываем функцию с переданным аргументом
create_random_backup "$1"
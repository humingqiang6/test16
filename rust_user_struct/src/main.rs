use serde::Serialize;
use std::fs::File;
use std::io::Write;
use tempfile::Builder;

#[derive(Serialize)]
struct Пользователь {
    имя: String,
    возраст: u32,
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let пользователь = Пользователь {
        имя: "Алексей".to_string(),
        возраст: 30,
    };

    // Создаем файл с случайным именем в текущей директории
    let mut temp_file = Builder::new()
        .prefix("пользователь_")
        .suffix(".toml")
        .rand_bytes(5) // Добавляем 5 случайных байтов к имени файла
        .tempfile_in(".")?;

    // Сериализуем структуру в формат TOML
    let toml_data = toml::to_string(&пользователь)?;
    
    // Записываем данные в файл
    temp_file.write_all(toml_data.as_bytes())?;
    
    // Сохраняем файл с его случайным именем
    let final_path = temp_file.into_temp_path();
    println!("Структура пользователя сохранена в файл: {:?}", final_path);

    Ok(())
}
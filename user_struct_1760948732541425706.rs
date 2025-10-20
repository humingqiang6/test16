// Определение структуры пользователя
#[derive(Debug, Clone)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Иван"),
        age: 30,
    };

    // Вывод информации о пользователе
    println!("Пользователь: {:?}", user);

    // Сохранение в файл (в формате Rust кода)
    println!("Структура User определена с полями name и age");
}
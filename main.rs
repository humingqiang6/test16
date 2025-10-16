use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Используем определение структуры из другого файла
mod user_struct {
    #[derive(Debug, Clone)]
    pub struct User {
        pub name: String,
        pub age: u32,
    }

    impl User {
        pub fn new(name: String, age: u32) -> Self {
            User { name, age }
        }
    }
}

use user_struct::User;

fn main() {
    // Создаем экземпляр структуры User
    let user = User::new("Alice".to_string(), 30);
    
    // Генерируем случайное имя файла на основе текущего времени
    let start = SystemTime::now();
    let since_the_epoch = start.duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_data_{}.txt", since_the_epoch.as_secs());
    
    // Сохраняем данные пользователя в файл
    let mut file = File::create(&random_filename)
        .expect("Unable to create file");
    
    writeln!(file, "User: {:?}", user)
        .expect("Unable to write to file");
    
    println!("User data saved to file: {}", random_filename);
}
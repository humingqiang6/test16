use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

#[derive(Debug)]
struct User {
    name: String,
    age: u8,
}

fn main() -> std::io::Result<()> {
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    let timestamp = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .unwrap()
        .as_nanos();
    let filename = format!("user_data_{}.txt", timestamp);

    let mut file = File::create(&filename)?;
    writeln!(file, "User: {:?}", user)?;
    println!("Данные пользователя сохранены в файл: {}", filename);

    Ok(())
}